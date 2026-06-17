include_guard(GLOBAL)

find_program(CLANG_TIDY_EXECUTABLE NAMES clang-tidy)

if(NOT CLANG_TIDY_EXECUTABLE)
    message(WARNING "clang-tidy: not found. Static analysis disabled")
    return()
endif()

message(STATUS "clang-tidy: ${CLANG_TIDY_EXECUTABLE}")

function(set_clang_tidy target)
    set_target_properties(${target} PROPERTIES
            CXX_CLANG_TIDY
            "${CLANG_TIDY_EXECUTABLE};--use-color"
    )
endfunction()
