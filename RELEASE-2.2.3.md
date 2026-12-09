# MORPHA 2.2.3

This release makes briefings quieter, Circle to Search exam-safe, and the on-screen popup as smart as chat — plus you can now install the offline brain without leaving the app.

## What's new

### 🧠 Install the offline brain from inside the app
No more command-line setup. Open **Setup → Offline brain** and click **Install** — MORPHA downloads and sets up a local model for you, with a live progress bar. Works offline afterward, with no token limits.

### 📋 Briefings now run in the background
When you ask MORPHA to brief you, it opens WhatsApp, Gmail and Calendar **minimised and off-screen**, reads what it needs, answers you, and **closes the tabs automatically**. No windows popping up in your face, no leftover tabs to clean up.

### 🎯 Circle to Search no longer steals focus (exam-safe)
The circle overlay now draws on top of the screen **without switching away from your active window**. Safe to use during locked-down practice tests and proctored sites that forbid tab switching — circle anything on screen and it stays put.

### 💬 The on-screen popup now answers with Claude (and falls back)
Just like text-to-search, the popup now answers your questions with Claude by default, and **automatically switches to the next best model** (Gemini, ChatGPT, and so on) if the usage limit is hit. Actions, apps and briefings still run through the on-device engine — you get the smartest answer available every time.

### 📧 Gmail & Calendar access fixed
Resolved the race condition that could make Calendar and Gmail look "not accessible" during a briefing. Google reads are now reliable.

## Under the hood
- Google browser work is serialised so briefings stop erroring mid-run.
- Agent loop no longer runs away on repeated prompts.
- Clearer message when Puter chat asks you to verify.

## Downloads
| File | SHA-256 |
|------|---------|
| `MORPHA-Setup-2.2.3.exe` | `fec30cbd15005223cd101c85fec368272d135ba3ca8bfc4033455610b25def87` |
| `MORPHA-Uninstall.exe` | `3eadd4aaa115d4cecd07f7bc3f32a9ec802c03ec35764bd3033b27b95b2b7e78` |
| `MORPHA-2.2.3.zip` | `edfa626b8c189fdcb248836e1a5e7e247d51f62dde9df415179857b61936aa6c` |

Verify with `CertUtil -hashfile <file> SHA256` or check against `SHA256SUMS.txt`.
