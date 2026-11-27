# Parc de voitures des particuliers par commune et par année

Panel de toutes les communes françaises de 2011 à 2026 : nombre de
voitures particulières appartenant à des particuliers, part des
vignettes Crit'Air 3, 4, 5 et non classées, et statut de la commune
vis-à-vis des ZFE. Une ligne par commune et par année.

## Usage

``` r
panel_communes
```

## Format

Un tableau (tibble) de 559 536 lignes (34 971 communes × 16 ans) et 9
colonnes :

- code_commune:

  Code Insee de la commune (5 caractères). Paris, Lyon et Marseille ont
  chacune une seule ligne par année, sous le code de la ville (75056,
  69123, 13055) : les voitures de tous leurs arrondissements y sont
  additionnées. Il n'y a pas de ligne par arrondissement.

- annee:

  Année du parc, compté au 1er janvier (2011 à 2026).

- nb_total:

  Nombre de voitures particulières appartenant à des particuliers, dont
  la vignette Crit'Air est connue.

- nb_vieilles:

  Nombre de ces voitures classées Crit'Air 3, 4, 5 ou non classées.

- part_vieilles:

  `nb_vieilles / nb_total`, entre 0 et 1. Vide (`NA`) si la commune n'a
  aucune voiture cette année-là.

- zfe_id:

  Identifiant de la ZFE de la commune ; vide (`NA`) hors ZFE.

- groupe:

  `Hors ZFE`, `ZFE avec interdiction` (la ZFE interdit au moins une
  vignette aux particuliers) ou `ZFE sans interdiction voitures` (Dijon,
  Nancy, Saint-Étienne, et Clermont-Ferrand où seuls les professionnels
  sont visés).

- annee_traitement:

  Premier parc mesuré après l'entrée en ZFE : année de `date_entree` +
  1, puisque le parc est compté au 1er janvier. Vide (`NA`) hors ZFE.

- traitee:

  `TRUE` si la commune est dans une ZFE avec interdiction et que
  `annee >= annee_traitement`.

## Source

SDES (ministère de la Transition écologique), données communales du parc
de véhicules routiers au 1er janvier, diffusées sur data.gouv.fr sous
Licence Ouverte 2.0. Statut ZFE :
[`zfe_communes`](https://ladododahoue.github.io/zfeFR/reference/zfe_communes.md)
et
[`zfe_calendrier`](https://ladododahoue.github.io/zfeFR/reference/zfe_calendrier.md).

## Limites

Voir aussi les limites communes à tous les jeux de données dans
[`zfeFR-package`](https://ladododahoue.github.io/zfeFR/reference/zfeFR-package.md)
: en particulier, toutes les voitures d'une commune couverte en partie
par une ZFE sont comptées comme étant en ZFE.

- Le parc est celui des voitures *en circulation* (immatriculées, sans
  sortie déclarée, et à jour de leur contrôle technique ou le passant
  avec un retard acceptable), rattachées à la commune du propriétaire.
  Les voitures qui circulent dans une ZFE sans y être immatriculées
  (navetteurs) ne sont donc pas comptées dans cette ZFE.

- Les données de 2026 sont en partie estimées : pour les voitures en
  retard de contrôle technique, le SDES applique une probabilité de
  passage du contrôle.

- Seules les voitures appartenant à des particuliers sont retenues. Les
  voitures en location longue durée sont probablement enregistrées au
  nom d'une entreprise : elles ne seraient alors pas comptées ici.

- Les voitures dont la commune est inconnue (code 00000) et celles dont
  la vignette Crit'Air est inconnue sont exclues.

- L'indicateur (Crit'Air 3, 4, 5 et non classées) est le même pour
  toutes les communes, quelle que soit la règle de leur ZFE.

- Pour un groupe de communes, additionner `nb_vieilles` et `nb_total`
  donne une part pondérée par le nombre de voitures ; faire la moyenne
  de `part_vieilles` donne la situation de la commune moyenne. Les deux
  ne sont pas égales.

## Examples

``` r
# Part de vieilles voitures par groupe en 2025 (pondérée par le parc)
p25 <- subset(panel_communes, annee == 2025)
tapply(p25$nb_vieilles, p25$groupe, sum) / tapply(p25$nb_total, p25$groupe, sum)
#>                       Hors ZFE          ZFE avec interdiction 
#>                      0.2903669                      0.2423382 
#> ZFE sans interdiction voitures 
#>                      0.2692183 
```
