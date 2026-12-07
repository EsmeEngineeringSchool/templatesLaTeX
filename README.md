# templatesLaTeX

Ce dépôt regroupe différents templates `LaTeX` pour la composition de documents des **enseignants** et
des **étudiants** de l'ESME. 

* [beamer](beamer/README.md) : thèmes `beamer` de l'ESME pour la composition de diapositives.
* [examen](examen/README.md) : template  `LaTeX` pour la composition d'examen.
* [td](td/README.md) : template `LaTeX` pour la production de fiches de Travaux dirigés TD.
* [tcoloresme](tcoloresme/README.md) : paquet `LaTeX` de macros tcolorbox spécifiques (anciennement `tcolorfmv`).

* [compall](compall/README.md) : ce script permet de compiler plusieurs documents avec un seul fichier source tex.

## En bref

| Paquet / thème | Chargement | `-shell-escape` | Points d'attention |
| --- | --- | --- | --- |
| `examen` | `\usepackage{examen}` ou `\usepackage[amc]{examen}` | non | charger `babel` avant ; appeler `\esme{...}` (ou `\logo{...}`) |
| `td` | `\usepackage{td}` | **oui** (`minted`) | charger `babel` avant ; appeler `\activite{TD}` et `\grille{...}` |
| `tcoloresme` | `\usepackage{tcoloresme}` | **oui** (`minted`) | couleurs `dvipsnames`, `col1` et `col2` à fournir |
| `esme`, `esmeDL` | `\usetheme{esmeDL}` | non | `aspectratio=169` ; page de titre et sommaire automatiques |
| `compall` | script `bash` | utilisé par le script | `bash` ≥ 4 |

## Exemples

Chaque paquet a des exemples (`.tex` et leur PDF) dans son dossier ; les README les présentent.
Le script `compile_exemples.sh` les compile tous et affiche `OK` ou `ÉCHEC` pour chacun :

```bash
./compile_exemples.sh          # tous les exemples
./compile_exemples.sh examen/  # seulement ceux d'examen
```

Certains exemples utilisent des paquets de [FilipeVasconcelos/texmf](https://github.com/FilipeVasconcelos/texmf)
(`fig-planes`, `kinematik`, `mathfmv`, `tikzfmv`, `schemabloc`, `automultiplechoice`) : ils doivent être
installés eux aussi.

## Installation

Deux possibilités :

1. copier le ou les fichiers `.sty` (et les dossiers `img/` utiles) à côté de votre fichier `.tex` ;
2. rendre le dépôt visible de votre arbre TEXMFHOME, une fois pour toutes :

```bash
git clone https://github.com/EsmeEngineeringSchool/templatesLaTeX.git
mkdir -p "$(kpsewhich -var-value TEXMFHOME)/tex/latex"
ln -s "$PWD/templatesLaTeX" "$(kpsewhich -var-value TEXMFHOME)/tex/latex/esme"
kpsewhich examen.sty   # doit afficher le chemin du paquet
```

Le dépôt [FilipeVasconcelos/texmf](https://github.com/FilipeVasconcelos/texmf) inclut déjà ce dépôt
comme sous-module dans `tex/latex/esme` : si vous utilisez ce texmf, il n'y a rien d'autre à faire
(`git submodule update --init`). Les logos (`img/`) sont alors trouvés automatiquement par `kpathsea`.

## Compilation avec `minted`

`td` et `tcoloresme` chargent `minted`, qui appelle Pygments (Python) pendant la compilation.
Il faut donc compiler avec l'option `-shell-escape` :

```bash
pdflatex -shell-escape document.tex
latexmk -pdf -shell-escape document.tex
```

Sans cette option, la compilation s'arrête sur
`Package minted Error: You must invoke LaTeX with the -shell-escape flag.`
Depuis `minted` 3 (fin 2024), TeX Live autorise l'exécutable `latexminted` en mode restreint et l'option
n'est plus nécessaire sur une installation à jour. Pour le vérifier : `kpsewhich -var-value shell_escape_commands`
doit contenir `latexminted`. Avec `minted` 2 (TeX Live 2023 et avant), `-shell-escape` reste obligatoire.
