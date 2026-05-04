<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Redirect Page Builder</title>
  <link href="https://fonts.googleapis.com/css2?family=DM+Mono:wght@400;500&family=Syne:wght@400;600;700&display=swap" rel="stylesheet">
  <style>
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

    :root {
      --bg: #0e0e0f;
      --surface: #18181b;
      --surface2: #222226;
      --border: rgba(255,255,255,0.08);
      --border2: rgba(255,255,255,0.14);
      --accent: #7ee8a2;
      --accent-dim: rgba(126,232,162,0.12);
      --text: #f0f0ee;
      --muted: #888885;
      --mono: 'DM Mono', monospace;
      --sans: 'Syne', sans-serif;
    }

    body {
      background: var(--bg);
      color: var(--text);
      font-family: var(--sans);
      min-height: 100vh;
      display: flex;
      flex-direction: column;
      align-items: center;
      padding: 3rem 1.5rem;
    }

    header {
      text-align: center;
      margin-bottom: 3rem;
    }

    header h1 {
      font-size: clamp(1.8rem, 5vw, 2.6rem);
      font-weight: 700;
      letter-spacing: -0.03em;
      line-height: 1.1;
    }

    header h1 span { color: var(--accent); }

    header p {
      margin-top: 0.6rem;
      color: var(--muted);
      font-size: 0.95rem;
      font-family: var(--mono);
    }

    .card {
      width: 100%;
      max-width: 640px;
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 16px;
      padding: 2rem;
      margin-bottom: 1.5rem;
    }

    .card h2 {
      font-size: 0.7rem;
      font-family: var(--mono);
      color: var(--accent);
      letter-spacing: 0.12em;
      text-transform: uppercase;
      margin-bottom: 1.25rem;
    }

    .field { margin-bottom: 1.1rem; }

    .field label {
      display: block;
      font-size: 0.75rem;
      font-family: var(--mono);
      color: var(--muted);
      margin-bottom: 0.4rem;
    }

    .field input,
    .field select {
      width: 100%;
      background: var(--surface2);
      border: 1px solid var(--border);
      border-radius: 8px;
      color: var(--text);
      font-family: var(--mono);
      font-size: 0.875rem;
      padding: 0.6rem 0.85rem;
      outline: none;
      transition: border-color 0.2s;
      appearance: none;
    }

    .field input:focus,
    .field select:focus {
      border-color: var(--accent);
    }

    .field select {
      background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='8' viewBox='0 0 12 8'%3E%3Cpath d='M1 1l5 5 5-5' stroke='%23888' stroke-width='1.5' fill='none' stroke-linecap='round'/%3E%3C/svg%3E");
      background-repeat: no-repeat;
      background-position: right 0.85rem center;
      padding-right: 2rem;
    }

    .row { display: grid; grid-template-columns: 1fr 1fr; gap: 1rem; }

    .btn {
      width: 100%;
      padding: 0.75rem;
      background: var(--accent);
      color: #0a1a10;
      border: none;
      border-radius: 8px;
      font-family: var(--sans);
      font-size: 0.95rem;
      font-weight: 600;
      cursor: pointer;
      transition: opacity 0.15s, transform 0.1s;
      margin-top: 0.5rem;
    }

    .btn:hover { opacity: 0.88; }
    .btn:active { transform: scale(0.98); }

    .output-card {
      display: none;
      width: 100%;
      max-width: 640px;
    }

    .output-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 0.75rem;
    }

    .output-header span {
      font-size: 0.7rem;
      font-family: var(--mono);
      color: var(--accent);
      letter-spacing: 0.1em;
      text-transform: uppercase;
    }

    .copy-btn {
      background: var(--accent-dim);
      border: 1px solid rgba(126,232,162,0.25);
      color: var(--accent);
      border-radius: 6px;
      padding: 0.3rem 0.75rem;
      font-family: var(--mono);
      font-size: 0.75rem;
      cursor: pointer;
      transition: background 0.2s;
    }

    .copy-btn:hover { background: rgba(126,232,162,0.2); }

    textarea#code-out {
      width: 100%;
      height: 260px;
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 12px;
      color: #a8d8b8;
      font-family: var(--mono);
      font-size: 0.78rem;
      padding: 1.1rem;
      resize: vertical;
      outline: none;
      line-height: 1.6;
    }

    .note {
      margin-top: 1rem;
      font-size: 0.75rem;
      font-family: var(--mono);
      color: var(--muted);
      text-align: center;
    }

    .note a { color: var(--accent); text-decoration: none; }
  </style>
</head>
<body>

<header>
  <h1>Redirect <span>Page Builder</span></h1>
  <p>configure → generate → deploy</p>
</header>

<div class="card">
  <h2>// settings</h2>

  <div class="field">
    <label>destination url</label>
    <input type="text" id="dest-url" value="https://example.com" placeholder="https://your-site.com" />
  </div>

  <div class="field">
    <label>browser tab title</label>
    <input type="text" id="page-title" value="Redirecting..." />
  </div>

  <div class="field">
    <label>message shown to visitor</label>
    <input type="text" id="msg" value="You are being redirected. Please wait..." />
  </div>

  <div class="row">
    <div class="field">
      <label>countdown (seconds — 0 = instant)</label>
      <input type="number" id="delay" value="3" min="0" max="60" />
    </div>
    <div class="field">
      <label>redirect method</label>
      <select id="method">
        <option value="replace">replace (no back button)</option>
        <option value="href">href (allows back)</option>
        <option value="meta">meta refresh (no JS)</option>
      </select>
    </div>
  </div>

  <button class="btn" onclick="generate()">Generate HTML file</button>
</div>

<div class="output-card" id="output-wrap">
  <div class="output-header">
    <span>// output — redirect.html</span>
    <button class="copy-btn" id="copy-btn" onclick="copyCode()">Copy code</button>
  </div>
  <textarea id="code-out" readonly></textarea>
  <p class="note">Save this as <strong>index.html</strong> and upload to <a href="https://netlify.com/drop" target="_blank">Netlify Drop</a> or GitHub Pages.</p>
</div>

<script>
  function generate() {
    const url = document.getElementById('dest-url').value.trim() || 'https://example.com';
    const title = document.getElementById('page-title').value.trim() || 'Redirecting...';
    const msg = document.getElementById('msg').value.trim() || 'You are being redirected.';
    const delay = parseInt(document.getElementById('delay').value) || 0;
    const method = document.getElementById('method').value;

    let metaTag = '';
    let scriptBlock = '';
    let countdownHtml = '';

    if (method === 'meta') {
      metaTag = `\n  <meta http-equiv="refresh" content="${delay}; url=${url}">`;
    } else {
      const jsMethod = method === 'replace'
        ? `window.location.replace("${url}")`
        : `window.location.href = "${url}"`;

      if (delay > 0) {
        countdownHtml = `\n    <p id="countdown">Redirecting in <strong id="secs">${delay}</strong>s…</p>`;
        scriptBlock = `\n  <script>\n    var s = ${delay};\n    var t = setInterval(function() {\n      s--;\n      document.getElementById('secs').textContent = s;\n      if (s <= 0) { clearInterval(t); ${jsMethod}; }\n    }, 1000);\n  <\/script>`;
      } else {
        scriptBlock = `\n  <script>\n    ${jsMethod};\n  <\/script>`;
      }
    }

    const html = `<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">${metaTag}
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>${title}</title>
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; }
    body {
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      font-family: sans-serif;
      background: #f4f4f2;
      color: #333;
    }
    .box { text-align: center; padding: 2rem; }
    p { font-size: 1rem; margin-bottom: 0.5rem; color: #555; }
    a { color: #2563eb; }
    strong { color: #111; }
  </style>
</head>
<body>
  <div class="box">
    <p>${msg}</p>
    <p>If not redirected automatically, <a href="${url}">click here</a>.</p>${countdownHtml}
  </div>${scriptBlock}
</body>
</html>`;

    document.getElementById('code-out').value = html;
    document.getElementById('output-wrap').style.display = 'block';
    document.getElementById('output-wrap').scrollIntoView({ behavior: 'smooth' });
  }

  function copyCode() {
    const ta = document.getElementById('code-out');
    ta.select();
    document.execCommand('copy');
    const btn = document.getElementById('copy-btn');
    btn.textContent = 'Copied!';
    setTimeout(() => btn.textContent = 'Copy code', 1800);
  }
</script>

</body>
</html>
