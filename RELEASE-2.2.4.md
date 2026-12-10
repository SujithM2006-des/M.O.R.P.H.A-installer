# MORPHA 2.2.4

Voice that types as you speak, a tidy popup, and usage tracking that actually starts.

## What's new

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
| `MORPHA-Setup-2.2.4.exe` | `d89e252616bf5bf6fad64942232a0f8424aa733d80454174b9ed27aeecee8170` |
| `MORPHA-Uninstall.exe` | `3abce033e342403434719883ed561142405149b50f82cf62c14369085c17bfc2` |
| `MORPHA-2.2.4.zip` | `9422f9d10c21f40971eb3ebf474d27c5a18b44422fa6cf79e0d09397fd681916` |

Verify with `Get-FileHash .\MORPHA-2.2.4.zip` or check against `SHA256SUMS.txt`.
