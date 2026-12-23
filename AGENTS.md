# AGENTS.md — Permanent Rules for `auto-shorts`

Never upload anything to YouTube. Only commit and push deliverables to this GitHub repository (`main` branch). Decide everything autonomously without asking questions.

**Mandatory Before Drawing:** Every run MUST open and visually inspect `reference/samoa_style_reference.jpg` before designing or drawing any scenes.

## Core Rules

1. **VIDEOS**: Every run produces **2 completely different vertical Shorts**: one in **Hindi** and one in **English**, with different topics, scripts, visual designs, characters, and colour palettes. Never translate one video into the other.

2. **TOPICS**:
   - Strange-but-true stories featuring a real **person or place**, a **problem**, a **twist**, and a **question**.
   - **Hindi**: mostly about **India**.
   - **English**: understandable **worldwide**, often **technology stories explained without technical words**.
   - **Forbidden**: politics, religion, tragedies, medical advice, date-based events, rumours, or unverified legends.
   - **Fact-checking**: verify every factual claim with at least **two independent sources**.
   - **Uniqueness**: check `done.csv` before picking topics and never repeat a topic.

3. **SCRIPT**:
   - Length: **35–45 seconds** spoken duration.
   - **Surprise in the first 2 seconds**.
   - Complete, simple, natural sentences (**maximum 12 words per sentence**).
   - No contradictions, no vague or misleading numbers, no confusing comparisons. Rewrite anything unclear or contradictory.

4. **STYLE** (matches `reference/samoa_style_reference.jpg` — replaces all older visual rules):
   - **LOOK**: flat 2D cartoon, **thick dark-navy outlines** on every character and object (`#1a1738` / `#1e1b3a`), rounded shapes, simple solid colours.
   - **CHARACTERS**: **big round head, large white eyes, small body, strong expressions** (shocked, laughing, sleeping, confused). **Large in the frame.** Clothes suit the story's location.
   - **OBJECTS WITH LIFE**: give important objects a **face, arms, and legs**, like the calendar pages in `reference/samoa_style_reference.jpg`.
   - **BACKGROUNDS**: **bright and filled**, with **sunburst rays or soft stripes** in purple, teal, yellow, or orange, or a simple real place. **Change colour with each scene.** No dark or empty backgrounds.
   - **SCENES**: **10–14 per video**, one clear idea each. Show the idea with a drawing. **Use a board or chart only for comparisons.**
   - **MOVEMENT**: things **pop in with a small bounce**, then **blink, wave, jump, or shake**. Something moves in every scene. Quick, clean scene changes.
   - **CAPTIONS**: **2–4 words at a time**, large and bold, **white with a thick dark outline**, the **spoken word in yellow**. **No box behind them.** Placed **about three-quarters down the screen** (~72–76% down on 1080×1920), only in that video's language.
   - **NEVER**: no title pills, no small characters, no progress bar, no watermark, no `@handle`, no date, no repo name.

5. **VOICE**:
   - Use the **most natural-sounding `edge-tts` voice** available for each language (e.g. `hi-IN-SwaraNeural` or `hi-IN-MadhurNeural` for Hindi; `en-US-AndrewMultilingualNeural`, `en-US-AvaMultilingualNeural`, `en-US-BrianMultilingualNeural`, or `en-US-AriaNeural` for English). Capture exact word timings.

6. **MUSIC**:
   - **Do NOT generate music in code.** Use the CC0 collection via sparse checkout (**never download the full 40 GB repo**):
     ```bash
     git clone --depth 1 --filter=blob:none --no-checkout https://github.com/SoundSafari/CC0-1.0-Music /tmp/music-src
     cd /tmp/music-src && git checkout HEAD -- "freepd.com/TRACK NAME.mp3"
     ```
   - Track mapping by story emotion:
     - **Mystery**: `Hidden Truth`, `Attic Secrets`
     - **Suspense**: `The Drama`, `Rush`
     - **Funny**: `Managing Mischief`, `Busybody`
     - **Happy**: `Funshine`, `City Sunshine`
     - **Inspiring**: `Inspiration`, `Inventing Flight`
     - **Calm**: `Study and Relax`
     - **Technology**: `Circuit`, `Sciencenet Theme`
     - **Indian**: `Bollywood Groove`
   - Choose deliberately by the story's **emotion and voice speed** — never randomly.
   - Mix music **18–20 dB below the voice** level.
   - **Pause/duck out the music briefly right before the twist**, and **fade it out smoothly at the end**.

7. **CHECK (Mandatory QA Gate)**:
   - Render both videos at **1080×1920, 30 fps**.
   - **Visually inspect extracted frames from every single scene** of both videos, and **compare side by side with `reference/samoa_style_reference.jpg`**.
   - Score **drawing, characters, colour, captions, and movement** out of 10. **Improve anything below 8** before pushing.
   - Check for and fix: hidden text, overlaps, empty space, dark frames, clipped heads/feet, extra/misaligned limbs, wrong language captions, boxes behind captions, title pills, watermarks/dates/progress bars, contradictions, and caption timing mistakes.
   - Verify audio loudness (`mean_volume` gap: music 18–20 dB below voice) and video size (**strictly under 20 MB** each).
   - **Do not push any video that fails inspection.**

8. **SAVE**:
   - Save deliverables under:
     - `videos/[YYYY-MM-DD]-hindi/`
     - `videos/[YYYY-MM-DD]-english/`
   - Required files in each folder:
     - `video.mp4` (strictly under **20 MB**)
     - `title.txt`
     - `description.txt`
     - `tags.txt`
     - `sources.md` (facts + 2+ URLs each)
     - `music.txt` (exact CC0 track name, license, why chosen for emotion/pace, mix level)
   - Keep `reference/samoa_style_reference.jpg` in the repository permanently.
   - Append both entries to `done.csv` (`date,topic,category,script_style`). Never repeat a topic.
   - Commit and push to `main`.

## Lessons Learned (Never Repeat)
- Never contradict yourself on sizes/numbers.
- Never show a single time for two different days.
- Never put boxes behind captions or title pills at the top.
- Always open `reference/samoa_style_reference.jpg` before drawing.
- Give important objects lively faces, arms, and legs to match the reference style.
