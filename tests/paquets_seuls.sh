#!/bin/bash
# Vérifie que chaque paquet du dépôt se charge seul dans un document minimal,
# avec et sans -shell-escape. Affiche OK ou ÉCHEC pour chacun.
# Prérequis : les paquets du dépôt doivent être trouvables (TEXMFHOME, voir README.md).
cd "$(dirname "$0")" || exit 1
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT

# nom|préambule|corps
cas=(
  "td|\\usepackage[french]{babel}\\usepackage{td}\\corrige{true}|\\grillereponse{R}"
  "examen|\\usepackage[french]{babel}\\usepackage{examen}\\esme{true}\\dureeEval{1h30}|\\maketitle x"
  "examen-sans-duree|\\usepackage[french]{babel}\\usepackage{examen}\\esme{true}\\pageblanche{false}|\\maketitle x"
  "tcoloresme|\\usepackage[french]{babel}\\usepackage{tcoloresme}|\\begin{tips}{T}a\\end{tips}\\begin{bbox}b\\end{bbox}\\begin{principe}{P}c\\end{principe}\\begin{ttheorem}{T}d\\end{ttheorem}\\begin{rrappel}{R}e\\end{rrappel}"
  "tcolorfmv|\\usepackage{tcolorfmv}|x"
)
beamer=(esme esmeDL)

echec=0
compile() { # $1 nom, $2 fichier, $3 option
  if (cd "$tmp" && pdflatex $3 -interaction=nonstopmode -halt-on-error "$2" >/dev/null 2>&1); then
    echo "OK     $1 ${3:-(sans -shell-escape)}"
  else
    echo "ÉCHEC  $1 ${3:-(sans -shell-escape)}"; grep -m3 -A2 '^!' "$tmp/${2%.tex}.log"
    echec=$((echec + 1))
  fi
}
for c in "${cas[@]}"; do
  IFS='|' read -r nom pre corps <<<"$c"
  printf '%s\n' '\documentclass{article}' "$pre" "\\graphicspath{{$PWD/../examen/img/}}" \
    '\begin{document}' "$corps" '\end{document}' > "$tmp/$nom.tex"
  for opt in "" "-shell-escape"; do compile "$nom" "$nom.tex" "$opt"; done
done
for t in "${beamer[@]}"; do
  for ratio in 169 43; do
    printf '%s\n' "\\documentclass[aspectratio=$ratio]{beamer}" '\usepackage[french]{babel}' \
      "\\usetheme{$t}" '\title{T}' '\begin{document}' '\section{S}' \
      '\begin{frame}{F}\begin{blockDef}{D}x\end{blockDef}\end{frame}' '\end{document}' > "$tmp/$t$ratio.tex"
    compile "beamer $t ($ratio)" "$t$ratio.tex" ""
  done
done
[ $echec -eq 0 ] && echo "Tous les paquets se chargent seuls." || echo "$echec cas en échec."
exit $echec
