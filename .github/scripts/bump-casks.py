"""Refresh release-tracking casks in the checked-out tap before opening a PR."""

import json
import os
import subprocess

TAP = "haeward/tap"
TRACKED = ("mygo-music", "animeko")


def main():
    cask_env = {**os.environ, "HOMEBREW_SIMULATE_MACOS_ON_LINUX": "1"}
    result = subprocess.run(
        ["brew", "livecheck", f"--tap={TAP}", "--json"],
        check=True,
        env=cask_env,
        stdout=subprocess.PIPE,
        text=True,
    )
    releases = {row["cask"]: row for row in json.loads(result.stdout)}
    updated = False
    for token in TRACKED:
        row = releases.get(token, {})
        version = row.get("version", {})
        if not isinstance(version.get("outdated"), bool) or not version.get("latest"):
            raise SystemExit(f"No usable livecheck result for {token}: {row}")
        if not version["outdated"]:
            print(f"{token} is up to date ({version['current']})", flush=True)
            continue

        cask = f"{TAP}/{token}"
        # Homebrew resolves the versioned URL and hashes each architecture's download.
        # Keep the reviewed macOS requirements; the default online audit can rewrite them.
        subprocess.run(
            [
                "brew", "bump-cask-pr", "--write-only", "--no-audit",
                f"--version={version['latest']}", cask,
            ],
            check=True,
            env=cask_env,
        )
        subprocess.run(["brew", "audit", "--cask", "--arch=all", cask], check=True, env=cask_env)
        subprocess.run(["brew", "fetch", "--cask", "--arch=all", cask], check=True, env=cask_env)
        updated = True

    if updated:
        # Keep brew style on native Linux env so Homebrew can install Linux linter bottles.
        subprocess.run(["brew", "style", TAP], check=True)


if __name__ == "__main__":
    main()
