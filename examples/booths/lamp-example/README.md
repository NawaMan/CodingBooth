# LAMP Example

This example is a canonical LAMP stack — Linux, Apache, MySQL, and PHP — running on a single CodingBooth container. Apache serves a PHP page that connects to a `lamp_demo` MySQL database and renders one seeded row ("Hi from MySQL!"). It showcases how much a single booth bundles: Apache, MySQL, and PHP all run together inside one container, wired up and auto-starting, while your host stays completely free of a web server or database. This is the classic stack that used to mean XAMPP installers and system services you could never fully uninstall — here it is one disposable container you simply throw away when you're done.

## Run

```bash
./booth run
```

Then open http://localhost:8080/ on the host. You should see a PHP-rendered page with a row pulled from MySQL.

### Run it

```bash
just --list
just page                # ./demo.sh page — the page Apache + PHP render, with the row from MySQL
just db                  # ./demo.sh db — the lamp_demo.hello table itself
just versions            # PHP, MySQL and Apache versions
```

With no booth running, each recipe starts one and stops it again afterwards, so it waits
for the services the booth starts (up to 60s) before it checks anything. To browse the page,
keep a booth up with `./booth run` or `just shell`.

## What's inside

- `.booth/Boothfile` — PHP, MySQL, Apache+mod_php (`apache+php`), and the project-local `lamp-init` demo.
- `.booth/config.toml` — maps host port 8080 to container port 80.
- `.booth/setups/lamp-init--setup.sh`:
  - Installs `php-mysql` so PHP can talk to MySQL.
  - Drops `/var/www/html/index.php` (the demo page).
  - Registers a startup hook that creates the `lamp_demo` database with a `hello` table on container boot.

## Notes

- Both `apache2` and `mysqld` auto-start via the standard `/usr/share/startup.d/` hooks installed by their respective setups.
- Demo only — no SSL, no production hardening.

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
