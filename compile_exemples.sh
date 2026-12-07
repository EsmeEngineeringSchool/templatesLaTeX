#!/bin/bash
# Compile tous les exemples du dépôt et affiche OK ou ÉCHEC pour chacun.
# Usage : ./compile_exemples.sh [motif]   (ex. ./compile_exemples.sh td/)
#
# Prérequis : les paquets du dépôt doivent être trouvables (TEXMFHOME, voir README.md),
# ainsi que ceux de FilipeVasconcelos/texmf utilisés par certains exemples
# (fig-planes, kinematik, mathfmv, tikzfmv, schemabloc, automultiplechoice).
# Les exemples de compall/ se compilent avec le script compall lui-même.
cd "$(dirname "$0")" || exit 1

exemples=(
  beamer/themes/esme/esme-example.tex
  beamer/themes/esmeDL/esmeDL-example.tex
  beamer/themes/esmeDL/esmeDL-compat-example.tex
  examen/exemples/exemple_sujet.tex
  examen/exemples/exemple_sujet_corrige.tex
  examen/exemples/exemple_sujet_deuxlangues.tex
  examen/exemples/exemple_sujet_deuxlangues_corrige.tex
  examen/exemples/exemple_sujet_grille.tex
  examen/exemples/exemple_sujet_grille_corrige.tex
  examen/exemples/exemple_sujet_grille_deuxlangues.tex
  examen/exemples/exemple_sujet_grille_deuxlangues_corrige.tex
  examen/exemples/exemple_sujet_consignes.tex
  examen/exemples/exemple_sujet_amc.tex
  td/exemple_td.tex
  td/exemple_corrige.tex
  td/exemple_grille.tex
  td/exemple_grille_corrige.tex
  td/exemple_grille_deuxlangues.tex
  tcoloresme/exemples/exemple_tcoloresme.tex
)

echec=0
for tex in "${exemples[@]}"; do
  [[ -n "$1" && "$tex" != *"$1"* ]] && continue
  dir=$(dirname "$tex"); base=$(basename "$tex" .tex)
  # deux passes pour les références et les sommaires
  if ( cd "$dir" &&
       pdflatex -shell-escape -interaction=nonstopmode -halt-on-error "$base.tex" >/dev/null &&
       pdflatex -shell-escape -interaction=nonstopmode -halt-on-error "$base.tex" >/dev/null ); then
    echo "OK     $tex"
  else
    echo "ÉCHEC  $tex  (voir $dir/$base.log)"
    echec=$((echec + 1))
  fi
done
[ $echec -eq 0 ] && echo "Tous les exemples compilent." || echo "$echec exemple(s) en échec."
exit $echec
