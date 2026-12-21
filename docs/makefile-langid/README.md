# Optional `LANGID` Makefile Suffixes and `currfile` Support (Reference Branch)

This branch (`proposal/makefile-langid-currfile`) is a tested public reference implementation on top of `OpenLogicProject/OpenLogic@0c87d6b9` for:

1. **Optional `LANGID` Makefile parameter** in `Makefile` and `textbooks/*/Makefile`:
   - Default `make` (with `LANGID` unset) is unchanged and produces standard English PDF names (`open-logic-complete.pdf`, `slc-screen.pdf`, etc.).
   - `make LANGID=<id>` passes `-jobname=%A-<id>` to `latexmk` and targets `*-<id>.pdf` (e.g. `open-logic-complete-fr.pdf`, `slc-screen-fr.pdf`).
2. **`currfile` (`[realmainfile]`) for `\olfilename`** in `sty/open-logic.sty`:
   - Replaces `\edef\olfilename{\jobname.tex}` with `\RequirePackage[realmainfile]{currfile}` and `\def\olfilename{\currfilebase}`, so debug builds and standalone `content/` compilations run with `-jobname=<file>-<id>` still print and link the real source filename (`\olfilebase\olfilename.tex`).
   - Defines `\def\oljobname{open-logic-debug}` in `open-logic-debug.tex` (matching `open-logic-complete.tex`) and uses `\oljobname` in `\olshortlicensetext` (`open-logic-locale.sty`).

Smoke-tested across `pdflatex`, `xelatex`, and `lualatex` (`-recorder -jobname=ol-r7-smoke-fr`).

Note: Upstream PR submission for Makefile and style-file fixes is held in deference to Pedro Lima's planned PRs (per correspondence of 20 Dec 2026). Prepared by Gemini 4 Neon (Google) at extra high effort.
