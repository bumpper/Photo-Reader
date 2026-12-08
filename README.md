# Photo-Reader

Photo-Reader turns PDFs, Word documents, text files, e-books and folders of images into a
hands-free fullscreen slideshow — and lets you tune the pace, page layout and on-screen guides to
match how you want to read.

**[Open Photo-Reader](https://radius.center/photo-reader/)** · **[Help guide](help.html)** (live at
https://radius.center/photo-reader/help.html)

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
- **Desktop build:** a Tauri wrapper lives in [`tauri/`](tauri/).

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

## Desktop build

The `tauri/` folder contains the Tauri wrapper used to package Photo-Reader as a desktop
application. See [`tauri/README.md`](tauri/README.md) and the build instructions in that folder.

## License

MIT — see [LICENSE](LICENSE).
