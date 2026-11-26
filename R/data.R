#' zfeFR : zones à faibles émissions et parc automobile communal en France
#'
#' Référentiel ouvert et sourcé des 25 zones à faibles émissions (ZFE)
#' françaises au 1er janvier 2025, panel communal du parc de voitures des
#' particuliers (2011-2026) et contours des communes et des ZFE.
#'
#' @section Jeux de données:
#' \itemize{
#'   \item \code{\link{zfe_communes}} : les communes de chaque ZFE.
#'   \item \code{\link{zfe_calendrier}} : les règles en vigueur et les étapes
#'     prévues pour les voitures.
#'   \item \code{\link{zfe_sources}} : les sources du référentiel.
#'   \item \code{\link{panel_communes}} : le parc de voitures des
#'     particuliers, par commune et par année.
#'   \item \code{\link{zfe_communes_sf}} et \code{\link{zfe_contours}} : les
#'     contours des communes et des ZFE.
#' }
#'
#' @section Limites communes à tous les jeux de données:
#' Chaque page d'aide décrit les limites propres à son jeu de données. Les
#' points suivants valent pour l'ensemble du package.
#' \itemize{
#'   \item \strong{Une photographie au 1er janvier 2025.} Les communes et les
#'     règles sont celles en vigueur à cette date. Les communes entrées dans
#'     une ZFE après cette date (par exemple dans la métropole de
#'     Clermont-Ferrand en mars 2025) n'y figurent pas.
#'   \item \strong{Paris, Lyon et Marseille.} Chacune de ces villes a une
#'     seule ligne, sous le code Insee de la ville (75056 pour Paris, 69123
#'     pour Lyon, 13055 pour Marseille). Les arrondissements n'ont pas de
#'     ligne à part : ils sont tous inclus dans la ligne de la ville.
#'   \item \strong{Communes couvertes en partie.} Une commune dont seule une
#'     partie est dans une ZFE est traitée comme si elle y était tout entière.
#'     C'est le cas, au moins, de Bron et Vénissieux (secteurs situés à
#'     l'intérieur du boulevard Laurent-Bonnevay, ZFE de Lyon), de Colomiers
#'     et Tournefeuille (ZFE de Toulouse), de Tinqueux (seule la section de
#'     l'autoroute A344, ZFE de Reims), d'Octeville-sur-Mer et de
#'     Fontaine-la-Mallet (une petite partie de leur territoire, ZFE du
#'     Havre). Cette liste n'est peut-être pas complète.
#'   \item \strong{Un référentiel saisi à la main.} Il a été construit et
#'     vérifié par l'autrice à partir des sources citées dans
#'     \code{\link{zfe_sources}}. Il n'a pas encore été comparé à la Base
#'     nationale consolidée des ZFE (transport.data.gouv.fr).
#'   \item \strong{Contexte juridique.} La suppression des ZFE, prévue par la
#'     loi de simplification de la vie économique, a été censurée par le
#'     Conseil constitutionnel (décision n° 2026-903 DC du 21 mai 2026) : les
#'     ZFE restent en vigueur.
#' }
#'
#' @section Licences:
#' Le code est sous licence MIT. Les données sont diffusées sous Licence
#' Ouverte 2.0 (Etalab), comme les données du SDES et de l'IGN dont elles
#' sont issues.
#'
#' @keywords internal
"_PACKAGE"


#' Communes des zones à faibles émissions (ZFE)
#'
#' Table de passage entre les communes et les 25 zones à faibles émissions
#' (ZFE) françaises, au 1er janvier 2025 : une ligne par commune située dans
#' une ZFE.
#'
#' @format Un tableau (tibble) de 371 lignes et 6 colonnes :
#' \describe{
#'   \item{code_commune}{Code Insee de la commune (5 caractères). Paris, Lyon
#'     et Marseille ont chacune une seule ligne, sous le code de la ville
#'     (75056, 69123, 13055) : leurs arrondissements n'ont pas de ligne à
#'     part, ils sont tous inclus dans la ligne de la ville.}
#'   \item{nom_commune}{Nom de la commune.}
#'   \item{zfe_id}{Identifiant court de la ZFE, en majuscules et sans accent
#'     (par exemple \code{STRASBOURG}, \code{SAINT_ETIENNE}).}
#'   \item{zfe_nom}{Nom de la ZFE.}
#'   \item{date_entree}{Date d'entrée de la commune dans la ZFE, telle que
#'     donnée par la liste du ministère (classe \code{Date}).}
#'   \item{source_id}{Identifiant de la source, à retrouver dans
#'     \code{\link{zfe_sources}}.}
#' }
#'
#' @section Limites:
#' Voir aussi les limites communes à tous les jeux de données dans
#' \code{\link{zfeFR-package}} (photographie au 1er janvier 2025, communes
#' couvertes en partie, arrondissements).
#' \itemize{
#'   \item \code{date_entree} est la date donnée par la liste du ministère :
#'     celle de la première restriction de la ZFE, quel que soit le type de
#'     véhicule visé. Dans certaines ZFE, les voitures ont été concernées dès
#'     cette date ; dans d'autres, les premières restrictions ont pu viser
#'     d'abord les utilitaires et les poids lourds. Ce point n'a pas été
#'     vérifié ZFE par ZFE : \code{date_entree} n'est donc pas forcément la
#'     date de la première interdiction pour les voitures.
#'   \item Quand seul le mois d'entrée est connu, la date retenue est le 1er
#'     du mois.
#'   \item À Grenoble, seules les 13 communes où les voitures sont concernées
#'     sont retenues (et non les communes où seuls les utilitaires et les poids
#'     lourds le sont).
#'   \item Le Grand Paris compte ici 68 communes, d'après la liste du
#'     ministère ; la Métropole du Grand Paris en annonce davantage.
#' }
#'
#' @source Liste des ZFE réglementaires au 1er janvier 2025 (ministère de la
#'   Transition écologique), complétée et vérifiée par l'autrice. Voir
#'   \code{\link{zfe_sources}}.
#'
#' @seealso \code{\link{zfe_calendrier}} pour les règles de chaque ZFE,
#'   \code{\link{zfe_communes_sf}} pour les contours.
#'
#' @examples
#' head(zfe_communes)
#' table(zfe_communes$zfe_nom)
"zfe_communes"


#' Règles et calendrier des zones à faibles émissions (ZFE)
#'
#' Règles en vigueur au 1er janvier 2025 et étapes annoncées pour les
#' voitures particulières, ZFE par ZFE : une ligne par ZFE et par étape.
#'
#' @format Un tableau (tibble) de 37 lignes et 8 colonnes :
#' \describe{
#'   \item{zfe_id}{Identifiant court de la ZFE (voir
#'     \code{\link{zfe_communes}}).}
#'   \item{zfe_nom}{Nom de la ZFE.}
#'   \item{etape}{\code{actuel} pour la règle en vigueur au 1er janvier 2025
#'     (une ligne par ZFE), \code{prevu} pour une étape annoncée.}
#'   \item{critair_seuil}{Vignette la plus récente interdite :
#'     \code{NC} (non classées), \code{5}, \code{4}, \code{3}, \code{2}, ou
#'     \code{aucun} si aucune voiture n'est interdite. Un seuil interdit aussi
#'     toutes les vignettes plus anciennes : \code{4} signifie que les
#'     Crit'Air 4, 5 et les voitures non classées sont interdites.}
#'   \item{statut}{Propriétaires visés : \code{TOUS}, \code{PAR}
#'     (particuliers) ou \code{PRO} (professionnels).}
#'   \item{date_debut}{Date de début de l'étape (classe \code{Date}). Toujours
#'     renseignée pour les étapes prévues ; souvent vide pour les règles en
#'     vigueur.}
#'   \item{source_id}{Identifiant de la source, à retrouver dans
#'     \code{\link{zfe_sources}}.}
#'   \item{commentaire}{Précisions (par exemple, une étape qui ne concerne
#'     qu'une partie des communes de la ZFE).}
#' }
#'
#' @section Limites:
#' Voir aussi les limites communes à tous les jeux de données dans
#' \code{\link{zfeFR-package}} (dont le contexte juridique).
#' \itemize{
#'   \item Seules les règles visant les voitures particulières sont
#'     enregistrées. Les règles propres aux utilitaires et aux poids lourds ne
#'     le sont pas.
#'   \item Le tableau donne la règle en vigueur au 1er janvier 2025, pas
#'     l'historique complet des seuils.
#'   \item \code{aucun} : la ZFE existe mais n'interdit aucune voiture de
#'     particulier en 2025 (Dijon, par dérogation ; Nancy et Saint-Étienne,
#'     où les règles visent d'autres véhicules). À Clermont-Ferrand, seules
#'     les voitures non classées des professionnels sont visées
#'     (\code{statut = "PRO"}).
#'   \item Seules les étapes annoncées de façon suffisamment certaine sont
#'     enregistrées : l'étape envisagée à Lyon en 2028, par exemple, ne l'est
#'     pas.
#'   \item Les étapes prévues peuvent être reportées ou modifiées. Par
#'     exemple, l'Eurométropole de Strasbourg a annoncé en octobre 2026 un
#'     projet de report de l'interdiction des Crit'Air 3 de 2027 à 2028, non
#'     intégré dans cette version.
#'   \item Les dérogations individuelles et les modalités de contrôle ne sont
#'     pas prises en compte.
#' }
#'
#' @source Arrêtés et sites officiels des collectivités, recensés par
#'   l'autrice. Voir \code{\link{zfe_sources}}.
#'
#' @examples
#' # Règle en vigueur dans chaque ZFE
#' subset(zfe_calendrier, etape == "actuel")
#'
#' # Étapes prévues
#' subset(zfe_calendrier, etape == "prevu")
"zfe_calendrier"


#' Sources du référentiel des ZFE
#'
#' Liste des documents utilisés pour construire \code{\link{zfe_communes}}
#' et \code{\link{zfe_calendrier}} : une ligne par source.
#'
#' @format Un tableau (tibble) de 26 lignes et 4 colonnes :
#' \describe{
#'   \item{source_id}{Identifiant de la source (\code{S001}, \code{S002}...).
#'     \code{S001} est la liste des ZFE réglementaires au 1er janvier 2025
#'     publiée par le ministère.}
#'   \item{titre}{Titre du document ou de la page.}
#'   \item{url}{Adresse du document.}
#'   \item{date_consultation}{Date de consultation (classe \code{Date}).}
#' }
#'
#' @source Recensement de l'autrice.
#'
#' @examples
#' zfe_sources[, c("source_id", "titre")]
"zfe_sources"


#' Parc de voitures des particuliers par commune et par année
#'
#' Panel de toutes les communes françaises de 2011 à 2026 : nombre de voitures
#' particulières appartenant à des particuliers, part des vignettes
#' Crit'Air 3, 4, 5 et non classées, et statut de la commune vis-à-vis des
#' ZFE. Une ligne par commune et par année.
#'
#' @format Un tableau (tibble) de 559 536 lignes (34 971 communes × 16 ans)
#'   et 9 colonnes :
#' \describe{
#'   \item{code_commune}{Code Insee de la commune (5 caractères). Paris, Lyon
#'     et Marseille ont chacune une seule ligne par année, sous le code de la
#'     ville (75056, 69123, 13055) : les voitures de tous leurs
#'     arrondissements y sont additionnées. Il n'y a pas de ligne par
#'     arrondissement.}
#'   \item{annee}{Année du parc, compté au 1er janvier (2011 à 2026).}
#'   \item{nb_total}{Nombre de voitures particulières appartenant à des
#'     particuliers, dont la vignette Crit'Air est connue.}
#'   \item{nb_vieilles}{Nombre de ces voitures classées Crit'Air 3, 4, 5 ou non
#'     classées.}
#'   \item{part_vieilles}{\code{nb_vieilles / nb_total}, entre 0 et 1. Vide
#'     (\code{NA}) si la commune n'a aucune voiture cette année-là.}
#'   \item{zfe_id}{Identifiant de la ZFE de la commune ; vide (\code{NA}) hors
#'     ZFE.}
#'   \item{groupe}{\code{Hors ZFE}, \code{ZFE avec interdiction} (la ZFE
#'     interdit au moins une vignette aux particuliers) ou
#'     \code{ZFE sans interdiction voitures} (Dijon, Nancy, Saint-Étienne,
#'     et Clermont-Ferrand où seuls les professionnels sont visés).}
#'   \item{annee_traitement}{Premier parc mesuré après l'entrée en ZFE :
#'     année de \code{date_entree} + 1, puisque le parc est compté au
#'     1er janvier. Vide (\code{NA}) hors ZFE.}
#'   \item{traitee}{\code{TRUE} si la commune est dans une ZFE avec
#'     interdiction et que \code{annee >= annee_traitement}.}
#' }
#'
#' @section Limites:
#' Voir aussi les limites communes à tous les jeux de données dans
#' \code{\link{zfeFR-package}} : en particulier, toutes les voitures d'une
#' commune couverte en partie par une ZFE sont comptées comme étant en ZFE.
#' \itemize{
#'   \item Le parc est celui des voitures \emph{en circulation} (immatriculées,
#'     sans sortie déclarée, et à jour de leur contrôle technique ou le
#'     passant avec un retard acceptable), rattachées à la commune du
#'     propriétaire. Les voitures qui circulent dans une ZFE sans y être
#'     immatriculées (navetteurs) ne sont donc pas comptées dans cette ZFE.
#'   \item Les données de 2026 sont en partie estimées : pour les voitures en
#'     retard de contrôle technique, le SDES applique une probabilité de
#'     passage du contrôle.
#'   \item Seules les voitures appartenant à des particuliers sont retenues.
#'     Les voitures en location longue durée sont probablement enregistrées
#'     au nom d'une entreprise : elles ne seraient alors pas comptées ici.
#'   \item Les voitures dont la commune est inconnue (code 00000) et celles
#'     dont la vignette Crit'Air est inconnue sont exclues.
#'   \item L'indicateur (Crit'Air 3, 4, 5 et non classées) est le même pour
#'     toutes les communes, quelle que soit la règle de leur ZFE.
#'   \item Pour un groupe de communes, additionner \code{nb_vieilles} et
#'     \code{nb_total} donne une part pondérée par le nombre de voitures ;
#'     faire la moyenne de \code{part_vieilles} donne la situation de la
#'     commune moyenne. Les deux ne sont pas égales.
#' }
#'
#' @source SDES (ministère de la Transition écologique), données communales
#'   du parc de véhicules routiers au 1er janvier, diffusées sur data.gouv.fr
#'   sous Licence Ouverte 2.0. Statut ZFE : \code{\link{zfe_communes}} et
#'   \code{\link{zfe_calendrier}}.
#'
#' @examples
#' # Part de vieilles voitures par groupe en 2025 (pondérée par le parc)
#' p25 <- subset(panel_communes, annee == 2025)
#' tapply(p25$nb_vieilles, p25$groupe, sum) / tapply(p25$nb_total, p25$groupe, sum)
"panel_communes"


#' Contours des communes des ZFE
#'
#' Contours géographiques (polygones) des 371 communes de
#' \code{\link{zfe_communes}}, simplifiés pour alléger le fichier.
#'
#' @format Un objet \code{sf} de 371 lignes et 5 colonnes :
#' \describe{
#'   \item{code_commune}{Code Insee de la commune. Pour Paris, Lyon et
#'     Marseille, un seul contour par ville, arrondissements compris.}
#'   \item{nom_commune}{Nom de la commune.}
#'   \item{zfe_id}{Identifiant court de la ZFE.}
#'   \item{zfe_nom}{Nom de la ZFE.}
#'   \item{geom}{Contour de la commune (système de coordonnées WGS 84,
#'     EPSG:4326).}
#' }
#'
#' @section Limites:
#' Les contours viennent de la version « cartographique » d'Admin Express
#' (COG Carto), déjà simplifiée par l'IGN. Ils ont été simplifiés une seconde
#' fois, avec une tolérance d'environ 30 mètres, pour alléger le fichier. Ils
#' conviennent pour des cartes, pas pour des calculs précis de surface ou de
#' distance : de petits écarts, trous ou chevauchements peuvent apparaître le
#' long des limites entre communes voisines. Le package \code{sf} est
#' nécessaire pour les manipuler.
#'
#' @source IGN, Admin Express COG Carto (dernière édition disponible),
#'   téléchargé le 13 novembre 2026 via le service WFS de la Géoplateforme,
#'   sous Licence Ouverte 2.0.
#'
#' @examples
#' if (requireNamespace("sf", quietly = TRUE)) {
#'   strasbourg <- zfe_communes_sf[zfe_communes_sf$zfe_id == "STRASBOURG", ]
#'   plot(sf::st_geometry(strasbourg))
#' }
"zfe_communes_sf"


#' Contours des zones à faibles émissions (ZFE)
#'
#' Contour de chacune des 25 ZFE, obtenu en réunissant les contours de ses
#' communes : une ligne par ZFE.
#'
#' @format Un objet \code{sf} de 25 lignes et 4 colonnes :
#' \describe{
#'   \item{zfe_id}{Identifiant court de la ZFE.}
#'   \item{zfe_nom}{Nom de la ZFE.}
#'   \item{nb_communes}{Nombre de communes de la ZFE.}
#'   \item{geom}{Contour de la ZFE (système de coordonnées WGS 84,
#'     EPSG:4326).}
#' }
#'
#' @section Limites:
#' Le contour suit les limites des communes. Il est donc plus large que le
#' périmètre réel de la ZFE quand une commune n'est couverte qu'en partie
#' (voir \code{\link{zfeFR-package}}).
#'
#' @source Calculé à partir de \code{\link{zfe_communes_sf}} (IGN, Admin
#'   Express).
#'
#' @examples
#' if (requireNamespace("sf", quietly = TRUE)) {
#'   plot(sf::st_geometry(zfe_contours))
#' }
"zfe_contours"
