# antt-example

A few small proofs in [AnTT](https://github.com/anthropics/rattle/tree/main/antt), the proof
assistant of Anthropic's Rattle. AnTT is a cubical type theory with Agda-like syntax: a proof is a
term you write, and `antt check` accepts a file only when every term has the type it claims.
Selected with `antt+skills` (experimental, x86-64 only); the booth installs a prebuilt AnTT, so
nothing is compiled.

```antt
pub reverse-reverse : (xs : List A) → reverse (reverse xs) ≡ xs
unfolding ◌++◌ reverse
reverse-reverse [] = refl
reverse-reverse (x ∷ xs) =
    reverse-append (reverse xs) (x ∷ [])
    ∙ ap (λ (t : List A). x ∷ t) (reverse-reverse xs)
```

| Path | What it is |
| --- | --- |
| `src/Lists.antt` | lists from scratch: append, reverse, and proofs by induction that reversing twice gives the list back |
| `src/Bag.antt` | bags, where order does not matter: a `swap` constructor that is an equation, and a `sum` that must respect it (AnTT's own README example) |
| `wrong/` | a false statement, `2 + 2 ≡ 5`, which AnTT refuses |
| `todo/` | an unfinished proof with a hole, `?step`, for AnTT to show the goal of |
| `antt-project.json` | the project: it mounts AnTT's standard library from `/opt/antt-current/lib` |

## Run it

```bash
just check    # check every proof in src/ (well under a second)
just recheck  # check from scratch, then recheck every proof with antt-core, the small, slow kernel
just show example.Bag.total   # print a proof as the kernel sees it, and the axioms it rests on (none)
just todo     # print the goal of the hole ?step in todo/
just wrong    # see 2 + 2 ≡ 5 refused (the recipe fails, on purpose)
```

To write a proof, leave a hole and let AnTT tell you what it must be: `just todo` prints

```
goal ?step in `add-zero`
    n : N
  ⊢ add (succ n) 0 ≡ succ n  (computed: succ (add n 0) ≡ succ n)
```

and `ap succ (add-zero n)` closes it.

## With Claude Code

`antt+skills` installs AnTT's own agent skill at `~/.claude/skills/antt`, so in the booth `claude`
knows the commands, the library and how to read a goal. Ask it to fill `?step`, or to prove
something new in `src/`. The primer it works from is `/opt/antt-current/docs/primer.md`.

## Tests

`.cb-tests/` checks the proofs, rechecks them with `antt-core` (no axioms), and checks that the
false statement is refused and the hole's goal is printed:
`examples/booths/run-example-tests.sh --example antt-example`.

AnTT is a research preview: upstream says it is not security audited.
