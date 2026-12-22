#!/bin/bash
# arc_variant.sh <variant> : ar-classical (KokunoYumeto/OpenLogic-ar, branch ar-classical) with the two changes that made pnb
# pass on TeX Live, alone and together, for the test of luaotfload-harf-plug.lua's assert(currdir == dir) (fork 1, 22 Dec 2026).
V=$1; C=ol/locale/ar-classical/open-logic-config.sty; F=ol/locale/ar-classical/open-logic-fonts.sty
box='\AtBeginDocument{\tikzset{initial text/.try={\hbox{\textdir TRT بداية}}}}'
case $V in
  base) grep -n 'initial text' $C; grep -n 'layout=' $F ;;
  graphics) sed -i 's/tabular extras}/tabular graphics extras}/' $F; grep -n 'layout=' $F ;;
  hbox) printf '%s\n' "$box" >> $C; tail -1 $C ;;
  both) sed -i 's/tabular extras}/tabular graphics extras}/' $F; grep -n 'layout=' $F; printf '%s\n' "$box" >> $C; tail -1 $C ;;
esac
