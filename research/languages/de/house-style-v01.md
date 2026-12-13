# German editorial house style v0.1 — Nürnberg c.1495

Status: experimental authored historical register, not a diplomatic transcription or specialist authentication. Primary regional baseline: Georg Alt's German Chronicle (1493). Secondary technical comparator: Widmann (Leipzig, 1489); regional differences explicitly retained.

## Construction and spelling decisions
- Use vnd, nit, sunder, darumb, werck, tayl as house variants, not claims of universal period usage. Chronicle transcription pages 001–003 support forms (DE01–09).
- Headings use Von/Vom plus topic (DE20). Start with a short claim, then example, diagram and qualification; this organization is inherited from Nixiana, not claimed as the historical source's structure.
- Conditional so ... so ... is supported by Chronicle 002 (https://de.wikisource.org/wiki/Die_Schedelsche_Weltchronik_(deutsch):002), and concession wiewol ... yedoch by 004 (https://de.wikisource.org/wiki/Die_Schedelsche_Weltchronik_(deutsch):004). These are observations of transcribed language; individual authored clauses are not attestations.
- Chronicle 006 (https://de.wikisource.org/wiki/Die_Schedelsche_Weltchronik_(deutsch):006) supports the gemacht/werck construction and separation of negation and contrast. Chronicle 003 shows gegenlawff as a movement term; it is not proof of the proposed channel sense of lauff.
- Use readable editorial punctuation and normalize superscript umlaut transcription to Unicode umlauts; no arbitrary replacement of every u with v. Long s and ligatures should be handled by tested font shaping or explicit reversible typography mapping, not semantic source corruption. Lowercase common nouns provisionally; no claim of consistent historical capitalization.
- Keep modern source glosses in metadata; never substitute a historical metaphor for exact Nix semantics. Avoid automatic fallback language and equivocation between local build and realization, dependency and reference, name and identity.
- The term statt der wercke is provisional and ambiguous; explicitly define it as collection of available store objects. Do not infer historical computing usage or assert that statt meant a Nix store. Reconsider before final edition. Likewise abschrift and lauff are unverified editorial candidates.
- Distinguish attested word form, adapted historical sense, and unattested composition. Inflected forms, modal syntax and technical collocations need further evidence. Do not import theological meaning from the Chronicle.

## Technical witness
https://www.loc.gov/item/49038907/ identifies Widmann's 1489 edition. https://link.springer.com/chapter/10.1007/978-3-032-28419-8_4 discusses 1482–83 Wagner and 1489 Widmann. Catalog and scholarly descriptions are not direct printed-leaf inspection. No primary arithmetic scan checked this iteration.

## Gates
Four pilot drafts, independent modern back-gloss and source comparison, localized diagram labels, actual Schwabacher rendering and text extraction, historical review. P004 first; P012/P021/P026 follow. English immutable reference; 1847 and V02–VI parked.
