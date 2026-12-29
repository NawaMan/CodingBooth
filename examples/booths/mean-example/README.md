# MEAN Example

This example is a canonical MEAN stack — MongoDB, Express, Angular, and Node — running on a single CodingBooth container. An Express/Mongoose API seeds one item into MongoDB and serves it at `GET /api/items`, which an Angular client fetches and lists in the browser. It showcases how much a single booth bundles: MongoDB, Express, Angular, and Node — a full four-tier JavaScript stack — all live in one container. There is no separate database to install and babysit and no Node version to juggle; the entire MEAN stack comes up together and vanishes cleanly the moment you stop the booth.

## Run

Two terminals inside the booth (`just --list`):

```bash
# terminal 1 — API
just server              # cd server && npm install && npm start
```

```bash
# terminal 2 — client (Angular dev server)
just client              # cd client && npm install && npm start
```

Then open http://localhost:4200/ on the host. The page should list items the Express API reads from MongoDB.

## What's inside

- `.booth/Boothfile` — Node.js and MongoDB with `+start` (mongod on boot).
- `.booth/config.toml` — exposes 4200 (Angular dev server).
- `server/server.js` — Express + Mongoose; seeds one item if the collection is empty, exposes `GET /api/items`.
- `client/` — Angular 19 standalone-component app with one `AppComponent` that fetches `/api/items`.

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
