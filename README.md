> 🇧🇷 **Português:** [Leia este README em Português](README.pt-BR.md)

# 🎬 VideoStudio Terminal Version

**Download, convert, subtitle and transcribe video and audio from over a thousand sites, right in your terminal, on Windows, macOS and Linux.**

Paste a link (YouTube, Vimeo, Instagram, TikTok, X, SoundCloud, Twitch, Reddit and [over a thousand more](https://github.com/yt-dlp/yt-dlp/blob/master/supportedsites.md)) or drag in a file from your computer, choose what you want, and VideoStudio takes care of the rest. It's the sibling of [BookStudio Terminal Version](https://github.com/thenauan/BookStudio-Terminal-Version): same look, same feel, but for video and audio.

```
╭──────────────────────────────────────────────╮
│   🎬  VideoStudio Terminal Version  v1.2.0   │
╰──────────────────────────────────────────────╯
› What do you want to do?
 » 🎬 Download video
   🎧 Download audio
   🖼️ Download images
   💬 Download subtitles
   🔤 Generate subtitles
   🌐 Translate subtitles
   📝 Transcribe
   …
```

## ✨ What it does

| | |
|---|---|
| 🎬 **Download video** | Any quality from 144p to 8K, HDR, 60 fps, in MP4, MKV or WebM. Whole playlists and channels, or just a clip (from 1:20 to 3:05). Chapters, thumbnail and metadata included, and it can skip sponsor segments. |
| 🎧 **Download audio** | MP3, M4A, Opus, FLAC or WAV, at the quality you choose. Comes with the cover art: the video thumbnail cropped to a square, the full thumbnail, a generic cover, or your own image. Can also add AI-synced lyrics. |
| 🖼️ **Download images** | Thumbnails, photos and image posts. |
| 💬 **Download subtitles** | With the video or on their own, in SRT, VTT, LRC or TXT. If the site has none in the language you want, VideoStudio translates them, or the AI generates them from the speech. |
| 🔤 **Generate subtitles** | The AI listens to the speech and writes subtitles, with each word's timing: classic sentences (up to 2 lines) or **word by word**, Reels style. In the video's language or **translated into another one**. Put them inside the video (toggle on/off in the player), burn them into the picture, put them inside the audio as synced lyrics, and/or save them as separate files. |
| 🌐 **Translate subtitles** | Subtitle files from your computer (SRT, VTT, LRC), a site's subtitles, or the speech of any video, into 24 languages. Free Google Translate, or AI with your own key for more natural results. |
| 📝 **Transcribe** | Video or audio to text (TXT, SRT, VTT), on your computer, in the original language or **translated into another one**. |
| 🔄 **Convert** | Between video and audio formats, using your graphics card when possible. |
| 🎵 **Extract audio** | The audio track of any video. |
| 📺 **Audio to video** | Turns a song or podcast into an MP4 ready for YouTube: the audio's cover (or a generic cover with the sound wave) over a blurred background, in 1080p. Fast, because the picture doesn't change. |
| ✂️ **Cut** | Keep only a stretch, without re-encoding when possible (instant). |
| ✏️ **Edit metadata** | Title, artist, album, year, genre, description, chapters and cover of video and audio files (MP4, MKV, MP3, M4A, FLAC, OGG, Opus, WAV…). Covers can come from a file, an image you copied, a web link, or a generated cover. |
| 📉 **Compress** | Make a video fit a size (e.g. 10 MB for Discord or 16 MB for WhatsApp) or just smaller. |
| 🎞️ **GIF** | Turn a stretch of video into a GIF or WebP. |

### 🔁 Do more with the same video

When a task ends, pick **"Do more with this video"**: subtitle the video you just downloaded, cut it, extract its audio, translate its subtitles... no need to paste the link again.

### 🎨 Generic covers

No cover? VideoStudio makes one, in the style of the cards of the desktop apps: a soft gradient, a large icon in the corner, the title, the artist and, for audio, the **real sound wave of the file**. There are 48 colours in 4 styles (dark, light, vivid and pastel), and the same title always gets the same cover.

### 🗣️ Languages

The interface speaks **English, Portuguese, Spanish, Russian, Arabic, French, Italian, Turkish, Hindi, Chinese and Urdu**, and opens in your system language.

> ⚠️ Only English and Portuguese were written by hand. The other languages were **translated automatically** (Google Translate and Argos Translate), so they **may contain mistakes**. Corrections are very welcome!

## 📦 Installation

### Download (easiest)

Grab the latest version from **[Releases](https://github.com/thenauan/VideoStudio-Terminal-Version/releases/latest)**, unzip it anywhere and double-click:

| System | Open |
|---|---|
| 🪟 **Windows** | `VideoStudio Terminal Version.bat` |
| 🍎 **macOS** | `VideoStudio Terminal Version.command` |
| 🐧 **Linux** | `./videostudio.sh` |

That's it. **No Python?** The launcher installs it for you (on Windows through winget; if that isn't possible, it opens the Microsoft Store and python.org). The first time it opens, VideoStudio installs whatever it needs: the Python libraries, **FFmpeg** and, for YouTube, **Deno**.

### With pipx (one command)

```bash
pipx install git+https://github.com/thenauan/VideoStudio-Terminal-Version.git
videostudio
```

### Or clone

```bash
git clone https://github.com/thenauan/VideoStudio-Terminal-Version.git
cd VideoStudio-Terminal-Version
python -m pip install -r requirements.txt
python -m videostudio
```

> On Linux distributions that block the system `pip` (*externally-managed-environment*), use a virtual environment:
> `python3 -m venv .venv && . .venv/bin/activate && pip install -r requirements.txt`.

Heavy extras are installed only when you first use the feature that needs them: **faster-whisper** (transcription and AI subtitles, ~200 MB plus the model) and **litellm** (AI translation).

## 🚀 Usage

Use the arrow keys and Enter; **Esc**, **Ctrl+C**, empty **Enter** on file/link prompts, or the **Back to the menu** option return to the start menu. Each task has the same 4 steps:

1. 🔗 **Links and files**: paste one link or many (one per line or separated by spaces), drag in several files, or paste a playlist/channel and pick the videos. Everything is processed **in parallel**, 3 at a time by default (1 to 6 in ⚙️ Settings), each with its own progress bar.
2. 🎬 **What was found**: a card for each item, with thumbnail, duration and size, plus a preview.
3. ⚙️ **Options**: quality, format, clip, subtitles... Enter always picks the best choice.
4. 💾 **Where to save**: your Downloads folder, a folder you pick in the system's folder window, or a path you type.

Before starting, you see each file's estimated size and time and the free space on disk. **Ctrl+C** lets you pause (and continue later, even after closing the app) or cancel.

### From the command line

```bash
videostudio "https://youtu.be/..."                        # download the video in the best quality
videostudio "https://youtu.be/..." --audio mp3 -o ~/Music  # just the audio
videostudio "https://youtu.be/..." --qualidade 720 --yes   # 720p, no questions
videostudio lecture.mp4 --transcribe                       # transcribe a file
```

| Option | What it does |
|---|---|
| `--audio [FORMAT]` | audio only: `mp3` (default), `m4a`, `opus`, `flac` or `wav` |
| `--quality N` | maximum video height (e.g. `1080`, `720`) |
| `--transcribe` | transcribe instead of downloading |
| `-y`, `--yes` | no questions (uses your last choices) |
| `-o`, `--output` | output folder |
| `--lang` | interface language |
| `--no-update-check` | don't check for a new version |

## 🔒 Privacy

- Transcription and AI subtitles (faster-whisper) run **on your computer**: nothing is uploaded.
- Translating with Google sends the subtitle text to Google. Translating with AI sends it to the provider you chose (including free **NVIDIA NIM** models via `NVIDIA_API_KEY`, or nowhere with local **Ollama**).
- API keys stay in the system vault (Windows Credential Manager, macOS Keychain…) or in environment variables, never in a text file.

## ⚖️ Responsible use

Download only what you have the right to download: your own videos, content in the public domain or under a free licence, or content the author allows you to save. VideoStudio **doesn't bypass DRM** (Netflix, Disney+, Spotify and the like aren't supported) and respects each site's limits.

## 👨‍👩‍👧 The family

| App | What it does |
|---|---|
| 📚 [BookStudio](https://github.com/thenauan/book-studio) | Audiobooks, e-book translation and synced text, with an interface |
| ⌨️ [BookStudio Terminal Version](https://github.com/thenauan/BookStudio-Terminal-Version) | The same book tools in the terminal |
| 🎬 [VideoStudio](https://github.com/thenauan/video-studio) | Download, convert, cut and subtitle videos, with an interface |
| ⌨️ **VideoStudio Terminal Version** | This app |
| 🎧 [Audiobook Player](https://github.com/thenauan/audiobook-player) | Listen to your audiobooks with synced text, on the web or the desktop |

## 🛠️ For developers

```
VideoStudio Terminal Version.bat / .command, videostudio.sh   launchers
videostudio/app.py            menu, arguments, resuming paused jobs
videostudio/ui.py             look: Rich panels, questionary menus, progress
videostudio/fluxos/           one module per action (download, subtitles, convert...)
videostudio/motor/            engines: yt-dlp, ffmpeg, whisper, sync, translation, covers
videostudio/dados/            interface translations, AI providers
ferramentas/                  interface texts and translation scripts
tests/                        pytest
```

```bash
python -m pip install pytest
python -m pytest                 # quick tests, offline
```

Interface texts live in `ferramentas/textos.py`. Run `python ferramentas/traduzir_textos.py` to translate new ones (add `--argos` to translate offline with Argos Translate).

Built with [yt-dlp](https://github.com/yt-dlp/yt-dlp), [FFmpeg](https://ffmpeg.org), [faster-whisper](https://github.com/SYSTRAN/faster-whisper), [Rich](https://github.com/Textualize/rich) and [questionary](https://github.com/tmbo/questionary). 💙
