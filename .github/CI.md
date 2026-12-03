# Continuous integration

GitHub Actions builds the platform matrix and runs static analysis. The Linux and macOS jobs restore separate ccache archives by operating system and architecture. ccache checks the compiler and build flags before reusing an object file. Each job prints its cache statistics.
