cmake_minimum_required(VERSION 3.25)
project(keditor VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
set(CMAKE_COLOR_DIAGNOSTICS ON)

# do the ./build/debug/keditor instead of in ./build/debug/src/keditor
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR})

list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/cmake")
include(ProjectOptions)
include(CompilerWarnings)
include(EmbedResources)

# Third-party / external
foreach(dep ftxui json doctest)
    if(NOT EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/external/${dep}/CMakeLists.txt")
        message(FATAL_ERROR
            "external/${dep} is empty. Run: git submodule update --init --recursive")
    endif()
endforeach()

set(FTXUI_BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)
set(FTXUI_BUILD_DOCS OFF CACHE BOOL "" FORCE)
set(FTXUI_BUILD_TESTS OFF CACHE BOOL "" FORCE)
add_subdirectory(external/ftxui)

set(JSON_BuildTests OFF CACHE BOOL "" FORCE)
add_subdirectory(external/json)

# Oh my gawd, it's my (kwapi's) CODE! :D
add_subdirectory(src)

if(KEDITOR_BUILD_TESTS)
    enable_testing()
    add_library(doctest INTERFACE)
    add_library(doctest::doctest ALIAS doctest)
    target_include_directories(doctest SYSTEM INTERFACE
        ${CMAKE_CURRENT_SOURCE_DIR}/external/doctest)
    add_subdirectory(tests)
endif()

# Install shit ig
include(GNUInstallDirs)
install(TARGETS keditor RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
install(DIRECTORY resources/ DESTINATION ${CMAKE_INSTALL_DATADIR}/keditor)

# Summary thingy
message(STATUS "")
message(STATUS "texteditor ${PROJECT_VERSION} configuration summary")
message(STATUS "  Build type         : ${CMAKE_BUILD_TYPE}")
message(STATUS "  Compiler           : ${CMAKE_CXX_COMPILER_ID} ${CMAKE_CXX_COMPILER_VERSION}")
message(STATUS "  LTO enabled        : ${CMAKE_INTERPROCEDURAL_OPTIMIZATION}")
message(STATUS "  Sanitizers         : ${TEXTEDITOR_ENABLE_SANITIZERS}")
message(STATUS "  Warnings as errors : ${TEXTEDITOR_WARNINGS_AS_ERRORS}")
message(STATUS "  Tests              : ${TEXTEDITOR_BUILD_TESTS}")
message(STATUS "  ccache             : ${CCACHE_PROGRAM}")
message(STATUS "")