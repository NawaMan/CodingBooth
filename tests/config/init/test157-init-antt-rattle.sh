#!/bin/bash
source "$(dirname "$0")/../test-helpers--source.sh"

begin

# AnTT: a prebuilt version named by commit, pinned as an arg; the skill comes after it.
run booth config $prj --no-tui --select "antt+skills"
boothfile="$prj/.booth/Boothfile"
assert-line "$boothfile" "arg ANTT_VERSION=" "$(template-default antt ANTT_VERSION)" "antt default version is the catalog's"
assert-line "$boothfile" 'setup antt --version ${ANTT_VERSION}' "" "antt setup line"
assert-line "$boothfile" 'setup antt-skills' "" "antt+skills setup line"

run booth config $prj --no-tui --overwrite --select "antt:2026.12.01-abcdef0"
assert-line "$boothfile" "arg ANTT_VERSION=" '2026.12.01-abcdef0' "antt version pin"

# Rattle: the commit pin, Bazelisk's home and the machine-wide volume the compiler lives in.
run booth config $prj --no-tui --overwrite --select "rattle+skills"
configtoml="$prj/.booth/config.toml"
assert-line "$boothfile" "arg RATTLE_COMMIT=" "$(template-default rattle RATTLE_COMMIT)" "rattle default commit is the catalog's"
assert-line "$boothfile" 'setup rattle --commit ${RATTLE_COMMIT}' "" "rattle setup line"
assert-line "$boothfile" 'env BAZELISK_HOME=' '/opt/rattle/cache/bazelisk' "Bazelisk keeps Bazel in the volume"
assert-line "$boothfile" 'setup rattle-skills' "" "rattle+skills setup line"
assert-line "$configtoml" 'run-args = ' '["-v", "booth-cache-rattle:/opt/rattle"]' "rattle mounts the booth-cache-rattle volume"

finally
