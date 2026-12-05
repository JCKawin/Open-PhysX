# Open-PhysX: MSYS2 UCRT64 GCC toolchain for Windows builds.
#
# Used by CMakePresets.json ("mingw-release") so that CLion (or plain
# `cmake --preset`) configures with the right compilers without any
# IDE toolchain setup. Paths are absolute on purpose: the precompiled
# libraries and the existing build tree both target this environment.
#
# This file only pins the compilers. The generator (Ninja) and the
# build directory (build-gcc) come from the CMake preset.

set(CMAKE_SYSTEM_NAME Windows)
set(CMAKE_SYSTEM_PROCESSOR x86_64)

set(CMAKE_C_COMPILER "C:/msys64/ucrt64/bin/gcc.exe")
set(CMAKE_CXX_COMPILER "C:/msys64/ucrt64/bin/g++.exe")
