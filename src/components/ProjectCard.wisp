{@props name, tagline, stack, link, link_label}
<article class="card">
  <h3>${name}</h3>
  <p>${tagline}</p>
  <p class="stack">${stack}</p>
  <a href="${link}">${link_label} →</a>
</article>

<style>
  .card {
    border: 1px solid #e6e4ef;
    border-left: 3px solid var(--accent, #7c5cff);
    border-radius: 10px;
    padding: 1.1rem 1.2rem;
    display: flex;
    flex-direction: column;
    gap: .4rem;
  }
  .card h3 { margin: 0; font-family: ui-monospace, monospace; font-size: 1.05rem; }
  .card p { margin: 0; color: #5d5d6b; }
  .card .stack { font-size: .82rem; font-family: ui-monospace, monospace; color: #7c5cff; }
  .card a { margin-top: auto; color: #16161d; font-weight: 600; text-decoration: none; }
</style>
