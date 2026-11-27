# Contours des communes des ZFE

Contours géographiques (polygones) des 371 communes de
[`zfe_communes`](https://ladododahoue.github.io/zfeFR/reference/zfe_communes.md),
simplifiés pour alléger le fichier.

## Usage

``` r
zfe_communes_sf
```

## Format

Un objet `sf` de 371 lignes et 5 colonnes :

- code_commune:

  Code Insee de la commune. Pour Paris, Lyon et Marseille, un seul
  contour par ville, arrondissements compris.

- nom_commune:

  Nom de la commune.

- zfe_id:

  Identifiant court de la ZFE.

- zfe_nom:

  Nom de la ZFE.

- geom:

  Contour de la commune (système de coordonnées WGS 84, EPSG:4326).

## Source

IGN, Admin Express COG Carto (dernière édition disponible), téléchargé
le 13 novembre 2026 via le service WFS de la Géoplateforme, sous Licence
Ouverte 2.0.

## Limites

Les contours viennent de la version « cartographique » d'Admin Express
(COG Carto), déjà simplifiée par l'IGN. Ils ont été simplifiés une
seconde fois, avec une tolérance d'environ 30 mètres, pour alléger le
fichier. Ils conviennent pour des cartes, pas pour des calculs précis de
surface ou de distance : de petits écarts, trous ou chevauchements
peuvent apparaître le long des limites entre communes voisines. Le
package `sf` est nécessaire pour les manipuler.

## Examples

``` r
if (requireNamespace("sf", quietly = TRUE)) {
  strasbourg <- zfe_communes_sf[zfe_communes_sf$zfe_id == "STRASBOURG", ]
  plot(sf::st_geometry(strasbourg))
}
```
