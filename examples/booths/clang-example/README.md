# Clang Example

This example is a C/C++ development environment with the LLVM/Clang toolchain and CMake. `src/primes.cpp` runs a prime sieve and, in `--json` mode, serializes the primes with the apt-installed `nlohmann/json` library, built via CMake and Make. Reproducibility: the LLVM/Clang version and the apt archive are pinned, so the toolchain and libraries stay deterministic across rebuilds. C++ builds are notoriously sensitive to which compiler and which library headers happen to be on a machine — pin both and "works on my machine" stops being a gamble. Rebuild next month or on a colleague's laptop and you get the identical Clang major and the identical `nlohmann/json`, so a green build today stays a green build tomorrow.

**Stack:** Clang/LLVM, CMake, Make

## Quick start

```bash
# 1. Launch the booth
cd examples/booths/clang-example
booth

# 2. Inside the booth — build and run the demo
just --list
just run 20
just run --json 20       # same primes, serialized with the apt-installed JSON library
```

## What's included

| Component   | Details                                                        |
|-------------|----------------------------------------------------------------|
| Compiler    | Clang/LLVM (default version 18)                                |
| Build       | CMake + Make                                                   |
| C++ library | `nlohmann/json`, installed with `install apt nlohmann-json3-dev` |
| Sample      | `src/primes.cpp` — prime sieve, with a `--json` output mode     |

The `LLVM_VERSION` build arg in `.booth/Boothfile` lets you pin to a different LLVM major.

## Installing a C++ library with apt

The `.booth/Boothfile` adds a system library the same way it adds the toolchain:

```
install apt nlohmann-json3-dev
```

`nlohmann-json3-dev` is header-only — apt drops `/usr/include/nlohmann/json.hpp` onto the
default include path, so `src/primes.cpp` just does `#include <nlohmann/json.hpp>` with no
linking and no CMake `find_package`. `./run-primes.sh --json 20` then prints the primes as
a JSON array via the library.

Pin a version with apt's native syntax (`install apt nlohmann-json3-dev=3.11.3-1`), and
freeze the whole archive reproducibly by adding an `env APT_SNAPSHOT=<id>` line above the
`install` — see the [apt-example](../apt-example/) workspace and
[REPRODUCIBILITY.md](https://github.com/NawaMan/CodingBooth/blob/main/docs/REPRODUCIBILITY.md#apt--pin-the-snapshot-not-the-package).

## With Claude Code

[Claude Code](https://docs.claude.com/en/docs/claude-code) is installed in this booth
(`claude-code+auto-accept+token-credential`). Start the booth as usual and run `claude` in a
terminal inside it. With `auto-accept` it works without asking at each step; destructive git
commands stay denied.

It needs a Claude login, which reaches the booth in one of three ways:

| Your host | What to do |
| --- | --- |
| Linux, `claude` already logged in | nothing: the booth uses the host's login, mounted read-only |
| any system, with a token | start the booth with `CLAUDE_CODE_OAUTH_TOKEN` set (`claude setup-token` creates one) |
| anything else (macOS, or no login yet) | run `/login` in the booth, once for this folder |

The details of each way, with [EnvFolio](https://github.com/NawaMan/EnvFolio) for the token, are in
[Claude Code in a Booth: Logging in](https://github.com/NawaMan/CodingBooth/blob/main/docs/demos/claude/README.md#logging-in).
Not using Claude? Ignore it: it runs only when you start it. To take it out of the booth, run
`booth config --no-tui --overwrite --remove-select claude-code`.
