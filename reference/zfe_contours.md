# Contours des zones à faibles émissions (ZFE)

Contour de chacune des 25 ZFE, obtenu en réunissant les contours de ses
communes : une ligne par ZFE.

## Usage

``` r
zfe_contours
```

## Format

Un objet `sf` de 25 lignes et 4 colonnes :

- zfe_id:

  Identifiant court de la ZFE.

- zfe_nom:

  Nom de la ZFE.

- nb_communes:

  Nombre de communes de la ZFE.

- geom:

  Contour de la ZFE (système de coordonnées WGS 84, EPSG:4326).

## Source

Calculé à partir de
[`zfe_communes_sf`](https://ladododahoue.github.io/zfeFR/reference/zfe_communes_sf.md)
(IGN, Admin Express).

## Limites

Le contour suit les limites des communes. Il est donc plus large que le
périmètre réel de la ZFE quand une commune n'est couverte qu'en partie
(voir
[`zfeFR-package`](https://ladododahoue.github.io/zfeFR/reference/zfeFR-package.md)).

## Examples

``` r
if (requireNamespace("sf", quietly = TRUE)) {
  plot(sf::st_geometry(zfe_contours))
}
```
