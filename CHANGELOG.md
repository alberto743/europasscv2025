# Unreleased

- Designs: the options design-1 to design-4 set the layout of the four designs of the web editor (the grey header; the grey side column with a timeline; the framed page; the section titles in the left margin); designs 2 to 4 need LuaLaTeX, and take the colour schemes, the sizes and the logo options
- New entry keys (city, country, plain, person, role, block), `\ecvphone[kind]`, `\ecvsocial[type]`, and the labels the other designs use
- Locale files: the labels, titles, countries, nationalities, languages and business sectors of the web editor in 26 languages, made by maintainer/fetch_locale.py (Python, standard library only)

- Design 1 colours as in the web editor: only the header, the rules, the markers and the shaded language rows take the colour scheme (new keys headrule, rule, marker, rowtint, work); the text colours are the same in every scheme; the dark schemes use a white logo (europass_logo_white.svg)
- Design 1 layout: the items of the details line wrap whole, a heading or a work title is not left alone at the foot of a page, the text runs down to 16 pt above the page edge, and the headings keep their place when they carry accents
- Fonts: when Helvetica is not installed (XeLaTeX, LuaLaTeX), use the free font with the same character widths (TeX Gyre Heros, Nimbus Sans, Liberation Sans, Arimo); new options font-opensans and font-carlito
- Makefile: convert the SVG files with rsvg-convert when Inkscape is missing

# Version 0.1 2026-05-20

- Initial release