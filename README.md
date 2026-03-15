# ATS + China Resume Template

A compact LaTeX resume template with two outputs built from one shared content source:

- `cv.tex` for ATS-first applications
- `cv_china.tex` for China-facing applications with photo and WeChat support

The point is simple: keep the content synchronized, but let the presentation adapt to the market.

## Preview

### ATS Resume

![ATS resume preview](preview/resume-preview.png)

### China Resume

![China resume preview](preview/china-resume-preview.png)

## Why This Template Exists

Most resume templates optimize for decoration first and parsing second.

This repo does the opposite:

- one-column layouts
- standard section names
- clean text extraction
- minimal visual noise
- shared content across multiple resume variants

That makes it useful for software engineering resumes where you want one source of truth, fast customization, and low formatting risk.

## Template Structure

- `cv.tex`
  ATS/default resume entrypoint

- `cv_china.tex`
  China-facing English resume entrypoint with photo and WeChat support

- `resume_content.tex`
  Shared body content for education, skills, experience, languages, and certifications

- `my_cv.cls`
  Shared class file with the ATS header and the China-specific header/style hooks

- `assets/profile.jpg`
  Photo used by the China resume

- `cv.pdf`
  Generated ATS PDF

- `cv_china.pdf`
  Generated China-facing PDF

## Current Section Order

Both resumes currently use:

1. Education
2. Technical Skills
3. Professional Experience
4. Languages
5. Certifications

There is still optional support for a `Projects` section if it adds real value.

## Build

Build the ATS resume:

```bash
latexmk -pdf -interaction=nonstopmode cv.tex
```

Build the China resume:

```bash
latexmk -pdf -interaction=nonstopmode cv_china.tex
```

Clean LaTeX artifacts:

```bash
latexmk -c cv.tex
latexmk -c cv_china.tex
```

## How To Customize

### Update shared resume content

Edit `resume_content.tex`.

Available content macros:

- `\educationentry`
- `\experienceentry`
- `\projectentry`
- `\skillgroup`
- `\resumeitem`

### Update ATS contact info

Edit the header in `cv.tex`:

```tex
\resumeheader{Name}{email@example.com}{\href{https://portfolio.site}{portfolio.site}}{\href{https://linkedin.com/in/handle}{handle}}{+123456789}
```

### Update China contact info

Edit the header in `cv_china.tex`:

```tex
\chinaresumeheader{Name}{email@example.com}{\href{https://portfolio.site}{portfolio.site}}{}{+123456789}{wechat-id}{assets/profile.jpg}
```

Arguments:

1. name
2. email
3. portfolio display/link
4. LinkedIn display/link
5. phone
6. WeChat ID
7. photo path

### Update formatting

Edit `my_cv.cls`.

The ATS and China layouts intentionally share content but not all spacing rules. The China version has its own header and spacing controls so you can tune it without breaking the ATS output.

## ATS Notes

The ATS version intentionally avoids:

- photo requirements
- icons
- multi-column body layouts
- tables
- decorative boxes
- non-standard section names

If a formatting change makes you wonder whether a parser can still read the file top-to-bottom as normal text, it is probably the wrong change for `cv.tex`.

## China Variant Notes

The China version is still professional and restrained, but it is allowed to be slightly more presentation-aware:

- photo in the header
- WeChat in contact info
- thin section divider lines
- A4 page setup

It stays in English and avoids adding broader personal-profile fields unless you explicitly want them.

## Philosophy

This is not a “fancy template” repo.

It is a practical resume system:

- ATS-safe where ATS safety matters
- region-adapted where local expectations matter
- shared content so updates do not drift across versions
