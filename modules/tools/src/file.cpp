#include "Tools/Tools.hpp"

#ifdef _WIN32
#include <windows.h>
#endif

#include <fstream>

std::vector<char> cpx::tools::readFile(const std::filesystem::path& filename)
{
    std::ifstream file(filename, std::ios::ate | std::ios::binary);
    if (!file.is_open())
    {
        throw std::runtime_error("Failed to open file: " + filename.string());
    }

    const std::streamsize size = file.tellg();
    if (size < 0)
    {
        throw std::runtime_error("Failed to get file size: " + filename.string());
    }

    std::vector<char> buffer(static_cast<std::size_t>(size));

    file.seekg(0, std::ios::beg);
    file.read(buffer.data(), size);

    if (file.fail())
    {
        throw std::runtime_error("Failed to read file: " + filename.string());
    }

    return buffer;
}
