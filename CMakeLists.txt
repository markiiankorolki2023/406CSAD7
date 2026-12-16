cmake_minimum_required(VERSION 3.20)

project(hello LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

add_library(calc src/calc.cpp)
target_include_directories(calc PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/src")

add_executable(hello src/main.cpp)
target_link_libraries(hello PRIVATE calc)

include(FetchContent)

if(MSVC)
    set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
endif()

FetchContent_Declare(
    googletest
    GIT_REPOSITORY https://github.com/google/googletest.git
    GIT_TAG v1.15.2
)
FetchContent_MakeAvailable(googletest)

enable_testing()

add_executable(calc_tests tests/test_calc.cpp)
target_link_libraries(calc_tests PRIVATE calc GTest::gtest_main)

include(GoogleTest)
gtest_discover_tests(calc_tests)
