# 04_panel.R
# Panel commune × année : part de vieilles voitures et statut ZFE

library(dplyr)
library(ggplot2)

parc_vp      <- readRDS("data/clean/parc_vp_particuliers.rds")
zfe_communes <- readRDS("data/clean/zfe_communes.rds")
zfe          <- readRDS("data/clean/zfe_calendrier.rds")

# 1. Part de vieilles voitures (Crit'Air inconnu exclu)
vieilles <- c("Crit'Air 3", "Crit'Air 4", "Crit'Air 5", "Non classé")

indicateurs <- parc_vp |>
  filter(critair != "Inconnu") |>
  group_by(code_commune, annee) |>
  summarise(nb_total   = sum(nb_vehicules),
            nb_vieilles = sum(nb_vehicules[critair %in% vieilles]),
            .groups = "drop") |>
  mutate(part_vieilles = nb_vieilles / nb_total)

# 2. ZFE qui interdisent vraiment des voitures de particuliers
zfe_restriction <- zfe |>
  filter(etape == "actuel") |>
  transmute(zfe_id,
            restriction_vp = critair_seuil_2025 != "aucun" & statut != "PRO")

# 3. Collage et statut de chaque commune
panel <- indicateurs |>
  left_join(zfe_communes |> select(code_commune, zfe_id, date_entree), by = "code_commune") |>
  left_join(zfe_restriction, by = "zfe_id") |>
  mutate(
    annee_traitement = as.integer(format(date_entree, "%Y")) + 1L,
    groupe = case_when(
      is.na(zfe_id)  ~ "Hors ZFE",
      restriction_vp ~ "ZFE avec interdiction",
      TRUE           ~ "ZFE sans interdiction voitures"),
    traitee = groupe == "ZFE avec interdiction" & annee >= annee_traitement)

# Vérifications
cat("\n-- Nombre de communes par groupe --\n")
print(panel |> distinct(code_commune, groupe) |> count(groupe))

cat("\n-- Communes sans voiture ou part manquante --\n")
print(panel |> filter(nb_total == 0 | is.na(part_vieilles)) |> count(annee))

cat("\n-- Année de traitement par ZFE --\n")
print(panel |> filter(groupe == "ZFE avec interdiction") |>
        distinct(zfe_id, annee_traitement) |> arrange(annee_traitement, zfe_id), n = 40)

saveRDS(panel, "data/clean/panel_communes.rds")

# 4. Figure 1 : part de vieilles voitures dans les trois groupes

# Communes hors ZFE retenues pour la comparaison : au moins 1 000 voitures en 2011
panel_fig <- panel |>
  group_by(code_commune) |>
  mutate(nb_2011 = nb_total[annee == 2011][1]) |>
  ungroup()

couleurs <- c("Communes en ZFE avec interdiction"    = "#C8553D",
              "Communes en ZFE sans interdiction"    = "#8C8C8C",
              "Communes hors ZFE (≥ 1 000 voitures)" = "#2E6F95")

donnees_fig1 <- panel_fig |>
  filter(groupe != "Hors ZFE" | nb_2011 >= 1000) |>
  mutate(groupe = recode(groupe,
                         "ZFE avec interdiction"          = "Communes en ZFE avec interdiction",
                         "ZFE sans interdiction voitures" = "Communes en ZFE sans interdiction",
                         "Hors ZFE"                       = "Communes hors ZFE (≥ 1 000 voitures)")) |>
  group_by(groupe, annee) |>
  summarise(part = 100 * sum(nb_vieilles) / sum(nb_total), .groups = "drop")

fig1 <- ggplot(donnees_fig1, aes(annee, part, colour = groupe)) +
  annotate("rect", xmin = 2025.5, xmax = 2026.5, ymin = -Inf, ymax = Inf, fill = "grey92") +
  annotate("text", x = 2026, y = max(donnees_fig1$part), label = "Données\nestimées",
           size = 3, colour = "grey45", vjust = 1, lineheight = 0.9) +
  geom_vline(xintercept = 2019.5, linetype = "dashed", colour = "grey50") +
  annotate("text", x = 2019.6, y = 25, label = "Premières ZFE\n(parc au 1er janv. 2020)",
           hjust = 0, size = 3, colour = "grey35", lineheight = 0.9) +
  geom_line(linewidth = 1.1) +
  geom_point(size = 1.8) +
  scale_colour_manual(values = couleurs) +
  scale_x_continuous(breaks = seq(2011, 2026, 3)) +
  scale_y_continuous(labels = function(x) paste0(x, " %"), limits = c(0, NA)) +
  labs(x = "Année (parc au 1er janvier)",
       y = "Part des Crit'Air 3, 4, 5 et non classées (%)",
       colour = NULL,
       caption = paste0(
         "Note : voitures particulières appartenant à des particuliers, vignette Crit'Air connue.\n",
         "Pour chaque groupe de communes, la part est calculée sur l'ensemble de ses voitures : les communes\n", 
         "qui en comptent le plus pèsent donc davantage.\n",
         "Les données de 2026 sont en partie estimées : pour les voitures en retard de contrôle technique,\n",
         "le SDES applique une probabilité de passage du contrôle.\n",
         "Source : SDES, données communales du parc de véhicules routiers ; référentiel ZFE.\n",
         "Auteure : L. Adodo Dahoue.")) +
  theme_minimal(base_size = 12) +
  theme(legend.position = "bottom", legend.direction = "vertical",
        panel.grid.minor = element_blank(),
        axis.title = element_text(colour = "grey30", size = 10),
        plot.caption = element_text(colour = "grey40", hjust = 0, size = 8.5, lineheight = 1.2))

print(fig1)
ggsave("output/figures/fig1_part_vieilles.png", fig1, width = 8, height = 7, dpi = 300, bg = "white")