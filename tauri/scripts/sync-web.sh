#!/usr/bin/env bash
set -euo pipefail

TAURI_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP_DIR="$(cd "$TAURI_DIR/.." && pwd)"
VERSION="$(tr -d '\r\n[:space:]' < "$APP_DIR/VERSION")"

if [[ -z "$VERSION" ]]; then
  echo "VERSION is empty: $APP_DIR/VERSION" >&2
  exit 1
fi

rm -rf "$TAURI_DIR/src"
mkdir -p "$TAURI_DIR/src"

for f in photo-reader.html help.html style.css script.js favicon.png manifest.json Affirmations.TXT Assumptions.TXT "Old_Man_&_the_Sea.DOCX"; do
  cp "$APP_DIR/$f" "$TAURI_DIR/src/$f"
done

# The desktop window opens index.html directly; use the app page instead of the web redirect stub.
cp "$APP_DIR/photo-reader.html" "$TAURI_DIR/src/index.html"

# The app fetches these by name with this casing; the repo files are lowercase.
cp "$APP_DIR/Bible.TXT" "$TAURI_DIR/src/Bible.TXT" 2>/dev/null \
  || cp "$APP_DIR/bible.txt" "$TAURI_DIR/src/Bible.TXT"
cp "$APP_DIR/english_dictionary.pdf" "$TAURI_DIR/src/English_Dictionary.PDF" 2>/dev/null \
  || cp "$APP_DIR/English_Dictionary.PDF" "$TAURI_DIR/src/English_Dictionary.PDF"

cp "$APP_DIR/VERSION" "$TAURI_DIR/src/VERSION"

for d in icons img; do
  cp -R "$APP_DIR/$d" "$TAURI_DIR/src/$d"
done

node - "$TAURI_DIR" "$VERSION" <<'NODE'
const fs = require('fs');
const path = require('path');
const [dir, version] = process.argv.slice(2);

function updateJson(file, mutate) {
  const data = JSON.parse(fs.readFileSync(file, 'utf8'));
  mutate(data);
  fs.writeFileSync(file, JSON.stringify(data, null, 2) + '\n');
}

updateJson(path.join(dir, 'package.json'), (pkg) => {
  pkg.version = version;
});

const lockPath = path.join(dir, 'package-lock.json');
if (fs.existsSync(lockPath)) {
  updateJson(lockPath, (lock) => {
    lock.version = version;
    if (lock.packages && lock.packages['']) lock.packages[''].version = version;
  });
}

updateJson(path.join(dir, 'src-tauri', 'tauri.conf.json'), (conf) => {
  conf.version = version;
});

const cargoPath = path.join(dir, 'src-tauri', 'Cargo.toml');
let cargo = fs.readFileSync(cargoPath, 'utf8');
cargo = cargo.replace(/^version = "[^"]*"/m, `version = "${version}"`);
fs.writeFileSync(cargoPath, cargo);

const cargoLockPath = path.join(dir, 'src-tauri', 'Cargo.lock');
if (fs.existsSync(cargoLockPath)) {
  let cargoLock = fs.readFileSync(cargoLockPath, 'utf8');
  cargoLock = cargoLock.replace(/(name = "photo-reader"\nversion = ")[^"]*"/, `$1${version}"`);
  fs.writeFileSync(cargoLockPath, cargoLock);
}
NODE

echo "Synced tauri/src and Tauri version fields to $VERSION"
