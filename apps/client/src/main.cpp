#include <cstdlib>
#include <exception>

#include <spdlog/spdlog.h>
#include <opencv2/core.hpp>
#include <opencv2/imgproc.hpp>
#include <opencv2/videoio.hpp>
#include <opencv2/highgui.hpp>

int main(int argc, char* argv[])
{
    try
    {
        // 0 = webcam par défaut, ou passe un path de fichier vidéo
        cv::VideoCapture cap(0);

        if (!cap.isOpened())
            throw std::runtime_error("Impossible d'ouvrir la source vidéo");

        spdlog::info("Source vidéo ouverte — {}x{} @ {} fps",
            cap.get(cv::CAP_PROP_FRAME_WIDTH),
            cap.get(cv::CAP_PROP_FRAME_HEIGHT),
            cap.get(cv::CAP_PROP_FPS));

        cv::Mat frame;
        cv::Mat gray;

        while (true)
        {
            cap >> frame;
            if (frame.empty()) {
                break;
}

            cv::cvtColor(frame, gray, cv::COLOR_BGR2GRAY);
            cv::imshow("cam_proxy", gray);

            // 'q' pour quitter
            if (cv::waitKey(1) == 'q') {
                break;
}
        }

        cv::destroyAllWindows();
    }
    catch (const std::exception& e)
    {
        spdlog::error("{}", e.what());
        return EXIT_FAILURE;
    }
    catch (...)
    {
        spdlog::error("Unknown exception");
        return EXIT_FAILURE;
    }

    return EXIT_SUCCESS;
}