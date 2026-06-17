include_guard(GLOBAL)

function(copy_directory TARGET SOURCE_DIR DEST_DIR)
    file(MAKE_DIRECTORY "${DEST_DIR}")

    string(MD5 PATH_HASH "${SOURCE_DIR}")
    string(SUBSTRING "${PATH_HASH}" 0 8 PATH_HASH_SHORT)

    set(COPY_DIR_TARGET "${PROJECT_NAME}_copy_directory_${TARGET}_${PATH_HASH_SHORT}")
    add_custom_target(${COPY_DIR_TARGET} ALL
            COMMAND ${CMAKE_COMMAND} -E copy_directory
            "${SOURCE_DIR}"
            "${DEST_DIR}"
            COMMENT "Copying directory ${SOURCE_DIR} to ${DEST_DIR}..."
    )
    add_dependencies(${TARGET} ${COPY_DIR_TARGET})
endfunction()
