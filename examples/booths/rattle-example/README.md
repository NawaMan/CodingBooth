# rattle-example

A tiny [Rattle](https://github.com/anthropics/rattle) program whose contract is **proved when it
builds**. Rattle is Anthropic's research-preview language: Rust-like code, `requires`/`ensures`
contracts written in AnTT, and a verified backend that carries the proofs down to the x86
executable. Selected with `rattle` (experimental, x86-64 only).

```rattle
#[total]
fn max(x: u8, y: u8) -> u8
    ensures { result ≡ specs.larger x y }
{
    if x < y { y } else { x }
}
```

| Path | What it is |
| --- | --- |
| `src/main.rt` | the code and its contracts |
| `specs/Lib.antt` | what the contracts mean (`larger`), in AnTT |
| `proofs/Lib.antt` | the proof of `max`'s contract |
| `BUILD.bazel`, `MODULE.bazel` | a Bazel module that uses Rattle from `/opt/rattle/src/rattle` |

## First: build the compiler, once per machine

Upstream publishes no compiler binary. `just bootstrap` (`rattle-bootstrap` in the booth) clones
anthropics/rattle at the commit the template pins and runs its self-hosting bootstrap: **4 to 6
hours on 12 cores, 32 GiB of memory, about 10 GB of disk**. It needs an x86-64 CPU with AVX2.
The result lives in the docker volume `booth-cache-rattle` (mounted at `/opt/rattle`), so every
later booth, and every project, reuses it. `docker volume rm booth-cache-rattle` starts over.

## Then

```bash
just build   # prove the contract and build; fails if a proof does not check
just run     # prove, build and run: max(3, 7) = 7, max(200, 9) = 200
just dev     # recheck only what changed, printing each open goal
```

The first build also checks Rattle's standard library (about 5 minutes on 12 cores). Bazel's
caches are in the same volume, so that happens once.

Try breaking it: change the `ensures` to `result ≡ x` and `just build` fails, because `max(3, 7)`
is not `3`.

## Tests

`.cb-tests/` bootstraps (a no-op once built), proves and runs the program, and checks that a
false contract is rejected. The example is skipped by a default example run, since its first run
takes hours: `examples/booths/run-example-tests.sh --example rattle-example`.

Upstream's warning applies: Rattle "is not security audited, so it should not be used for
deployment or verification of untrusted or malicious code".
