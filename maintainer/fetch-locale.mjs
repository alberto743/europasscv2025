#!/usr/bin/env node
/**
 * Make locale/ecv_<language>.def from the translations of the Europass web editor.
 *
 *   node maintainer/fetch-locale.mjs en [--from=translations.json] [--out=locale]
 *
 * Without --from the translations of the language are downloaded (one request) from europa.eu. The files hold the
 * labels of the PDF (the web editor's own words), the titles of the sections, and the names of countries,
 * nationalities, languages and business sectors, so that a CV in any language of the editor reads as the editor's PDF.
 * The texts are (c) European Union, reused under the Commission's reuse policy (CC BY 4.0).
 *
 * Pause at least 4 seconds between languages: a loop over all of them is `for l in ...; do ...; sleep 4; done`.
 */
import { readFileSync, writeFileSync } from "node:fs";

const NAMES = { en: "english", bg: "bulgarian", hr: "croatian", cs: "czech", da: "danish", nl: "dutch", et: "estonian", fi: "finnish", fr: "french", de: "german", el: "greek", hu: "hungarian", is: "icelandic", ga: "irish", it: "italian", lv: "latvian", lt: "lithuanian", mk: "macedonian", mt: "maltese", no: "norwegian", pl: "polish", pt: "portuguese", ro: "romanian", sr: "serbian", sk: "slovak", sl: "slovenian", es: "spanish", sv: "swedish", tr: "turkish", uk: "ukrainian", me: "montenegrin" };
const T1 = "compact-cv-editor.templates.one.";
const C = "cv.templates.common.";
const CE = "compact-cv-editor.cv-data-editor.";
/** label key of the class -> key of the translations (a list: the first present one counts). */
const LABELS = {
  dob: [`${T1}personal-information.birthdate`], gender: [`${T1}personal-information.gender`], nationality: [`${T1}personal-information.nationality`],
  phone: [`${CE}personal-information.edit-form.phone-number-label`], email: [`${T1}personal-information.emails`], website: [`${T1}personal-information.website`],
  address: ["profile.personal-information.label.address", `${T1}personal-information.addresses`], home: [`${T1}personal-information.home`], work: [`${T1}personal-information.work`], mobile: [`${T1}personal-information.mobile`],
  other: [`${T1}personal-information.other`], "gender-male": ["profile.personal-information.sex.male"], "gender-female": ["profile.personal-information.sex.female"],
  "gender-other": ["profile.personal-information.sex.other"], "gender-do_not_indicate": ["profile.personal-information.sex.do_not_indicate"],
  facebook: [`${T1}personal-information.facebook`], twitter: [`${T1}personal-information.twitter`], instagram: [`${T1}personal-information.instagram`],
  linkedin: [`${T1}personal-information.linkedin`], youtube: [`${T1}personal-information.youtube`], pinterest: [`${T1}personal-information.pinterest`], tumblr: [`${T1}personal-information.tumblr`],
  "department@alt": ["profile.work-experience.view.name-unit-department"], "business-sector@alt": ["profile.work-experience.view.business-sector"],
  city: ["profile.personal-information.label.city"], country: ["profile.personal-information.label.country"],
  mothertongue: [`${T1}language-skills.native-language-label`], otherlanguages: [`${T1}language-skills.otherLanguage-label-plural`],
  understanding: [`${T1}language-skills.table.understanding`], speaking: [`${T1}language-skills.table.speaking`], writing: [`${T1}language-skills.table.writing`],
  listening: [`${T1}language-skills.table.listening`], reading: [`${T1}language-skills.table.reading`], spokenproduction: [`${T1}language-skills.table.spoken-production`],
  spokeninteraction: [`${T1}language-skills.table.spoken-interaction`], cefrlevels: ["profile.language.note", `${T1}language-skills.language-note`],
  drivinglicence: ["profile.driving-licence.title", `${T1}driving-licence.driving-licence`], current: ["global.edit-form.current"], link: [`${T1}common.link`], links: [`${T1}common.links`],
  "business-sector": [`${C}work-experience.business-sector`], department: [`${C}work-experience.department`], "final-grade": [`${C}education-training.final-grade`],
  "eqf-level": [`${C}education-training.eqf-level`], eqf: ["courses.eqf-level"], thesis: [`${C}education-training.thesis`], "field-of-study": [`${C}education-training.field-of-study`],
  credits: [`${C}education-training.credit-number`], "credit-type": [`${C}education-training.credit-type`], authors: [`${T1}publications.author`], journal: [`${T1}publications.journal-reference`],
  publisher: [`${T1}publications.publisher`], volume: [`${T1}publications.volume-pages`], reference: [`${T1}publications.reference`], "mode-of-learning": [`${C}certifications.modeOfLearning`],
  name: [`${T1}recommendation.name`], contact: ["compact-cv-editor.templates.legacy-two.contact-title"], "awarding-institution": ["compact-cv-editor.templates.legacy-four.honour-award.institution"], "email@alt": [`${C}personal-information.email`], "phone@alt": [`${C}personal-information.phone`], "referee-email": [`${C}recommendation.email`], "referee-phone": [`${C}recommendation.phone`], page: [`${T1}footer.page`],
};
for (const m of ["blended", "hybrid", "online", "presential", "projectBased", "researchLabBased", "workBased"]) LABELS[`learning-${m.toLowerCase()}`] = [`${T1}certifications.learningMode.${m}`];
const SECTIONS = ["work-experience", "education-training", "language", "profile-skills", "driving-licence", "publication", "honour-award", "projects", "volunteering", "membership", "social-or-political-activity", "creative-works", "hobbies-interests", "certifications", "recommendation"];

const tex = (s) => String(s).replace(/[\\{}$&#^_%~]/g, (c) => ({ "\\": "\\textbackslash{}", "^": "\\textasciicircum{}", "~": "\\textasciitilde{}" })[c] ?? `\\${c}`);
const clean = (s) => tex(String(s).replace(/\s*:$/, "").trim());

const [code] = process.argv.slice(2).filter((a) => !a.startsWith("--"));
const opt = (n, d) => process.argv.find((a) => a.startsWith(`--${n}=`))?.slice(n.length + 3) ?? d;
if (!NAMES[code]) { console.error(`usage: node maintainer/fetch-locale.mjs ${Object.keys(NAMES).join("|")} [--from=translations.json] [--out=locale]`); process.exit(2); }
const from = opt("from");
const t = from ? JSON.parse(readFileSync(from, "utf8")) : await (await fetch(`https://europa.eu/europass/eportfolio/api/translations?lang=${code}`)).json();

const lines = [];
const def = (kind, key, value) => value !== undefined && lines.push(`\\csdef{ecv@${kind}@${key}}{${value}}`);
for (const [key, candidates] of Object.entries(LABELS)) {
  const v = candidates.map((k) => t[k]).find((x) => typeof x === "string");
  if (v === undefined) console.error(`${code}: no translation for label "${key}"`);
  def("label", key, v === undefined ? undefined : clean(v));
}
for (const s of SECTIONS) {
  const v = (s === "education-training" ? t["profile.education-training.title-and"] : undefined) ?? t[`profile.${s}.title`] ?? t[`${CE}section-titles.${s}`];
  if (v === undefined) console.error(`${code}: no title for section "${s}"`);
  def("title", s, v === undefined ? undefined : clean(v));
}
def("title", "about-me", clean(t[`${T1}personal-information.about-me`] ?? "About me"));
def("title", "conference-seminar", clean(t["profile.conference-seminar.title"] ?? "Conferences and seminars"));
for (const [k, v] of Object.entries(t)) {
  let m;
  if ((m = /^job-opportunities\.job-details\.nace\.([A-U])$/.exec(k))) def("nace", m[1], clean(v));
  else if ((m = /^global\.country\.([a-z]{2})$/.exec(k))) def("country", m[1], clean(v));
  else if ((m = /^global\.nationality\.([a-z]{2})$/.exec(k))) def("nationality", m[1], clean(v));
  else if ((m = /^global\.language\.([a-z]{3})$/.exec(k))) def("language", m[1], clean(v));
}
const header = `% ecv_${NAMES[code]}.def
% ${NAMES[code][0].toUpperCase()}${NAMES[code].slice(1)} language definition: labels of the PDF, titles of the sections, and the names of
% countries, nationalities, languages and business sectors, as the Europass web editor words them.
% Made by maintainer/fetch-locale.mjs; the texts are (c) European Union, reused under the Commission's reuse policy (CC BY 4.0).
%
% This work may be distributed and/or modified under the conditions of
% the LaTeX Project Public License, either version 1.3 of this license
% or (at your option) any later version.
% The latest version of this license is in
%   https://www.latex-project.org/lppl.txt
% and version 1.3c or later is part of all distributions of LaTeX
% version 2008 or later.
%
\\ProvidesFile{ecv_${NAMES[code]}.def}[Europass labels in ${NAMES[code]}]
%
`;
const out = `${opt("out", "locale")}/ecv_${NAMES[code]}.def`;
writeFileSync(out, `${header}${lines.sort().join("\n")}\n`);
console.log(`${out}: ${lines.length} definitions`);
