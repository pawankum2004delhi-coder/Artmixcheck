<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>ArtMixCheck — Art Medium & Surface Compatibility Guide | Best Paper for Painting & Drawing</title>
  <meta name="description" content="ArtMixCheck helps artists instantly check compatibility between surfaces (canvas, toned paper, cold press, hot press, wood panel) and mediums (oil paint, acrylic, watercolor, charcoal, graphite, soft pastel). Find the best paper GSM for your medium." />
  <meta name="keywords" content="best paper for oil painting, acrylic paint on canvas, soft pastel toned paper, cold press watercolor paper, charcoal drawing surface, graphite pencil paper, canvas vs wood panel, best GSM paper for pastels, art surface compatibility, mixed media paper guide" />
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
  <style>
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

    :root {
      --ink: #0f0e0c;
      --paper: #f5f0e8;
      --cream: #ede8dc;
      --warm-mid: #c8b99a;
      --rust: #b5441a;
      --charcoal: #2a2620;
      --muted: #7a6f62;
      --gold: #c4922a;
      --safe: #2d5016;       --caution: #8a5e00;    --danger: #8b1a0a;
      --safe-bg: #eaf3e0;    --caution-bg: #fdf5dc; --danger-bg: #fde8e3;
    }

    body {
      background-color: var(--paper);
      color: var(--ink);
      font-family: 'Poppins', sans-serif;
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: flex-start;
      padding: 48px 20px 80px;
    }

    body::before {
      content: '';
      position: fixed;
      inset: 0;
      background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 256 256' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='noise'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='4' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23noise)' opacity='0.04'/%3E%3C/svg%3E");
      pointer-events: none;
      z-index: 999;
      opacity: 0.5;
    }

    .page { width: 100%; max-width: 560px; }

    .masthead {
      border-bottom: 2px solid var(--ink);
      padding-bottom: 20px;
      margin-bottom: 40px;
    }
    .masthead-top {
      display: flex;
      justify-content: space-between;
      align-items: baseline;
      margin-bottom: 6px;
    }
    .logo {
      font-family: 'Poppins', sans-serif;
      font-size: 2.8rem;
      font-weight: 700;
      letter-spacing: -1px;
      line-height: 1;
    }
    .logo span:first-child { color: var(--gold); }
    .logo-mix { color: var(--charcoal); }
    .issue-tag {
      font-size: 0.65rem;
      color: var(--muted);
      letter-spacing: 0.08em;
      text-transform: uppercase;
      font-weight: 400;
    }
    .tagline { font-size: 0.85rem; color: var(--muted); font-weight: 300; }

    .section-label {
      font-size: 0.65rem;
      text-transform: uppercase;
      letter-spacing: 0.15em;
      color: var(--muted);
      border-top: 1px solid var(--warm-mid);
      padding-top: 10px;
      margin-bottom: 20px;
      margin-top: 32px;
      font-weight: 500;
    }

    .selectors { display: flex; flex-direction: column; gap: 16px; }
    .field { display: flex; flex-direction: column; gap: 6px; }
    .field-label {
      font-size: 0.7rem;
      color: var(--muted);
      text-transform: uppercase;
      letter-spacing: 0.1em;
      font-weight: 600;
    }

    select {
      appearance: none;
      background: var(--cream);
      border: 1.5px solid var(--warm-mid);
      color: var(--ink);
      font-family: 'Poppins', sans-serif;
      font-size: 0.95rem;
      font-weight: 500;
      padding: 12px 40px 12px 16px;
      border-radius: 8px;
      cursor: pointer;
      transition: border-color 0.15s;
      background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='8' viewBox='0 0 12 8'%3E%3Cpath d='M1 1l5 5 5-5' stroke='%237a6f62' stroke-width='1.5' fill='none' stroke-linecap='round'/%3E%3C/svg%3E");
      background-repeat: no-repeat;
      background-position: right 14px center;
      width: 100%;
    }
    select:focus { outline: none; border-color: var(--rust); }

    .result-area {
      margin-top: 28px;
      border-top: 1px solid var(--warm-mid);
      padding-top: 24px;
      display: none;
    }
    .result-area.visible {
      display: block;
      animation: slideUp 0.2s ease forwards;
    }
    @keyframes slideUp {
      from { opacity: 0; transform: translateY(8px); }
      to   { opacity: 1; transform: translateY(0); }
    }

    .verdict-chip {
      display: inline-flex;
      align-items: center;
      gap: 7px;
      padding: 5px 12px 5px 8px;
      border-radius: 100px;
      font-size: 0.72rem;
      font-weight: 600;
      text-transform: uppercase;
      letter-spacing: 0.08em;
      margin-bottom: 14px;
    }
    .verdict-chip .dot { width: 8px; height: 8px; border-radius: 50%; flex-shrink: 0; }

    .chip-safe    { background: var(--safe-bg);    color: var(--safe);    }
    .chip-safe    .dot { background: var(--safe);    }
    .chip-caution { background: var(--caution-bg); color: var(--caution); }
    .chip-caution .dot { background: var(--gold);    }
    .chip-danger  { background: var(--danger-bg);  color: var(--danger);  }
    .chip-danger  .dot { background: var(--danger);  }

    .result-headline {
      font-size: 1.4rem;
      font-weight: 700;
      line-height: 1.3;
      color: var(--ink);
      margin-bottom: 10px;
    }
    .result-body {
      font-size: 0.88rem;
      line-height: 1.75;
      color: var(--charcoal);
      font-weight: 300;
    }
    .result-divider {
      border: none;
      border-top: 1px dashed var(--warm-mid);
      margin: 18px 0;
    }
    .tips-label {
      font-size: 0.65rem;
      color: var(--muted);
      text-transform: uppercase;
      letter-spacing: 0.12em;
      font-weight: 600;
      margin-bottom: 10px;
    }
    .tips-list { list-style: none; display: flex; flex-direction: column; gap: 8px; }
    .tips-list li {
      font-size: 0.84rem;
      line-height: 1.5;
      color: var(--charcoal);
      padding-left: 16px;
      position: relative;
      font-weight: 300;
    }
    .tips-list li::before { content: '—'; position: absolute; left: 0; color: var(--warm-mid); }

    .upgrade-nudge {
      margin-top: 18px;
      padding: 14px 16px;
      background: var(--cream);
      border: 1px solid var(--warm-mid);
      border-radius: 8px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 12px;
    }
    .nudge-text { font-size: 0.82rem; color: var(--muted); line-height: 1.4; font-weight: 400; }
    .nudge-btn {
      flex-shrink: 0;
      padding: 8px 14px;
      background: var(--rust);
      color: white;
      text-decoration: none;
      border-radius: 6px;
      font-size: 0.78rem;
      font-weight: 600;
      white-space: nowrap;
      transition: background 0.15s;
    }
    .nudge-btn:hover { background: #942f0e; }

    .footer {
      margin-top: 48px;
      border-top: 1px solid var(--warm-mid);
      padding-top: 14px;
      font-size: 0.62rem;
      color: var(--warm-mid);
      letter-spacing: 0.06em;
      display: flex;
      justify-content: space-between;
      font-weight: 400;
    }

    /* ── Rich card styles ── */
    .rich-section { margin-top: 20px; }
    .rich-section-title {
      font-size: 0.68rem;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 0.12em;
      color: var(--muted);
      margin-bottom: 10px;
      padding-bottom: 6px;
      border-bottom: 1px solid var(--warm-mid);
    }
    .rich-section p {
      font-size: 0.86rem;
      line-height: 1.75;
      color: var(--charcoal);
      font-weight: 300;
    }
    .gsm-table {
      width: 100%;
      border-collapse: collapse;
      font-size: 0.78rem;
      margin-top: 4px;
    }
    .gsm-table th {
      background: var(--charcoal);
      color: var(--paper);
      padding: 9px 10px;
      text-align: left;
      font-weight: 600;
      font-size: 0.7rem;
      letter-spacing: 0.04em;
    }
    .gsm-table th:first-child { border-radius: 6px 0 0 0; }
    .gsm-table th:last-child  { border-radius: 0 6px 0 0; }
    .gsm-table td {
      padding: 9px 10px;
      border-bottom: 1px solid var(--warm-mid);
      vertical-align: top;
      line-height: 1.5;
      color: var(--charcoal);
    }
    .gsm-table tr:nth-child(even) td { background: var(--cream); }
    .gsm-table tr:last-child td { border-bottom: none; }
    .gsm-table .blend-low    { color: var(--danger);  font-weight: 600; }
    .gsm-table .blend-mid    { color: var(--caution); font-weight: 600; }
    .gsm-table .blend-high   { color: var(--safe);    font-weight: 600; }
    .rich-list {
      list-style: none;
      display: flex;
      flex-direction: column;
      gap: 8px;
      margin-top: 4px;
    }
    .rich-list li {
      font-size: 0.84rem;
      line-height: 1.6;
      color: var(--charcoal);
      padding-left: 16px;
      position: relative;
      font-weight: 300;
    }
    .rich-list li::before { content: '—'; position: absolute; left: 0; color: var(--warm-mid); }
    .rich-list li strong { font-weight: 600; color: var(--ink); }
    .pros-cons-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 10px;
      margin-top: 4px;
    }
    .pros-box, .cons-box {
      padding: 12px 14px;
      border-radius: 6px;
      font-size: 0.8rem;
      line-height: 1.6;
    }
    .pros-box { background: var(--safe-bg); border: 1px solid #b6d9a0; }
    .cons-box { background: var(--danger-bg); border: 1px solid #f0c0b8; }
    .pros-box .pc-label { font-weight: 700; color: var(--safe); font-size: 0.72rem; text-transform: uppercase; letter-spacing: 0.08em; margin-bottom: 6px; }
    .cons-box .pc-label { font-weight: 700; color: var(--danger); font-size: 0.72rem; text-transform: uppercase; letter-spacing: 0.08em; margin-bottom: 6px; }
    .pros-box li, .cons-box li {
      list-style: none;
      padding-left: 12px;
      position: relative;
      margin-bottom: 4px;
      color: var(--charcoal);
      font-weight: 300;
    }
    .pros-box li::before { content: '+'; position: absolute; left: 0; font-weight: 700; color: var(--safe); }
    .cons-box li::before { content: '−'; position: absolute; left: 0; font-weight: 700; color: var(--danger); }
    .pro-tip-box {
      margin-top: 18px;
      background: #f0e6d2;
      border-left: 4px solid var(--gold);
      padding: 14px 16px;
      border-radius: 0 6px 6px 0;
      font-size: 0.84rem;
      line-height: 1.65;
      color: var(--charcoal);
      font-weight: 300;
    }
    .pro-tip-box strong { font-weight: 700; color: var(--ink); }
  </style>
</head>
<body>
<div class="page">

  <header class="masthead">
    <div class="masthead-top">
      <h1 class="logo"><span>Art</span><span class="logo-mix">MixCheck</span></h1>
      <span class="issue-tag">Instant · v4.0</span>
    </div>
    <p class="tagline">Instant art surface &amp; medium compatibility checker — canvas, paper, wood &amp; more</p>
  </header>

  <div class="section-label">Choose your combination</div>

  <div class="selectors">
    <div class="field">
      <label class="field-label" for="surface">Surface / Support</label>
      <select id="surface" onchange="check()">
        <option value="canvas">Canvas (Stretched or Board)</option>
        <option value="toned">Toned Paper / Toned Sheets</option>
        <option value="smooth">Smooth Paper (Hot Press / Bristol)</option>
        <option value="textured">Textured Paper (Cold Press / Rough)</option>
        <option value="wood">Wood Panel (Raw or Primed)</option>
      </select>
    </div>

    <div class="field">
      <label class="field-label" for="medium">Medium</label>
      <select id="medium" onchange="check()">
        <option value="oil">Oil Paint</option>
        <option value="acrylic">Acrylic Paint</option>
        <option value="charcoal">Charcoal</option>
        <option value="graphite">Graphite Pencil</option>
        <option value="softpastel">Soft Pastel</option>
        <option value="watercolor">Watercolor</option>
      </select>
    </div>
  </div>

  <div class="result-area" id="resultArea"></div>

  <footer class="footer">
    <span>ArtMixCheck · Art Surface &amp; Medium Compatibility</span>
    <span>Canvas · Paper · Wood · Pastel · Oil · Acrylic</span>
  </footer>

</div>

<script>
// ─── FULL COMPATIBILITY DATABASE ───────────────────────────────────────────
// 5 surfaces × 6 mediums = 30 complete entries. Zero blanks.
const DB = {

  // ════════════════════════════════════════════════════════
  // CANVAS
  // ════════════════════════════════════════════════════════
  "canvas-oil": {
    verdict: "safe",
    headline: "The timeless master combination",
    explanation: "Oil paint on canvas is the gold standard of fine art — used for centuries. The slow drying time allows rich blending and reworking, while the canvas weave provides excellent mechanical tooth for the paint film to grip.",
    tips: [
      "Always prime canvas with gesso — never paint oil directly on raw canvas",
      "Follow the 'fat over lean' rule — increase oil content with each layer",
      "Allow at least 6 months before varnishing to let the paint cure fully"
    ],
    nudge: null
  },
  "canvas-acrylic": {
    verdict: "safe",
    headline: "Perfect match — industry standard",
    explanation: "Acrylic paint and canvas are the most popular combination in contemporary art. Acrylic's flexible polymer binder bonds strongly with canvas fibers and remains durable and crack-resistant over time.",
    tips: [
      "Prime canvas with gesso for better adhesion and paint longevity",
      "Avoid over-thinning with water — use an acrylic medium for glazes",
      "Let each layer dry fully before applying the next to avoid lifting"
    ],
    nudge: null
  },
  "canvas-charcoal": {
    verdict: "safe",
    headline: "Classic underdrawing on canvas",
    explanation: "Charcoal is one of the most traditional media for canvas underdrawing. The canvas tooth grips charcoal powder well, and it erases cleanly — making corrections easy before paint is applied.",
    tips: [
      "Knock off excess charcoal dust with a soft brush before painting",
      "Use vine charcoal — it erases more cleanly than compressed charcoal",
      "Spray a light fixative coat to lock the drawing before applying paint"
    ],
    nudge: null
  },
  "canvas-graphite": {
    verdict: "safe",
    headline: "Reliable for underdrawing on canvas",
    explanation: "Graphite pencil works well on canvas as an underdrawing tool. The tooth of the canvas holds graphite firmly. Keep lines light — heavy graphite can repel paint layers above it.",
    tips: [
      "Use harder pencils (H–2H) for underdrawing to reduce smudging",
      "Spray fixative over graphite before applying acrylic or oil paint",
      "Avoid pressing too hard or the canvas weave will break the pencil strokes"
    ],
    nudge: null
  },
  "canvas-softpastel": {
    verdict: "caution",
    headline: "Canvas texture grabs pastel, but fills fast",
    explanation: "Soft pastel can be applied to canvas but the surface fills quickly, limiting the number of layers. Pastel-specific boards or paper hold significantly more pigment and give better long-term results.",
    tips: [
      "Apply a pastel primer or pumice gel to canvas for better pigment adhesion",
      "Work in thin layers and fix between sessions to extend surface life",
      "Store work vertically to prevent pastel from slipping on canvas"
    ],
    nudge: { text: "Toned or Textured Paper is purpose-built for soft pastel work", label: "Better Surface" }
  },
  "canvas-watercolor": {
    verdict: "caution",
    headline: "Canvas is not designed for watercolor",
    explanation: "Watercolor needs an absorbent surface to flow and dry correctly. Standard canvas repels water, causing paint to bead and pool rather than soak in evenly. Results are unpredictable without preparation.",
    tips: [
      "Use watercolor canvas (specially coated) for best results",
      "Apply multiple coats of watercolor ground medium to regular canvas first",
      "Test a small area before committing to a full painting"
    ],
    nudge: { text: "Textured Paper (300 GSM Cold Press) is made for watercolor", label: "Better Surface" }
  },

  // ════════════════════════════════════════════════════════
  // TONED PAPER
  // ════════════════════════════════════════════════════════
  "toned-oil": {
    verdict: "avoid",
    headline: "Oil paint will destroy toned paper",
    explanation: "Oil paint's acidic drying oils bleed through and chemically degrade toned paper fibers over time — causing grease stains, yellowing, and structural breakdown. Not suitable for finished or archival work.",
    tips: [
      "Never apply oil paint directly to toned paper",
      "Tone a gesso-primed panel with an acrylic wash to get the same mid-value ground",
      "Oil painting paper (specifically made for oils) is the only paper option"
    ],
    nudge: { text: "Tone a Gesso-Primed Panel with acrylic wash — same look, no damage", label: "Better Surface" }
  },
  "toned-acrylic": {
    verdict: "caution",
    headline: "Toned paper warps with wet acrylic",
    explanation: "Most toned papers are 90–160 GSM — too lightweight for acrylic paint. The water content causes warping and buckling. Very thin, dry brush applications are manageable but limited.",
    tips: [
      "Tape all four edges to a board to control warping during painting",
      "Use acrylic paint straight from the tube — no water added",
      "Keep layers very thin and allow full drying between passes"
    ],
    nudge: { text: "Toned Canvas or Gesso Panel gives the same effect without warping", label: "Better Option" }
  },
  "toned-charcoal": {
    verdict: "safe",
    headline: "The classic academic drawing technique",
    explanation: "Charcoal on toned paper is a centuries-old academic technique. The mid-tone background eliminates the need to establish mid-values, and the paper tooth grips charcoal dust perfectly for expressive mark-making.",
    tips: [
      "Pair black charcoal with white chalk or conte for the full tonal range",
      "Use a kneaded eraser to lift charcoal and pull out soft highlights",
      "Conte crayons on toned paper give bold, expressive, long-lasting results"
    ],
    nudge: null
  },
  "toned-graphite": {
    verdict: "safe",
    headline: "Graphite shines on toned paper",
    explanation: "Toned paper is an excellent surface for graphite. The mid-value background lets you work into shadows with pencil and pull out highlights with white — a powerful three-value drawing system.",
    tips: [
      "Add white charcoal pencil or white colored pencil for light highlights",
      "Grey toned paper works for any subject; warm tan tones suit portraiture",
      "Graphite grades HB–4B give the best tonal range on toned surfaces"
    ],
    nudge: null
  },
  "toned-softpastel": {
    verdict: "safe",
    headline: "Perfect Match!",
    explanation: "When selecting the <strong>best GSM paper for soft pastels</strong>, understanding surface tooth is crucial. Soft pastels contain minimal binder and high pigment content — they rely on a surface with a distinct <strong>rough texture (tooth)</strong> to adhere mechanically. Using <strong>toned paper for pastel drawing</strong> provides a pre-established mid-tone: instead of covering an entire white background, <strong>textured pastel sheets</strong> let you focus directly on deep shadows and vibrant highlights, accelerating your 3D rendering workflow.",
    rich: true,
    gsm: [
      {
        range: "90 – 130 GSM",
        type: "Lightweight Toned Sketch / Kraft Paper Sheets",
        textureTag: "Hot