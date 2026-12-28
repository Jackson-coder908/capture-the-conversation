# Capture the Conversation (Make with Makey — Week 1)

Local-first discussion recorder and notes generator built for **Maker Faire Kochi (5–6 Feb 2027)**. Captures a multi-speaker session with explicit consent, transcribes offline via `faster-whisper`, and exports a timestamped Markdown transcript and summary—installable by a non-technical organizer in under 5 minutes.

## Status & Submission
- **Track:** Software-only entry (Make with Makey — Week 1: *Capture the Conversation*)
- **Main website submission target:** Before Wed, 20 Jan 2027, 23:59 IST
- **Demo video (60–120s):** TODO — add link before final submission
- **Screenshots:** TODO — `docs/ui-consent.png`, `docs/setup.png`, `docs/notes-output.png`

## Must-Have Alignment
- **2+ min multi-speaker capture:** Records locally to `.wav` and generates timestamped notes.
- **Packaged, non-script install:** Local web UI + `install.sh` / `install.ps1` wrapper.
- **Visible consent:** Persistent "RECORDING" indicator + explicit pre-start confirmation checkbox.

## Stretch Goals (Planned / Scope)
- **Offline-first:** Runs locally using `faster-whisper` (optional cloud fallback off by default).
- **Speaker labels:** Manual hotkey/button speaker tagging during/after capture (v1).
- **Malayalam / Manglish:** Tested on code-switched speech; accuracy limits documented below.
- **Auto-publish notes:** Exports Markdown/HTML bundle ready to share.

## Architecture
```mermaid
flowchart LR
  A[Consent Gate & UI] --> B[Audio Capture .wav]
  B --> C[faster-whisper Local Engine]
  C --> D[Speaker Tagging & Timestamps]
  D --> E[Markdown Notes & Summary]