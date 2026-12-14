"""Write the latest Lens AppImage version and hash to hash.json."""

import json
import re
import sys
import urllib.request
from pathlib import Path

MANIFEST_URL = "https://api.k8slens.dev/binaries/latest-linux.yml"
HASH_FILE = Path(__file__).with_name("hash.json")


def main() -> None:
    try:
        with urllib.request.urlopen(MANIFEST_URL, timeout=30) as response:
            manifest = response.read().decode()
    except OSError as error:
        sys.exit(f"lens-desktop: cannot fetch {MANIFEST_URL}: {error}")

    # The unindented `path` and `sha512` keys describe the AppImage; the hash
    # is a folded scalar, so its value sits on the line after the key.
    path = re.search(r"^path: Lens-(.+)-latest\.x86_64\.AppImage$", manifest, re.M)
    sha512 = re.search(r"^sha512:\s+(?:>-\s+)?(\S+)$", manifest, re.M)
    if not path or not sha512:
        sys.exit(f"lens-desktop: unexpected manifest at {MANIFEST_URL}")

    latest = {"version": path[1], "hash": f"sha512-{sha512[1]}"}
    current = json.loads(HASH_FILE.read_text())
    if latest == current:
        print(f"lens-desktop: {current['version']} is up to date")
        return

    HASH_FILE.write_text(json.dumps(latest, indent=2) + "\n")
    print(f"lens-desktop: {current['version']} -> {latest['version']}")


if __name__ == "__main__":
    main()
