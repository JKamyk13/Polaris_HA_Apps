#!/bin/sh
set -eu

allow_registration="$(node -e '
const options = require("/data/options.json");
if (typeof options.allow_registration !== "boolean") {
  throw new Error("The allow_registration option must be a boolean.");
}
process.stdout.write(String(options.allow_registration));
')"

export ytdl_allow_registration="$allow_registration"
exec /app/entrypoint.sh "$@"
