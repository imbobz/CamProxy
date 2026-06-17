include_guard(GLOBAL)

set(MODULE_NAME "${PROJECT_NAME}_compile_definitions")

add_library(${MODULE_NAME} INTERFACE)
add_library(${PROJECT_NAME}::compile_definitions ALIAS ${MODULE_NAME})

find_package(Git QUIET)
if(GIT_FOUND)
    execute_process(
            COMMAND ${GIT_EXECUTABLE} rev-parse --short HEAD
            WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
            OUTPUT_VARIABLE _git_commit
            RESULT_VARIABLE _git_result
            ERROR_QUIET
            OUTPUT_STRIP_TRAILING_WHITESPACE
    )
    set(GIT_COMMIT_HASH
            $<IF:$<STREQUAL:${_git_result},0>,${_git_commit},unknown>
            CACHE STRING "Short Git commit hash" FORCE
    )
endif()

target_compile_definitions(${MODULE_NAME} INTERFACE
        PROJECT_BUILD_TYPE="$<CONFIG>"
        PROJECT_COMMIT_HASH="${GIT_COMMIT_HASH}"
        PROJECT_NAME="${PROJECT_NAME}"
        PROJECT_VERSION="${PROJECT_VERSION}"
        $<$<PLATFORM_ID:Windows>:
            NOMINMAX
            WIN32_LEAN_AND_MEAN
            _CRT_SECURE_NO_WARNINGS
            UNICODE
            _UNICODE
        >
)