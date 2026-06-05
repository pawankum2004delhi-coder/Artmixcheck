// ─── FULL COMPATIBILITY DATABASE ───────────────────────────────────────────
// 5 surfaces × 6 mediums = 30 complete entries. Zero blanks.
const DB = {

  // ════════════════════════════════════════════════════════
  // CANVAS — best all-round painting surface
  // ════════════════════════════════════════════════════════
  "canvas-oil": {
    verdict: "safe",
    headline: "The gold standard of oil painting surfaces",
    explanation: "Oil paint on canvas is the most celebrated combination in fine art history. Canvas — whether stretched linen or cotton — provides the ideal mechanical tooth for oil paint adhesion, while its slight flexibility accommodates the slow-drying paint film without cracking. This is the <strong>best surface for oil painting</strong> for good reason.",
    tips: [
      "Always prime canvas with gesso before oil painting — raw canvas absorbs oil and rots over time",
      "Follow the 'fat over lean' rule: each successive oil paint layer should contain more oil than the last",
      "Wait at least 6 months before varnishing to allow full paint film curing"
    ],
    nudge: null
  },
  "canvas-acrylic": {
    verdict: "safe",
    headline: "Best surface for acrylic painting — no prep needed",
    explanation: "Pre-primed acrylic canvas is the <strong>most popular surface for acrylic painting</strong> globally. The flexible polymer binder in acrylic paint bonds permanently to canvas fibers, creating a durable, crack-resistant film. Gesso-primed stretched canvas or canvas board both work excellently.",
    tips: [
      "Use gesso-primed canvas for best acrylic adhesion and long-term durability",
      "Avoid over-thinning acrylic with water — use an acrylic glazing medium instead",
      "Let each layer dry fully before applying the next to prevent lifting or muddy color"
    ],
    nudge: null
  },
  "canvas-charcoal": {
    verdict: "safe",
    headline: "Classic charcoal underdrawing on canvas",
    explanation: "Charcoal on canvas is the traditional method for underdrawing before oil or acrylic painting. The <strong>canvas tooth grips charcoal dust</strong> effectively, and vine charcoal erases cleanly — making it the preferred underdrawing tool for professional painters across all skill levels.",
    tips: [
      "Knock off excess charcoal dust with a clean soft brush before painting over it",
      "Use vine charcoal for easy erasure — compressed charcoal is harder to remove",
      "Seal the charcoal underdrawing with a light fixative spray before adding paint"
    ],
    nudge: null
  },
  "canvas-graphite": {
    verdict: "safe",
    headline: "Graphite pencil underdrawing on canvas",
    explanation: "Graphite pencil is a reliable underdrawing tool on primed canvas. The canvas tooth holds graphite well for <strong>light sketching before oil or acrylic painting</strong>. Keep lines light — heavy graphite buildup creates a waxy barrier that repels subsequent paint layers.",
    tips: [
      "Use H or 2H pencils for underdrawing to minimise graphite buildup",
      "Spray a light fixative coat over graphite before oil or acrylic painting",
      "Avoid pressing hard — deep canvas weave will cause broken, uneven pencil strokes"
    ],
    nudge: null
  },
  "canvas-softpastel": {
    verdict: "caution",
    headline: "Canvas fills quickly — not ideal for soft pastel",
    explanation: "While soft pastel can grip canvas texture, the surface fills after just 2–3 layers — far fewer than <strong>dedicated pastel paper or toned pastel sheets</strong>. For serious pastel work, purpose-built surfaces with higher tooth capacity give dramatically better results.",
    tips: [
      "Apply a pastel primer or pumice gel coating to canvas to increase tooth capacity",
      "Work in very thin layers and fix between sessions with a workable fixative",
      "Toned paper (150–220 GSM cold press) is the professional standard for soft pastel"
    ],
    nudge: { text: "Toned Paper or Textured Cold Press is purpose-built for soft pastel", label: "Better Surface" }
  },
  "canvas-watercolor": {
    verdict: "caution",
    headline: "Canvas repels watercolor — not a recommended surface",
    explanation: "Watercolor painting requires a highly absorbent surface to flow, blend, and dry evenly. Standard primed canvas is water-resistant and causes <strong>watercolor paint to bead and pool</strong> rather than absorb. Not recommended unless using specialist watercolor canvas.",
    tips: [
      "Use specialist watercolor canvas (coated with absorbent ground) for best results",
      "Apply 2–3 coats of watercolor ground medium to regular canvas before use",
      "Test absorbency on a small area — water should soak in, not bead up"
    ],
    nudge: { text: "Cold Press Watercolor Paper (300 GSM) is the correct surface for watercolor", label: "Better Surface" }
  },

  // ════════════════════════════════════════════════════════
  // TONED PAPER — best for charcoal, graphite, soft pastel
  // ════════════════════════════════════════════════════════
  "toned-oil": {
    verdict: "avoid",
    headline: "Oil paint will chemically destroy toned paper",
    explanation: "Oil paint contains <strong>acidic drying oils (linseed, walnut, safflower)</strong> that bleed through paper fibers and cause irreversible acid burn, yellowing, grease staining, and structural decay. Toned paper is completely unsuitable as an oil painting support — even for studies.",
    tips: [
      "Never apply oil paint directly to any toned paper, regardless of GSM weight",
      "Replicate a toned ground by painting a coloured acrylic wash on a gesso-primed panel",
      "Oil painting paper (specifically acid-treated for oil media) is the only paper-based option"
    ],
    nudge: { text: "Apply a coloured acrylic wash on Gesso Panel to replicate toned ground for oils", label: "Better Surface" }
  },
  "toned-acrylic": {
    verdict: "caution",
    headline: "Low GSM toned paper warps badly with acrylic",
    explanation: "Most <strong>toned drawing paper is 90–160 GSM</strong> — too lightweight to handle the water content in acrylic paint. Heavy warping and buckling are inevitable with standard brushwork. Dry-brush or palette knife acrylic application with minimal water is the only viable approach.",
    tips: [
      "Tape all four edges firmly to a drawing board before applying any acrylic",
      "Use acrylic paint straight from the tube — zero water added",
      "Keep paint layers very thin; allow each to dry completely before continuing"
    ],
    nudge: { text: "Toned Canvas or Gesso Panel handles acrylic without warping", label: "Better Option" }
  },
  "toned-charcoal": {
    verdict: "safe",
    headline: "Best combination for academic charcoal drawing",
    explanation: "Charcoal on toned paper is a <strong>centuries-old academic drawing technique</strong> taught in fine art schools worldwide. The mid-value ground eliminates the need to manually establish mid-tones, and the paper tooth grips charcoal powder perfectly. Add white chalk or conte for a complete three-value drawing system.",
    tips: [
      "Pair black charcoal with white conte or chalk for full dark-to-light tonal range",
      "Use a kneaded eraser to lift charcoal cleanly and reveal the toned paper as highlights",
      "Conte crayons adhere more permanently to toned paper than vine charcoal"
    ],
    nudge: null
  },
  "toned-graphite": {
    verdict: "safe",
    headline: "Toned paper elevates graphite pencil drawing",
    explanation: "Toned paper is an <strong>excellent surface for graphite pencil drawing</strong>. The mid-value background allows a three-value technique — dark graphite for shadows, the paper tone as mid-value, and white pencil or chalk for highlights — dramatically reducing rendering time compared to white paper.",
    tips: [
      "Use white charcoal pencil or white colored pencil to add bright highlight accents",
      "Warm tan toned paper suits portrait drawing; cool grey suits urban and still-life subjects",
      "Graphite grades HB to 4B give the best tonal range on toned paper surfaces"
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
        textureTag: "Hot Press (Smooth / Fine Surface) — minimal grain",
        behavior: "Thin sheet weight. Supports only 1–2 light pastel layers before tooth fills. Heavy pressure causes buckling or tearing. Best for rough practice sketches and quick thumbnails only.",
        blending: "Low",
        blendClass: "blend-low"
      },
      {
        range: "150 – 220 GSM",
        type: "Medium-weight Toned Drawing Paper (e.g. Canson Mi-Teintes)",
        textureTag: "Cold Press Toned Paper (Medium Rough Tooth) — textured side + smooth reverse",
        behavior: "Universal industry standard for pastel drawing. Holds 3–4 working layers as the cold press texture grips loose pigment dust cleanly without oversaturating.",
        blending: "Moderate",
        blendClass: "blend-mid"
      },
      {
        range: "250 – 350 GSM+",
        type: "Heavy-weight Pastel Boards / Sanded Sheets (e.g. Pastelmat, UArt)",
        textureTag: "Sanded / Industrial Coated Rough Tooth — Heavy Cold Press equivalent",
        behavior: "Premium-grade professional support for complex layering. Rugged sanded texture tolerates multi-layering, dry scrubbing, and solvent washes without warping.",
        blending: "High",
        blendClass: "blend-high"
      }
    ],
    techniques: [
      "<strong>The 30% Toned Value Rule:</strong> Let the original colour of your cold press toned paper act as a natural mid-tone across 30–40% of the composition. Don't block out the entire textured sheet with pastel pigment.",
      "<strong>Pastel Layering Strategy:</strong> Map your core structure with medium-dark values first, build rich shadow layers, then reserve your brightest highlights (pure white pastels) for the very final step. Blending lights into darks too early creates a chalky, muddy texture."
    ],
    pros: [
      "<strong>Fast Workflow:</strong> Pre-existing mid-tones on toned sheets cut total rendering and background filling time by nearly half.",
      "<strong>Vibrant Highlights:</strong> White and saturated pastel pigments pop intensely against grey, tan, or dark toned backgrounds."
    ],
    cons: [
      "<strong>Muddy Effects on Low GSM:</strong> Over-blending multiple pastel layers on thin hot press paper quickly results in dull, muddy colour.",
      "<strong>Colour Shift:</strong> The background tint subtly alters the optical tone of sheer pastel strokes (e.g. yellow pastel may read greenish on blue toned paper)."
    ],
    fixatives: "Low-to-medium GSM toned sheets (90–220 GSM) generate significant loose pigment dust — a light workable fixative spray between major layers is essential. Be aware that budget fixatives can darken toned paper and flatten highlights. Heavy 300+ GSM sanded pastel surfaces bypass the need for fixative entirely due to superior mechanical grip.",
    proTip: "Before starting your main artwork, create a <em>\"Value Test Strip\"</em> on a small scrap of the identical toned sheet. This shows you exactly how each pastel colour behaves and blends against that specific background shade.",
    nudge: { text: "Recommended: Strathmore 400 Series Toned Paper & Rembrandt Soft Pastels", label: "Shop Supplies" }
  },
  "toned-watercolor": {
    verdict: "caution",
    headline: "Toned ground kills watercolor transparency",
    explanation: "Watercolor painting depends entirely on the <strong>white of the paper to create luminosity and transparency</strong>. A toned or coloured ground eliminates this — light washes appear muddy and the characteristic glow of watercolor is lost. Works only for opaque, atmospheric mixed-media studies.",
    tips: [
      "Use opaque white gouache for light areas rather than relying on bare paper",
      "Toned paper works for earthy, low-key watercolor studies where luminosity isn't the goal",
      "Treat toned paper as a mixed media surface — combine with ink, gouache, or white gel pen"
    ],
    nudge: { text: "Cold Press Watercolor Paper (300 GSM) delivers true watercolor luminosity", label: "Better Surface" }
  },

  // ════════════════════════════════════════════════════════
  // SMOOTH PAPER — hot press, Bristol, best for ink & graphite
  // ════════════════════════════════════════════════════════
  "smooth-oil": {
    verdict: "avoid",
    headline: "Oil paint will acid-burn smooth paper",
    explanation: "Oil paint's acidic drying oils (linseed, poppy, walnut) penetrate and destroy smooth paper fibers — causing <strong>grease bleed-through, acid burn, yellowing, and structural decay</strong> within months. Smooth hot press or Bristol paper has zero archival tolerance for oil paint media.",
    tips: [
      "Never use oil paint on any unprimed or unprotected paper surface",
      "Apply 3+ coats of oil-based gesso if you absolutely require a paper support for oils",
      "Use stretched canvas, gesso panel, or dedicated oil painting paper instead"
    ],
    nudge: { text: "Canvas or Gesso-Primed Panel are the archival standard for oil painting", label: "Use Canvas" }
  },
  "smooth-acrylic": {
    verdict: "caution",
    headline: "Hot press paper warps and resists acrylic",
    explanation: "Hot press and <strong>Bristol paper are not sized or coated for acrylic paint</strong>. Water content causes immediate buckling and warping, and the hard, non-porous surface provides poor long-term paint adhesion. Suitable for thin, dry acrylic studies only.",
    tips: [
      "Apply a thin gesso coat first to improve acrylic paint adhesion",
      "Keep layers very thin and dry — avoid adding any water to the paint",
      "Tape all edges firmly to a drawing board before painting to control buckling"
    ],
    nudge: { text: "Mixed Media Paper (200–300 GSM) handles acrylic without warping", label: "Better Surface" }
  },
  "smooth-charcoal": {
    verdict: "caution",
    headline: "Hot press paper is too smooth for charcoal",
    explanation: "Charcoal requires a surface with distinct <strong>tooth (surface grain)</strong> to mechanically grip powdered pigment. Smooth hot press or Bristol paper offers almost no tooth — charcoal slides and smears rather than bonding, making controlled drawing very difficult.",
    tips: [
      "Use compressed charcoal — it grips smoother surfaces better than vine charcoal",
      "Apply only the lightest pressure and fix immediately with workable fixative",
      "Cold press textured paper or toned drawing paper gives far better charcoal results"
    ],
    nudge: { text: "Textured Cold Press Paper provides the tooth charcoal needs to grip", label: "Better Surface" }
  },
  "smooth-graphite": {
    verdict: "safe",
    headline: "Best surface for photorealistic graphite drawing",
    explanation: "Hot press and Bristol smooth paper are the <strong>professional standard for graphite pencil drawing</strong>. The hard, dense surface allows ultra-fine shading, seamless blending, and hyper-realistic pencil rendering. Plate finish Bristol is particularly prized for its mirror-smooth drawing surface.",
    tips: [
      "Plate finish Bristol gives the smoothest possible surface for photorealistic pencil work",
      "Smooth paper withstands heavy erasing without pilling — ideal for detailed corrections",
      "Use a blending stump or tortillon for seamless, gradual tonal transitions"
    ],
    nudge: null
  },
  "smooth-softpastel": {
    verdict: "avoid",
    headline: "Smooth paper cannot grip soft pastel pigment",
    explanation: "Soft pastel requires significant surface tooth to mechanically trap powder pigment. <strong>Smooth hot press or Bristol paper has virtually no tooth</strong> — pastel slides off the surface without bonding and the tooth fills completely after a single light layer. Not viable for pastel work.",
    tips: [
      "Apply a dedicated pastel primer or pumice gel coat to create workable tooth",
      "Even with primer, the working capacity is far less than cold press toned or pastel paper",
      "Use cold press toned paper (150–220 GSM) for the best soft pastel drawing results"
    ],
    nudge: { text: "Toned Paper (Cold Press, 150–220 GSM) is purpose-built for soft pastel", label: "Use Toned Paper" }
  },
  "smooth-watercolor": {
    verdict: "caution",
    headline: "Hot press limits watercolor — fine detail styles only",
    explanation: "Hot press smooth watercolor paper is technically viable but highly limiting. <strong>Wet-on-wet blending is very difficult</strong> on smooth paper and tide marks form easily. It suits flat graphic washes, precise botanical illustration, and line-and-wash styles — but not expressive or loose watercolor painting.",
    tips: [
      "Use dry-brush technique only — minimal water gives the best control on hot press paper",
      "Hot press is ideal for detailed botanical watercolor illustration and fine linework",
      "For loose, expressive watercolor washes use cold press 300 GSM watercolor paper"
    ],
    nudge: { text: "Cold Press Watercolor Paper (300 GSM) is better for expressive watercolor", label: "Better Surface" }
  },

  // ════════════════════════════════════════════════════════
  // TEXTURED PAPER — cold press, rough, best for watercolor & pastel
  // ════════════════════════════════════════════════════════
  "textured-oil": {
    verdict: "caution",
    headline: "Oil paint degrades textured paper over time",
    explanation: "Even heavy cold press or rough watercolor paper (300 GSM) will eventually be broken down by <strong>oil paint's acidic drying oils</strong>. Fine for practice studies and plein air sketches, but not suitable for archival gallery-quality oil painting.",
    tips: [
      "Apply 2–3 coats of acrylic gesso before oil painting on textured paper",
      "Use dedicated oil painting paper (acid-treated and oil-sized) for paper-based oil work",
      "Label all paper-based oil studies as non-archival practice works"
    ],
    nudge: { text: "Stretched Canvas or Gesso-Primed Panel is the archival standard for oil paint", label: "Use Canvas" }
  },
  "textured-acrylic": {
    verdict: "safe",
    headline: "Cold press textured paper handles acrylic well",
    explanation: "<strong>Cold press or rough textured paper at 200–300 GSM</strong> is an excellent surface for acrylic paint studies and mixed media. The weight resists warping, and the paper texture creates beautiful broken-colour and dry-brush effects that cannot be replicated on smooth surfaces.",
    tips: [
      "Tape or clip the paper to a rigid board for added stability with wet acrylic layers",
      "Cold press texture creates stunning broken-colour effects with dry-brush technique",
      "Ideal for mixed media combining acrylic paint with ink, graphite, or watercolor"
    ],
    nudge: null
  },
  "textured-charcoal": {
    verdict: "safe",
    headline: "Textured cold press paper — ideal for charcoal drawing",
    explanation: "Cold press textured drawing paper is one of the <strong>best surfaces for charcoal</strong>. The pronounced paper tooth grips charcoal powder firmly, supports extensive blending, and allows multiple