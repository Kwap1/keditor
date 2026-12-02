#pragma once
#include <string_view>
#include <vector>

namespace keditor::config {

struct BuiltinResource {
    std::string_view id;
    std::string_view data;
};

extern const std::vector<BuiltinResource> kBuiltinThemes;

}  // namespace texteditor::config