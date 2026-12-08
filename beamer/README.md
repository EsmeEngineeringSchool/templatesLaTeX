# Thèmes `esme` et `esmeDL` pour beamer

## Utilisation 

Il existe deux thèmes :  `esme` (ancien) et `esmeDL`(nouveau).
Ces deux thèmes nécessitent l'option `aspectratio=169` de la classe beamer :

```
\documentclass[aspectratio=169,11pt]{beamer}
```

Deux possibilités :
1. copier les fichiers `*.sty` du thème et le dossier `themes/img/` (commun aux deux thèmes)
   en local avec votre fichier `.tex` ; `esmeDL` a aussi besoin des fichiers
   `beamercolorthemeesme.sty` et `beamerfontthemeesme.sty` d'`esme`, dont il part

ou 

2. copier le dossier `beamer` dans votre TEXMFHOME (ex.  ~/texmf/tex/latex/ )
   ou les dossier `esme` et `esmeDL` dans `beamer/themes` si ces derniers existent déjà  
   (ou installer tout le dépôt, voir le [README principal](../README.md#installation)).

Préambule minimal :

```latex
\documentclass[aspectratio=169,11pt]{beamer}
\usepackage[french]{babel}     % avant \usetheme : fixe la langue des libellés
\usepackage[T1]{fontenc}
\usepackage{lmodern}
\title{Titre du cours}
\subtitle{Sous-titre}
\author{Prénom Nom}
\institute{ESME}
\usetheme{esmeDL}

\begin{document}
\section{Introduction}
\sectionframe{1}
\begin{frame}{Premier transparent}
  ...
\end{frame}
\end{document}
```

Les fichiers `esme/esme-example.tex` et `esmeDL/esmeDL-example.tex` (et leurs PDF) montrent toutes les
fonctionnalités. Aucun des deux thèmes ne demande `-shell-escape`.

## Ce que les thèmes font automatiquement

* **Page de titre et sommaire** : au `\begin{document}`, le thème insère une frame de titre
  (`\titlepage`) puis une frame « Sommaire ». Ne les ajoutez pas vous-même.
  Avec `esme` comme avec `esmeDL` :
  * `\usetheme[notitle]{esmeDL}` supprime la page de titre et le sommaire automatiques ;
  * `\sommairebegindocument{false}` (dans le préambule) garde la page de titre mais retire le sommaire.
* **Sommaire à chaque section** : chaque `\section` est précédée d'une frame « Sommaire » qui met la section
  en évidence ; avec `esmeDL`, chaque `\subsection` aussi.
* **Langue** : les libellés (« Sommaire »/« Outline », « Définition »/« Definition »...) suivent la langue de
  `babel` (`french` ou `francais` donnent le français, sinon l'anglais). Chargez `babel` avant `\usetheme`.
* Le thème fixe `\graphicspath{{./img/}{../img/}}` et supprime les symboles de navigation.

## Commandes et environnements

| Élément | `esme` | `esmeDL` | Rôle |
| --- | --- | --- | --- |
| `\sectionframe{n}` | n = 1, 2, 3 | n = 1, 2 | frame de titre de section (numéro et titre), à placer après `\section{...}`. Le style varie avec `n`. |
| `\begin{frame}[question]`, `[reponse]` | oui | non | bandeau de titre avec une icône question ou réponse |
| `blockDef`, `blockProp`, `blockEx`, `blockRem` | oui | oui | blocs Définition (bleu), Propriété (rouge), Exemple (vert), Remarque (gris), avec icône |
| `blockQues`, `blockRep` | non | oui | blocs Question et Réponses (vert) |
| `blockWooclap` + `\lancerWooclap{<url>}` | non | oui | bloc « Lancez l'activité wooclap » avec un bouton vers la question |
| `\blockAav[<n>]{<fichier>}` | non | oui | bloc « AAV n » (« ILO n » en anglais) dont le contenu est lu dans `<fichier>.tex` |
| `\blockAas[<n>][<taille>]{<fichier>}` | non | oui | bloc « AAS n » (« SLO n ») ; `<taille>` du titre, défaut `\small` |
| `\cmark`, `\xmark` | non | oui | coche ✓ et croix ✗ (`pifont`) |

Les blocs acceptent un complément de titre entre crochets, comme les théorèmes :
`\begin{blockQues}[La question ici] ... \end{blockQues}`.

Si l'URL passée à `\lancerWooclap` contient `#`, la frame doit être déclarée `[fragile]`.

### Couleurs

Les couleurs de la charte sont disponibles dans le document : `bleuesme`, `vertesme`, `rougeesme`,
`grisesme`, `bleuclairesme`, `rougeclairesme` (les deux thèmes), et en plus `bleufonceesme`, `grayesme`,
`verttransparentesme`, `traitesme` avec `esmeDL`.

## Compiler le même source avec un autre thème : `esme-compat`, `esmeDL-compat`

Pour compiler une présentation écrite pour ces thèmes avec un thème beamer standard, chargez le paquet de
compatibilité correspondant : il définit des versions neutres de `\sectionframe` (ne fait rien), des blocs
(`blockDef`...) et des options de frame `question`/`reponse`, seulement si le thème ESME n'est pas chargé.

```latex
\usepackage{esmeDL-compat}   % ou esme-compat
\usetheme{Madrid}
```

L'exemple `esmeDL/esmeDL-compat-example.tex` (et son PDF) compile avec le thème Madrid une frame qui
utilise les blocs ESME.

`esmeDL-compat` couvre aussi `\lancerWooclap`, `blockWooclap`, `blockQues` et `blockRep` ; `esme-compat`
ne les définit pas.

## Dépendances

`tikz` (bibliothèques `calc`, `positioning`, et `spy` pour `esmeDL`), `ifthen`, `iflang`, `pifont`, et pour
`esmeDL` : `xpatch`, `tcolorbox` (bibliothèque `skins`) et `calc`. Les images du dossier `themes/img/`
(fonds, logos, icônes, communes aux deux thèmes) doivent être trouvables : à côté du `.tex` ou dans l'arbre TEXMFHOME.

### Aperçu (thème esmeDL)

#### Page de titre
![Page de titre](../img/esmeDL-example-0.png)
#### Frame title 
![Page de titre](../img/esmeDL-example-1.png)
#### Section page 
![Page de titre](../img/esmeDL-example-4.png)

### Aperçu (thème esme)

#### Page de titre
![Page de titre](../img/esme-example-0.png)
#### Frame title 
![Page de titre](../img/esme-example-1.png)
#### Section page 
![Page de titre](../img/esme-example-4.png)
