if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE Debug CACHE STRING "Build type" FORCE)
    set_property(CACHE CMAKE_BUILD_TYPE PROPERTY STRINGS
                 "Debug" "Release" "RelWithDebInfo" "MinSizeRel")
endif()

# Static by default, so the final binary is self-contained.
option(BUILD_SHARED_LIBS "Build libraries as shared" OFF)

option(KEDITOR_ENABLE_LTO "Link-time optimization in Release builds" ON)
option(KEDITOR_WARNINGS_AS_ERRORS "Treat compiler warnings as errors" OFF)
option(KEDITOR_ENABLE_SANITIZERS "Build with ASan + UBSan" OFF)
option(KEDITOR_BUILD_TESTS "Build unit tests" ON)

# ccache: free compile-time speedup if installed.
find_program(CCACHE_PROGRAM ccache)
if(CCACHE_PROGRAM)
    set(CMAKE_C_COMPILER_LAUNCHER "${CCACHE_PROGRAM}" CACHE STRING "")
    set(CMAKE_CXX_COMPILER_LAUNCHER "${CCACHE_PROGRAM}" CACHE STRING "")
endif()

# LTO only where supported, and only for Release.
include(CheckIPOSupported)
check_ipo_supported(RESULT ipo_supported OUTPUT ipo_error LANGUAGES CXX)
if(ipo_supported AND KEDITOR_ENABLE_LTO AND CMAKE_BUILD_TYPE STREQUAL "Release")
    set(CMAKE_INTERPROCEDURAL_OPTIMIZATION ON)
endif()