///
/// @file Tools.hpp
/// @brief File and asset loading utilities (binary files, executable path, image decoding).
///
/// This header provides low-level helper functions used by the engine to:
/// - Load arbitrary binary files into memory
/// - Retrieve the executable runtime directory
/// - Decode image data from memory buffers (used for textures, icons, etc.)
///
/// These utilities are designed to be platform-independent and used across
/// the rendering, asset management, and windowing subsystems.
///

#pragma once

#include <filesystem>
#include <vector>

namespace cpx::tools
{
    [[nodiscard]] std::vector<char> readFile(const std::filesystem::path& filename);
    [[nodiscard]] std::filesystem::path getExecutablePath();
} // namespace cpx::tools