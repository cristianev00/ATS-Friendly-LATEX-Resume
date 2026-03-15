# Resume

ATS-friendly LaTeX resume template for a master's-level full-stack software engineer.

## Files

- `cv.tex`: main entrypoint
- `resume_content.tex`: resume sections and content
- `my_cv.cls`: shared LaTeX class and formatting
- `cv.pdf`: generated resume output

## Build

Generate the PDF with:

```bash
latexmk -pdf -interaction=nonstopmode cv.tex
```

Clean generated LaTeX artifacts with:

```bash
latexmk -c cv.tex
```

## Edit

Update header/contact info in `cv.tex`.

Update sections, dates, bullets, and skills in `resume_content.tex`.

Update layout and reusable macros in `my_cv.cls`.

## Current Structure

The resume follows this ATS-oriented order:

1. Education
2. Technical Skills
3. Professional Experience
4. Languages
5. Certifications

An optional `Projects` section can be added later using the `\projectentry` macro already defined in `my_cv.cls`.
