<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/getupvocal-logo-dark.png">
    <img src="assets/getupvocal-logo-light.png" alt="GetUpVocal" width="420">
  </picture>
</p>

<p align="center"><b>Talk to your Mac. It sees the screen and does the work.</b></p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/getupvocal-readme-hero-dark.png">
    <img src="assets/getupvocal-readme-hero-light.png" alt="Talk. It clicks. The GetUpVocal companion typing into a search field while the menu-bar popover shows each step of the task.">
  </picture>
</p>

GetUpVocal is a voice and screen agent for macOS. Hold a shortcut, say what you want ("search for Jev in Directory", "reply to the last email", "open my Downloads folder"), and GetUpVocal watches the screen, plans the steps and clicks, types and scrolls in your apps for you. It works with the model you choose: OpenAI, Anthropic, Google Gemini, OpenRouter, DeepSeek, or a model running on your own Mac.

## Highlights

- **Push to talk.** Hold **⌃Space** (Control + Space) in any app, speak, let go. Or type in the menu-bar popover.
- **Works in the background.** By default it acts inside the app it is working on while your own pointer stays where it is, so you can keep working.
- **A companion on screen.** The GetUpVocal mark follows your cursor and shows what it is doing: listening, thinking, working, paused, error or done.
- **Any model.** Pick a planner model with one `vendor:model` string. Your key stays in your login Keychain.
- **Fast.** The screen streams in as it changes, each command runs as soon as the model writes its line, and quick yes/no questions go to a small decision model.
- **Instant commands.** "Scroll down", "next tab", "zoom in", "open Safari", "type hello" run in about a millisecond with no model call.
- **Safe by design.** It asks before sending, deleting, paying or entering a password. **Esc twice** stops everything.
- **Voice on your Mac.** Optional on-device speech-to-text (Parakeet, Canary or Whisper), so your voice never leaves the machine.

<p align="center">
  <img src="assets/getupvocal-feature-how-it-works.png" alt="How GetUpVocal works: you talk, the screen streams in, your planner model writes one command per line, each passes the safety gate, and GetUpVocal clicks, types and scrolls on your Mac.">
</p>

## Install

**Requirements:** macOS 14 or later on Apple silicon (M1 or newer).

1. Download `GetUpVocal.dmg` from the [Releases page](https://github.com/roxix12/GetUpVocal/releases).
2. Open it and drag **GetUpVocal** to **Applications**.
3. Open GetUpVocal from Applications. The app is signed with a Developer ID and notarized by Apple, so it opens without any warning.

On first launch, onboarding walks you through:

1. **Agent:** pick a model and paste its API key (saved in your login Keychain), or choose **Demo** to try it with no key and no network.
2. **Permissions:** Screen Recording, Accessibility and Microphone (each step opens the right System Settings page).
3. **Voice:** choose cloud or on-device speech-to-text, then try a dry run on your real screen.

The app starts its own brain in the background and stops it when you quit.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/getupvocal-app-popover-dark.png">
    <img src="assets/getupvocal-app-popover-light.png" alt="The GetUpVocal menu-bar popover with the ask field, the mode switch and a running task with its steps." width="340">
  </picture>
  <img src="assets/getupvocal-app-onboarding-light.png" alt="GetUpVocal onboarding: pick your agent." width="440">
</p>

## Using GetUpVocal

**Talk:** hold **⌃Space** from any app and speak; let go when you are done. On a Mac with more than one keyboard layout the default is **⌃⇧Space**, because macOS uses ⌃Space to switch layouts. You can change it in Settings > Shortcuts.

**Stop:** press **Esc twice** within one second, in any mode.

### Modes

Pick a mode in the menu-bar popover.

<p align="center">
  <img src="assets/getupvocal-feature-modes.png" alt="Four modes: Dry-run plans and clicks nothing, Background works inside the app while your pointer stays put, Drive uses the real mouse and keyboard, Guide explains and points but never clicks.">
</p>

| Mode | What it does | Your pointer |
|---|---|---|
| **Dry-run** | Plans every step and shows where it would act. Clicks nothing. | untouched |
| **Background** (default) | Acts inside the target app through Accessibility. Another app can stay in front. | never moves |
| **Drive** | Uses the real mouse and keyboard, like a person. Turn it on in Settings first. Touch the mouse to take over. | moves |
| **Guide** | Answers "how do I...?", then points, circles or highlights the right spot. Never clicks or types. | never moves |

When an action needs your OK (sending, deleting, buying, passwords), a small countdown pill appears with **Cancel** and **Now**:

<p align="center">
  <img src="assets/getupvocal-app-confirm-light.png" alt="A confirmation pill: Press Search in 30 seconds, with Cancel and Now, while the paused companion waits on the Search button." width="600">
</p>

### The companion

The GetUpVocal mark follows your cursor and shows what it is doing at a glance:

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/getupvocal-app-states-dark.png">
    <img src="assets/getupvocal-app-states-light.png" alt="The companion in seven states: Idle, Listening, Thinking, Working, Paused, Error and Done.">
  </picture>
</p>

### Instant commands

These skip the model and run immediately, through the same safety checks:

| Say or type | Does |
|---|---|
| scroll up / down, scroll down a bit | scrolls at the pointer |
| next tab, previous tab | switches tabs |
| zoom in, zoom out | ⌘= / ⌘- |
| press cmd+t, press return | presses the keys |
| click, double click, right click | clicks at the pointer |
| type hello | types the text |
| open Safari, open the Downloads folder, open example.com | opens an app, folder or web page |
| again, a little more | repeats the last scroll |

Anything else goes to your model.

## Models

| Provider string | Uses |
|---|---|
| `openai:<model>` | OpenAI |
| `anthropic:<model>` | Anthropic Claude |
| `gemini:<model>` | Google Gemini |
| `openrouter:<model id>` | any model on OpenRouter, e.g. `openrouter:anthropic/claude-haiku-5.5` |
| `deepseek:<model>` | DeepSeek |
| `ollama:<model>`, `lmstudio:<model>`, `vllm:<model>`, `openai-compatible:<model>` | local or self-hosted models |
| `chatgpt:` | your ChatGPT plan through the Codex CLI you are signed in to, no API key |
| `gemini-live:<model>`, `openai-realtime:<model>` | Live mode (always-on voice and screen, preview) |

In the app, choose the model in onboarding or **Settings > Models**. A local model through Ollama or LM Studio keeps everything on your Mac.

**Speech-to-text** for push to talk: OpenAI by default, or on-device with no key: `parakeet:v3` (recommended, 25 European languages), `canary:180m-flash`, `whisper:small` or `whisper:turbo`. Download one in **Settings > Voice**.

## Privacy

While GetUpVocal is working for you, it sends what the model needs to the provider you picked, and nothing else:

| What | Whole screen (default) | Private mode (one app) |
|---|---|---|
| Screen | the display you are using | only that app's windows, the rest blacked out |
| Voice | while you hold the talk shortcut | same |
| App text (Accessibility) | the app being acted on, never password fields | that app only, never password fields |

- Before the first frame is sent, one screen tells you exactly what goes where, and the menu bar keeps showing it.
- API keys live in your login Keychain and are handed only to the local brain process. They are never written to files or logs.
- There is no telemetry. Timing logs stay on your Mac.
- Switch between whole screen and Private mode in **Settings > Privacy**.

## Safety

- **Background mode by default**, so it never fights you for the mouse.
- **Asks before anything you cannot undo:** sending a message or email, deleting, purchases and payments, entering credentials.
- **Esc twice stops everything** and releases any held keys.
- **Your input wins:** in Drive and Dry-run, moving the mouse or typing stops the current step.
- **Passwords stay out:** password and secure field values are never read or sent.

Security issues: see [SECURITY.md](SECURITY.md).

## Command line

The same brain runs from Terminal, which is handy for scripting and testing.

```bash
make app                      # build the brain (.venv) and the app
source .venv/bin/activate
getupvocal doctor             # what is missing, and how to fix it
getupvocal run --provider fake:demo --decider local --text hi       # offline demo
getupvocal run --dry-run --text "search for Jev in the browser" \
  --provider openrouter:anthropic/claude-haiku-5.5
```

The command line stays in dry-run unless you add `--live` and confirm. Keys come from environment variables (`OPENAI_API_KEY`, `ANTHROPIC_API_KEY`, `GEMINI_API_KEY`, `OPENROUTER_API_KEY`, `DEEPSEEK_API_KEY`); see `.env.example`.

**Use it from other agents (MCP).** `getupvocal mcp` lets Claude Code, Codex or Cursor watch the screen and run tasks through the same safety checks:

```bash
claude mcp add getupvocal -- getupvocal mcp
```

## Development

Build with the Xcode Command Line Tools (`xcode-select --install`) and Python 3.11+ or [uv](https://docs.astral.sh/uv/). Xcode is not needed.

```bash
git clone https://github.com/roxix12/GetUpVocal.git && cd GetUpVocal
make app                      # Python brain in .venv + app/build/GetUpVocal.app
open app/build/GetUpVocal.app
make test                     # Python tests, then Swift tests (all offline)
```

| Folder | What is in it |
|---|---|
| `app/` | the macOS app (Swift, SwiftUI) |
| `src/getupvocal/` | the brain: planner, decision model, safety gate, providers (Python) |
| `clients/` | Windows and Linux clients (Rust, preview) |
| `protocol/` | the app-to-brain protocol |
| `tests/`, `benchmarks/` | tests and speed benchmarks |

**Release build** (signed, notarized, stapled DMG in `dist/`):

```bash
GETUPVOCAL_SIGN_ID="Developer ID Application: Burhan Ahmad (7R2FFP96QK)" \
GETUPVOCAL_NOTARY_PROFILE="giu-notary" \
scripts/build_dmg.sh --check
```

The app icon comes from `app/Resources/AppIcon.svg`; after changing it, run `sh app/scripts/make_icon.sh`.

## License

See [LICENSE](LICENSE). Made by cdwburhan.
