# Compiler un document $\TeX$ avec `compall`
** Ce script n'est donnée qu'à titre d'exemple.**

`compall` permet de compiler un ensemble de documents différents avec un seul fichier tex.


Ce script fonctionne avec les templates `examen` et `td` de ce dépôt.


Le fichier tex source doit comporter 3 variables (`__LANG__`,`__GRILLE__` et `__CORRIGE__`) qui seront modifiées 
au moment de la compilation.

Plus précisèment, il faut que le fichier `tex` source présente les macros $\LaTeX$ :

1. `\usepackage[__LANG__]{babel}` pour controler la langue `[francais,english]`
2. `\grille{__GRILLE__}`  pour controler l'affiche d'une grille `[true,false]`
3. `\corrige{__CORRIGE__}` pour controler l'affichage du corrigé `[true,false]`

## Utilisation 

`compall LANG GRILLE CORRIGE <inputfile>`

Le script remplace les trois variables dans une copie du fichier, compile deux fois cette copie avec
`pdflatex -shell-escape -interaction=batchmode -file-line-error` (deux passes pour les références), puis
supprime la copie et ses fichiers `.log` et `.aux`. Seul le PDF reste, nommé d'après la version produite :

| Arguments | PDF produit |
| --- | --- |
| `francais false false exemple.tex` | `exemple_francais_no_grille.pdf` |
| `english true false exemple.tex` | `exemple_english_grille.pdf` |
| `francais true true exemple.tex` | `exemple_francais_grille_corrige.pdf` |

Le corrigé est toujours produit en français : avec `CORRIGE=true`, la valeur de `LANG` est ignorée.

Comme la compilation se fait en mode `batchmode`, les erreurs ne s'affichent pas à l'écran : en cas d'échec,
compilez le fichier à la main ou relancez sans `-interaction=batchmode` pour lire le message.

Le script utilise un tableau associatif (`declare -A`) : il demande `bash` 4 ou plus récent. Sous macOS,
le `bash` fourni par défaut (3.2) ne convient pas ; installez-en un plus récent (ex. `brew install bash`).

Pour l'utiliser depuis n'importe quel dossier, rendez-le exécutable et placez-le dans votre `PATH` :

```bash
chmod +x compall
cp compall ~/.local/bin/
```

## Exemples :

1. La version française de l'énoncé (sans grille) s'obtient par :

    `compall francais false false exemple.tex`

2. La version française de l'énoncé (avec grille) s'obtient par :

    `compall francais true false exemple.tex`

3. La version anglaise de l'énoncé (sans grille) s'obtient par :

    `compall english false false exemple.tex`

4. La version anglaise de l'énoncé (avec grille) s'obtient par :

    `compall english true false exemple.tex`

5. La version francaise du corrigé (sans grille) s'obtient par :

    `compall francais false true exemple.tex`

6. La version francaise du corrigé (avec grille) s'obtient par :

    `compall francais true true exemple.tex`

Pour produire toutes les versions d'un coup :

```bash
for lang in francais english; do
  for grille in true false; do compall $lang $grille false exemple.tex; done
done
for grille in true false; do compall francais $grille true exemple.tex; done
```

> `exemple.tex` utilise encore l'ancienne commande `\reponse`, ainsi que `pst-3dplot` (TeX Live) et les
> paquets `schemabloc`, `kinematik`, `mathfmv` et `tikzfmv` de [FilipeVasconcelos/texmf](https://github.com/FilipeVasconcelos/texmf) ;
> il ne compile plus tel quel avec la version actuelle d'`examen` (remplacer `\reponse` par `\grillereponse`).

## Variante `compall_lang` (sans grille)

`compall_lang` fait la même chose pour un source qui ne contient que `__LANG__` et `__CORRIGE__`
(pas de grille réponse), par exemple une fiche de TD :

`compall_lang LANG CORRIGE <inputfile>`

| Arguments | PDF produit |
| --- | --- |
| `francais false td.tex` | `td_francais.pdf` |
| `english true td.tex` | `td_english_corrige.pdf` |

Contrairement à `compall`, le corrigé respecte la langue demandée. Le script supprime aussi le fichier
`.listing` éventuel.

## Aperçu
<img src="../img/exemple_francais_grille_corrige-0.png" width="800" class="center">
