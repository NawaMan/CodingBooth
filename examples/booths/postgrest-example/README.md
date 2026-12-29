# PostgREST Example

This example turns a PostgreSQL table into a REST API with no server code at all —
[PostgREST](https://docs.postgrest.org/) generates the API straight from the database schema. It
showcases two things together:

- **`postgresql+pg-ext-pkg`**: `pgvector` and `pg_trgm` are enabled automatically on container
  boot — just apt-installing the packages isn't enough, since the extensions can only be turned on
  once the server is actually running.
- **`postgrest+autostart+expose`**: the REST API starts automatically after PostgreSQL is up, and
  is published to the host.

The demo is a tiny product catalog with two RPC endpoints that show what each extension is
actually for: `pg_trgm` for typo-tolerant search, `pgvector` for "find similar items" search.

## Run

```bash
./booth run
# inside the booth:
just --list
just seed     # load the demo product catalog (idempotent, safe to re-run)
just demo     # walk through the API
```

`just demo` prints three things:
1. All products, straight off the auto-generated `GET /products`.
2. A search for the misspelled **"Runing Shoez"** — `pg_trgm` still finds and ranks the actual
   "Running Shoes" products by similarity, rather than requiring an exact substring match.
3. "Nearest neighbors" to a hiking-ish embedding — `pgvector`'s `<->` distance operator, exposed as
   a `POST /rpc/match_products` call.

You can also poke at it yourself once seeded, from the host:

```bash
curl http://localhost:<published-port>/products
curl -X POST http://localhost:<published-port>/rpc/search_products \
  -H "Content-Type: application/json" -d '{"query": "hikeing bots"}'
```

The published port is `+3000` relative to the booth's own port — see what `./booth run` printed,
or `docker port <container>`.

## What's inside

- `.booth/Boothfile` — `postgresql+pg-ext-pkg:pgvector,pg_trgm` and `postgrest+autostart+expose`.
- `seed.sql` — creates the `products` table (with a toy 3-dimensional `vector` column), seeds five
  rows, and defines two SQL functions PostgREST exposes as RPC endpoints: `search_products`
  (trigram similarity) and `match_products` (vector distance).
- `Justfile` — `just seed` loads the data, `just demo` runs the three example requests.

## The one non-obvious step

PostgREST caches the database schema when it starts — which is before `just seed` has created
anything. `seed.sql` ends with `NOTIFY pgrst, 'reload schema'`, which tells the already-running
PostgREST to pick up the new table and functions immediately. Skip that notification and every
request 404s with "Could not find the table/function ... in the schema cache" even though the
table is right there in `psql`.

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
