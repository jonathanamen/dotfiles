---
name: project-first-company-transcriber
description: Planned local meeting transcriber for first-company; consented, local-only, kills hand-typed meeting notes
metadata:
  type: project
---

Jon wants to stop hand-typing first-company meeting notes. Agreed shape (2026-07-13, not yet built):

- Capture: `sounddevice` mic plus `soundcard` WASAPI loopback, separate channels. For a 1:1 this gives speaker labels for free (mic is Jon, loopback is the other person), no diarization.
- Transcribe: `faster-whisper`, local CPU. Audio discarded after transcription.
- Roster and times: `pywin32` Outlook COM, read-only, pulls attendees and the real event_time off the calendar invite. No Graph API, no cloud, no IT ticket.
- 3+ speakers: diarization gives anonymous clusters only. The tool must prompt for a cluster-to-name pick immediately after the call, or the note lands as a finding. Never auto-bind clusters to roster names; that is the same guessing bug as [[project-registrar-initials-adr]].
- Rejected: voiceprint enrollment of coworkers (a creepier artifact than a transcript).

**Why consent is non-negotiable:** Washington is a two-party-consent state (RCW 9.73.030) and first-company's sites are in WA. The statute targets capture, not retention, so discarding audio or paraphrasing through an LLM is not a defense. Jon landed here himself; he was never trying to do it covertly, and he plans to just say "I'd like to transcribe this for my notes."

**How to apply:** the pitch is "I wrote my note-taking transcription app with Claude", which reads as competent, not creepy; Mike Leszczynski said in the 2026-07-13 1:1 that he, Matt and Robert are trying to use more AI. Check first-company's handbook for a device-recording policy (separate from the law). Teams/Copilot transcription is the zero-effort alternative but needs an IT ask Jon wants to avoid while he is new.
