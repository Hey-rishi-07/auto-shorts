# AGENTS.md — Permanent Rules for `auto-shorts`

Never upload anything to YouTube or Instagram. Only commit and push deliverables to this GitHub repository (`main` branch). Decide everything autonomously without asking questions.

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

3. **STORY** (replaces older script rules):
   - **Length**: **45–60 seconds** spoken duration (including the last 3-second CTA). Never cut or rush the ending to save time. If the story does not fit, remove a middle detail or choose a simpler story.
   - **Write the ending first**, then build the story towards it.
   - **Order**: **hook → who and where → problem → what they tried → twist → result → meaning**.
   - **Causal chain**: each scene must cause the next one. No sudden jumps.
   - **Surprise in the first 2 seconds**. Complete, simple, natural sentences (**maximum 12 words per sentence**). No contradictions, no vague or misleading numbers, no confusing comparisons.
   - **Ending**: gets **at least 10 seconds** before the subscribe line. It must answer the question in the hook, show what finally happened and why, and close with one strong line.
   - **Never invent a fact** to make the ending better. If the true ending is weak or unknown, choose another story.
   - **Ending test (mandatory before drawing)**: read only the script as someone who knows nothing about the topic. Can you say **what happened, why, and how it ended**? If not, rewrite it before drawing anything.

4. **LAST 3 SECONDS**:
   - After the story is complete, a **character from the story** asks viewers to like and subscribe, with an **animated like button** and **animated subscribe button**.
   - **Hindi (exact line)**: `"वीडियो अच्छा लगा हो, तो लाइक और सब्सक्राइब ज़रूर करें!"`
   - **English (exact line)**: `"If you liked this story, like and subscribe for more!"`
   - Keep the buttons **clear of the captions** and **above the bottom 25%**.

5. **STYLE** (matches `reference/samoa_style_reference.jpg` — replaces all older visual rules):
   - **LOOK**: flat 2D cartoon, **thick dark-navy outlines** on every character and object (`#1a1738` / `#1e1b3a`), rounded shapes, simple solid colours.
   - **CHARACTERS**: **big round head, large white eyes, small body, strong expressions** (shocked, laughing, sleeping, confused). **Large in the frame.** Clothes suit the story's location.
   - **OBJECTS WITH LIFE**: give important objects a **face, arms, and legs**, like the calendar pages in `reference/samoa_style_reference.jpg`.
   - **BACKGROUNDS**: **bright and filled**, with **sunburst rays or soft stripes** in purple, teal, yellow, or orange, or a simple real place. **Change colour with each scene.** No dark or empty backgrounds.
   - **SCENES**: **10–14 per video**, one clear idea each. Show the idea with a drawing. **Use a board or chart only for comparisons.**
   - **MOVEMENT**: things **pop in with a small bounce**, then **blink, wave, jump, or shake**. Something moves in every scene. Quick, clean scene changes.
   - **CAPTIONS**: **2–4 words at a time**, large and bold, **white with a thick dark outline**, the **spoken word in yellow**. **No box behind them.** Placed **about three-quarters down the screen** (~72–76% down on 1080×1920), only in that video's language.
   - **NEVER**: no title pills, no small characters, no progress bar, no watermark, no `@handle`, no date, no repo name.

6. **VOICE**:
   - Use the **most natural-sounding `edge-tts` voice** available for each language (e.g. `hi-IN-SwaraNeural` or `hi-IN-MadhurNeural` for Hindi; `en-US-AndrewMultilingualNeural`, `en-US-AvaMultilingualNeural`, `en-US-BrianMultilingualNeural`, or `en-US-AriaNeural` for English). Capture exact word timings.

7. **MUSIC**:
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

8. **QUALITY CHECK (Mandatory QA Gate)**:
   - Render both videos at **1080×1920, 30 fps**.
   - **Visually inspect extracted frames from every single scene, including the last 5 seconds**, of both videos, and compare side by side with `reference/samoa_style_reference.jpg`.
   - Check that the **voice finishes its last word** and the **music fades out smoothly** at the end.
   - Score **hook, story clarity, ending, drawing, and movement** out of 10. **Fix anything below 8** before pushing.
   - Check for and fix: hidden text, overlaps, empty space, dark frames, clipped heads/feet, extra/misaligned limbs, wrong language captions, boxes behind captions, title pills, watermarks/dates/progress bars, contradictions, CTA buttons colliding with captions, and caption timing mistakes.
   - Verify audio loudness (`mean_volume` gap: music 18–20 dB below voice) and video size (**strictly under 20 MB** each).
   - **Do not push any video that fails inspection.**

9. **SAVE (3 files for each video)**:
   - Save deliverables under:
     - `videos/[YYYY-MM-DD]-hindi/`
     - `videos/[YYYY-MM-DD]-english/`
   - Required **3 files** in each folder:
     1. `video.mp4`: `1080×1920`, strictly under **20 MB**.
     2. `thumbnail.jpg`: `2160×3840`, vertical. **Drawn separately in the same style** (not a random video frame). One big shocked or curious face, the main object, and **2–4 huge words** in the video's language. Keep the face and words in the **centre** so they are not cropped. Readable at a small size; **must not reveal the twist or promise something untrue**.
     3. `post-details.txt`: ready to copy and paste, with these exact headings:
        - `YOUTUBE TITLE` (under 70 characters)
        - `YOUTUBE DESCRIPTION` (2–3 lines and 3 hashtags)
        - `YOUTUBE TAGS` (10–15, separated by commas)
        - `INSTAGRAM CAPTION` (strong first line, short story, a question, and a follow request)
        - `INSTAGRAM HASHTAGS` (maximum 5)
        - `PINNED COMMENT` (one question for viewers)
        - `SOURCES` (at least 2 links)
        - `MUSIC USED`
   - Keep `reference/samoa_style_reference.jpg` in the repository permanently.
   - Append both entries to `done.csv` (`date,topic,category,script_style`). Never repeat a topic.
   - Commit and push to `main`.

## Lessons Learned (Never Repeat)
- Never contradict yourself on sizes/numbers.
- Never show a single time for two different days.
- Never put boxes behind captions or title pills at the top.
- Always open `reference/samoa_style_reference.jpg` before drawing.
- Give important objects lively faces, arms, and legs to match the reference style.
- Write the ending first and give it ≥10 seconds before the like/subscribe CTA.
- Never rush or truncate the final word or fade-out.
