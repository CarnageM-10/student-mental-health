# =============================================================================
# 03_visualizations.R — Visualisations analytiques
# Projet : Baromètre de la santé mentale des étudiants
# Auteur : Fresnel Mbouma | Master Big Data — EPITECH 2026
# =============================================================================

library(ggplot2)
library(dplyr)
library(reshape2)

# Dossier de sortie
dir.create("output/figures", recursive = TRUE, showWarnings = FALSE)

df         <- read.csv("data/processed/cleaned_data.csv")
cor_matrix <- readRDS("data/processed/cor_matrix.rds")

theme_barometre <- theme_minimal(base_size = 13) +
  theme(
    plot.title      = element_text(face = "bold", size = 15, margin = margin(b = 8)),
    plot.subtitle   = element_text(color = "grey50", size = 11, margin = margin(b = 16)),
    plot.caption    = element_text(color = "grey60", size = 9, margin = margin(t = 12)),
    axis.title      = element_text(size = 11),
    panel.grid.minor = element_blank(),
    plot.background = element_rect(fill = "white", color = NA)
  )

# -----------------------------------------------------------------------------
# 1. Heatmap des corrélations
# -----------------------------------------------------------------------------

cor_melted <- melt(cor_matrix)
colnames(cor_melted) <- c("Var1", "Var2", "Correlation")

p1 <- ggplot(cor_melted, aes(x = Var1, y = Var2, fill = Correlation)) +
  geom_tile(color = "white", linewidth = 0.5) +
  geom_text(aes(label = round(Correlation, 2)),
            size = 3.5, color = "white", fontface = "bold") +
  scale_fill_gradient2(
    low      = "#2166AC",
    mid      = "white",
    high     = "#6B2737",
    midpoint = 0,
    limits   = c(-1, 1),
    name     = "Corrélation"
  ) +
  labs(
    title    = "Matrice de corrélations",
    subtitle = "Variables de santé mentale — étudiants",
    caption  = "Source : Kaggle — Student Mental Health Dataset"
  ) +
  theme_barometre +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

ggsave("output/figures/heatmap_correlations.png",
       plot = p1, width = 8, height = 6, dpi = 150)
cat("✅ heatmap_correlations.png sauvegardé\n")

# -----------------------------------------------------------------------------
# 2. Boxplot — Dépression par année d'études
# -----------------------------------------------------------------------------

df_box <- df |>
  mutate(
    year    = factor(year),
    dep_label = ifelse(depression == 1, "Dépression", "Pas de dépression")
  )

p2 <- ggplot(df_box, aes(x = year, y = gpa, fill = dep_label)) +
  geom_boxplot(alpha = 0.8, outlier.shape = 21, outlier.size = 2) +
  scale_fill_manual(values = c("Dépression" = "#6B2737",
                               "Pas de dépression" = "#A8C5DA")) +
  labs(
    title    = "GPA selon l'année d'études et l'état dépressif",
    subtitle = "Les étudiants dépressifs ont-ils un GPA plus faible ?",
    x        = "Année d'études",
    y        = "GPA",
    fill     = NULL,
    caption  = "Source : Kaggle — Student Mental Health Dataset"
  ) +
  theme_barometre

ggsave("output/figures/boxplot_burnout_sleep.png",
       plot = p2, width = 9, height = 6, dpi = 150)
cat("✅ boxplot_burnout_sleep.png sauvegardé\n")

# -----------------------------------------------------------------------------
# 3. Distributions — Taux de dépression / anxiété / panique
# -----------------------------------------------------------------------------

taux <- data.frame(
  indicateur = c("Dépression", "Anxiété", "Attaques de panique"),
  taux = c(
    mean(df$depression, na.rm = TRUE) * 100,
    mean(df$anxiety,    na.rm = TRUE) * 100,
    mean(df$panic,      na.rm = TRUE) * 100
  )
)

p3 <- ggplot(taux, aes(x = reorder(indicateur, taux), y = taux, fill = indicateur)) +
  geom_col(width = 0.55, show.legend = FALSE) +
  geom_text(aes(label = paste0(round(taux, 1), "%")),
            hjust = -0.2, size = 4.5, fontface = "bold") +
  scale_fill_manual(values = c(
    "Dépression"         = "#6B2737",
    "Anxiété"            = "#9B3D50",
    "Attaques de panique" = "#C47A85"
  )) +
  scale_y_continuous(limits = c(0, 100), labels = function(x) paste0(x, "%")) +
  coord_flip() +
  labs(
    title    = "Prévalence des troubles de santé mentale",
    subtitle = "% d'étudiants concernés dans l'échantillon",
    x        = NULL,
    y        = "Taux (%)",
    caption  = "Source : Kaggle — Student Mental Health Dataset"
  ) +
  theme_barometre

ggsave("output/figures/distributions.png",
       plot = p3, width = 8, height = 5, dpi = 150)
cat("✅ distributions.png sauvegardé\n")

cat("\n✅ Toutes les visualisations ont été exportées dans output/figures/\n")