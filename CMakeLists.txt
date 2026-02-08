cmake_minimum_required(VERSION 3.15)

project(myproject C)

#find_package(raylib CONFIG REQUIRED) # Remove if you not using raylib

add_executable(myproject src/main.c)

#target_link_libraries(myproject PRIVATE raylib) # Remove if you not using raylib
