include_guard(GLOBAL)

find_package(opencv 5.0 QUIET CONFIG)
if (NOT opencv_FOUND)

    set(OPENCV_VERSION "5.0.0")
    message(STATUS "Fetching OpenCV ${OPENCV_VERSION}")

    FetchContent_Declare(
            opencv
            URL      https://github.com/opencv/opencv/archive/refs/tags/${OPENCV_VERSION}.tar.gz
            DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    )

    set(BUILD_TESTS          OFF CACHE BOOL "" FORCE)
    set(BUILD_PERF_TESTS     OFF CACHE BOOL "" FORCE)
    set(BUILD_EXAMPLES       OFF CACHE BOOL "" FORCE)
    set(BUILD_DOCS           OFF CACHE BOOL "" FORCE)
    set(BUILD_PACKAGE        OFF CACHE BOOL "" FORCE)
    set(BUILD_opencv_apps    OFF CACHE BOOL "" FORCE)

    set(BUILD_opencv_python3    OFF CACHE BOOL "" FORCE)
    set(OPENCV_PYTHON_SKIP_DETECTION ON CACHE BOOL "" FORCE)
    set(BUILD_opencv_python2 OFF CACHE BOOL "" FORCE)
    set(BUILD_JAVA           OFF CACHE BOOL "" FORCE)
    set(BUILD_opencv_js      OFF CACHE BOOL "" FORCE)

    set(WITH_GTK             OFF CACHE BOOL "" FORCE)
    set(WITH_QT              OFF CACHE BOOL "" FORCE)
    set(WITH_GSTREAMER       OFF CACHE BOOL "" FORCE)
    set(WITH_V4L             OFF CACHE BOOL "" FORCE)
    set(WITH_1394            OFF CACHE BOOL "" FORCE)
    set(WITH_OPENGL          OFF CACHE BOOL "" FORCE)
    set(WITH_VULKAN          OFF CACHE BOOL "" FORCE)
    set(WITH_OPENCL          OFF CACHE BOOL "" FORCE)
    set(WITH_CUDA            OFF CACHE BOOL "" FORCE)
    set(WITH_CUBLAS          OFF CACHE BOOL "" FORCE)
    set(WITH_CUFFT           OFF CACHE BOOL "" FORCE)

    set(WITH_IPP             OFF CACHE BOOL "" FORCE)
    set(WITH_IPPICV          OFF CACHE BOOL "" FORCE)
    set(WITH_LAPACK          OFF CACHE BOOL "" FORCE)
    set(WITH_EIGEN           OFF CACHE BOOL "" FORCE)

    set(WITH_WEBP            OFF CACHE BOOL "" FORCE)
    set(WITH_OPENJPEG        OFF CACHE BOOL "" FORCE)
    set(WITH_JASPER          OFF CACHE BOOL "" FORCE)
    set(WITH_OPENEXR         OFF CACHE BOOL "" FORCE)

    set(BUILD_SHARED_LIBS    OFF CACHE BOOL "" FORCE)

    if(MSVC)
        set(BUILD_WITH_STATIC_CRT OFF CACHE BOOL "" FORCE)
    endif()

    set(BUILD_LIST "core,imgproc,imgcodecs,photo,videoio,highgui" CACHE STRING "" FORCE)
    FetchContent_MakeAvailable(opencv)

endif ()
