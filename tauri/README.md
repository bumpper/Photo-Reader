# Photo-Reader — Tauri 2 desktop app

Tauri 2 desktop wrapper for Photo-Reader. It uses the latest stable Tauri CLI
(`@tauri-apps/cli` 2.13.1) and Rust crates (`tauri` 2.13.1, `tauri-build` 2.8.1,
`tauri-plugin-shell` 2.6.0).

## How it works

Unlike a live-site shell, Photo-Reader is **embedded**: `src/` holds a copy of the current
web app (`photo-reader.html`, `help.html`, `style.css`, `script.js`, icons, the Vision Board
images and the bundled samples) and Tauri serves it from `frontendDist` inside the native web
view — WebView2 on Windows, WebKitGTK on Linux, WKWebView on macOS. The app is fully offline:
bundled samples load from the embedded assets and documents you open stay on your computer.

`src/index.html` is a copy of `photo-reader.html` so the window opens the app directly.
`src/VERSION` is copied from `../VERSION`, the source of truth for the version number.

## Layout

```
tauri/
├── src/                     # Copy of the current web app files + VERSION (regenerated, not tracked)
├── src-tauri/
│   ├── src/main.rs          # Tauri entry point
│   ├── Cargo.toml           # Version synced to ../VERSION
│   ├── Cargo.lock
│   ├── tauri.conf.json      # Version synced to ../VERSION; window and bundle config
│   ├── capabilities/
│   └── icons/               # Generated with: npx tauri icon ../icons/icon-512.png
├── scripts/sync-web.sh      # Refreshes src/ and syncs version fields from ../VERSION
├── package.json             # Version synced to ../VERSION
├── package-lock.json
└── README.md
```

## Keeping the desktop builds in sync

`../VERSION` is the version source of truth. On every web-app update:

1. Bump `../VERSION` (and update the README, help page and app-version meta tags).
2. Refresh the embedded copy and the version fields:
   ```bash
   cd tauri
   ./scripts/sync-web.sh        # Git Bash on Windows: bash scripts/sync-web.sh
   ```
   This replaces `src/` with the current runtime web files (including `icons/` and `img/`,
   and the samples `Affirmations.TXT`, `Assumptions.TXT`, `Bible.TXT`,
   `Old_Man_&_the_Sea.DOCX` and `English_Dictionary.PDF`) and updates the version in
   `package.json`, `package-lock.json`, `src-tauri/Cargo.toml`, `src-tauri/Cargo.lock` and
   `src-tauri/tauri.conf.json`.
3. Rebuild every platform and copy the artifacts into the parent folder (the same directory
   as `index.html`):
   - Windows x86-64: `photo-reader.exe`; Windows ARM64: `photo-reader-arm64.exe`
   - Linux x86-64: `photo-reader`, `photo-reader.deb`, `photo-reader.rpm`
   - Linux ARM64: `photo-reader-arm64`, `photo-reader-arm64.deb`, `photo-reader-arm64.rpm`
   - macOS: `photo-reader.dmg` (Intel), `photo-reader-arm64.dmg` (Apple Silicon) — built on a
     Mac and added when ready; no placeholder file is created

## Building

Tauri builds one OS and architecture per run. Run the commands from this `tauri/` folder.

### Windows (x86-64 stand-alone exe)

Prerequisites: Rust, Node.js, Visual Studio Build Tools (x64).

```bash
npm install
npm run build:windows        # tauri build --no-bundle
```

Output: `src-tauri/target/release/photo-reader.exe` — a single stand-alone executable with the
web app, icons and samples embedded; it uses the WebView2 runtime included with Windows 10/11.
Copy it to `../photo-reader.exe`.

### Windows (ARM64 stand-alone exe)

Prerequisites: Rust, Node.js, and the Visual Studio **C++ ARM64 build tools**
(`Visual Studio Installer` → Modify → Individual Components → `MSVC … C++ ARM64 build tools`),
then:

```bash
rustup target add aarch64-pc-windows-msvc
npm install
npm run build:windows:arm64  # tauri build --no-bundle --target aarch64-pc-windows-msvc
```

Output: `src-tauri/target/aarch64-pc-windows-msvc/release/photo-reader.exe` — a single
stand-alone ARM64 executable (uses the WebView2 runtime included with Windows 10/11 on Arm).
Copy it to `../photo-reader-arm64.exe`.

If the Visual Studio ARM64 build tools are not installed, the same Rust target can be linked
with the installed x64 MSVC linker plus the ARM64 CRT/SDK libraries downloaded by
[`cargo-xwin`](https://github.com/rust-cross/cargo-xwin): run
`cargo-xwin xwin cache xwin --xwin-arch aarch64`, set `LIB` to the three cached
`...\cargo-xwin\xwin\crt\lib\aarch64`, `...\sdk\lib\um\aarch64` and
`...\sdk\lib\ucrt\aarch64` folders, set `CARGO_TARGET_AARCH64_PC_WINDOWS_MSVC_LINKER` to the
Visual Studio `VC\Tools\MSVC\<version>\bin\Hostx64\x64\link.exe`, and run
`npm run build:windows:arm64`. The output is a native PE32+ ARM64 executable; linker PDB
warnings about the cached CRT libraries are harmless.

### Linux (x86-64, VPS)

Prerequisites on Ubuntu 24.04: `build-essential`, `curl`, `wget`, `file`, `ca-certificates`,
`libssl-dev`, `libwebkit2gtk-4.1-dev`, `libgtk-3-dev`, `libxdo-dev`,
`libayatana-appindicator3-dev`, `librsvg2-dev`, `rpm`, `nodejs`, `npm`, `git`, `pkg-config`,
and Rust (`rustup`).

The x86-64 Linux builds are produced on the radius VPS inside the prepared Ubuntu 24.04 Docker
build container `dominos-tauri-build` (node, Rust with the `x86_64-unknown-linux-gnu` and
`aarch64-unknown-linux-gnu` targets, `rpmbuild`, `dpkg-deb`, the ARM64 cross toolchain and the
ARM64 sysroot). `/root/dominos-tauri-build/work` is mounted as `/work` in the container.

Copy the project to the VPS (skip `node_modules`, `target` and `gen`), build, then pull the
artifacts back:

```bash
# on the Windows/desktop machine, from photo-reader/tauri/
tar -czf - --exclude=node_modules --exclude=src-tauri/target --exclude=src-tauri/gen . \
  | ssh radius 'rm -rf /root/dominos-tauri-build/work/photo-reader && mkdir -p /root/dominos-tauri-build/work/photo-reader && tar xzf - -C /root/dominos-tauri-build/work/photo-reader'

ssh radius 'docker exec -w /work/photo-reader dominos-tauri-build bash -lc "npm install && CARGO_BUILD_JOBS=2 npx tauri build --bundles deb,rpm"'
```

Outputs inside the container:
- Raw binary: `/work/photo-reader/src-tauri/target/release/photo-reader`
- DEB: `.../target/release/bundle/deb/Photo-Reader_<version>_amd64.deb`
- RPM: `.../target/release/bundle/rpm/Photo-Reader-<version>-1.x86_64.rpm`

Copy them to the parent folder as `photo-reader`, `photo-reader.deb` and `photo-reader.rpm`:

```bash
W=/root/dominos-tauri-build/work/photo-reader/src-tauri/target/release
ssh radius "cat $W/photo-reader" > ../photo-reader
ssh radius "cat $W/bundle/deb/Photo-Reader_1.0.1_amd64.deb" > ../photo-reader.deb
ssh radius "cat $W/bundle/rpm/Photo-Reader-1.0.1-1.x86_64.rpm" > ../photo-reader.rpm
```

When finished, remove the build target on the VPS to free disk space:
`ssh radius 'rm -rf /root/dominos-tauri-build/work/photo-reader'`.

If other builds share the container, a fresh compile can be killed by the container's memory
limit (SIGKILL while `gtk` compiles). Instead of compiling the GTK/WebKit stack again, clone an
existing Tauri 2.13.1 cargo cache with the same release profile into a private target directory
using hardlinks (no extra disk space and no lock contention with the shared cache), unlink the
copied lock files, and build into it with a single compile job:

```bash
# inside the container, from /work
rm -rf /work/pr-target
cp -al /work/scalpel/tauri/src-tauri/target /work/pr-target
rm -f /work/pr-target/.cargo-*lock /work/pr-target/release/.cargo-*lock
cd /work/photo-reader
npm install
CARGO_TARGET_DIR=/work/pr-target CARGO_BUILD_JOBS=1 npx tauri build --bundles deb,rpm
```

Only crates whose features or versions differ from the cache are recompiled. Outputs land in
`/work/pr-target/release/` as `photo-reader`, `bundle/deb/Photo-Reader_<version>_amd64.deb` and
`bundle/rpm/Photo-Reader-<version>-1.x86_64.rpm`; remove `/work/pr-target` when finished.

### Linux (ARM64 / aarch64)

Outputs:
- Raw binary: `src-tauri/target/aarch64-unknown-linux-gnu/release/photo-reader`
- DEB: `.../release/bundle/deb/Photo-Reader_<version>_arm64.deb`
- RPM: `.../release/bundle/rpm/Photo-Reader-<version>-1.aarch64.rpm`

Copy them to the parent folder as `photo-reader-arm64`, `photo-reader-arm64.deb` and
`photo-reader-arm64.rpm`.

On a native ARM64 Linux host (or ARM64 container), install the same prerequisites as x86-64,
run `rustup target add aarch64-unknown-linux-gnu`, then:

```bash
npm install
CARGO_BUILD_JOBS=2 npm run build:linux:arm64
```

To cross-compile on an x86-64 Ubuntu 24.04 host or container, use an isolated ARM64 sysroot.
Do **not** `apt-get install` ARM64 packages system-wide: on Ubuntu 24.04 that removes same-name
amd64 development packages and can install ARM64 binaries such as `python3.12-minimal` that
cannot run on the x86-64 host.

In the VPS container this is already prepared: `gcc-aarch64-linux-gnu`/`g++-aarch64-linux-gnu`,
the ARM64 packages extracted into `/opt/arm64-sysroot` (nothing installed into the host), and
the compiler wrappers `/usr/local/bin/aarch64-sysroot-gcc` and `aarch64-sysroot-g++`, which
pass `--sysroot=/opt/arm64-sysroot`. To build, run inside the container from
`/work/photo-reader` (this is the same `npm run build:linux:arm64` with the cross environment):

```bash
CC_aarch64_unknown_linux_gnu=/usr/local/bin/aarch64-sysroot-gcc \
CXX_aarch64_unknown_linux_gnu=/usr/local/bin/aarch64-sysroot-g++ \
AR_aarch64_unknown_linux_gnu=aarch64-linux-gnu-ar \
CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_LINKER=/usr/local/bin/aarch64-sysroot-gcc \
PKG_CONFIG_ALLOW_CROSS=1 \
PKG_CONFIG_SYSROOT_DIR=/opt/arm64-sysroot \
PKG_CONFIG_LIBDIR=/opt/arm64-sysroot/usr/lib/aarch64-linux-gnu/pkgconfig:/opt/arm64-sysroot/usr/share/pkgconfig:/usr/share/pkgconfig \
CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_RUSTFLAGS="-C link-arg=-Wl,-rpath-link,/opt/arm64-sysroot/usr/lib/aarch64-linux-gnu -C link-arg=-Wl,-rpath-link,/opt/arm64-sysroot/lib/aarch64-linux-gnu" \
CARGO_BUILD_JOBS=2 \
npm run build:linux:arm64
```

To avoid recompiling the ARM64 GTK/WebKit stack in the shared container, clone the cache as
described in the x86-64 section — its `aarch64-unknown-linux-gnu` tree already holds the
cross-compiled dependencies — add `CARGO_TARGET_DIR=/work/pr-target` to the cross environment
above, and read the three outputs from `/work/pr-target/aarch64-unknown-linux-gnu/release/...`.

Copy the three outputs from `src-tauri/target/aarch64-unknown-linux-gnu/release/...` to the
parent folder as `photo-reader-arm64`, `photo-reader-arm64.deb` and `photo-reader-arm64.rpm`,
then clean the VPS work folder as above.

To rebuild the sysroot from scratch on another Ubuntu 24.04 host: `dpkg --add-architecture arm64`,
add the `ubuntu-ports` source (`Architectures: arm64`), ask apt for the ARM64 closure with
`apt-get -s install --no-install-recommends libwebkit2gtk-4.1-dev:arm64 libgtk-3-dev:arm64
libayatana-appindicator3-dev:arm64 librsvg2-dev:arm64 libxdo-dev:arm64 libssl-dev:arm64`,
`apt-get download` those packages plus `x11proto-dev`, extract every `.deb` with
`dpkg-deb -x` into `/opt/arm64-sysroot`, add the `/lib` glibc symlinks the linker script expects
(`libc.so.6`, `ld-linux-aarch64.so.1`, `libm.so.6`, `libmvec.so.1`, and
`/lib/ld-linux-aarch64.so.1` → `../usr/lib/ld-linux-aarch64.so.1`), and create the two wrapper
scripts. `/usr/share/pkgconfig` stays in `PKG_CONFIG_LIBDIR` because arch-independent `.pc`
files such as `shared-mime-info` live there; `PKG_CONFIG_SYSROOT_DIR` redirects the paths they
emit into the sysroot.

### macOS (build on a Mac)

Prerequisites: Xcode Command Line Tools, Rust, Node.js.

```bash
rustup target add x86_64-apple-darwin aarch64-apple-darwin
npm install
npm run build:macos:x64       # Intel -> Photo-Reader_<version>_x64.dmg; save as ../photo-reader.dmg
npm run build:macos:arm64     # Apple Silicon -> Photo-Reader_<version>_aarch64.dmg; save as ../photo-reader-arm64.dmg
```

`npm run build:macos` builds `.app` and `.dmg` for the Mac's native architecture
(`--bundles app,dmg`). Builds made with `--target` save to
`src-tauri/target/<target>/release/bundle/dmg/Photo-Reader_<version>_<arch>.dmg`; the native
build saves to `src-tauri/target/release/bundle/dmg/`. Copy the DMG(s) into the parent folder
using the names above. The macOS builds remain pending until built on a Mac; no placeholder
file is created in the parent folder.

## Notes

- The app identifier is `center.radius.photoreader`; the product and binary name is
  `photo-reader` (`Photo-Reader` for bundles, e.g. `Photo-Reader_<version>_amd64.deb`).
- `src/` is regenerated by `scripts/sync-web.sh` and is ignored by git together with
  `src-tauri/target` and `src-tauri/gen`; the desktop artifacts are saved in the parent folder
  next to `index.html`.
- Icons were regenerated with `npx tauri icon ../icons/icon-512.png` (the older conflicted
  copies in `src-tauri/icons/` were removed).
