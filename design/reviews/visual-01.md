# Visual review 01 — 2026-12-12

## Verified evidence
CI run 49009143740, job 150743791464, commit 4b7c42b843ca9683286a9c067b70178f0eaeb6da, artifact 16630704817. ZIP SHA-256 36910c3fa82c8dca0e58d16b194a877e8ed827c490bee9faf21628ad05664acc independently computed on downloaded ZIP; matches GitHub digest. ZIP contains lock, PDF, four PNGs, metadata. Typst 0.14.2 (b33de9de), PDF 1.7, 4 pages, 170 × 235 mm, four 964 × 1333 PNGs. Inspected contact sheet of all four actual rendered leaves and extracted PDF text. CI structure checks passed. No obvious clipped prose or missing glyphs at contact-sheet scale; fine-grained print QA remains pending.

## Findings
- Overall: clean proof, but relatively sparse (large empty lower area) and generic compared to the user's admired references. Body too small, decoration too timid; titles need stronger hierarchy. Preserve large readable diagrams, saturated palette, cream paper, editorial footer only in proof.
- P004: readable diagram and dotted store association; edge-label positioning weak.
- P012: diamond readable, root/antecedent distinction present; does not need structural change at this stage.
- P021: explicit channel renewal should be stated in label; differing sources should not use unrelated semantic colors merely for identity (A/B label distinguishes them).
- P026: reuse label crosses diagonal arrow; move it clear; failure caption should not imply existing valid output retrieval necessarily fails or every path is executable.
- Original references/cover not rediscovered or committed in this iteration. No title page added.

## Refinement 02 (unrendered at commit)
Increase body from 11 to 12.5 pt, leading and paragraph spacing, larger title and caption, doubled heading rule, framed initial, Roman proposition numerals. Maintain exact stable IDs in proof footer and existing page-count/ID checks. Adjust P004 and P026 edge labels and P021 update label/source color. These are delegated prototype visual decisions, not user approval or historical claims. Need CI re-run and compare all four page renders; if overflow, adjust deliberately rather than remove content. More ambitious ornament, visual rhythm, historically researched material and cover still required before human QA.
