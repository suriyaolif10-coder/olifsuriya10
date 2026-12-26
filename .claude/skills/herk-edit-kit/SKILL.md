---
name: herk-edit-kit
description: "Nate Herk's HyperFrames video-editing kit: full talking-head edits, removing silences and retakes, reels and Shorts with captions and B-roll, brand motion showreels, website-to-video, and a library of motion-graphics cards. Use when the user names herk, edit-video, cut-silences, cut-mistakes, short-form-edit or motion-showreel."
---

# Herk Edit Kit (router)

This folder is the kit's root, kept as upstream lays it out. Change into `${CLAUDE_SKILL_DIR}` before running any
command: every path in the kit (`scripts/`, `style-library/`, `docs/`, `video-projects/`) is relative to it.

1. Read `CLAUDE.md` here for the workspace rules.
2. Pick the skill for the request and read `.claude/skills/<name>/SKILL.md`, then follow it.

| Request | Skill |
| --- | --- |
| Complete edit of a raw recording | `edit-video` |
| Remove silences / remove mistakes and retakes | `cut-silences` / `cut-mistakes` |
| Reel, Short or short ad from footage | `short-form-edit` |
| Brand showreel cut to music | `motion-showreel` |
| Motion-graphics video from a brief | `make-a-video` |
| Video from a website | `website-to-hyperframes` |
| Story arc, overlay beats, cards | `video-storytelling`, `hyperframes-video-beats`, `style-library` |
| HyperFrames / GSAP reference | `hyperframes`, `hyperframes-cli`, `hyperframes-registry`, `gsap` |

Rendering needs the kit's npm packages (`npm ci` in this folder). If `node_modules/` is missing, show the user that
command and wait for their go-ahead. Transcription with ElevenLabs and generation with Kie.ai need the user's own
keys and cost money: ask first. The upstream showcase films and the 12 old teaching projects are not included here;
they are at https://github.com/nateherkai/herk-edit-kit.
