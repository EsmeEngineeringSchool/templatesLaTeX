# Template `td` 

Paquet pour composer les fiches d'activités pédagogiques de l'ESME (TD, TP, TG) : titre, exercices et
questions numérotés, grilles réponse, édition corrigée et fiches bilingues.

Placer `td.sty` et `commun/esme-base.sty` (noyau commun avec `examen`) en local ou dans votre installation TEXMFHOME (voir le [README principal](../README.md#installation)).
Le logo `ESME_LOGO_SEUL_NOIR_2021` (pied de page) doit aussi être trouvable : il est dans `examen/img/`
(PNG) et `td/img/` (EPS).

**Compilation :** `td` ne charge `minted` que s'il peut fonctionner (compilation avec `-shell-escape`,
ou `minted` 3). Une fiche sans code se compile donc avec un simple `pdflatex fichier.tex`. Pour utiliser
des environnements `minted` dans la fiche, compilez avec `-shell-escape` ; l'option `\usepackage[minted]{td}`
force le chargement, `\usepackage[nominted]{td}` l'empêche.
Voir [Compilation avec minted](../README.md#compilation-avec-minted).

### Utilisation

Pour chaque document de TD l'utilisateur doit configurer quelques variables 
dans le fichier `.tex` :

```
\promo{PROMO}     % ex. IngéSUP, IngéSPE, Ingé1
\module{MODULE}   % ex. Systèmes Techniques, Mathématiques Fondamentales
\activite{TD}     % ex. TD, TP, TG
\tdno{1}          % ex. 1 pour que TD 1
\titre{TITRE}     % ex. Cinématique des solides indéformables 
\esme{true}       % examen ESME true or false
\grille{true}     % document réponse true or false
\corrige{false}   % produire le corrigé true or false
```

1. `promo`  : Nom de la promo (ex. IngéSUP, IngéSPE, Ingé1)
2. `module` : Nom du module (ex. Systèmes Techniques, Mathématiques Fondamentales )
3. `activite` : Type d'activité affiché devant le numéro (ex. TD, TP, TG). **À renseigner** : sans lui, le titre affiche « None 1 ».
4. `tdno`   : Numéro du TD dans la progression
5. `titre`  : Titre du TD
6. `esme`   : TD au logo de l'esme. `true` ajoute la ligne « ESME Bordeaux-Lille-Lyon-Paris » sous le titre ; dans les deux cas le logo ESME est utilisé en pied de page.
7. `grille` : Variable spécifiant si le document est un document grille-réponse (`true` ou `false`, défaut `false`).
8. `corrige` : Produire le document corrigé (réponses de `\grillereponse`, mention « Corrigé » dans le titre et le pied de page).

Réglages facultatifs : `\location{...}` (texte après « ESME », défaut `Bordeaux-Lille-Lyon-Paris`) et
`\logo{<image>}` (autre logo de pied de page, à placer après `\esme{...}`).

Préambule minimal :

```latex
\documentclass[11pt,a4paper,twoside]{article}
\usepackage[francais]{babel}   % AVANT td
\usepackage[T1]{fontenc}
\usepackage{td}

\promo{IngéSUP}
\module{Systèmes Techniques}
\activite{TD}
\tdno{2}
\titre{Cinématique des solides indéformables}
\esme{true}
\grille{false}
\corrige{false}

\begin{document}
\maketitle
\exercice{Robot Scara}
\question{Tracer les figures planes.}
\grillereponse[6cm]{La réponse attendue.}
\end{document}
```

`babel` doit être chargé **avant** `td` : la langue est lue au chargement pour les libellés
(« Exercice »/« Exercise »).

### Commandes

| Commande | Rôle |
| --- | --- |
| `\maketitle` | titre de la fiche : promo, module, « TD n – titre », mention « Corrigé » le cas échéant |
| `\exercice{<titre>}` ou `\exercice{<titre>}[<taille>]` | « Exercice n : titre » (taille par défaut `\Large`) ; remet à zéro la numérotation des questions |
| `\question{<texte>}` ou `\question[<style>]{<texte>}` | « Qn. texte » |
| `\grillereponse[<h>][<corrigé grille>][<énoncé grille>][<énoncé sans grille>]{<réponse>}` | grille réponse et/ou réponse selon l'édition (voir ci-dessous) |
| `\fr{<français>}{<anglais>}` | texte selon la langue de `babel` |
| `\ttbf{<texte>}` | texte en police machine et en gras |
| style de page `esmestyle` | pied de page : numéro, logo, rappel promo-activité-titre-module |

Les booléens `\ifeditioncorrige`, `\ifnoteditioncorrige`, `\iflangfrancais` et `\iflangenglish` sont
disponibles pour adapter le texte à l'édition compilée.

Si `\corrige{true}` vous pouvez utiliser la commande `\grillereponse[10cm]{Le texte de la réponse}`
qui insère une grille réponse de 10cm de hauteur et permet de définir le texte de la réponse.

| Édition | `\grille{false}` | `\grille{true}` |
| --- | --- | --- |
| énoncé | argument 4 (énoncé sans grille) | grille vide de hauteur `<h>` (défaut `1cm`), puis arguments 3 et 4 |
| corrigé | la réponse | la réponse écrite dans la grille, puis argument 2 |

`\grillereponse` remplace l'ancienne commande `\reponse`, qui n'existe plus : dans un ancien
document, remplacez `\reponse` par `\grillereponse`.

### Document en français et en anglais.

Vous pouvez utiliser la commande `\fr{<texte en français>}{<texte en anglais>}` 
pour permettre d'interpréter à la fois le texte en français et en anglais selon 
la langue utilisée en option du paquet `babel`.

Note : Vous pouvez utiliser la commande `\fr{}{}` à l'intérieur d'autres commandes. Cela peut être utile 
pour la définition des variables précédentes ou les commandes `\exercice{}`, `\question{}` ou `\grillereponse{}`. 
```
\module{\fr{Mathématiques}{Mathematics}}

\exercice{\fr{Le pendule simple}{Pendulum}}

\question{\fr{Quelle est la valeur de $\pi$ ?}{What is the value of $\pi$?}}

\grillereponse[6cm]{\fr{La réponse est $\sqrt{2}$}{The answer is $\sqrt{2}$}}
```

### Dépendances

`td` charge `fancyhdr`, `graphicx`, `tikz` (bibliothèques `calc`, `positioning`), `minted` (si possible, voir plus haut), `tcolorbox`, `xargs`,
`xspace` et `ifthen`. Il définit les mêmes noms courts que `examen` (`\fr`, `\question`, `\exercice`,
`\corrige`, `\grille`, compteurs `numexos`, `numques`) : ne pas charger les deux paquets ensemble.

### Exemples

Le dossier contient une fiche simple (`exemple_td.tex`), son corrigé (`exemple_corrige.tex`), une fiche
avec grilles (`exemple_grille.tex`), son corrigé (`exemple_grille_corrige.tex`) et une fiche bilingue
(`exemple_grille_deuxlangues.tex`), avec les PDF correspondants. Les exemples `exemple_corrige` et
`exemple_grille_corrige` utilisent le paquet `fig-planes` de
[FilipeVasconcelos/texmf](https://github.com/FilipeVasconcelos/texmf).

```bash
pdflatex -shell-escape exemple_grille_corrige.tex
```

### Aperçu

#### Deux langues 
<img src="../img/exemple_grille_deuxlangues-0.png" width="800" class="center">

#### Exemple avec grilles (corrigé)
<img src="../img/exemple_grille_corrige-0.png" width="800" class="center">
