# subtitle-site

Project page for my subtitle toolkit (asr-subtitle, gcolab-whisper, srtplayer, quick-translate), built with [Wisp](https://wispweb.dev/).

## Deploy (no local setup)

GitHub Actions builds and publishes the site on every push to `main`
(`.github/workflows/deploy.yml`). One-time setup: **Settings → Pages → Source: GitHub Actions**.

Live at `https://arthiccc.github.io/subtitle-site/`.

## Edit content

All the text is at the top of `src/routes/+page.wisp`, in `PROJECTS` and `STEPS`.
