cmake_minimum_required(VERSION 3.10.2)
project(whispercpp)

add_library(whispercpp SHARED
        whisper_bridge.cpp)

target_compile_options(whispercpp PRIVATE -std=c++17)

# TODO: Link against whisper.cpp when integrated. For now, stub only.


