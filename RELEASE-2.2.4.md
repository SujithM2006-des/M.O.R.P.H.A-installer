# MORPHA 2.2.4

Voice that types as you speak, a tidy popup, and usage tracking that actually starts.

## What's new

### 🎙️ Your words appear in the box as you speak
While online, MORPHA now uses the browser's own speech recognition: the command types into the text box **live, word by word**, instead of appearing in a lump after each pause — and accented English is recognised far better. Offline, it still falls back to the local Whisper model.

### 📝 The popup reads neatly
Answers in the on‑screen popup now render their formatting — **headings, bold labels and bullet points** — instead of showing raw `##` and `**` as one run‑on paragraph.

### 📊 Usage tracking now starts in the app
Sign‑in inside the app used a popup that silently never completed in MORPHA's app window, so the per‑minute usage heartbeat never ran and the admin page showed everyone as "Not opened". Sign‑in now **falls back to a full‑page redirect**, which completes reliably — once you sign in, your usage and "online now" status report correctly. Sign‑in and heartbeat results are also written to the log so this is never a mystery again.

## Downloads
| File | SHA-256 |
|------|---------|
| `MORPHA-Setup-2.2.4.exe` | `cd8764ffc82d4d9f2f9019dcd4deaa689a7f23dcd2b49aea68fc3fbfa8cd5d11` |
| `MORPHA-Uninstall.exe` | `3abce033e342403434719883ed561142405149b50f82cf62c14369085c17bfc2` |
| `MORPHA-2.2.4.zip` | `a8fb14a3634ca12fc359f51372c8ff0530ca6972b9c83ca8593a1a0844d75f49` |

Verify with `Get-FileHash .\MORPHA-2.2.4.zip` or check against `SHA256SUMS.txt`.
