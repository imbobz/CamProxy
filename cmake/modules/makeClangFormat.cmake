include_guard(GLOBAL)

find_program(CLANG_FORMAT_EXECUTABLE NAMES clang-format)

if(NOT CLANG_FORMAT_EXECUTABLE)
    message(WARNING "clang-format: not found. formatting targets disabled")
    return()
endif()

message(STATUS "clang-format: ${CLANG_FORMAT_EXECUTABLE}")

file(GLOB_RECURSE _sources
        "${PROJECT_SOURCE_DIR}/apps/*.cpp"
        "${PROJECT_SOURCE_DIR}/apps/*.hpp"
        "${PROJECT_SOURCE_DIR}/modules/*.cpp"
        "${PROJECT_SOURCE_DIR}/modules/*.hpp"
        "${PROJECT_SOURCE_DIR}/tests/*.cpp"
        "${PROJECT_SOURCE_DIR}/tests/*.hpp"
)

add_custom_target(${PROJECT_NAME}_clang_format
        COMMAND ${CLANG_FORMAT_EXECUTABLE} --dry-run --Werror --style=file ${_sources}
        WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
        COMMENT "clang-format: checking..."
        VERBATIM
)

add_custom_target(${PROJECT_NAME}_clang_format_fix
        COMMAND ${CLANG_FORMAT_EXECUTABLE} -i --style=file ${_sources}
        WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
        COMMENT "clang-format: fixing..."
        VERBATIM
)