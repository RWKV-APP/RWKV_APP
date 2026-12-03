#pragma once

#include <algorithm>
#include <cctype>
#include <string>
#include <vector>

namespace glitter {
inline bool is_logi_gguf(std::string path) {
    auto name = path.substr(path.find_last_of("/\\") + 1);
    std::transform(name.begin(), name.end(), name.begin(), [](unsigned char c) { return std::tolower(c); });
    return name.rfind("logi-", 0) == 0 && name.size() > 10 && name.compare(name.size() - 5, 5, ".gguf") == 0;
}

// The System line is not stored here; it comes from the app's System Prompt
// field (passed in as `system`, e.g. "System: ...\n\n").
inline std::string logi_template(const std::string& system, const std::vector<std::string>& messages,
                                 const std::vector<std::string>& roles, bool add_cue) {
    std::string out = system;
    for (size_t i = 0; i < messages.size(); ++i) {
        const auto& role = roles[i];
        out += role + ":";
        if (!messages[i].empty()) out += " " + messages[i];
        if (i + 1 < messages.size() || add_cue) {
            if (role == "Assistant") out += '\x17';
            out += "\n\n";
        }
    }
    if (add_cue && !roles.empty()) out += roles.back() == "Assistant" ? "User:" : "Assistant:";
    return out;
}

inline std::string token_line(const char* label, const std::vector<int>& ids) {
    std::string line(label);
    for (int id : ids) line += " " + std::to_string(id);
    return line + "\n";
}
} // namespace glitter
