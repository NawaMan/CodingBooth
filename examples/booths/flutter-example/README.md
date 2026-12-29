# Flutter example — a counter app, compiled and served from a booth

A small, real Flutter app (`booth_counter/`) and the booth that builds it. It exists to show three
things: that `setup flutter` produces a working SDK, that the web target needs nothing else, and
that the result is reachable from the browser through the booth's own web pane.

The app is `flutter create` output with a purpose-written `lib/main.dart` — a counter, a button,
and one line of text. Nothing clever; the point is the toolchain around it.

## What the booth has

```
setup flutter --version ${FLUTTER_VERSION}
setup flutter-code-extension
```

That is the whole `.booth/Boothfile`. `flutter` deliberately `requires` nothing, so this booth has
no JDK and no Android SDK in it — `flutter build web` does not need them, and making everyone pay
several gigabytes for a target they may not use would be the wrong default. The
`flutter-code-extension` line is the auto-selected `+vscode-ext`; on the `base` variant it skips
itself cleanly, and on `codeserver`/desktop variants it installs Dart and Flutter language support.

`FLUTTER_VERSION` defaults to `latest`, which resolves against Google's release manifest at build
time. Pin it if you want the toolchain held still:

```bash
booth config . --select "flutter:3.44.9"
```

Both `.booth/Boothfile` and `.booth/config.toml` are `booth config` output, not hand-written, and
ship with the `.booth/.generated` fingerprint — so `booth config` opens this example in its TUI
instead of guarding it as hand-authored.

## Run it

```bash
booth
```

Then, inside the booth:

```bash
just --list
just test             # flutter test
just build            # flutter build web --release
```

`booth_counter/.dart_tool/` is in the mounted project and outlives the booth, and it points at the
packages in `~/.pub-cache`. `flutter+pub-cache` (auto-selected with `flutter`, `cache-dirs` in
`.booth/config.toml`) keeps that cache in `.booth/cache/`, so the next booth still has them — and
does not download them again. Without it, a new booth starts with an empty cache, and flutter,
seeing `.dart_tool` newer than `pubspec.lock`, does not resolve again on its own: the build fails
reading packages that are gone. The recipes still run `flutter pub get` first, which covers a
cleared `.booth/cache/`.

`pubspec.lock` itself is not committed: the booth installs Flutter `latest`, whose SDK pins the
transitive packages, so any committed lock went stale at the next Flutter release.

To see it in a browser, serve it from inside the booth and open it through the web pane:

```bash
just run              # flutter run -d web-server --web-port 8080 --web-hostname 0.0.0.0
```

`--web-hostname 0.0.0.0` matters: bound to `localhost` the server is unreachable from outside the
container, so the pane shows nothing. With it, browse to `/proxy/8080/` on the booth's port and the
counter is there. There is no Chrome in this booth, which is why the device is `web-server` and not
`chrome` — `flutter devices` will show only the one.

## Building an APK instead

The app was created with `--platforms=web,android`, so the Android scaffolding is already in
`booth_counter/android/`. It needs the Android toolchain, which is a separate selection:

```bash
booth config . --select "flutter+android"
booth
# then, inside:
cd booth_counter && flutter build apk --debug
```

That pulls in the Android SDK and, through it, a JDK. The first `flutter build apk` takes several
minutes, because Gradle downloads the NDK and CMake the Android build needs; later builds do not.
The `+android` extension is what makes that possible at all — it installs the platform Flutter
compiles against (36, read from the Flutter SDK, not the Android SDK's default of 34) and leaves
the SDK tree writable so Gradle can fetch those components.

To *run* the app rather than only build it, add the emulator as well —
`booth config . --select "flutter+android/android-sdk+emulator+kvm"` — and start it with
`cb-android-emulator` before `flutter run`. See `../android-example` for what the emulator side of
that looks like on its own.

## Tests

```bash
./.cb-tests/test001-flutter--on-host.sh
./.cb-tests/test002-pub-cache-across-booths--on-host.sh
```

`test002` runs two booths: the first resolves with `flutter pub get`, the second runs `flutter test`
**without** it, so it passes only if the packages outlived the first container.

`test001` starts the booth and runs the in-booth suite:

| Test | Asserts |
| --- | --- |
| `inBooth-test001-flutter-sdk` | `flutter`/`dart` resolve in a **non-login** shell, `flutter --version` runs, `dart` compiles and runs a program, and the SDK cache is writable by the booth user |
| `inBooth-test002-build-web` | `flutter build web` produces `main.dart.js`, and this app's own UI string is in it |
| `inBooth-test003-widget-test` | `flutter test` drives the framework — a headless render, a tap, a rebuild |
| `inBooth-test004-fresh-pub-cache` | `just test` still passes with `~/.pub-cache` emptied under the left-over `.dart_tool` — every run after the first |

Two of those are guarding specific traps rather than being thorough for its own sake. The non-login
shell is the one `booth -- ./script.sh` actually gets, and it never reads `/etc/profile.d`, so a
tool wired only through the profile passes interactively and fails in every script. The writable
check is there because `booth-entry` remaps the booth user's UID to the host user's at container
start — a build-time `chown` matches only by luck, and the failure would appear on some machines
and not others.

## Note on architecture

The booth runs natively on amd64 and arm64 alike. Google's Linux release archive is x86_64 only,
but the SDK itself is a git checkout and Google does publish linux-arm64 Dart SDK and engine
artifacts — so on arm64 `setup flutter` checks the release out from its tag and the flutter tool
fetches those artifacts, instead of unpacking the archive. No `--platform` pin, and no emulation.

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
