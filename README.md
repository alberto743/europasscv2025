# europasscv2025

**Unofficial LaTeX class for the 2025 Europass CV ('classic' template)**

## Overview

`europasscv2025` is an unofficial LaTeX implementation of the Europass CV,
the standard model for curriculum vitae recommended by the European Commission
and widely used across the European Union and beyond.

The Europass CV has gone through several major revisions since its introduction.
The original European CV was launched in 2002 and rebranded as Europass CV in
2004. In 2013 a major visual redesign introduced a neater, more compact layout —
this is the version implemented by the
[europasscv](https://ctan.org/pkg/europasscv) package. In 2020 the European
Commission launched a new online Europass platform with an integrated CV editor,
introducing multiple new templates with a significantly different visual identity.
The current 2025 version of the platform offers a further refined set of
templates, but no LaTeX implementation existed for any of the post-2020 layouts.

`europasscv2025` fills this gap. It implements the four designs of the 2025
Europass CV editor, as available on the
[official Europass website](https://europa.eu/europass).

This class is inspired by [europasscv](https://ctan.org/pkg/europasscv) by
Giacomo Mazzamuto, which remains the reference implementation for the 2013
layout. However, `europasscv2025` is an entirely independent reimplementation:
**the API is in no way backwards-compatible or interchangeable with
`europasscv`**.

## Features

- The four designs of the editor: `design-1` (header across the page, the default), `design-2` (side column with a
  timeline), `design-3` (framed page) and `design-4` (section titles in the left margin); designs 2 to 4 need LuaLaTeX
- Seven colour schemes (`color-default`, `color-darkblue`, `color-blue`, `color-darkgreen`, `color-green`,
  `color-darkviolet`, `color-violet`) and three text sizes (`size-small`, `size-medium`, `size-large`)
- Labels, section titles, countries, nationalities, languages and business sectors in 26 languages, in the words of the
  web editor (made by `maintainer/fetch_locale.py`, Python 3, standard library only)
- A round profile picture (design 1), and optional bibliography support via `europasscv2025-bibliography.sty`
  (`biblatex` and `biber`)
- pdfLaTeX, XeLaTeX and LuaLaTeX for design 1

## Download and installation

[CTAN](https://ctan.org/pkg/europasscv2025) distributes the original class by Lorenzo Calisti. For version 0.2, clone
this repository, run `make images`, and keep the class, the `.sty`, `locale/`, `colors/`, `designs/` and the logo PDFs
next to your CV or in your TeX tree.

## How to use

Run `make documentation` and read `europasscv2025.pdf` for all commands and options. A short example:

```latex
\documentclass[english,design-2,color-darkblue]{europasscv2025}
\begin{document}
  \begin{ecvinfo}
    \ecvname{Katie Smith}
    \ecvemail{smith@example.com}
  \end{ecvinfo}

  \ecvsection{\ecvtitle{work-experience}}
  \ecventry{
    title={Software engineer},
    organization={Sample Company},
    date={2020 -- \ecvcurrent},
    description={\begin{itemize}\item Back-end services.\end{itemize}}
  }
\end{document}
```

### Changes from 0.1

`\ecvaddress` and `\ecvphone` now take the parts of an address and the kind of a number, so documents written for 0.1
must be changed: `\ecvaddress{Home}{street}{code}{city}{country}` and `\ecvphone[home]{Home}{number}`. See
[CHANGELOG.md](CHANGELOG.md).

## Building

```bash
make                    # logos, sample photo, manual and examples (XeLaTeX)
make ENGINE=lualatex    # the same with LuaLaTeX; ENGINE=pdflatex also works
make images             # the logos and the sample photo only
make documentation      # the manual
make examples           # the examples
make package            # the archive for CTAN
make distclean          # remove auxiliary files
make clean              # remove auxiliary files and what make made
```

You need a recent TeX Live with `latexmk`, and either **Inkscape** or **rsvg-convert** (librsvg) for the SVG files;
`make package` also needs `zip`.

## Authors

- Lorenzo Calisti, original author
- Alberto Previti, <alberto743@tutamail.com>, version 0.2

## Contributing

Contributions are welcome: bug reports and feature requests as issues on GitHub, and new languages as pull requests (see
the section on languages in the manual).

## The Europass logo

Upstream ships a vector drawing of the logo, `europass_logo.svg`, which the class uses; its licence status is upstream's
and is not checked here. The logo the web editor puts on its PDFs (`europass-logo-purple.png`) is not shipped: the
Commission's legal notice excludes logos and names from its free reuse policy. If that file is next to the document or
in the TeX tree, the class uses it, for your own use. Use the option `nologo` for a CV that you give to others. The
locale files are (c) European Union, reused under CC BY 4.0, as their headers say.

## License

This material is subject to the [LaTeX Project Public License Version 1.3c](https://www.latex-project.org/lppl/).

## Acknowledgements

Special thanks to Giacomo Mazzamuto for the [europasscv](https://ctan.org/pkg/europasscv) package, which served as inspiration for this project.
