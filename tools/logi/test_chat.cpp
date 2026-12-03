#include "logi_chat.h"
#include "trie.hpp"

#include <cassert>

int main(int argc, char** argv) {
    assert(argc == 2);
    OptimizedTrieTokenizer tokenizer(argv[1]);
    assert(glitter::is_logi_gguf("/weights/Logi-13r3-Q8_0.gguf"));
    assert(!glitter::is_logi_gguf("/Logi-13r3/other.gguf"));
    assert(!glitter::is_logi_gguf("Logi-photo.png"));

    const std::string system = "System: You are Logi, a small robot child. Your mom is M. Answer as Logi.\n\n";
    const std::string intro = "Hello, I'm Logi, a small robot child.";
    auto first = glitter::logi_template(system, {"Hi Logi!"}, {"User"}, true);
    assert(first == system + "User: Hi Logi!\n\nAssistant:");
    auto second = glitter::logi_template(system, {"Hi Logi!", intro, "Who is your mom?"}, {"User", "Assistant", "User"}, true);
    assert(second == first + " " + intro + "\x17\n\nUser: Who is your mom?\n\nAssistant:");
    auto ids = tokenizer.encode(second);
    assert(tokenizer.encode("\x16") == std::vector<int>{23});
    assert(tokenizer.encode("\x17") == std::vector<int>{24});
    assert(tokenizer.encode("\n\n") == std::vector<int>{261});
    assert(std::count(ids.begin(), ids.end(), 23) == 0);
    assert(std::count(ids.begin(), ids.end(), 24) == 1);
    auto boundary = std::find(ids.begin(), ids.end(), 24);
    assert(boundary + 1 != ids.end() && boundary[1] == 261);
    // Continuation of a paused answer has no premature stop or new user cue.
    assert(glitter::logi_template(system, {"Hi", "I love"}, {"User", "Assistant"}, false)
        == system + "User: Hi\n\nAssistant: I love");
    assert(glitter::logi_template(system, {"One", "Two"}, {"System", "User"}, true)
        == system + "System: One\n\nUser: Two\n\nAssistant:");
}
