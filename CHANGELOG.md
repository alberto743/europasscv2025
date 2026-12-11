# Unreleased

- Designs: the options design-1 to design-4 set the layout of the four designs of the web editor (the grey header; the grey side column with a timeline; the framed page; the section titles in the left margin); designs 2 to 4 need LuaLaTeX, and take the colour schemes, the sizes and the logo options
- New entry keys (city, country, plain, person, role, block), `\ecvphone[kind]`, `\ecvsocial[type]`, and the labels the other designs use
- Locale files: the labels, titles, countries, nationalities, languages and business sectors of the web editor in 26 languages, made by maintainer/fetch_locale.py (Python, standard library only)

- Fonts: when Helvetica is not installed (XeLaTeX, LuaLaTeX), use the free font with the same character widths (TeX Gyre Heros, Nimbus Sans, Liberation Sans, Arimo); new options font-opensans and font-carlito
- Makefile: convert the SVG files with rsvg-convert when Inkscape is missing

# Version 0.1 2026-05-20

- Initial release