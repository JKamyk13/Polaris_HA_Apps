#!/bin/sh
set -eu

python3 - <<'PY'
import json
import os
from pathlib import Path

data_dir = Path(os.environ.get("AMPI_DATA", "/data"))
options_path = data_dir / "options.json"
config_path = data_dir / "config.json"

options = json.loads(options_path.read_text()) if options_path.is_file() else {}
token = options.get("access_token", "")

if isinstance(token, str) and token.strip():
    config = json.loads(config_path.read_text()) if config_path.is_file() else {}
    if not isinstance(config, dict):
        raise ValueError(f"AMPI config must be a JSON object: {config_path}")

    server = config.setdefault("server", {})
    if not isinstance(server, dict):
        raise ValueError(f"AMPI server config must be a JSON object: {config_path}")
    server["access_token"] = token.strip()

    temporary_path = config_path.with_suffix(".json.tmp")
    temporary_path.write_text(json.dumps(config, ensure_ascii=False, indent=2) + "\n")
    temporary_path.chmod(0o600)
    temporary_path.replace(config_path)
PY

exec ampi serve
