cmake_minimum_required(VERSION 3.20)
project(face-detection LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED True)
set(CMAKE_CXX_EXTENSIONS OFF)

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/bin)

find_package(OpenCV 4.2 REQUIRED)
find_package(dlib REQUIRED)

# ================================= 
#     EXECUTABLES
# =================================

# get-embedding
add_executable(get-embedding
    src/get-embedding.cpp
)

target_link_libraries(get-embedding PRIVATE
    ${OpenCV_LIBS}
    dlib::dlib
)

target_compile_definitions(get-embedding PRIVATE
    RESOURCE_DIR="${CMAKE_CURRENT_SOURCE_DIR}/resources"
)