# Photo-Reader

Photo-Reader turns PDFs, Word documents, text files, e-books and folders of images into a
hands-free fullscreen slideshow — and lets you tune the pace, page layout and on-screen guides to
match how you want to read.

**[Open Photo-Reader](https://radius.center/photo-reader/)** · **[Help guide](help.html)** (live at
https://radius.center/photo-reader/help.html)

Current version: **1.0.1** — see [Version history](#version-history) and the [version badge on the help page](https://radius.center/photo-reader/help.html).

## Features

- **File formats:** PDF, TXT, DOCX, EPUB, MOBI, and images (WebP, JPG, PNG, GIF, SVG).
- **Word mode** flashes one word at a time (rapid serial visual presentation, RSVP).
- **Line mode** shows one line of text at a time.
- **1–3 pages per view** for PDFs and image sets, with a Start/End range to limit a session.
- **Automatic advance** at a configurable interval, with optional extra hold time per step.
- **Order and orientation:** random order, reverse order, rotate 180°, and mirror.
- **Reading guides:** a vertical center line, corner points, and a center dot.
- **Transparency fade** from 0–100% to soften the display.
- **Pacing tone:** a steady sine tone at a chosen frequency (default 4 Hz).
- **Fullscreen playback** with keyboard, mouse and touch controls.
- **Remembers your settings** in the browser. Files are opened locally and never uploaded.
- **Phone-friendly toolbar:** Menu, prev/next, Play and a gear button that opens the remaining
  controls in a panel.
- **Desktop app:** a Tauri 2 wrapper lives in [`tauri/`](tauri/) — stand-alone Windows `.exe`,
  Linux binary/`.deb`/`.rpm`, and macOS `.dmg` builds for x86-64 and ARM64.

## Quick start

1. **Load something.** Pick a sample or **+Add Document** from the **Menu**, choose image files, or
   drag a batch of images onto the viewer.
2. **Choose a view.** For text files, **Word** shows one word at a time and **Line** shows whole
   lines. For PDFs and images, pick 1–3 pages per view and a Start/End range.
3. **Press Play.** The viewer goes fullscreen and advances on its own at your **Interval**. Press
   `Esc` (or **Stop**) to return to the toolbar.

## Controls

| Control | What it does |
|---|---|
| Menu | Load a document, photos, a photo folder, the bundled Vision Board, or a bundled sample. |
| Word / Line | Text display mode: one word at a time, or one line at a time. |
| Pages 1 2 3 | Number of pages shown side by side (PDFs and image sets). |
| Prev / Next | Step back or forward one word, line or page. |
| Start / To / End | The first and last position played. |
| Random order | Shuffles the sequence each time you press Play. |
| Reverse order | Starts at the end and moves backward. |
| Rotate | Turns the content 180°. |
| Mirror | Flips the content left to right. |
| Vertical guide | A thin line down the center of the screen to anchor your gaze. |
| Corner points | Four dots in the corners to keep the whole page in peripheral vision. |
| Center dot | A single focal point in the middle of the screen. |
| Interval | Seconds per word or page — the main speed control. In Word mode, 60 ÷ Interval is the pace in words per minute. |
| Duration | Extra hold time added to every step before it advances. |
| Transparency | Fades the displayed content toward black, 0–100%. |
| Tone (Hz) | Plays a steady sine tone while the slideshow runs; it starts at full volume. |
| Play / Stop | Starts or stops fullscreen playback. |
| ? | Opens the help page. |

On phones the toolbar shrinks to **Menu**, prev/next, **Play** and a gear button. Tap the gear to
open the remaining controls, and tap anywhere outside the panel to close it.

## Keyboard and mouse shortcuts

| Input | Action |
|---|---|
| `←` or `↑` | Previous word, line or page |
| `→` or `↓` | Next word, line or page |
| `Space` | Advance immediately while playing |
| `Esc` | Stop the slideshow and leave fullscreen |
| `Pause` / `Break` | Pause or resume while playing |
| `Enter` | Resume when paused |
| Left-click or tap (fullscreen) | Step back one position |
| Right-click (fullscreen) | Step forward one position |

On a phone there is no right-click, so in fullscreen a tap steps backward — let the timer do the
advancing.

## Photo Reading

Photo reading is a family of techniques that try to take in a page as a whole instead of word by
word, then return for slower, selective reading. The named method was popularized in the 1980s and
1990s by Paul R. Scheele and the course of the same name: set a purpose, relax, preview the book,
then flip through pages at roughly one page per second before returning for several faster and
slower passes and finally reading selected sections consciously.

Mainstream reading research supports previewing, purpose-setting, repeated passes and widening the
area taken in per eye fixation. Stronger claims — that pages are stored photographically and
recalled without being read — have not held up in controlled studies. Treat photo reading as an
attention and pacing exercise.

### Setting it up in Photo-Reader

1. **Preview.** Load the PDF or images, leave Pages at 1, and use the arrow buttons to look at the
   cover, contents and last pages.
2. **Set the stage.** Turn on the corner points and center dot, and optionally the 4 Hz tone, then
   press **Play**.
3. **First pass.** Set **Interval** to about `1.00` for roughly a page per second. Relax and let
   the pages go by without reading them.
4. **Vary the passes.** Use random order and reverse mode for later passes; rotate and mirror give
   the upside-down and flipped-through variations.
5. **Slow down.** If a faster pass feels rushed, raise **Interval** to `2.00`–`3.00`.
6. **Finish with focused reading.** Stop with `Esc`, set the Start/End range to the section that
   mattered, and read it normally in **Line** mode or with the vertical guide.

The full method, background and original tips are in the [help guide](help.html#photo-reading).

## Speed Reading

Untrained adults read roughly 200–300 words per minute; practiced readers with good comprehension
commonly work in the 400–700 range. **Word** mode is rapid serial visual presentation (RSVP): words
appear one at a time in a fixed spot, so the eyes do not move. In Word mode, the pace in words per
minute is 60 ÷ Interval.

| Interval | Approx. pace | Best for |
|---|---|---|
| 0.50 s | 120 wpm | Learning the rhythm; difficult material |
| 0.40 s | 150 wpm | Comfortable first speed-reading sessions |
| 0.30 s | 200 wpm | Average adult reading speed |
| 0.20 s | 300 wpm | A good working target for most readers |
| 0.15 s | 400 wpm | Trained pace; expect to re-read |

Other drills: pacing whole lines with **Line** mode and the vertical guide, wide fixation with
**Pages 2**, re-reading a page at a slower interval after a fast pass, and raising the pace about
10% per session while still being able to summarize the previous paragraph.

More detail is in the [help guide](help.html#speed-reading).

## Running locally

Photo-Reader is a static site with no build step:

```bash
cd photo-reader
python -m http.server 8000
```

Then open <http://localhost:8000/>. Opening `index.html` directly from disk works for files you
add, but some browsers block the bundled samples (such as the Bible text or the Vision Board) over
`file://`; the local server avoids that. Your documents and images are opened locally and are never
uploaded.

## Install it on your own web server

Photo-Reader is static HTML and JavaScript: it needs **no Node.js, PHP, or database** — only **Git** (to fetch the app from GitHub) and a **web server** (Apache, Nginx, or IIS on Windows).

Two installers are included because Windows and Unix systems do not share a built-in scripting runtime — there is no single script that runs out of the box on all three:

| OS | Script | Run it with |
| --- | --- | --- |
| Windows | `INSTALL.ps1` | PowerShell (as Administrator, so IIS and `C:\inetpub` can be written): `powershell -ExecutionPolicy Bypass -File .\INSTALL.ps1` |
| macOS | `INSTALL.sh` | Terminal: `./INSTALL.sh` (or `bash INSTALL.sh`) |
| Linux | `INSTALL.sh` | Terminal: `./INSTALL.sh` (or `sudo bash INSTALL.sh`) |

Each script:

1. Detects the operating system and package manager (apt, dnf, yum, pacman, zypper, Homebrew, winget/Chocolatey, IIS on Windows).
2. Checks the pre-requirements — Git and a web server (Apache or Nginx on macOS/Linux, IIS on Windows).
3. If something is missing, explains that it is needed and asks before installing the latest stable version. If it is already installed, checks whether a newer stable version is available and asks whether you would like to upgrade — the upgrade is optional.
4. Clones the latest version of the app from `https://github.com/bumpper/Photo-Reader.git` and copies it into the web server's document root in a folder named `photo-reader`, e.g. `/var/www/html/photo-reader`, `/Library/WebServer/Documents/photo-reader`, or `C:\inetpub\wwwroot\photo-reader`.
5. Prints the installed version, folder, URL (`http://localhost/photo-reader/`), help page and Android APK link when finished.

Options: `--yes` / `-Yes` accept the prompts non-interactively, `--dry-run` / `-DryRun` show what would happen without changing anything, and `--webroot DIR` / `-WebRoot DIR` override the detected document root. `INSTALL.sh` also accepts `--server apache|nginx`.

## Android app

`photo-reader.apk` is the Photo-Reader web app wrapped as an Android Trusted Web Activity, pointing at `https://radius.center/photo-reader/`. It opens full-screen without browser controls and always shows the live site, so web updates appear in the installed app automatically. The APK's `versionName` mirrors the web app's version (`VERSION`) and its `versionCode` is `major*10000 + minor*100 + patch` (so 1.0.0 → 10000).

To install on a phone, open `https://radius.center/photo-reader/photo-reader.apk` in the phone's browser (or copy the file over), tap it, allow "Install unknown apps" for the browser or file manager, and install. With USB debugging: `adb install -r photo-reader.apk`.

The build project lives in `photo-reader-android/` inside this folder (local only, listed in `.gitignore`): signing keystore, `gen.js`, `build-apk.sh`. Run `./build-apk.sh` there after bumping `VERSION` to rebuild and copy a fresh `photo-reader.apk` here. The first install also needs the `assetlinks.json` entry merged into `https://radius.center/.well-known/assetlinks.json` so Android opens the app standalone instead of in a browser tab.

## iOS app

An `.ipa` cannot be built on Windows: Apple requires Xcode on macOS plus code signing, and sideloading only via tools such as Sideloadly or AltStore with an Apple ID. `photo-reader-ios/` (inside this folder, local only and listed in `.gitignore`) holds the WKWebView Xcode project the `.ipa` will be built from: `center.radius.photoreader`, iOS 16+, iPhone and iPad, loading `https://radius.center/photo-reader/photo-reader.html`. On a Mac, run `photo-reader-ios/build-ipa.sh`, which reads `VERSION`, builds an unsigned IPA and copies it into this folder as `photo-reader.ipa`. The IPA must then be signed with an Apple developer certificate (Xcode or a sideloading tool) before it can be installed on a device. In the meantime the web app works in Safari and can be added to the Home Screen.

## Desktop app

The `tauri/` folder contains the Tauri 2 desktop app (CLI 2.13.1, `tauri` 2.13.1,
`tauri-build` 2.8.1, `tauri-plugin-shell` 2.6.0). It embeds the web app inside the native web
view and works fully offline. The build artifacts are saved in this folder (the same directory
as `index.html`), named after the app folder; ARM64 builds add the suffix `-arm64`:

| Platform | Architecture | Files in this folder |
| --- | --- | --- |
| Windows | x86-64 | `photo-reader.exe` (stand-alone executable) |
| Windows | ARM64 | `photo-reader-arm64.exe` (stand-alone executable) |
| Linux | x86-64 | `photo-reader` (binary), `photo-reader.deb`, `photo-reader.rpm` |
| Linux | ARM64 | `photo-reader-arm64` (binary), `photo-reader-arm64.deb`, `photo-reader-arm64.rpm` |
| macOS | Intel | `photo-reader.dmg` |
| macOS | Apple Silicon | `photo-reader-arm64.dmg` |

- The Windows builds are single stand-alone `.exe` files (`tauri build --no-bundle`); they need
  no installer and use the WebView2 runtime included with Windows 10/11.
- The Linux builds are made on the radius VPS inside the prepared Ubuntu 24.04 Docker build
  container (`dominos-tauri-build`), x86-64 natively and ARM64 cross-compiled against the
  container's isolated `/opt/arm64-sysroot`.
- The macOS `.dmg` files are built on a Mac with `npm run build:macos:x64` / `npm run
  build:macos:arm64`; they are added here once built (no placeholder files are created).
- The build version mirrors `VERSION`. Whenever the web app is updated, bump `VERSION`, refresh
  the embedded copy and version fields with `tauri/scripts/sync-web.sh`, and rebuild every
  desktop build (x86-64 and ARM64) so they stay in sync with the web app.

Full build instructions, including the Windows ARM64, Linux VPS and Linux ARM64 recipes and
the macOS commands, are in [`tauri/README.md`](tauri/README.md).

## Version history

Versioning is semantic (`MAJOR.MINOR.PATCH`): new features bump the minor version, fixes and housekeeping bump the patch version. `VERSION` is the source of truth. On every update, the same number must be updated in all of these places:

1. `VERSION`
2. The **Current version** line at the top of this README (`Current version: **X.Y.Z**`) and a new row in the [Version history](#version-history) table
3. The version badge at the top of `help.html` and the `app-version` meta tags in `photo-reader.html` and `help.html`
4. The Android `versionName` (via `photo-reader-android/build-apk.sh`, which reads `VERSION`)
5. The iOS `MARKETING_VERSION` / `CURRENT_PROJECT_VERSION` (via `photo-reader-ios/build-ipa.sh`, which reads `VERSION` — run on macOS)
6. The Tauri desktop project: run `tauri/scripts/sync-web.sh` (reads `VERSION` and updates `tauri/src/`, `package.json`, `package-lock.json`, `src-tauri/Cargo.toml`, `src-tauri/Cargo.lock` and `src-tauri/tauri.conf.json`) and rebuild the desktop artifacts in this folder: Windows x86-64 and ARM64 `.exe`, Linux x86-64 and ARM64 binary/`.deb`/`.rpm` on the VPS, and macOS `.dmg` on a Mac

| Version | Date | Changes |
| --- | --- | --- |
| 1.0.0 | 2026-12-23 | First versioned release: fullscreen PDF/text/e-book/image slideshow with Word (RSVP) and Line modes, multi-page view, timing and reading guides; phone-friendly collapsible toolbar; revamped help guide (usage, photo reading, speed reading); US English; SEO; version tracking, Android APK and installers |
| 1.0.1 | 2026-12-23 | Housekeeping: `photo-reader-android/` and new `photo-reader-ios/` iOS project (WKWebView scaffold for `photo-reader.ipa`) live inside the app folder and are listed in `.gitignore`; Android build scripts and docs updated for the new paths; APK rebuilt. Desktop refresh: Tauri updated to latest stable (CLI/`tauri` 2.13.1, `tauri-build` 2.8.1, `tauri-plugin-shell` 2.6.0), `tauri/` refreshed with the current web app and version synced to `VERSION` via `scripts/sync-web.sh`, stand-alone Windows exes for x86-64 and ARM64, Linux x86-64 and ARM64 binary/`.deb`/`.rpm` built on the VPS, macOS build instructions added (DMGs pending a build on a Mac); `-arm64` suffix and rebuild-on-update rules documented |

## License

MIT — see [LICENSE](LICENSE).
