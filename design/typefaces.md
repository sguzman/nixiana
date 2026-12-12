# Historical typeface dossier — B pilot

English historical target: Caxton 6:120B as attested in Morgan catalog L10; likely vernacular bâtarde class, not interchangeable with all Gothic fonts. Need exact leaf comparison and source-backed digital revival. No release font approved.

Selected experimental proxy: Missaali 2.0, Tommi Syrjänen, based on Bartholomew Ghotan's 1480s textura for liturgical printing, https://ctan.org/pkg/missaali and https://www.ctan.org/tex-archive/fonts/missaali. Font SIL OFL; TeX support separately LPPL. Pinned nixpkgs tlpdb.nix at b6018f87da91d19d0ab4cf979885689b469cdd41 contains missaali revision 61719, version 2.0, fixed sha512.run 552f53302060b3f4c764a669feea4fe1dbadfa3abf53c226f9fde2d0e876bc8992ff2dbd4be6cd3e261ab0e01ed4d1ad2b5a38c2cfb780c4fc099a79ae52b46f. CI must confirm package resolution, font discovery, PDF embedding and actual glyph legibility; no font binaries stored in repository. Text fallback disabled in prototype; missing glyphs must be corrected. Missaali not a Caxton replica; formal liturgical textura is a substantial stylistic mismatch for vernacular English, acceptable only as experimental comparator.

Other research: George Williams Bastarda listed OFL 1.1 by https://xn--schriftgieerei-9fb.de/lizenzen/ (source font archive/license and historical models still to verify). ANRT Gotico-Antiqua research program https://anrt-nancy.fr/en/projets/gotico-antiqua-proto-roman-hybrid/ documents OFL revivals from fifteenth-century Germany/Italy/France; potential locale-specific comparanda, not automatic English substitute. UnifrakturMaguntia rejected as default: source https://unifraktur.sourceforge.net/maguntia.html traces it to a 1901 Fraktur design. Fraktur does not equal late fifteenth-century bâtarde. Rotunda/Schwabacher research remains open for other editions.

No typography-specific transformations (long s, abbreviation ligatures, historical glyph substitutions) approved yet; must preserve reading text and document all mapping rules.

## CI packaging correction
First B run 49019012667 and A regression run 49019012629 both failed during evaluation: `pkgs.texlive.missaali` is a legacy `{ pkgs = ...; }` set. Inspected pinned `pkgs/tools/typesetting/tex/texlive/default.nix`: `pkgs = tl`, and `toTLPkgList` explicitly identifies `drv.tex` as run output. Use `pkgs.texlive.pkgs.missaali.tex` for font discovery/compilation. This is a source-backed correction, not a confirmed font discovery or compilation result.

CI run 49019127544 passed. pdffonts confirms embedded Unicode-mapped Missaali Regular and Libertinus Serif subsets. Actual preview shows strong textura character; English-specific type mismatch remains. No final font approval.

2026-12-12: user explicitly praised Missaali in the rendered B proof. Keep as approved visual baseline; do not substitute without a meaningful comparison. This approval is aesthetic, not evidence that Ghotan textura exactly matches Caxton's vernacular bâtarde.
