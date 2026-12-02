embed_json_dir(
    DIR ${PROJECT_SOURCE_DIR}/resources/themes
    OUTPUT ${CMAKE_CURRENT_BINARY_DIR}/generated/builtin_themes.cpp
    HEADER config/builtin_resources.hpp
    NAMESPACE keditor::config
    VARIABLE  kBuiltinThemes
)

add_library(keditor_lib

    # at bottom
    ${CMAKE_CURRENT_BINARY_DIR}/generated/builtin_themes.cpp
)

target_include_directories(keditor_lib
    PUBLIC ${PROJECT_SOURCE_DIR}/include
    PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}
)

target_link_libraries(keditor_lib
    PUBLIC
        nlohmann_json::nlohmann_json
        ftxui::screen
        ftxui::dom
        ftxui::component
)

keditor_set_warnings(keditor_lib)
keditor_enable_sanitizers(keditor_lib)

add_executable(keditor main.cpp)
target_compile_definitions(keditor PRIVATE
    KEDITOR_VERSION="${PROJECT_VERSION}"
)
target_link_libraries(keditor PRIVATE keditor_lib)

keditor_set_warnings(keditor)
keditor_enable_sanitizers(keditor)