# AGENTS.md — Permanent Rules for `auto-shorts`

Never upload anything to YouTube. Only commit and push deliverables to this GitHub repository (`main` branch). Decide everything autonomously without asking questions.

## Core Rules

1. **VIDEOS**: Every run produces **2 completely different vertical Shorts**: one in **Hindi** and one in **English**, with different topics, scripts, visual designs, characters, and colour palettes. Never translate one video into the other.

2. **TOPICS**:
   - Strange-but-true stories featuring a real **person or place**, a **problem**, a **twist**, and a **question**.
   - **Hindi**: mostly about **India**.
   - **English**: understandable **worldwide**, often **technology stories explained without technical jargon**.
   - **Forbidden**: politics, religion, tragedies, medical advice, date-based events, rumours, or unverified legends.
   - **Fact-checking**: verify every factual claim with at least **two independent sources**.
   - **Uniqueness**: check `done.csv` before picking topics and never repeat a topic.

3. **SCRIPT**:
   - Length: **35–45 seconds** spoken duration.
   - **Surprise in the first 2 seconds**.
   - Complete, simple, natural sentences (**maximum 12 words per sentence**).
   - No contradictions, no vague or misleading numbers, no confusing comparisons. Rewrite anything unclear.

4. **VISUALS**:
   - Resolution: **1080×1920** (vertical 9:16), 30 fps.
   - **Large, expressive drawn characters** filling the scene.
   - **Bright, vivid backgrounds** and **real illustrated scenes** — never dark/empty voids or text slides.
   - **New scene every 3–4 seconds** (with camera motion, expression changes, and props).
   - **Maximum 1 text box per scene** plus captions. No clutter, no overlapping labels, no rays/moons covering text, no extra limbs or clipped characters.
   - **Captions**: big, crisp, word-synced, placed **above the bottom 25%** (`bottom >= 480px`, i.e., within top 75% of the frame), **only in that video's language** (no mixed English words in Hindi captions unless strictly a proper name, and vice versa).
   - **Forbidden on screen**: no watermark, no `@handle`, no date, no repo name, no progress bar.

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
   - Keep SFX subtle and crisp (optional, never overpowering speech).

7. **CHECK (Mandatory QA Gate)**:
   - Render the videos and **visually inspect extracted frames from every single scene** of both videos.
   - Check for and fix: hidden text, overlaps, empty space, dark frames, clipped heads/feet, extra/misaligned limbs, wrong language captions, low captions, watermarks/dates/progress bars, contradictions, and caption timing mistakes.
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
   - Append both entries to `done.csv` (`date,topic,category,script_style`).
   - Commit and push to `main`.

## Lessons Learned (Never Repeat)
- Never contradict yourself on sizes/numbers (e.g., claiming "+7% bigger" and later "size never changes").
- Never show a single time for two different days.
- Always layer characters and text with zero overlap from planets, rays, or buildings.
- Keep scenes bright, warm, full of life, and grounded in real illustrated environments.
