# workflow

Ce dépôt fait partie du projet **Les divinités païennes dans la patristique latine : une approche computationnelle**. Vue d'ensemble, conventions d'annotation et données : voir [DATA](https://github.com/[utilisateur]/DATA).

Il contient la feuille de style XSLT qui prépare le XML avant la reconnaissance d'entités nommées : elle ajoute un identifiant (`xml:id`) à chaque mot.

## Rôle dans le pipeline

Le XML de Corpus Corporum est lu **directement** par LatinCy, sans passer par un fichier texte brut (voir le dépôt [latincy](https://github.com/[utilisateur]/latincy)). La seule transformation nécessaire est donc l'ajout des identifiants de mots. Ils relient chaque ligne du CSV de LatinCy, puis les corrections manuelles, au mot exact du XML.

```
XML de départ  →  ajout_id.xsl  →  XML avec xml:id  →  latincy
```

## Contenu

```
workflow/
  xslt/
    ajout_id.xsl    ajoute un xml:id à chaque <cc:w>
```

## Ce que fait `ajout_id.xsl`

La feuille ajoute un attribut `xml:id` (`w000001`, `w000002`, etc.) à chaque élément `<cc:w>` qui n'en a pas. Le reste du document est copié à l'identique, y compris les balises déjà posées (`<persName>`, etc.).

- Les mots qui ont déjà un `xml:id` sont laissés tels quels.
- Les identifiants suivent l'ordre du texte et sont numérotés sur l'ensemble du fichier.
- La feuille est en XSLT 1.0, compatible avec XML Copy Editor.
- Espace de noms utilisé pour `cc` : `http://mlat.uzh.ch/2.0` (à vérifier dans l'élément racine du XML).

## Utilisation dans XML Copy Editor

1. Faire une copie de sauvegarde du XML.
2. Ouvrir le XML : c'est lui qui doit être le document actif.
3. Menu **XML > XSLT**, puis choisir `ajout_id.xsl`.
4. Le résultat s'ouvre dans un nouvel onglet : l'enregistrer avec **File > Save As** sous un nouveau nom, par exemple avec le suffixe `_id` (`Tertadnat_pos_id.xml`). Ne pas écraser l'original.
5. Vérifier : **XML > Check Well-Formedness**, puis compter les `<cc:w ` (Edit > Find) et comparer avec le nombre de mots attendu.

Fichier d'entrée : XML de [DATA](https://github.com/[utilisateur]/DATA) (`xml_pos_corr/` ou dossier équivalent).
Fichier de sortie : XML avec identifiants, qui sert de point de départ à [latincy](https://github.com/[utilisateur]/latincy).

## Points de vigilance

- **Ne lancer cette étape qu'une seule fois par texte.** Une fois les identifiants posés, ne plus les régénérer : la correspondance avec le CSV (colonne `ID_XML`) serait perdue. Travailler ensuite uniquement sur le fichier avec identifiants.
- Ajouter des balises d'entités autour des mots ne change pas les identifiants. En revanche, ajouter, supprimer ou fusionner des `<cc:w>` après cette étape décale la correspondance avec le CSV.
- Un `xml:id` doit être unique. Avec plusieurs œuvres, chaque fichier est numéroté séparément : le nom de l'œuvre, porté par le nom de fichier, lève l'ambiguïté. Pour fusionner plusieurs œuvres dans un seul fichier, ajouter un préfixe par œuvre.
- Si le XML n'a pas de mots `<cc:w>` à l'adresse d'espace de noms indiquée, la feuille n'ajoute rien : vérifier l'adresse dans l'élément racine.

## Versions

Éditeur : XML Copy Editor [version à compléter]
