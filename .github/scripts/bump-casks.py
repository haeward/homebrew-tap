"""Refresh release-tracking casks in the checked-out tap before opening a PR."""

import json
import subprocess

TAP = "haeward/tap"
TRACKED = ("mygo-music", "animeko")


def main():
    result = subprocess.run(
        ["brew", "livecheck", f"--tap={TAP}", "--json"],
        check=True,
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
        )
        subprocess.run(["brew", "audit", "--cask", "--arch=all", cask], check=True)
        subprocess.run(["brew", "fetch", "--cask", "--arch=all", cask], check=True)
        updated = True

    if updated:
        subprocess.run(["brew", "style", TAP], check=True)


if __name__ == "__main__":
    main()
