set(APP_NAME "${PROJECT_NAME}_client")

add_executable(${APP_NAME}
        "${CMAKE_CURRENT_SOURCE_DIR}/src/main.cpp"
)

target_include_directories(${APP_NAME} PRIVATE
        "${CMAKE_CURRENT_SOURCE_DIR}/include"
        "${opencv_SOURCE_DIR}/include"
        "${opencv_BINARY_DIR}"
        "${CMAKE_BINARY_DIR}"
        "${opencv_BINARY_DIR}/modules/core"
        "${opencv_SOURCE_DIR}/modules/core/include"
        "${opencv_SOURCE_DIR}/modules/imgproc/include"
        "${opencv_SOURCE_DIR}/modules/imgcodecs/include"
        "${opencv_SOURCE_DIR}/modules/videoio/include"
        "${opencv_SOURCE_DIR}/modules/photo/include"
        "${opencv_SOURCE_DIR}/modules/highgui/include"

)

target_link_libraries(${APP_NAME} PRIVATE
        ${PROJECT_NAME}::compile_options
        ${PROJECT_NAME}::compile_definitions
        ${PROJECT_NAME}::tools
        spdlog::spdlog
        opencv_core
        opencv_imgproc
        opencv_imgcodecs
        opencv_videoio
        opencv_highgui
)