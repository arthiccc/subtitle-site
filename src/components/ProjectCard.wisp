{@props name, tagline, stack, link}
<li>
  → <a href="${link}"><strong>${name}</strong></a>
  <p>${tagline}</p>
  <p class="dim"><small>${stack}</small></p>
</li>

<style>
  li + li { margin-top: 1rem; }
  p { margin: 0; color: #000; }
  .dim { color: #666; }
  a { color: #000; text-decoration: underline; }
  a:hover { background: #000; color: #fff; text-decoration: none; }
</style>
