# Development
This section targets developers and contributors.

## CMake Options
| Option                    | Default | Description                                   |
|---------------------------|---------|-----------------------------------------------|
| `DHG_BUILD_APP`           | `ON`    | Build modules and apps                        |
| `DHG_BUILD_DOC_HTML`      | `OFF`   | Generate HTML documentation                   |
| `DHG_BUILD_DOC_PDF`       | `OFF`   | Generate PDF documentation (Linux/macOS only) |
| `DHG_BUILD_TESTS`         | `OFF`   | Build unit tests                              |
| `DHG_BUILD_VULKAN_LOADER` | `OFF`   | Build Vulkan loader                           |
| `DHG_ENABLE_CLANG_TIDY`   | `OFF`   | Enable clang tidy targets                     |
| `DHG_ENABLE_CLANG_FORMAT` | `OFF`   | Enable clang format targets"                  |

---

## Prerequisites
The following dependencies must be installed on your system:

- [CMake ≥ 4.0.0](https://cmake.org/)
- [Git](https://git-scm.com/)

> For linux ubuntu, u need `libwayland-dev`, `libxkbcommon-dev`, `libx11-dev` `libxrandr-dev`, `libxinerama-dev`, `libxcursor-dev`, `libxi-dev`

---

## Build
```bash
cmake -DCMAKE_BUILD_TYPE=<Release|Debug> -G Ninja -B build -S .
cmake --build build
```

---

## Tests
Tests are built with [GoogleTest](https://github.com/google/googletest).

```bash
cmake -B build -S . -DDHG_BUILD_TESTS=ON
cmake --build build
./build/tests/dhg_tests
```

---

## Build Doxygen documentation
Documentation is generated with [Doxygen](https://www.doxygen.nl/) and outputs to `build/documentation/`.

```bash
cmake -B build -S . -DDHG_BUILD_DOC_HTML=ON -DDHG_BUILD_DOC_PDF=ON
cmake --build build --target doc
```

Then open in browser `build/documentation/html/index.html`.
> PDF generation isn't  supported on Windows.

---

## Preprocessor macros
| Macro                 | Example value | Description                            |
|-----------------------|---------------|----------------------------------------|
| `PROJECT_BUILD_TYPE`  | `Release`     | build type (e. g. Release, Debug, ...) |
| `PROJECT_COMMIT_HASH` | `8a14a71`     | git commit hash                        |
| `PROJECT_NAME`        | `my_app`      | Project name as defined in `project()` |
| `PROJECT_VERSION`     | `1.2.3`       | Semver version                         |

---

## Code Style
This project uses **clang-format** and **clang-tidy** to enforce consistent code style and catch common issues.

- Formatting is enforced via `DHG_RUN_CLANG_FORMAT_FORMAT`
- Static analysis is enforced via `DHG_RUN_CLANG_TIDY`
- CI will reject PRs that fail either check

> For more information check [Contributing guidelines](./CONTRIBUTING.md).

To format locally before committing:

```bash
cmake -B build -S . -DDHG_RUN_CLANG_FORMAT_FORMAT=ON
cmake --build build --target dhg_clang_format_fix
```
