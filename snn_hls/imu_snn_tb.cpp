#include <iostream>
#include <fstream>
#include <sstream>
#include <vector>
#include <array>
#include <string>
#include <algorithm>
#include <random>
#include <ctime>
#include <cstring>
#include <iomanip>

#include <dirent.h>
#include <sys/stat.h>

#include "ap_fixed.h"
#include "ap_int.h"
#include "imu_snn_weights.h"

// DUT
extern void imu_snn(
    const data_t *input_seq,
    int *pred_out,
    data_t logits_out[N_CLASSES]
);

// ---------------- Config ----------------
static const std::string BASE_DIR = "/home/daniele/Documents/embedded_systems/imu_gesture/SNN/train_log/test";

static const char* CLASS_NAMES[N_CLASSES] = {
    "square",        // 0
    "circle",        // 1
    "inf",           // 2
    "straight_line", // 3
    "none"           // 4
};

// Primary folder name + fallback alias per class
static const std::string CLASS_DIR_PRIMARY[N_CLASSES] = {
    "square", "circle", "inf", "straight_line", "none"
};

static const std::string CLASS_DIR_ALIAS[N_CLASSES] = {
    "square", "circle", "inf", "tri", "no_gesture"
};

static const char* FEATURE_COLS[IN_CHANNELS] = {
    "ax", "ay", "az", "wx", "wy", "wz"
};

// How many files per class (0 = test ALL files)
static const int SAMPLES_PER_CLASS = 0;

// Print per-file results
static const bool VERBOSE_PER_FILE = true;

// Training Z-score standardization per channel
static inline data_t normalize_like_training(float raw_val, int ch) {
    float z = (raw_val - (float)weights::NORM_MEAN[ch]) * (float)weights::NORM_INV_STD[ch];
    return (data_t)z;
}

static bool dir_exists(const std::string &path) {
    struct stat st;
    return (stat(path.c_str(), &st) == 0) && S_ISDIR(st.st_mode);
}

static std::string resolve_class_folder(int cls_idx) {
    std::string p1 = BASE_DIR + "/" + CLASS_DIR_PRIMARY[cls_idx];
    if (dir_exists(p1)) return p1;
    std::string p2 = BASE_DIR + "/" + CLASS_DIR_ALIAS[cls_idx];
    if (dir_exists(p2)) return p2;
    return p1;
}

// List .csv files in a folder (case-insensitive extension)
static std::vector<std::string> list_csv_files(const std::string &folder) {
    std::vector<std::string> files;
    DIR *dir = opendir(folder.c_str());
    if (!dir) {
        std::cerr << "Could not open directory: " << folder << "\n";
        return files;
    }

    struct dirent *entry;
    while ((entry = readdir(dir)) != nullptr) {
        std::string name = entry->d_name;
        if (name == "." || name == "..") continue;
        if (name.size() >= 4) {
            std::string ext = name.substr(name.size() - 4);
            std::transform(ext.begin(), ext.end(), ext.begin(), ::tolower);
            if (ext == ".csv") {
                files.push_back(folder + "/" + name);
            }
        }
    }
    closedir(dir);
    std::sort(files.begin(), files.end());
    return files;
}

static std::string trim_ws(const std::string &s) {
    size_t b = s.find_first_not_of(" \t\r\n");
    if (b == std::string::npos) return "";
    size_t e = s.find_last_not_of(" \t\r\n");
    return s.substr(b, e - b + 1);
}

// Load phyphox CSV (t;ax;ay;az;wx;wy;wz), resample linearly to SEQ_LEN=64, normalize to Q8.8
static bool load_csv_seq_flat(const std::string &csv_path, data_t flat_out[N_IN]) {
    std::ifstream infile(csv_path);
    if (!infile.is_open()) {
        std::cerr << "Cannot open " << csv_path << "\n";
        return false;
    }

    std::string line;
    int col_idx[IN_CHANNELS] = {-1, -1, -1, -1, -1, -1};
    bool header_parsed = false;
    std::vector<std::array<float, IN_CHANNELS>> raw_rows;

    while (std::getline(infile, line)) {
        if (line.empty() || line[0] == '#') continue;

        std::stringstream ss(line);
        std::string token;
        std::vector<std::string> tokens;
        while (std::getline(ss, token, ';')) {
            tokens.push_back(trim_ws(token));
        }

        if (!header_parsed) {
            for (int c = 0; c < IN_CHANNELS; c++) {
                for (size_t i = 0; i < tokens.size(); i++) {
                    if (tokens[i] == FEATURE_COLS[c]) {
                        col_idx[c] = (int)i;
                        break;
                    }
                }
                if (col_idx[c] < 0) return false;
            }
            header_parsed = true;
            continue;
        }

        if ((int)tokens.size() <= *std::max_element(col_idx, col_idx + IN_CHANNELS)) {
            continue;
        }

        std::array<float, IN_CHANNELS> row{};
        for (int c = 0; c < IN_CHANNELS; c++) {
            std::string val_str = tokens[col_idx[c]];
            std::replace(val_str.begin(), val_str.end(), ',', '.');
            row[c] = std::stof(val_str);
        }
        raw_rows.push_back(row);
    }

    int n = (int)raw_rows.size();
    if (n < 2) return false;

    for (int c = 0; c < IN_CHANNELS; c++) {
        for (int t = 0; t < SEQ_LEN; t++) {
            float pos = (float)t * (n - 1) / (SEQ_LEN - 1);
            int idx0 = (int)pos;
            int idx1 = std::min(idx0 + 1, n - 1);
            float alpha = pos - idx0;
            float interp_val = (1.0f - alpha) * raw_rows[idx0][c] + alpha * raw_rows[idx1][c];
            flat_out[c * SEQ_LEN + t] = normalize_like_training(interp_val, c);
        }
    }
    return true;
}

// Print 5x5 confusion matrix counts + row-normalized
static void print_confusion_matrix(const int cm[N_CLASSES][N_CLASSES]) {
    std::cout << "\nConfusion Matrix (rows=GT, cols=Pred) counts:\n\n";
    std::cout << std::setw(16) << "GT \\ Pred";
    for (int p = 0; p < N_CLASSES; p++) {
        std::cout << std::setw(16) << CLASS_NAMES[p];
    }
    std::cout << "\n";

    for (int g = 0; g < N_CLASSES; g++) {
        std::cout << std::setw(16) << CLASS_NAMES[g];
        for (int p = 0; p < N_CLASSES; p++) {
            std::cout << std::setw(16) << cm[g][p];
        }
        std::cout << "\n";
    }

    std::cout << "\nConfusion Matrix (rows normalized):\n\n";
    std::cout << std::setw(16) << "GT \\ Pred";
    for (int p = 0; p < N_CLASSES; p++) {
        std::cout << std::setw(16) << CLASS_NAMES[p];
    }
    std::cout << "\n";

    for (int g = 0; g < N_CLASSES; g++) {
        int row_sum = 0;
        for (int p = 0; p < N_CLASSES; p++) row_sum += cm[g][p];

        std::cout << std::setw(16) << CLASS_NAMES[g];
        for (int p = 0; p < N_CLASSES; p++) {
            double v = (row_sum > 0) ? (double)cm[g][p] / (double)row_sum : 0.0;
            std::cout << std::setw(16) << std::fixed << std::setprecision(3) << v;
        }
        std::cout << "\n";
    }
}

int main() {
    std::mt19937 rng((unsigned)std::time(nullptr));

    static data_t input_flat[N_IN] __attribute__((aligned(64)));

    int cm[N_CLASSES][N_CLASSES] = {};
    int total = 0;
    int correct = 0;

    std::cout << "BASE_DIR: " << BASE_DIR << "\n";
    std::cout << "SEQ: " << IN_CHANNELS << "x" << SEQ_LEN << " -> SNN spikes: "
              << IN_SPIKE_CHANNELS << "x" << SEQ_LEN << "\n";
    std::cout << "Samples/class: " << (SAMPLES_PER_CLASS == 0 ? "ALL" : std::to_string(SAMPLES_PER_CLASS)) << "\n\n";

    for (int gt = 0; gt < N_CLASSES; gt++) {
        const std::string folder = resolve_class_folder(gt);
        auto files = list_csv_files(folder);

        if (files.empty()) {
            std::cerr << "No .csv files in " << folder << "\n";
            continue;
        }

        if (SAMPLES_PER_CLASS > 0) {
            std::shuffle(files.begin(), files.end(), rng);
        }

        int pick = (SAMPLES_PER_CLASS == 0)
                     ? (int)files.size()
                     : std::min((int)files.size(), SAMPLES_PER_CLASS);

        std::cout << "===== GT CLASS " << gt << " (" << CLASS_NAMES[gt]
                  << ") testing " << pick << " files from " << folder << " =====\n";

        for (int i = 0; i < pick; i++) {
            const std::string &path = files[i];
            if (!load_csv_seq_flat(path, input_flat)) continue;

            int pred_ret = 0;
            data_t logits[N_CLASSES];

            imu_snn(&input_flat[0], &pred_ret, logits);

            int pred = pred_ret;
            if (pred < 0) pred = 0;
            if (pred >= N_CLASSES) pred = N_CLASSES - 1;

            cm[gt][pred] += 1;
            total += 1;
            if (pred == gt) correct += 1;

            if (VERBOSE_PER_FILE) {
                const char* base = std::strrchr(path.c_str(), '/');
                std::string fname = base ? (base + 1) : path;

                std::cout << "File: " << fname
                          << " | PRED: " << pred << " (" << CLASS_NAMES[pred] << ")"
                          << " | GT: "   << gt   << " (" << CLASS_NAMES[gt] << ")"
                          << " | logits: ["
                          << (float)logits[0] << ", "
                          << (float)logits[1] << ", "
                          << (float)logits[2] << ", "
                          << (float)logits[3] << ", "
                          << (float)logits[4] << "]"
                          << "\n";
            }
        }
        std::cout << "\n";
    }

    double acc = (total > 0) ? (double)correct / (double)total : 0.0;
    std::cout << "Finished testing IMU 1D-SNN.\n";
    std::cout << "Total: " << total << "  Correct: " << correct
              << "  Accuracy: " << std::fixed << std::setprecision(4) << acc << "\n";

    print_confusion_matrix(cm);
    return 0;
}