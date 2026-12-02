# workflow

Ce dépôt fait partie du projet **Les divinités païennes dans la patristique latine : une approche computationnelle**. Vue d'ensemble, conventions d'annotation et données : voir [DATA](https://github.com/[utilisateur]/DATA).

Il contient les scripts de préparation du XML : ajout des identifiants de mots et transformation du XML en texte brut pour LatinCy.

## Contenu

```
workflow/
  xslt/
    ajout_id.xsl       ajoute un xml:id à chaque <cc:w>
    xml_vers_txt.xsl   transforme le XML en texte brut
```

## Étape 1 : ajouter les identifiants de mots

`ajout_id.xsl` ajoute un attribut `xml:id` (`w000001`, `w000002`…) à chaque `<cc:w>` qui n'en a pas. Le reste du document, y compris les balises `<persName>` déjà posées, est copié à l'identique.

- Entrée : XML de `DATA/xml/original/` (ou `annote/` si l'annotation est commencée)
- Sortie : XML de `DATA/xml/avec_id/`

Mode d'emploi dans XML Copy Editor :

1. Relever l'adresse de l'espace de noms `cc` dans l'élément racine du XML (`xmlns:cc="…"`) et la reporter dans `ajout_id.xsl`.
2. Faire une copie de sauvegarde du XML.
3. Ouvrir le XML, puis menu **XML > XSLT**, choisir `ajout_id.xsl`.
4. Enregistrer le résultat sous un nouveau nom (**File > Save As**). Ne pas écraser l'original.
5. Vérifier : **XML > Check Well-Formedness**, puis comparer le nombre de `<cc:w ` avec le nombre de lignes du CSV.

**Ne lancer cette étape qu'une seule fois par texte.** Une fois les identifiants posés, ne plus les régénérer : la correspondance avec le CSV (colonne `ID_XML`) serait perdue.

## Étape 2 : XML vers texte brut

`xml_vers_txt.xsl` extrait le texte des `<cc:w>`, dans l'ordre, pour produire le fichier lu par LatinCy.

- Entrée : XML de `DATA/xml/avec_id/`
- Sortie : fichier `.txt` transmis au dépôt [latincy](https://github.com/[utilisateur]/latincy)

[À compléter : choix de segmentation (un mot par ligne, une phrase par ligne), traitement de la ponctuation. Il doit rester possible de retrouver l'`xml:id` de chaque mot.]

## Points de vigilance

- Ajouter, supprimer ou fusionner des `<cc:w>` après l'étape 1 décale la correspondance avec le CSV. Ajouter des balises d'entités autour des mots ne pose aucun problème.
- Un `xml:id` doit être unique. Avec plusieurs œuvres, utiliser un préfixe par œuvre (`ann_w000001`, `apol_w000001`).

## Versions

Éditeur utilisé : XML Copy Editor [version à compléter]
