# Historical I–III extraction diagnostic

Run 49024691504 rejected P018 paragraph 3. Diagnostic retry 49024930181 exposed the exact text: "influ\u00adences" (actual U+00AD discretionary soft hyphen), where source has "influences". The logged context shows the entire paragraph contiguously apart from that formatting character. No evidence of omission in this diagnostic. A run 49024930213 passed.

Correct normalization to strip U+00AD after NFKC, preserving all other punctuation, including literal ASCII hyphens. Do not relax substring completeness, case/whitespace policy or missing paragraph failure. This is a narrowly justified extraction correction, not a layout correction. Re-run historical CI and inspect actual I–III PDF before claiming success.
