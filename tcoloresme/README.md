# Paquet `tcoloresme`

Macros `tcolorbox` utilisées dans les documents ESME (TD, cours) : boîtes de console, de code (`minted`), etc.

```latex
\usepackage{tcoloresme}
```

Ce paquet s'appelait auparavant `tcolorfmv`. Un fichier `tcolorfmv.sty` est conservé pour compatibilité :
il charge `tcoloresme` et affiche un avertissement. Remplacez `\usepackage{tcolorfmv}` par
`\usepackage{tcoloresme}` dans vos documents, ce fichier de compatibilité sera retiré ensuite.

## Prérequis

* **`-shell-escape`** : le paquet charge la bibliothèque `minted` de `tcolorbox`, il faut donc compiler avec
  `pdflatex -shell-escape` (voir [Compilation avec minted](../README.md#compilation-avec-minted)) et disposer
  de Pygments.
* **Couleurs** : certaines boîtes utilisent des couleurs que le paquet ne définit pas.
  * `tips` (`Melon`) et `principe` (`Black`) demandent `xcolor` avec l'option `dvipsnames` ;
  * `bbox`, `ttheorem` (`col1`) et `rrappel` (`col2`) demandent les couleurs `col1` et `col2`, définies par
    `tikzfmv` ([FilipeVasconcelos/texmf](https://github.com/FilipeVasconcelos/texmf)) ou par vous-même.

  Sans elles, la compilation s'arrête sur `Undefined color`. Préambule qui fonctionne seul :

  ```latex
  \usepackage[dvipsnames]{xcolor}   % avant tcoloresme
  \usepackage{tcoloresme}
  \colorlet{col1}{NavyBlue}          % inutile si tikzfmv est chargé
  \colorlet{col2}{BrickRed}
  ```

## Boîtes disponibles

Toutes les boîtes acceptent en premier argument optionnel des options `tcolorbox` supplémentaires
(ex. `\begin{code}[colback=green!8] ... \end{code}`). Celles qui ont un titre le prennent en argument obligatoire.

| Environnement | Titre | Aspect | Coupure de page |
| --- | --- | --- | --- |
| `tips` | oui | cadre `Melon`, fond `Melon!10` | non |
| `criteria` | oui | cadre et fond gris clair | non |
| `btheorem` | oui | cadre et fond gris clair | oui |
| `bdefinition` | oui | cadre et fond gris clair | non |
| `principe` | oui | titre blanc sur `Black`, fond `Black!10` | non |
| `ttheorem` | oui | titre blanc sur `col1`, fond blanc | oui |
| `rrappel` | oui | titre blanc sur `col2`, fond blanc | oui |
| `code` | non | fond bleu clair, coins droits | oui |
| `codebashverbatim` | non | fond bleu clair, coins droits | oui |
| `doc` | non | fond rouge clair, coins droits | oui |
| `resultatbashverbatim` | non | fond rouge clair, coins droits | oui |
| `codebash` | oui | fond bleu clair, sans cadre, 90 % de la largeur, centré | oui |
| `resultatbash` | non | fond rouge clair, sans cadre, 90 % de la largeur, centré | oui |
| `bequation` | non | fond gris, pleine largeur | non |
| `bequationm` | non | fond gris, largeur 50 mm, partie basse en `\small` | non |
| `bbox` | non | cadre `col1`, fond blanc | non |

Exemple :

```latex
\begin{tips}{Astuce}
  Utilisez la touche Tab pour compléter les noms de fichiers.
\end{tips}
```

Un style `fmvstyle` (cadre jaune foncé, ombre portée) est aussi défini : `\begin{code}[fmvstyle] ... \end{code}`.

## Listings de code (`minted`)

| Environnement | Langage | Rôle |
| --- | --- | --- |
| `bashbox` | `bash` | listing encadré (cadre noir, ombre bleue), coupure de page possible |
| `consolebox` | `console` | même boîte pour une session de terminal (invite `$` et sorties) |
| `rbash`, `rconsole` | `bash`, `console` | environnements `minted` simples (`tabsize=4`), sans boîte |

```latex
\begin{bashbox}
for f in *.txt; do wc -l "$f"; done
\end{bashbox}

\begin{consolebox}[console fontsize=\footnotesize]
$ ls -l
total 0
\end{consolebox}
```

La taille de police vaut `\small` par défaut ; elle se règle avec la clé `bash fontsize=...` ou
`console fontsize=...` (dans `\tcbset{...}` ou en option de la boîte). Ces deux clés partagent aujourd'hui
la même valeur : en changer une change aussi l'autre.

Pour un autre langage, `\mynewminted{<nom>}{<langage>}{<options minted>}` crée l'environnement `minted`
`<nom>` et le style `myminted/<nom>`, à utiliser dans une boîte `\newtcblisting` :

```latex
\mynewminted{rpython}{python}{tabsize=4}
\newtcblisting{pythonbox}[1][]{listing only, enhanced, breakable, myminted/rpython, #1}
```

## Exemple

`exemples/exemple_tcoloresme.tex` (et son PDF) montre toutes les boîtes, les listings et la création d'une
boîte pour un autre langage :

```bash
cd exemples && pdflatex -shell-escape exemple_tcoloresme.tex
```

## Dépendances

`tcolorbox` avec les bibliothèques `skins`, `breakable`, `many`, `listings` et `minted` (qui chargent
`tikz`, `listings` et `minted`). Le réglage `shield externalize` est appliqué à toutes les boîtes.
