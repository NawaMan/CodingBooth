# Rails Example

This example is a starting point for Ruby on Rails on Postgres inside a CodingBooth workspace. Rather than committing a scaffold, it has you run `rails new` once against the auto-started Postgres and boot the standard Rails welcome page at port 3000. It showcases how batteries-included the booth is: Ruby, a running Postgres, and the Rails gem are all provisioned together, with the database already up before you type a command. What is normally an afternoon of installing Postgres, matching a Ruby version, and wiring the two together collapses into a single `booth run` — the entire Rails development stack is there, waiting to be scaffolded into.

Unlike most other examples, this one **does not commit the full Rails scaffold** — `rails new` generates 50+ files, most of which are templated identically per project. Instead, the Boothfile installs Ruby + Postgres + Rails as a gem, and the workflow is "scaffold once, then build your app".

## Run

```bash
./booth run
# inside the booth, scaffold the Rails app once:
rails new . --database=postgresql --skip-git --skip-bundle --force
bundle install

# point Rails at the local Postgres:
cat > config/database.yml <<EOF
default: &default
  adapter: postgresql
  encoding: unicode
  host: /var/run/postgresql
  username: $USER

development:
  <<: *default
  database: rails_demo_dev

test:
  <<: *default
  database: rails_demo_test
EOF

bin/rails db:create
bin/rails db:migrate
bin/rails server -b 0.0.0.0
```

Then open http://localhost:3000/ on the host — you should see the Rails welcome page.

### Run it

```bash
just --list
just versions            # Ruby, Rails and the PostgreSQL client
just db                  # wait for the booth's PostgreSQL, then list its databases
```

There is no recipe for the scaffold or the server: `rails new` writes a whole app into this folder,
and `bin/rails server` has to keep running. Do those in a booth, as above.

## What's inside

- `.booth/Boothfile` — Ruby 3.3, Postgres (auto-starts), the Ruby VS Code extension, and `rails` installed via `install gem rails`.
- `.booth/config.toml` — exposes container port 3000.
- This README — the only handwritten content. Rails owns its own scaffold.

## Why no committed scaffold?

Rails projects are heavily template-generated; the diff between `rails new` and a hand-written equivalent is huge boilerplate that tends to drift between Rails versions. Letting `rails new` run inside the booth keeps the example aligned with whatever Rails version the gem install pulls.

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
