# zfeFR : zones à faibles émissions et parc automobile communal en France

Référentiel ouvert et sourcé des 25 zones à faibles émissions (ZFE)
françaises au 1er janvier 2025, panel communal du parc de voitures des
particuliers (2011-2026) et contours des communes et des ZFE.

## Jeux de données

- [`zfe_communes`](https://ladododahoue.github.io/zfeFR/reference/zfe_communes.md)
  : les communes de chaque ZFE.

- [`zfe_calendrier`](https://ladododahoue.github.io/zfeFR/reference/zfe_calendrier.md)
  : les règles en vigueur et les étapes prévues pour les voitures.

- [`zfe_sources`](https://ladododahoue.github.io/zfeFR/reference/zfe_sources.md)
  : les sources du référentiel.

- [`panel_communes`](https://ladododahoue.github.io/zfeFR/reference/panel_communes.md)
  : le parc de voitures des particuliers, par commune et par année.

- [`zfe_communes_sf`](https://ladododahoue.github.io/zfeFR/reference/zfe_communes_sf.md)
  et
  [`zfe_contours`](https://ladododahoue.github.io/zfeFR/reference/zfe_contours.md)
  : les contours des communes et des ZFE.

## Limites communes à tous les jeux de données

Chaque page d'aide décrit les limites propres à son jeu de données. Les
points suivants valent pour l'ensemble du package.

- **Une photographie au 1er janvier 2025.** Les communes et les règles
  sont celles en vigueur à cette date. Les communes entrées dans une ZFE
  après cette date (par exemple dans la métropole de Clermont-Ferrand en
  mars 2025) n'y figurent pas.

- **Paris, Lyon et Marseille.** Chacune de ces villes a une seule ligne,
  sous le code Insee de la ville (75056 pour Paris, 69123 pour Lyon,
  13055 pour Marseille). Les arrondissements n'ont pas de ligne à part :
  ils sont tous inclus dans la ligne de la ville.

- **Communes couvertes en partie.** Une commune dont seule une partie
  est dans une ZFE est traitée comme si elle y était tout entière. C'est
  le cas, au moins, de Bron et Vénissieux (secteurs situés à l'intérieur
  du boulevard Laurent-Bonnevay, ZFE de Lyon), de Colomiers et
  Tournefeuille (ZFE de Toulouse), de Tinqueux (seule la section de
  l'autoroute A344, ZFE de Reims), d'Octeville-sur-Mer et de
  Fontaine-la-Mallet (une petite partie de leur territoire, ZFE du
  Havre). Cette liste n'est peut-être pas complète.

- **Un référentiel saisi à la main.** Il a été construit et vérifié par
  l'autrice à partir des sources citées dans
  [`zfe_sources`](https://ladododahoue.github.io/zfeFR/reference/zfe_sources.md).
  Il n'a pas encore été comparé à la Base nationale consolidée des ZFE
  (transport.data.gouv.fr).

- **Contexte juridique.** La suppression des ZFE, prévue par la loi de
  simplification de la vie économique, a été censurée par le Conseil
  constitutionnel (décision n° 2026-903 DC du 21 mai 2026) : les ZFE
  restent en vigueur.

## Licences

Le code est sous licence MIT. Les données sont diffusées sous Licence
Ouverte 2.0 (Etalab), comme les données du SDES et de l'IGN dont elles
sont issues.

## Author

**Maintainer**: Laurence Adodo Dahoue <lauraadododahoue@gmail.com>
\[copyright holder\]
