#include <cstdlib>
#include <exception>

#include <spdlog/spdlog.h>

int main(int argc, char* argv[])
{
    try
    {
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
