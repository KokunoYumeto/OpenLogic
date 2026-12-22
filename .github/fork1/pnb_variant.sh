#!/bin/bash
# pnb_variant.sh <variant> : one way of setting the label "start" of the Turing machines' state diagrams in ol/locale/pnb, for the
# test of luaotfload-harf-plug.lua's assert(currdir == dir) on TeX Live (fork 1, 22 Dec 2026). Prints the lines it changed.
V=$1; C=ol/locale/pnb/open-logic-config.sty; F=ol/locale/pnb/open-logic-fonts.sty
add() { printf '%s\n' "$1" >> $C; tail -1 $C; }
case $V in
  base) grep -n 'initial text' $C ;;
  empty) add '\AtBeginDocument{\tikzset{initial text/.try={}}}' ;;
  latin) add '\AtBeginDocument{\tikzset{initial text/.try=start}}' ;;
  fl) add '\AtBeginDocument{\tikzset{initial text/.try={\foreignlanguage{urdu}{شروع}}}}' ;;
  textdir) add '\AtBeginDocument{\tikzset{initial text/.try={\textdir TRT شروع}}}' ;;
  hbox) add '\AtBeginDocument{\tikzset{initial text/.try={\hbox{\textdir TRT شروع}}}}' ;;
  nodefont) add '\AtBeginDocument{\newfontfamily\pnbinitfont[Path=\olfontpath,Renderer=Node]{NotoNaskhArabic-Regular.ttf}\tikzset{initial text/.try={\pnbinitfont شروع}}}' ;;
  nographics) sed -i 's/ graphics extras}/ extras}/' $F; grep -n 'layout=' $F ;;
esac
