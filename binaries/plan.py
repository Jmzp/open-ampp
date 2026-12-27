#!/usr/bin/env python3
"""Lists the MariaDB and PHP builds that are not published yet, as GitHub Actions matrices.

Usage: GH_TOKEN=… python3 binaries/plan.py --mariadb "11.4.14 12.3.4" --php "8.4 8.5"

Prints `mariadb=[…]` and `php=[…]` (JSON lists of matrix entries) for $GITHUB_OUTPUT. The
Binaries workflow starts one job per entry, so the nightly run asks GitHub for a macOS runner
only when there is something to build: those are scarce, and a job that never gets one is
cancelled and turns the whole run red.
"""

import argparse
import json
import os
import re
import sys
import time
import urllib.error
import urllib.request

API = "https://api.github.com/repos/" + os.environ.get("GITHUB_REPOSITORY", "Jmzp/open-ampp")
# Runner → the `<os>-<arch>` its packages are named after (OS and ARCH in lib.sh).
RUNNERS = {
    "macos-15": "macos-arm64",
    "macos-15-intel": "macos-x64",
    "ubuntu-24.04": "linux-x64",
    "ubuntu-24.04-arm": "linux-arm64",
}


def get(url):
    """The body of `url`, or None if it does not exist. Other errors are retried, then raised."""
    headers = {"User-Agent": "open-ampp binaries planner"}
    token = os.environ.get("GH_TOKEN")
    if token and url.startswith("https://api.github.com/"):
        headers["Authorization"] = f"Bearer {token}"
    for attempt in range(1, 5):
        try:
            with urllib.request.urlopen(urllib.request.Request(url, headers=headers), timeout=60) as r:
                return r.read().decode("utf-8", "replace")
        except OSError as e:  # includes HTTPError, URLError and timeouts
            if isinstance(e, urllib.error.HTTPError) and e.code == 404:
                return None
            if attempt == 4:
                raise
            time.sleep(attempt * 10)


def latest_php(minor):
    """`8.4` → its latest patch release, like build-php.sh."""
    release = json.loads(get(f"https://www.php.net/releases/index.php?json&version={minor}") or "{}")
    version = release.get("version", "")
    if not re.fullmatch(re.escape(minor) + r"\.\d+", version):
        raise SystemExit(f"could not resolve the latest PHP {minor} release")
    return version


def missing_runners(tool, version):
    """The runners whose package is not in the `bin-<tool>-<version>` release."""
    release = json.loads(get(f"{API}/releases/tags/bin-{tool}-{version}") or "{}")
    published = {a["name"] for a in release.get("assets", [])}
    missing = [r for r, target in RUNNERS.items() if f"{tool}-{version}-{target}.tar.gz" not in published]
    print(f"{tool} {version}: {'missing on ' + ', '.join(missing) if missing else 'published'}", file=sys.stderr)
    return missing


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--mariadb", default="", help="versions, separated by spaces")
    parser.add_argument("--php", default="", help="minor versions, separated by spaces")
    args = parser.parse_args()

    mariadb = [
        # AlmaLinux 8 (glibc 2.28) so the binaries also run on older distros.
        {"version": v, "runner": r, "container": "almalinux:8" if r.startswith("ubuntu") else ""}
        for v in args.mariadb.split()
        for r in missing_runners("mariadb", v)
    ]
    # static-php-cli links Linux builds statically against musl, so no old-glibc container is needed.
    php = [
        {"version": minor, "runner": r}
        for minor in args.php.split()
        for r in missing_runners("php", latest_php(minor))
    ]
    print(f"mariadb={json.dumps(mariadb)}")
    print(f"php={json.dumps(php)}")


if __name__ == "__main__":
    main()
