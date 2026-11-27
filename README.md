# M.O.R.P.H.A. Ã¢â‚¬â€ Windows installer

**A personal AI assistant for Windows.** Talk to it ("Hey Morpha"), let it work
on your PC, answer questions, set reminders, handle your files, make videos and
more Ã¢â‚¬â€ online, and offline too.

**Created by Sujith M.** Copyright Ã‚Â© 2026 Sujith M. Based on the open-source
JARVIS by Aditya Dewaskar. MIT License.

---

## Download

**[MORPHA-Setup-2.0.0.exe](MORPHA-Setup-2.0.0.exe)** (6 MB) Ã¢â‚¬â€ click it, then
**Download raw file**.

To remove it later: **[MORPHA-Uninstall.exe](MORPHA-Uninstall.exe)** (2 MB) Ã¢â‚¬â€
see [Uninstalling](#repair-update-uninstall).

The setup file is small: it downloads what it needs while it installs.

## Check your download

Get the setup only from this page. To be sure the file you have is exactly the
one published here (not changed by anyone on the way), compare its SHA-256:

| File | SHA-256 |
|---|---|
| `MORPHA-Setup-2.0.0.exe` | `cef5448239ef770e3f80203faccca2afef582c39e4122c9c1286315c7da32306` |
| `MORPHA-Uninstall.exe` | `1c7caf1adaebfb29f74d214a1cde6e71129e71a26dcbf6e0fef6aec6ea70c550` |

(Also in [SHA256SUMS.txt](SHA256SUMS.txt).) In PowerShell, in the folder you
downloaded it to:

```powershell
Get-FileHash .\MORPHA-Setup-2.0.0.exe
```

The `Hash` it prints must match the table (capital or small letters, either is
fine). If it does not, delete the file and do not run it.

While it installs, the setup checks every speech model it downloads against
its known SHA-256 the same way, and refuses any file that does not match.

## What you need

- Windows 10 or 11 (64-bit)
- An internet connection during setup
- A microphone and speakers
- Free disk space: about 3 GB (Standard) or about 9 GB (Full, with offline mode)
- About 15-30 minutes for setup (longer for Full). One step (the Python
  packages) stays on the same message for several minutes Ã¢â‚¬â€ that is normal.

## Installing

1. Run **`MORPHA-Setup-2.0.0.exe`**.
   Windows may show *"Windows protected your PC"* (the setup is not code-signed):
   check the file as in [Check your download](#check-your-download) first, then
   click **More info Ã¢â€ â€™ Run anyway**.
2. Read the requirements and accept the **licence**.
3. Choose where to install (no administrator rights needed; M.O.R.P.H.A. is
   installed for your Windows account).
4. Choose a setup type:

   | Type | What you get |
   |---|---|
   | **Standard** | M.O.R.P.H.A. online, with the "Hey Morpha" wake word |
   | **Full** | Standard, plus **offline mode**: voice commands and answers without the internet (about 5 GB more to download) |
   | **Minimal** | M.O.R.P.H.A. online, no wake word |
   | **Custom** | Pick the parts yourself |

5. Choose shortcuts, and whether to listen for "Hey Morpha" from Windows sign-in.
6. Setup installs anything missing Ã¢â‚¬â€ **Node.js, Python 3.11, Google Chrome,
   ffmpeg**, and **Ollama** for offline mode Ã¢â‚¬â€ through Windows' own installer
   (winget; Windows may ask for permission), then downloads M.O.R.P.H.A.'s
   packages and speech models. The setup window shows each step Ã¢â‚¬â€ no
   console windows open.
7. Finish, and start M.O.R.P.H.A.

## First start

- M.O.R.P.H.A. asks your name and how it should sound.
- To think, it needs at least one AI account. The free ones (**Gemini,
  OpenRouter, Groq**) are set up from its Customize screen by signing in Ã¢â‚¬â€
  nothing to copy or paste. A Claude subscription is optional.
- Say **"health check"** at any time: it tells you what is missing and how to
  fix it.

## Start menu

After installing, the **M.O.R.P.H.A.** folder in the Start menu has: M.O.R.P.H.A.,
the two switches, Read me, License and copyright, Third-party notices, Setup log,
and Uninstall.

## The two switches (on the desktop and in the Start menu)

| Switch | Double-click it toÃ¢â‚¬Â¦ |
|---|---|
| **MORPHA - ON / OFF** Ã¢â‚¬â€ the kill switch (folder *MORPHA Kill Switch*) | turn M.O.R.P.H.A. and "Hey Morpha" **off** completely (microphone released), or back **on**. It stays off across restarts until switched on again. |
| **MORPHA Popup - ON / OFF** (folder *Popup Kill Switch*) | use the small **popup** as M.O.R.P.H.A.'s face, or go back to the **main window**. |

Both are chosen during setup (ticked by default). The ON / OFF switch comes with
the "Hey Morpha" wake word.

## Repair, update, uninstall

- **Repair:** run the setup file again Ã¢â‚¬â€ it skips what is already done.
- **Uninstall:**
  - **`MORPHA-Uninstall.exe`** (the separate uninstaller, from this page)
    removes M.O.R.P.H.A. **completely**: the installed copy *and* any other
    M.O.R.P.H.A. folder on the PC (for example a project folder), so
    M.O.R.P.H.A. and its popup can no longer be opened. It first **shows
    exactly what it found** and asks before deleting anything.
  - Windows Settings Ã¢â€ â€™ Apps Ã¢â€ â€™ M.O.R.P.H.A. Ã¢â€ â€™ Uninstall (or the Start menu
    entry) removes the installed copy only.

  Both remove the Start menu entries, both desktop switches, the "Hey Morpha"
  sign-in entry and M.O.R.P.H.A.'s downloads (voice models, its Python
  environment, its Chrome logins, logs) Ã¢â‚¬â€ and **keep your memory and personal
  files** (memory, profile, reminders, routines, history, AI keys, Flow
  characters) in `%USERPROFILE%\.jarvis`. **Install again and M.O.R.P.H.A.
  remembers you.**

  They never touch the setup file, and keep Node.js, Python, Chrome, ffmpeg
  and Ollama, which other programs may use. If an install is damaged (its own
  uninstaller deleted), `MORPHA-Uninstall.exe` still cleans it up.

## Your data

Your settings, AI keys, memory, reminders and routines stay on your PC, in
`%USERPROFILE%\.jarvis`. Nothing is sent anywhere except to the AI services you
sign in to yourself.

## Building the setup file

The setup is made with [Inno Setup 6](https://jrsoftware.org/isinfo.php). Its
sources are in [`source/`](source/); the program itself is
[M.O.R.P.H.A.](https://github.com/SujithM2006-des/M.O.R.P.H.A-ai). In a copy of
that project, with these files in its `installer\` folder:

```powershell
winget install JRSoftware.InnoSetup --scope user
powershell -ExecutionPolicy Bypass -File installer\build.ps1
```

Only the files tracked in git are packaged, so local secrets never get in.

## Licence

MIT Ã¢â‚¬â€ see [LICENSE](LICENSE). Third-party software and models used by
M.O.R.P.H.A. are listed in [THIRD-PARTY-NOTICES.txt](THIRD-PARTY-NOTICES.txt).

Copyright Ã‚Â© 2026 Sujith M. Based on JARVIS, copyright Ã‚Â© 2026 Aditya Dewaskar.
