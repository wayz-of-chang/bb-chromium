# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## 🧠 1. Architecture and Component Overview

**Big Picture:**
This codebase is derived from the Chromium project. It is a massive, complex, and highly modular repository integrating multiple technologies, including C++, WebKit, V8, and various platform-specific components (Android, iOS, Chrome OS, etc.).

**Core Boundaries & Modules:**
*   **`chrome/`:** Contains the primary browser application logic and front-end components.
*   **`v8/`:** Represents the JavaScript engine and its surrounding APIs.
*   **`internal/`:** Houses internal tooling, common utilities, and shared services for the project.
*   **`chromeos/`:** Manages integration with the Chrome OS ecosystem.
*   **`android_webview/`:** Handles embedded web view logic for Android.
*   **`testing/`:** Contains all unit, integration, and fuzzing infrastructure.
*   **`tools/`:** Likely contains build helpers, scripts, and utilities.

**Interaction:**
The architecture is highly layered. Components are often specialized (e.g., `mojo/` for inter-process communication, `gpu/` for graphics pipeline). High-level interactions are dictated by the master build system and service coordination (e.g., `IPC`, `networking`).
*   **To understand interactions:** Always start by tracing flow through the relevant component's dedicated directory and consult the `docs/` folder for high-level overviews.

## 🛠️ 2. Development Commands and Procedures

Since the project is Chromium, the tooling is extensive and platform-specific.

### A. Build Process
The build process is *not* uniform and is highly dependent on the target platform.
*   **Instruction:** Always consult the platform-specific guides.
*   **Primary Source:** `docs/get_the_code.md` directs the user to:
    *   `android_build_instructions.md` (Build on Linux)
    *   `chromeos_build_instructions.md` (Build on Linux)
    *   `linux/build_instructions.md` (Build on Linux)
    *   `mac_build_instructions.md` (Build on Mac)
    *   `windows_build_instructions.md` (Build on Windows)
*   **General Build System:** The project structure points to a reliance on GN/Ninja build tools, which should be used with the instructions provided in the build guides.

### B. Linting
*   **Tool/Configuration:** The project uses `cpplint` for C/C++ linting.
*   **Rules:** The linting standards are defined in `CPPLINT.cfg`.
*   **Procedure:** Use the `cpplint` command, passing the relevant `CPPLINT.cfg` file and the specific set of files/targets to check.

### C. Testing Frameworks
The testing infrastructure is massive and multi-layered:
*   **Core Framework:** Google Test/Google Mock (`gtest/`, `gmock/`) are primary tools.
*   **Scope:** Tests cover unit, integration, performance, and fuzzing.
*   **Execution:**
    *   **Unit/Integration:** Run tests using the appropriate `gtest` executable for the target (e.g., `src/testing/gtest/path/to/test_executable --gtest_filter=*`).
    *   **Single Test Case:** Use `--gtest_filter=TestName.TestClass` to target specific tests.
    *   **Fuzzing:** Use the `testing/` fuzzing infrastructure, typically involving `libfuzzer` and related build targets.
    *   **Python Utilities:** The `testing/` directory also contains Python scripts (e.g., `test_env_script.py*`) for specific testing utilities.

### D. Development Workflow Quick Start
1.  **Setup:** Follow `docs/get_the_code.md` instructions for local setup.
2.  **Develop:** Write code in the component directory.
3.  **Validate (Self-Check):** Run the specific unit/integration tests first.
4.  **Fix (Linter):** Run `cpplint` to ensure compliance.
5.  **Commit:** Use `git status` and `git add` for changes, adhering to the `COMMIT_MESSAGE_TEMPLATE` (if defined).

## 📜 3. Documentation and Best Practices

*   **Overall Context:** The `README.md` establishes the project's goal and directs users to the source guide (`docs/README.md`).
*   **Setup Guide:** `docs/get_the_code.md` is the canonical starting point for any new developer.
*   **Linting Standard:** The `CPPLINT.cfg` file defines the mandatory coding standards.
*   **Versioning/Ownership:** Be aware of `OWNERS` files in major directories for determining who needs to be included in reviews.

***
***End of Audit***