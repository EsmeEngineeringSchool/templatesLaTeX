# Template `examen`

Paquet pour composer les sujets d'examen de l'ESME : page de titre, encadré de consignes, exercices et
questions numérotés, grilles réponse, édition corrigée, sujets bilingues et mode AMC (QCM corrigés par
[auto-multiple-choice](https://www.auto-multiple-choice.net/)).

## Utilisation

Placer `examen.sty` et `commun/esme-base.sty` (noyau commun avec `td`) en local ou dans votre installation TEXMFHOME (voir le [README principal](../README.md#installation)).
Le logo `img/ESME_LOGO_SEUL_NOIR_2021.png` doit aussi être trouvable : copiez-le à côté du `.tex`
ou installez le dépôt dans TEXMFHOME.

Les exemples de `exemples/` utilisent aussi les paquets `fig-planes`, `kinematik`, `mathfmv`, `rpcinematik` et `tikzfmv`.
Ils ne sont plus copiés ici : ils sont maintenus dans [FilipeVasconcelos/texmf](https://github.com/FilipeVasconcelos/texmf) (`tex/latex/<paquet>/`).

Préambule minimal :

```latex
\documentclass[11pt,a4paper,twoside]{article}
\usepackage[francais]{babel}   % AVANT examen
\usepackage[T1]{fontenc}
\usepackage{examen}

\promo{IngéSUP}
\module{Mathématiques}
\annee{2025-2026}
\epreuve{MidTerm}
\titreEval{Algèbre linéaire}
\dureeEval{2}
\esme{true}
\grille{false}
\corrige{false}
\pagestyle{esmestyle}

\begin{document}
\maketitle
\exercice{Diagonalisation}
\question{Diagonaliser la matrice $A$.}
\grillereponse[6cm]{La réponse attendue.}
\end{document}
```

Points d'attention :

* **`babel` doit être chargé avant `examen`.** La langue est lue au chargement du paquet pour les libellés
  (« Exercice », « Durée »...). Si `babel` vient après, ces libellés restent en anglais alors que les consignes
  sont en français.
* **Appelez toujours `\esme{...}`** (avec `true` ou `false`) ou `\logo{<image>}`. C'est cet appel qui fixe le
  logo ; sans lui, la compilation échoue sur `File 'None' not found`.
* **`\dureeEval`** : un nombre d'heures est suivi de « heure(s) » (`2` → « 2 heures », `1.5` → « 1.5 heures ») ;
  tout autre texte est affiché tel quel (`1h30`, `30 minutes`). Sans `\dureeEval`, la ligne « Durée » est omise.
* La page de titre est suivie d'une page blanche ; la numérotation reprend à 3 sur la première page
  d'exercices. `\pageblanche{false}` supprime cette page blanche (numérotation à partir de 2).

### Option du paquet

| Option | Effet |
| --- | --- |
| *(aucune)* | mode classique : page de titre par `\maketitle`, commandes `\exercice` et `\question` |
| `amc` | mode AMC : en-tête compact par `\EnteteExamen` (avec `\champnom`), `\exercice` et `\question` ne sont pas définis pour laisser la place à ceux d'`automultiplechoice` |

En mode AMC, chargez `automultiplechoice` **avant** `\usepackage[amc]{examen}`.

### Variables du sujet

Pour chaque examen l'utilisateur doit configurer quelques variables 
dans le fichier `.tex` :

```latex
\promo{\texttt{PROMO}}     % ex. IngéSUP, IngéSPE, Ingé1
\module{\texttt{MODULE}}   % ex. Systèmes Techniques, Mathématiques Fondamentales
\annee{\texttt{DATE}}      % ex. 2022-2023
\epreuve{\texttt{EPREUVE}} % ex. MidTerm, FinalExam, Rattrapage
\titreEval{\texttt{TITRE}} % ex. Dynamique et Déformation
\dureeEval{\texttt{2}}     % ex. 2 (en nombre d'heures)
\esme{true}                % examen ESME true or false
\grille{true}              % document grille réponse true or false
\documentautorise{false}   % documents autorisés
\moyencalcul{false}        % moyen de calcul autorisés
\annexe{false}             % annexe : false, true (formulaire) ou texte libre
%\baremeEval{...}          % barème affiché avant les consignes (vide par défaut)
\dispositions{false}       % dispositions en cas d'erreur rencontrée
\corrige{false}            % produire le corrigé
```

1. `promo` : Nom de la promo (ex. IngéSUP, IngéSPE, Ingé1)
2. `module` : Nom du module (ex. Systèmes Techniques, Mathématiques Fondamentales )
3. `annee` : Année scolaire (ex. 2022-2023)
4. `epreuve` : Nom de l'épreuve (ex. Midterm, Final Exam)
5. `titreEval` : Nom de l'évaluation (ex. Dynamique et Déformation, Série Entière). Facultatif : vide ou absent, seul `epreuve` est affiché.
6. `dureeEval` : Nombre d'heures de l'évaluation (ex. 2), ou un texte affiché tel quel (ex. `30 minutes`, `1h30`)
7. `esme` : Examen au logo de l'esme. `true` ajoute la ligne « ESME Bordeaux-Lille-Lyon-Paris » sous le titre ; `false` ne l'affiche pas. Dans les deux cas le logo ESME est utilisé.
8. `grille` : variable spécifiant si le document est un document réponse  
9. `documentautorise` : Les documents sont-ils autorisés ? (`true`, `false`, ou `moodle` : seuls les documents partagés sur Moodle)
10. `moyencalcul` : Les moyens de calcul sont-ils autorisés ?
11. `annexe` : Signaler une annexe dans les consignes. `false` (défaut) : rien ; `true` : « Un formulaire est fourni en annexe, en dernière page du sujet. » ; tout autre texte est affiché tel quel, ex. `\annexe{Les tables de la loi normale sont fournies en annexe.}`
12. `baremeEval` : Barème (texte libre, phrases ou tableau) affiché centré entre le titre et l'encadré des consignes. Vide par défaut : rien n'est affiché, les anciens sujets ne changent pas. En mode classique, `\bareme{...}` en est un alias s'il n'est pas déjà défini ; en mode `amc`, utilisez `\baremeEval`, car `\bareme` reste la commande de notation d'AMC (`\scoring`).
13. `dispositions` : Afficher une phrase concernant la rencontre d'une erreur d'énoncé
14. `corrige` : Produire le document corrigé en utilisant les macros `\grillereponse{}`

### Autres consignes et réglages

Ces commandes sont facultatives. Les consignes valent `false` par défaut et n'ajoutent alors rien.

| Commande | Défaut | Effet avec `true` |
| --- | --- | --- |
| `\qcm{...}` | `false` | consigne QCM : « entourer la ou les bonnes réponses » (mode classique) ou « cochez ou noircissez les cases » (mode `amc`) |
| `\qcmgradescope{...}` | `false` | réponses sur le document réponse, avec indication de la version du sujet (Gradescope) |
| `\moodle{...}` | `false` | réponses à saisir exclusivement sur Moodle |
| `\moodledegrade{...}` | `false` | avertit que le sujet est la version papier d'une évaluation Coderunner/Moodle |
| `\soin{...}` | `false` | rappel sur le soin de la copie (points négatifs si illisible) |
| `\malus{...}` | `false` | annonce un malus de -1/3 par réponse fausse |
| `\luck{...}` | `true` | « Bon courage ! » en fin de consignes ; `false` le retire |
| `\location{...}` | `Bordeaux-Lille-Lyon-Paris` | texte affiché après « ESME » quand `\esme{true}` |
| `\logo{<image>}` | | remplace le logo ; à placer **après** `\esme{...}`, qui le réinitialise |

Les consignes sont affichées dans cet ordre : document réponse (si `\grille{true}`), documents, moyens
de calcul, annexe, dispositions, QCM, Gradescope, Moodle, soin, malus, version Moodle, bon courage.
Elles n'apparaissent pas dans l'édition corrigée.

### Exercices, questions et réponses (mode classique)

| Commande | Rôle |
| --- | --- |
| `\exercice{<titre>}` ou `\exercice{<titre>}[<taille>]` | « Exercice n : titre » ; remet à zéro la numérotation des questions. Taille par défaut `\Large`. Titre vide : « Exercice n » seul. |
| `\question{<texte>}` ou `\question[<style>]{<texte>}` | « Qn. texte » ; le style optionnel (ex. `\color{red}`) s'applique au numéro |
| `\grillereponse[<h>][<corrigé grille>][<énoncé grille>][<énoncé sans grille>]{<réponse>}` | voir ci-dessous |
| `\maketitle` | page de titre (titre, durée, logo, nom/prénom si grille, barème, consignes) |
| style de page `esmestyle` | pied de page : numéro, logo, rappel épreuve-promo-année-module (préfixé « Corrigé » dans le corrigé) |

`\grillereponse` adapte son rendu à l'édition compilée :

| Édition | `\grille{false}` | `\grille{true}` |
| --- | --- | --- |
| énoncé (`\corrige{false}`) | argument 4 (énoncé sans grille) | grille vide de hauteur `<h>` (défaut `1cm`) puis argument 3 |
| corrigé (`\corrige{true}`) | la réponse | la réponse écrite dans la grille, puis argument 2 |

Avec une hauteur `0cm`, aucune grille n'est tracée. Dans le corrigé, une réponse vide est remplacée par
« Aucune réponse n'a été fournie pour cette question. ».

Si `\corrige{true}` vous pouvez utiliser la commande `\grillereponse[10cm]{Le texte de la réponse}`
qui insère une grille réponse de 10cm de hauteur et permet de définir le texte de la réponse.

### Sujet en français et en anglais.

Vous pouvez utiliser la commande `\fr{<texte en français>}{<texte en anglais>}` 
pour permettre d'interpréter à la fois le texte en français et en anglais selon 
la langue utilisée en option du paquet `babel`.

Note : Vous pouvez utiliser la commande `\fr{}{}` à l'intérieur d'autres commandes. Cela peut être utile 
pour la définition des variables précédentes ou les commandes `\exercice{}`, `\question{}` ou `\grillereponse{}`. 
```latex
\module{\fr{Mathématiques}{Mathematics}}

\exercice{\fr{Le pendule simple}{Pendulum}}

\question{\fr{Quelle est la valeur de $\pi$ ?}{What is the value of $\pi$?}}

\grillereponse[6cm]{\fr{La réponse est $\sqrt{2}$}{The answer is $\sqrt{2}$}}
```

Les booléens `langfrancais` et `langenglish` (`\iflangfrancais ... \else ... \fi`) sont aussi disponibles.

### Mode AMC

```latex
\usepackage[francais]{babel}
\usepackage[box,completemulti]{automultiplechoice}
\usepackage[amc]{examen}
\promo{IngéSUP}\module{Python}\annee{2025-2026}\epreuve{QCM}\dureeEval{30 minutes}
\esme{true}\qcm{true}\malus{true}
\baremeEval{Chaque question vaut 1 point.}

\begin{document}
\onecopy{1}{%
  \EnteteExamen
  \begin{question}{q1} ... \end{question}
}
\end{document}
```

`\EnteteExamen` affiche le logo, l'année, la promo, le module, l'épreuve et la durée, le champ nom
(`\champnom`), le barème puis les consignes.

### Dépendances

`examen` charge `fancyhdr`, `graphicx`, `amsmath`, `tikz` (bibliothèques `calc`, `positioning`, `tikzmark`,
`quotes`, `angles`, `arrows.meta`, `bending`, `automata`, `shapes`, `shapes.geometric`, `babel`,
`decorations.text`, `matrix`, `fill.image`, `intersections`), `tkz-euclide`, `tikz-3dplot`, `xargs`,
`xspace`, `xstring` et `ifthen`. Il ne demande pas `-shell-escape`.

Le paquet définit aussi les noms courts `\fr`, `\name`, `\question`, `\exercice`, `\corrige`, `\grille`,
`\logo` et les compteurs `numexos`, `numques` : ne pas le charger en même temps que `td`.

### Exemples :
Plusieurs exemples sont présentés dans le repertoire `exemples`, chacun avec son PDF :

| Fichier | Contenu |
| --- | --- |
| `exemple_sujet.tex`, `exemple_sujet_corrige.tex` | sujet simple et son corrigé |
| `exemple_sujet_grille.tex`, `exemple_sujet_grille_corrige.tex` | sujet avec grilles réponse et son corrigé |
| `exemple_sujet_deuxlangues.tex`, `exemple_sujet_deuxlangues_corrige.tex` | sujet bilingue avec `\fr{}{}` |
| `exemple_sujet_grille_deuxlangues.tex`, `exemple_sujet_grille_deuxlangues_corrige.tex` | sujet bilingue avec grilles |
| `exemple_sujet_consignes.tex` | toutes les consignes facultatives, `\location`, barème en tableau, `\question[<style>]`, `\ifeditioncorrige` |
| `exemple_sujet_amc.tex` | QCM en mode `amc` avec `\EnteteExamen` et `\baremeEval` (demande `automultiplechoice`) |

### Astuces

#### Variables utiles
Il n'est pas nécessaire d'utiliser grillereponse pour obtenir un corrigé.
Il est également possible d'utiliser `\ifeditiongrillereponse` si l'on souhaite
que certaines parties ne soient affichées que dans le cas de l'édition avec grille réponse,
et `\ifeditioncorrige` (ou son inverse `\ifnoteditioncorrige`) pour l'édition corrigée,
ou encore avec la construction plus globale :
```latex
\ifeditioncorrige
    Ce qui sera affiché au corrigé
\else
    Ce qui ne sera pas affiché dans le corrigé
\fi
```

#### Pour la compilation 

Il est tout à fait possible de n'avoir qu'un seul et unique fichier `.tex` et
de compiler les différentes versions à l'aide d'un script qui filtre les valeurs
de la langue, des paramètres de grille réponse ou de corrigé.

On pourra par exemple utiliser les instructions dans le fichier source:
```latex
\usepackage[__LANG__]{babel}
\corrige{__CORRIGE__}
\grille{__GRILLE__} 
```
et appliquer un filtre avant la compilation 
```bash
cat ${texin} | sed s/__LANG__/${lang}/g |
               sed s/__CORRIGE__/${corrige}/g |
                sed s/__GRILLE__/${grille}/g > ${texout}.tex
```
en bouclant sur toutes les valeurs souhaitées. Le script [compall](../compall/README.md) fait exactement cela.

#### Page de titre
<img src="../img/exemple_sujet_grille-0.png" width="800" class="center">

#### Exemple de grille de réponse 
<img src="../img/exemple_sujet_grille-1.png" width="800" class="center">
