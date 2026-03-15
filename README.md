# ATS Resume Template

A compact LaTeX resume template built for ATS-safe parsing and recruiter-friendly scanning.

It is designed around a simple rule: if a recruiter opens it for 10 seconds, they should understand the candidate quickly; if an ATS parses it, it should read cleanly as normal text.

## Preview

![Resume preview](preview/resume-preview.png)

## Why This Template Exists

Most resume templates look good and parse badly.

This one takes the opposite approach:

- one-column layout
- standard section names
- plain text contact header
- no icons, no tables, no decorative boxes
- readable typography
- clean PDF text extraction

That makes it a good base for software engineering resumes, especially when you want one source of truth that is easy to edit and easy to tailor.

## Repo Tour

- `cv.tex`
  Main entrypoint. This is where the header/contact info is wired.

- `resume_content.tex`
  The real resume content: education, skills, experience, languages, certifications, and any future projects.

- `my_cv.cls`
  Shared formatting and reusable LaTeX macros.

- `cv.pdf`
  Current generated output.

## Current Resume Structure

The template currently follows this ATS-oriented order:

1. Education
2. Technical Skills
3. Professional Experience
4. Languages
5. Certifications

There is also optional support for adding a `Projects` section later if it adds stronger proof than the work history already does.

## Build

Generate the PDF:

```bash
latexmk -pdf -interaction=nonstopmode cv.tex
```

Clean LaTeX artifacts:

```bash
latexmk -c cv.tex
```

## How To Edit

### 1. Update contact info

Edit the header in `cv.tex`:

```tex
\resumeheader{Name}{email@example.com}{https://portfolio.site}{https://linkedin.com/in/handle}{+123456789}
```

Empty fields are omitted automatically, so you can leave LinkedIn or phone blank if needed.

### 2. Update resume content

Edit `resume_content.tex`.

Use the existing macros:

- `\educationentry`
- `\experienceentry`
- `\projectentry`
- `\skillgroup`
- `\resumeitem`

### 3. Adjust layout

Edit `my_cv.cls` if you want to change spacing, font sizing, or macro behavior.

## ATS Notes

This template intentionally avoids several common resume mistakes:

- no multi-column layout
- no icon-only contact row
- no image/photo requirement
- no infographic style skill blocks
- no decorative separators that matter more than text

If you change the template, keep this mental test:

`Can an ATS read this as a plain text document from top to bottom?`

If the answer is unclear, the formatting is probably too fancy.

## Good Customization Ideas

- Add LinkedIn to the header.
- Tailor the skills section to a target role.
- Mirror keywords from job descriptions in the experience bullets.
- Add a small `Projects` section only when it strengthens the story.
- Keep coursework short and only under the most relevant degree.

## Philosophy

This is not a “beautiful design” resume template.

It is a practical, high-signal, low-risk template for getting through ATS systems and helping recruiters understand your profile fast.
