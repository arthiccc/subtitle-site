---
struct Project {
    name: &'static str,
    tagline: &'static str,
    stack: &'static str,
    link: &'static str,
    link_label: &'static str,
}

static PROJECTS: [Project; 4] = [
    Project {
        name: "asr-subtitle",
        tagline: "Speech-to-text web app. Upload audio, get subtitles back. I built the UI, API, tests and deployment.",
        stack: "python · gradio · rest api",
        link: "https://arthiccc-asr-subtitle.hf.space",
        link_label: "try it live",
    },
    Project {
        name: "gcolab-whisper",
        tagline: "Batch transcription with faster-whisper on a free Colab GPU, so long audio gets done on a low-spec PC. I use it every day.",
        stack: "python · faster-whisper · colab",
        link: "https://github.com/arthiccc/gcolab-whisper",
        link_label: "github",
    },
    Project {
        name: "srtplayer",
        tagline: "Local audio player with a waveform view and SRT subtitles synced to playback, for checking and fixing timings.",
        stack: "web · srt",
        link: "https://github.com/arthiccc/srtplayer",
        link_label: "github",
    },
    Project {
        name: "quick-translate",
        tagline: "Translates finished subtitle files and keeps every timestamp in place.",
        stack: "python · srt",
        link: "https://github.com/arthiccc/quick-translate",
        link_label: "github",
    },
];

static STEPS: [(&str, &str); 4] = [
    ("1 · audio in", "any length, any format ffmpeg can read"),
    ("2 · transcribe", "faster-whisper on a free Colab GPU"),
    ("3 · check", "srtplayer: waveform + live subtitle sync"),
    ("4 · translate", "quick-translate, timestamps untouched"),
];
---

<title>Subtitle toolkit · Muhammad Antar Basil</title>
<meta name="description" content="Whisper-based tools for making, checking and translating SRT subtitles on budget hardware.">

<header class="hero">
  <p class="eyebrow">open-source · built in bekasi</p>
  <h1>Subtitles from raw audio, on a free GPU.</h1>
  <p class="lead">
    A set of small tools I built to transcribe, check and translate subtitles
    without paid APIs or a strong PC.
  </p>
  <a class="cta" href="https://arthiccc-asr-subtitle.hf.space">Try the live demo →</a>
</header>

<section>
  <h2>The pipeline</h2>
  <ol class="steps">
    {#each STEPS.iter() as step}
      <li><strong>${step.0}</strong><span>${step.1}</span></li>
    {/each}
  </ol>
</section>

<section>
  <h2>Projects</h2>
  <div class="grid">
    {#each PROJECTS.iter() as p}
      <ProjectCard
        name=${p.name}
        tagline=${p.tagline}
        stack=${p.stack}
        link=${p.link}
        link_label=${p.link_label} />
    {/each}
  </div>
</section>

<footer>
  <p>
    Muhammad Antar Basil · backend / data engineer (automation) ·
    <a href="https://github.com/arthiccc">github.com/arthiccc</a> ·
    <a href="mailto:muhammadantar@gmail.com">muhammadantar@gmail.com</a>
  </p>
</footer>

<style>
  :root { --accent: #7c5cff; --ink: #16161d; --muted: #5d5d6b; --line: #e6e4ef; }
  body { margin: 0 auto; max-width: 960px; padding: 3rem 1.25rem; font-family: system-ui, sans-serif; color: var(--ink); line-height: 1.55; }
  .hero { padding-bottom: 2.5rem; border-bottom: 1px solid var(--line); }
  .eyebrow { text-transform: uppercase; letter-spacing: .08em; font-size: .78rem; color: var(--accent); font-weight: 600; }
  h1 { font-size: clamp(2rem, 5vw, 3.2rem); line-height: 1.1; margin: .4rem 0 1rem; }
  .lead { font-size: 1.15rem; color: var(--muted); max-width: 40rem; }
  .cta { display: inline-block; margin-top: 1rem; padding: .7rem 1.2rem; border-radius: 8px; background: var(--accent); color: #fff; text-decoration: none; font-weight: 600; }
  section { padding: 2.5rem 0; }
  h2 { font-size: 1.4rem; margin: 0 0 1.25rem; }
  .steps { list-style: none; padding: 0; display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: .75rem; }
  .steps li { border: 1px solid var(--line); border-radius: 10px; padding: 1rem; display: flex; flex-direction: column; gap: .3rem; }
  .steps span { color: var(--muted); font-size: .92rem; }
  .grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(260px, 1fr)); gap: 1rem; }
  footer { border-top: 1px solid var(--line); padding-top: 1.5rem; color: var(--muted); font-size: .9rem; }
  footer a { color: inherit; }
</style>
