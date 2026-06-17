cmake_minimum_required(VERSION 4.0.0)

project(
        "cam_proxy"
        VERSION 0.0.0
        DESCRIPTION ""
        LANGUAGES CXX
)

list(APPEND CMAKE_MODULE_PATH
        "${PROJECT_SOURCE_DIR}/cmake/modules"
)

cmake_policy(SET CMP0135 NEW)
cmake_policy(SET CMP0077 NEW)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin")
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/lib")
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/lib")

option(DHG_BUILD_APP                "Build project"                             ON)
option(DHG_BUILD_DOC_HTML           "Build html documentation"                  OFF)
option(DHG_BUILD_DOC_PDF            "Build pdf documentation"                   OFF)
option(DHG_BUILD_SHARED_LIBS        "Build shared library"                      OFF)
option(DHG_BUILD_TESTS              "Build unit tests"                          OFF)
option(DHG_ENABLE_CLANG_TIDY        "Enable clang tidy targets"                 OFF)
option(DHG_ENABLE_CLANG_FORMAT      "Enable clang format targets"               OFF)

find_package(Git REQUIRED)
include(FetchContent)

if(DHG_BUILD_APP OR DHG_BUILD_TESTS)

    include(makeCompileOptions)
    include(makeCompileDefinitions)
    include(makeCopyDirectory)

    include(fetchNlohmannJson)
    include(fetchOpenCV)
    include(fetchSpdlog)

    add_subdirectory(modules)
    add_subdirectory(apps)
endif()

if(DHG_ENABLE_CLANG_TIDY)
    include(makeClangTidy)
    if(CLANG_TIDY_EXECUTABLE)
        set_clang_tidy(${PROJECT_NAME}_tools)
    endif()
endif()

if(DHG_ENABLE_CLANG_FORMAT)
    include(makeClangFormat)
endif()

if(DHG_BUILD_TESTS)
    include(fetchGoogleTest)
    enable_testing()
    add_subdirectory(tests)
endif()

if(DHG_BUILD_DOC_HTML OR DHG_BUILD_DOC_PDF)
    include(fetchDoxygen)
    include(makeDoc)
endif()
