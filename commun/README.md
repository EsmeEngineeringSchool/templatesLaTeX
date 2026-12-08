# Noyau commun `esme-base`

`esme-base.sty` regroupe ce que `td` et `examen` partageaient en double :

* les métadonnées `\promo`, `\module`, `\logo`, `\esme`, `\location` ;
* les éditions `\corrige{true|false}` et `\grille{true|false}`, la macro `\fr{français}{anglais}` ;
* les compteurs `numexos` / `numques` et `\question` ;
* le tracé de la grille réponse et `\logoIMG`.

Il est chargé automatiquement par `td` et `examen` : il suffit qu'il soit trouvable (à côté du `.tex`
ou dans TEXMFHOME, voir le [README principal](../README.md#installation)). Il n'est pas destiné à être
chargé directement dans un document. Les macros des documents existants ne changent pas.
