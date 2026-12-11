#!/usr/bin/env python3
"""Make locale/ecv_<language>.def from the translations of the Europass web editor.

    python3 maintainer/fetch_locale.py en [--from=translations.json] [--out=locale]

Without --from the translations of the language are downloaded (one request) from europa.eu. The files hold the
labels of the PDF (the web editor's own words), the titles of the sections, and the names of countries,
nationalities, languages and business sectors, so that a CV in any language of the editor reads as the editor's PDF.
The texts are (c) European Union, reused under the Commission's reuse policy (CC BY 4.0).

Pause at least 4 seconds between languages: a loop over all of them is `for l in ...; do ...; sleep 4; done`.
Only the standard library is used.
"""
import json
import re
import sys
import urllib.request

NAMES = {
    "en": "english", "bg": "bulgarian", "hr": "croatian", "cs": "czech", "da": "danish", "nl": "dutch", "et": "estonian",
    "fi": "finnish", "fr": "french", "de": "german", "el": "greek", "hu": "hungarian", "is": "icelandic", "ga": "irish",
    "it": "italian", "lv": "latvian", "lt": "lithuanian", "mk": "macedonian", "mt": "maltese", "no": "norwegian",
    "pl": "polish", "pt": "portuguese", "ro": "romanian", "sr": "serbian", "sk": "slovak", "sl": "slovenian",
    "es": "spanish", "sv": "swedish", "tr": "turkish", "uk": "ukrainian", "me": "montenegrin",
}
T1 = "compact-cv-editor.templates.one."
C = "cv.templates.common."
CE = "compact-cv-editor.cv-data-editor."

# label key of the class -> keys of the translations (the first present one counts)
LABELS = {
    "dob": [f"{T1}personal-information.birthdate"], "gender": [f"{T1}personal-information.gender"],
    "nationality": [f"{T1}personal-information.nationality"],
    "phone": [f"{CE}personal-information.edit-form.phone-number-label"], "email": [f"{T1}personal-information.emails"],
    "personal-website": ["profile.personal-information.label.website"], "website": [f"{C}work-experience.website"],
    "address": ["profile.personal-information.label.address", f"{T1}personal-information.addresses"],
    "home": [f"{T1}personal-information.home"], "work": [f"{T1}personal-information.work"],
    "mobile": [f"{T1}personal-information.mobile"], "other": [f"{T1}personal-information.other"],
    "gender-male": ["profile.personal-information.sex.male"], "gender-female": ["profile.personal-information.sex.female"],
    "gender-other": ["profile.personal-information.sex.other"],
    "gender-do_not_indicate": ["profile.personal-information.sex.do_not_indicate"],
    "facebook": ["profile.personal-information.social-media-type.facebook", f"{T1}personal-information.facebook"], "twitter": ["profile.personal-information.social-media-type.twitter", f"{T1}personal-information.twitter"],
    "instagram": ["profile.personal-information.social-media-type.instagram", f"{T1}personal-information.instagram"], "linkedin": ["profile.personal-information.social-media-type.linkedin", f"{T1}personal-information.linkedin"],
    "youtube": ["profile.personal-information.social-media-type.youtube", f"{T1}personal-information.youtube"], "pinterest": ["profile.personal-information.social-media-type.pinterest", f"{T1}personal-information.pinterest"],
    "tumblr": ["profile.personal-information.social-media-type.tumblr", f"{T1}personal-information.tumblr"],
    "department@alt": ["profile.work-experience.view.name-unit-department"],
    "business-sector@alt": ["profile.work-experience.view.business-sector"],
    "city": ["profile.personal-information.label.city"], "country": ["profile.personal-information.label.country"],
    "mothertongue": [f"{T1}language-skills.native-language-label"],
    "otherlanguages": [f"{T1}language-skills.otherLanguage-label-plural"],
    "understanding": [f"{T1}language-skills.table.understanding"], "speaking": [f"{T1}language-skills.table.speaking"],
    "writing": [f"{T1}language-skills.table.writing"], "listening": [f"{T1}language-skills.table.listening"],
    "reading": [f"{T1}language-skills.table.reading"], "spokenproduction": [f"{T1}language-skills.table.spoken-production"],
    "spokeninteraction": [f"{T1}language-skills.table.spoken-interaction"],
    "cefrlevels": ["profile.language.note", f"{T1}language-skills.language-note"],
    "drivinglicence": ["profile.driving-licence.title", f"{T1}driving-licence.driving-licence"],
    "current": ["profile.work-experience.current", "global.edit-form.current"], "link": [f"{T1}common.link"], "links": [f"{T1}common.links"],
    "business-sector": [f"{C}work-experience.business-sector"], "department": [f"{C}work-experience.department"],
    "final-grade": [f"{C}education-training.final-grade"], "eqf-level": [f"{C}education-training.eqf-level"],
    "eqf": ["courses.eqf-level"], "thesis": [f"{C}education-training.thesis"],
    "field-of-study": [f"{C}education-training.field-of-study"], "credits": [f"{C}education-training.credit-number"],
    "credit-type": [f"{C}education-training.credit-type"], "authors": [f"{T1}publications.author"],
    "journal": [f"{T1}publications.journal-reference"], "publisher": [f"{T1}publications.publisher"],
    "volume": [f"{T1}publications.volume-pages"], "reference": [f"{T1}publications.reference"],
    "mode-of-learning": [f"{C}certifications.modeOfLearning"], "name": [f"{T1}recommendation.name"],
    "contact": ["compact-cv-editor.templates.legacy-two.contact-title"],
    "awarding-institution": ["compact-cv-editor.templates.legacy-four.honour-award.institution"],
    "email@alt": [f"{C}personal-information.email"], "phone@alt": [f"{C}personal-information.phone"],
    "referee-email": [f"{C}recommendation.email"], "referee-phone": [f"{C}recommendation.phone"],
    "page": [f"{T1}footer.page"],
    "licence-motorbikes": ["compact-cv-editor.templates.legacy-four.driving-licence.motorbikes"],
    "licence-cars": ["compact-cv-editor.templates.legacy-four.driving-licence.cars"],
    "licence-trucks": ["compact-cv-editor.templates.legacy-four.driving-licence.trucks"],
    "licence-others": ["compact-cv-editor.templates.legacy-four.driving-licence.others"],
}
# What the editor's PDF does not translate, though the translations have a word: the label stays English
UNTRANSLATED = {("el", "link"), ("ga", "link"), ("mt", "link")}
# Section titles the editor takes from other keys than profile.<section>.title
TITLE_KEYS = {"language": ["wizard.step.personal-skills.language.title"], "membership": ["profile.membership.title-sign"]}
for m in ["blended", "hybrid", "online", "presential", "projectBased", "researchLabBased", "workBased"]:
    LABELS[f"learning-{m.lower()}"] = [f"{T1}certifications.learningMode.{m}"]
SECTIONS = ["work-experience", "education-training", "language", "profile-skills", "driving-licence", "publication",
            "honour-award", "projects", "volunteering", "membership", "social-or-political-activity", "creative-works",
            "hobbies-interests", "certifications", "recommendation"]

# JavaScript's \s and trim() also take the byte order mark; Python's do not
SPACE = "\\s\ufeff"
TEX_ESCAPES = {"\\": "\\textbackslash{}", "^": "\\textasciicircum{}", "~": "\\textasciitilde{}", '"': "\\textquotedbl{}"}


def tex(s):
    return re.sub(r'[\\{}$&#^_%~"]', lambda m: TEX_ESCAPES.get(m.group(0), "\\" + m.group(0)), str(s))


def clean(s):
    return tex(re.sub(f"[{SPACE}]*:$", "", str(s)).strip().strip("\ufeff").strip())


def main(argv):
    args = [a for a in argv if not a.startswith("--")]

    def opt(name, default=None):
        for a in argv:
            if a.startswith(f"--{name}="):
                return a[len(name) + 3:]
        return default

    code = args[0] if args else None
    if code not in NAMES:
        sys.exit(f"usage: python3 maintainer/fetch_locale.py {'|'.join(NAMES)} [--from=translations.json] [--out=locale]")
    source = opt("from")
    if source:
        with open(source, encoding="utf-8") as f:
            t = json.load(f)
    else:
        with urllib.request.urlopen(f"https://europa.eu/europass/eportfolio/api/translations?lang={code}") as r:
            t = json.load(r)

    lines = []

    def define(kind, key, value):
        if value is not None:
            lines.append(f"\\csdef{{ecv@{kind}@{key}}}{{{value}}}")

    for key, candidates in LABELS.items():
        v = next((t[k] for k in candidates if isinstance(t.get(k), str)), None)
        if (code, key) in UNTRANSLATED:
            v = "Link"
        if v is None:
            print(f'{code}: no translation for label "{key}"', file=sys.stderr)
        define("label", key, None if v is None else clean(v))
    for s in SECTIONS:
        v = next((t[k] for k in TITLE_KEYS.get(s, []) if k in t), None) \
            or (t.get("profile.education-training.title-and") if s == "education-training" else None) \
            or t.get(f"profile.{s}.title") or t.get(f"{CE}section-titles.{s}")
        if v is None:
            print(f'{code}: no title for section "{s}"', file=sys.stderr)
        define("title", s, None if v is None else clean(v))
    define("title", "about-me", clean(t.get("profile.personal-information.edit-form.personalDescription")
                                      or t.get(f"{T1}personal-information.about-me") or "About me"))
    for n in range(1, 9):
        define("eqf", n, clean(t[f"global.esco.eqfs.{n}"]) if f"global.esco.eqfs.{n}" in t else None)
    define("title", "conference-seminar", clean(t.get("profile.conference-seminar.title") or "Conferences and seminars"))
    for k, v in t.items():
        m = re.fullmatch(r"job-opportunities\.job-details\.nace\.([A-U])", k)
        if m:
            define("nace", m.group(1), clean(v))
            continue
        m = re.fullmatch(r"global\.country\.([a-z]{2})", k)
        if m:
            define("country", m.group(1), clean(v))
            continue
        m = re.fullmatch(r"global\.nationality\.([a-z]{2})", k)
        if m:
            define("nationality", m.group(1), clean(v))
            continue
        m = re.fullmatch(r"global\.language\.([a-z]{3})", k)
        if m:
            define("language", m.group(1), clean(v))

    name = NAMES[code]
    header = f"""% ecv_{name}.def
% {name[0].upper()}{name[1:]} language definition: labels of the PDF, titles of the sections, and the names of
% countries, nationalities, languages and business sectors, as the Europass web editor words them.
% Made by maintainer/fetch_locale.py; the texts are (c) European Union, reused under the Commission's reuse policy (CC BY 4.0).
%
% This work may be distributed and/or modified under the conditions of
% the LaTeX Project Public License, either version 1.3 of this license
% or (at your option) any later version.
% The latest version of this license is in
%   https://www.latex-project.org/lppl.txt
% and version 1.3c or later is part of all distributions of LaTeX
% version 2008 or later.
%
\\ProvidesFile{{ecv_{name}.def}}[Europass labels in {name}]
%
"""
    out = f"{opt('out', 'locale')}/ecv_{name}.def"
    with open(out, "w", encoding="utf-8") as f:
        f.write(header + "\n".join(sorted(lines)) + "\n")
    print(f"{out}: {len(lines)} definitions")


if __name__ == "__main__":
    main(sys.argv[1:])
