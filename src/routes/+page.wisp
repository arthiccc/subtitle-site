---
struct Project {
    name: &'static str,
    tagline: &'static str,
    stack: &'static str,
    link: &'static str,
}

static PROJECTS: [Project; 4] = [
    Project {
        name: "asr-subtitle",
        tagline: "speech-to-text web app. upload audio, get subtitles back. ui, api, tests, deploy: all mine.",
        stack: "python · gradio · rest api · live",
        link: "https://arthiccc-asr-subtitle.hf.space",
    },
    Project {
        name: "gcolab-whisper",
        tagline: "batch transcription with faster-whisper on a free colab gpu. long audio, low-spec pc. in daily use.",
        stack: "python · faster-whisper · colab",
        link: "https://github.com/arthiccc/gcolab-whisper",
    },
    Project {
        name: "srtplayer",
        tagline: "audio + waveform + srt sync in the browser. click a line to jump. single html file, fully offline, no uploads.",
        stack: "html · wavesurfer.js · live",
        link: "https://arthiccc.github.io/srtplayer/",
    },
    Project {
        name: "quick-translate",
        tagline: "chrome extension for on-device translation. offline, nothing leaves your device.",
        stack: "chrome extension · gemini nano",
        link: "https://github.com/arthiccc/quick-translate",
    },
];

static STEPS: [(&str, &str); 4] = [
    ("audio in", "any length, anything ffmpeg reads"),
    ("transcribe", "faster-whisper on a free colab gpu"),
    ("check", "srtplayer, waveform + live sync"),
    ("translate", "quick-translate, on-device gemini nano"),
];
---

<title>subtitle toolkit · arthiccc</title>
<meta name="description" content="Whisper-based tools for making, checking and translating SRT subtitles on budget hardware.">

<div class="page"><div class="col">

<header>
  <h1 aria-label="subtitle toolkit"><strong id="scramble">subtitle toolkit</strong></h1>
  <p>subtitles from raw audio, on a free gpu.</p>
  <p class="links">
    <a href="https://arthiccc-asr-subtitle.hf.space"><strong>demo</strong></a>
    <a href="https://github.com/arthiccc"><strong>github</strong></a>
    <a href="https://arthiccc.github.io/"><strong>blog</strong></a>
  </p>
</header>

<section>
  <h2>[pipeline]</h2>
  <ul>
    {#each STEPS.iter() as step}
      <li>→ ${step.0} <span class="dim">· ${step.1}</span></li>
    {/each}
  </ul>
</section>

<section>
  <h2>[projects]</h2>
  <ul class="projects">
    {#each PROJECTS.iter() as p}
      <ProjectCard name=${p.name} tagline=${p.tagline} stack=${p.stack} link=${p.link} />
    {/each}
  </ul>
</section>

<section>
  <h2>[read more]</h2>
  <ul>
    <li>→ <a href="https://arthiccc.github.io/free-colab-subtitles-faster-whisper.html">fixing whisper on colab t4</a></li>
    <li>→ <a href="https://arthiccc.github.io/gcolab-whisper.html">gcolab-whisper</a></li>
    <li>→ <a href="https://arthiccc.github.io/srtplayer.html">srtplayer: client-side sync</a></li>
  </ul>
</section>

<footer>
  <p class="dim">← <a href="https://arthiccc.github.io/">arthiccc</a></p>
  <p class="dim"><small>built with wisp (rust) · deployed by github actions</small></p>
</footer>

</div></div>

<script lang="ts">
  // same text-scramble as the blog header
  const el = document.getElementById('scramble');
  if (el && !window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
    const text: string = el.textContent ?? '';
    const MIN = 65, MAX = 125, TICK = 33;
    let timer: number | undefined;
    let revealed = 0, ticks = 0;
    const rnd = (): string => String.fromCharCode(MIN + Math.floor(Math.random() * (MAX - MIN + 1)));
    const frame = (): void => {
      ticks++;
      if (ticks % 2 === 0 && revealed < text.length) revealed++;
      if (revealed >= text.length) {
        el.textContent = text;
        window.clearInterval(timer);
        timer = undefined;
        return;
      }
      let out = '';
      for (let i = 0; i < text.length; i++) {
        if (i < revealed) out += text[i];
        else if (i === revealed) out += '<span class="trail">_</span>';
        else out += rnd();
      }
      el.innerHTML = out;
    };
    const play = (): void => {
      if (timer !== undefined) return;
      revealed = 0; ticks = 0; frame();
      timer = window.setInterval(frame, TICK);
    };
    play();
    el.parentElement?.addEventListener('mouseenter', play);
  }
</script>

<style>
  @font-face {
    font-family: 'Geist Mono';
    src: url('https://arthiccc.github.io/fonts/GeistMono-Regular.woff2') format('woff2');
    font-weight: 400;
    font-style: normal;
    font-display: swap;
  }
  /* cover the starter template's dark theme with the blog look */
  .page {
    position: fixed;
    inset: 0;
    z-index: 1;
    overflow-y: auto;
    background: #fff;
    color: #000;
    text-align: left;
    font-family: 'Geist Mono', ui-monospace, 'Cascadia Code', 'Source Code Pro', Menlo, Consolas, 'DejaVu Sans Mono', monospace;
    line-height: 1.6;
  }
  .col { max-width: 640px; margin: 0 auto; padding: 2rem; }
  p { margin: 0; color: #000; }
  a { color: #000; text-decoration: underline; }
  a:hover { background: #000; color: #fff; text-decoration: none; }
  h1 { margin: 0; font-size: 1.25rem; font-weight: 400; line-height: 1.6; letter-spacing: normal; text-align: left; }
  h2 { font-size: 1rem; font-weight: 400; margin-top: 2rem; margin-bottom: 0.5rem; }
  .dim { color: #666; }
  .links { margin-top: 1rem; }
  .links a { text-decoration: none; margin-right: 1.5rem; }
  ul { list-style: none; margin: 0; padding: 0; }
  section { margin-bottom: 2rem; }
</style>
