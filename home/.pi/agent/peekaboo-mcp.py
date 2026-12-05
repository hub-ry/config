#!@python@
import json
import os
from pathlib import Path
import subprocess
import sys
import time

peekaboo = "/opt/homebrew/bin/peekaboo"
app = "/Applications/Peekaboo.app"
bridge = str(Path.home() / "Library/Application Support/Peekaboo/bridge.sock")

if not os.access(peekaboo, os.X_OK) or not Path(app).is_dir():
    sys.exit("Install the Peekaboo Homebrew CLI and put Peekaboo.app in /Applications.")

subprocess.run(["/usr/bin/open", "-gj", "-a", app], check=True, timeout=10)
deadline = time.monotonic() + 15
while time.monotonic() < deadline:
    try:
        result = subprocess.run(
            [peekaboo, "bridge", "status", "--bridge-socket", bridge, "--json"],
            capture_output=True, text=True, timeout=2,
        )
        selected = json.loads(result.stdout).get("data", {}).get("selected", {})
        if selected.get("source") == "remote" and selected.get("socketPath") == bridge:
            os.execv(peekaboo, [peekaboo, "mcp", "--allow-foreground", "--bridge-socket", bridge])
    except (ValueError, AttributeError, subprocess.TimeoutExpired):
        pass
    time.sleep(0.2)

sys.exit("Peekaboo's app did not start its Bridge. Open Peekaboo and check its permissions.")
