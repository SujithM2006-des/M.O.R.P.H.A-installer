# MORPHA 2.2.4

MORPHA on your phone (Telegram), more mail and Notion, search your own files, "tell me when…" watches, deep research, and stronger privacy — plus voice that types as you speak and a tidy popup.

## New in this update

### 📸 Instagram accounts MORPHA looks after (new, early version)
In **Customize → Connections → Instagram**, click **+ Add account** for each profile and log in to it once in its own window (your password goes only to Instagram).
- **Ads accounts** (for example one that promotes your work): tell MORPHA what to promote and how the content must be, with reference video links. Once a day it writes a new Reel with a caption and hashtags, makes it in Google Flow and sends it to you.
- **AI stories accounts**: give a story script in parts. MORPHA makes every part, then sends one part a day.
- **Nothing is posted until you approve it.** Each post waiting for you has a number: say **approve 7** in the popup (or tap Approve on Telegram), **redo 7** with what to change, or **skip 7**. The popup opens when a post is ready, with the video playing.
- MORPHA switches on Instagram's AI label where Instagram offers it. Your PC must be on for the daily posts. Instagram changes its website often, so posting may need a fix now and then.

### 📌 Mode 1 popup you can move
While **mode 1** is on, drag the popup anywhere by its top bar. It stays open when you click elsewhere; click its **✕** or type **close popup** to minimise it. With mode 1 off, the popup works as before.

### 💬 Answers what you ask
- Ask for code that passes only one test case, a program with mistakes to practise on, or reasons *not* to do something, and you get exactly that.
- "The above code" now means MORPHA's last answer, not the code on your screen.
- The popup's questions now go to Claude first. Code questions with words like "run" or "delete" are no longer taken for PC commands.

### 🖼️ Copy a presentation from your screen (new, early version)
With a presentation open in a web viewer that has Next and Previous buttons, say **make a copy of the ppt on my screen in my downloads folder**. MORPHA goes through it slide by slide and saves a PowerPoint file. It uses your mouse while it works, so leave the PC alone until it finishes; **stop copying** ends it. Each slide is a picture, with its text in the notes. Only copy presentations you are allowed to.

### 📝 Large questions in the popup
Paste or type a question of up to 100,000 characters. The box grows as you write: **Enter** sends, **Shift+Enter** starts a new line.

### 🔧 Fixes
- Videos are made in Google Flow again: Google's cookie notice was covering Flow's generate button, so MORPHA fell back to the Gemini app or still pictures. MORPHA now closes the notice first.
- Posting to Instagram works with Instagram's new layout, where the Create button is now called "Post".
- The popup no longer opens by itself when people talk nearby or a video plays: MORPHA now double-checks that it really heard "Hey Morpha" before waking. In a very noisy room, say it once more if it does not wake.
- Attach an image in the popup and ask **extract the text from this image**: MORPHA reads it at once (offline, with Windows' own text recognition) instead of saying it cannot open the file.
- WhatsApp unread messages: MORPHA waits longer for WhatsApp to load, says so if it is still loading, tells you how many chats are unread first, and closes its WhatsApp window a few seconds after answering, so nothing is left in your taskbar.
- Songs play in Spotify again: Spotify changed its search page, and MORPHA now reads the new one.
- Popup requests no longer get lost after MORPHA restarts in the background.
- Rain and tomorrow's weather, today's email, your newest file, currency and the clipboard are now looked up, not guessed.
- Saying a routine's name now really runs its steps.
- "What do you remember about me" lists exactly what is saved.

### 🎵 Play songs in Spotify
Say or type **play believer**, **play perfect by Ed Sheeran**, **play tamil songs** or **play my workout playlist**, and MORPHA opens Spotify on your PC and plays it. Free Spotify accounts work; sign in to the Spotify app once first. Add **on YouTube** to play it there instead. Without Spotify installed, songs play on YouTube.

### 🧹 Clear chats and manage sessions by typing
Type these in the popup or the main window:
- **clear morpha popup chat** empties the popup only.
- **delete current session** deletes the open session and starts a fresh one.
- **create a new session** starts a fresh one and keeps the others.
- **delete all sessions** deletes every session and the chat history. Deleting is immediate and cannot be undone.

### 💬 Full answers in the popup
Ask for code, steps or an explanation and the popup gives the complete answer, with code shown neatly and not read aloud.

### 🚀 Opens when you sign in
MORPHA now opens by itself when you sign in to Windows, unless you switched it OFF. If you already have MORPHA, run this setup once to get it.

### ✅ More reliable answers
Email, open apps, to-do lists, folder counts, timers and watches now use what is really there instead of a guess.

### 📱 Use MORPHA from your phone (Telegram)
Connect your own Telegram bot in **Setup → Connections**, pair it with a 6-digit code, and message MORPHA from anywhere. Only your own chat is answered. Send a **voice note** and MORPHA transcribes it on your PC and **replies with a voice message**.

### 📧 More mail, and Notion
- **Outlook.com** (sign in once in MORPHA's window) and **IMAP** accounts — Yahoo, Zoho, iCloud, college or work mail — with an app password. Read-only: nothing is marked as read.
- **Notion**: search, read, create pages and add to pages you share with MORPHA.

### 🔎 Search your own files
Ask "what do my notes say about…" and MORPHA answers from your documents (txt, md, docx, pptx, xlsx, pdf…) in Documents, Desktop and Downloads, and names the file it found it in. The index stays on your PC.

### ⏰ "Tell me when…"
Ask MORPHA to watch for a **price drop**, a **page change** or words appearing on a page, or **mail from someone**. It checks in the background and tells you by notification, voice and Telegram.

### 📚 Deep research
"Deep research on …" searches several angles, reads the sources and writes a report with links to `Documents\MORPHA Research`.

### 🔒 Privacy
OTPs, card numbers, API keys and your name are **hidden from online AI models** — in your questions, the chat history and what tools find — and put back in the answer you see.

### More
- **Action log** in Setup: everything MORPHA did, when, and whether it worked, plus your active watches.
- **NVIDIA** as a free chat model (free key from build.nvidia.com).
- **Eye button** to show or hide passwords, tokens and API keys while you type them.
- Passwords and tokens are stored encrypted on your PC.

## Earlier in 2.2.4

### 🎙️ Your words appear in the box as you speak
While online, MORPHA now uses the browser's own speech recognition: the command types into the text box **live, word by word**, instead of appearing in a lump after each pause — and accented English is recognised far better. Offline, it still falls back to the local Whisper model.

### 📝 The popup reads neatly
Answers in the on‑screen popup now render their formatting — **headings, bold labels and bullet points** — instead of showing raw `##` and `**` as one run‑on paragraph.

### 📊 Usage tracking now starts in the app
Sign‑in inside the app used a popup that silently never completed in MORPHA's app window, so the per‑minute usage heartbeat never ran and the admin page showed everyone as "Not opened". Sign‑in now **falls back to a full‑page redirect**, which completes reliably — once you sign in, your usage and "online now" status report correctly. Sign‑in and heartbeat results are also written to the log so this is never a mystery again.

### 📦 Installs without the network
The setup now **ships its packages inside the installer** instead of downloading them during setup. Earlier installs ran `npm ci` at install time, which failed on slow or dropped connections and left MORPHA unable to start. The download is larger (~118 MB) but the install is now offline and deterministic — no more half‑installed `node_modules`.

## Downloads
The zip is larger than before because the app's packages are bundled in (no install‑time download).

| File | SHA-256 |
|------|---------|
| `MORPHA-Setup-2.2.4.exe` | `5539855690f36948eb700050c44d1973803be8684bfd2e0ea906db86d6b43c83` |
| `MORPHA-Uninstall.exe` | `a3c12fc12ccb0e7029725e632d1d35ccbebacba35bbbd5f770183d0dbe192575` |
| `MORPHA-2.2.4.zip` | `bcb83f36769eb9e882380650a2ffddcd155c7f04a14386a23c07225648b487fa` |

Verify with `Get-FileHash .\MORPHA-2.2.4.zip` or check against `SHA256SUMS.txt`.
