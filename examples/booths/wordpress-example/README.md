# WordPress Example

This example is a self-contained WordPress install — PHP, Apache with mod_php, and MySQL — running on a single CodingBooth container. On boot it serves WordPress core's web installer at port 8080 against an auto-created `wordpress` MySQL database, ready for you to complete the famous five-minute setup. It showcases pre-baked dependencies: WordPress core is downloaded into the image at build time and PHP, Apache, and MySQL all come up together, so the very first boot drops you straight onto the famous installer with nothing left to fetch. There is no download-unzip-configure dance and no LAMP stack to assemble by hand — a complete, ready-to-run WordPress environment materializes from a single command.

## Run

```bash
./booth run
```

Then open http://localhost:8080/ on the host. WordPress's web installer will appear; fill it in with:

| Field           | Value                  |
| --------------- | ---------------------- |
| Database name   | `wordpress`            |
| Database user   | your container user (e.g. `coder`) |
| Database pass   | *(empty)*              |
| Database host   | `localhost`            |
| Table prefix    | `wp_`                  |

Both Apache and MySQL auto-start when the container boots.

### Run it

```bash
just --list
just installer           # ./demo.sh installer — follow http://localhost/ to the installer page
just core                # ./demo.sh core — the WordPress version baked into /var/www/html
just db                  # ./demo.sh db — the MySQL databases, `wordpress` among them
just versions            # PHP, Composer, MySQL and Apache versions
```

With no booth running, each recipe starts one and stops it again afterwards, so it waits
for the services the booth starts (up to 60s) before it checks anything. To browse the page,
keep a booth up with `./booth run` or `just shell`.

## What's inside

- `.booth/Boothfile` — PHP+Composer, MySQL, Apache+mod_php, and the project-local `wp-init` demo.
- `.booth/config.toml` — maps host port 8080 to container port 80.
- `.booth/setups/wp-init--setup.sh` — downloads WordPress core into `/var/www/html` at build time, and registers a startup hook that creates the `wordpress` database on container start.

## Notes

- This is a learning/demo install — no SSL, no caching, no production hardening.
- WordPress will write `wp-config.php` into `/var/www/html` after the installer; that lives inside the container and is not persisted across re-builds.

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
