# =============================================================================
# 02_analysis.R — Analyse statistique
# Projet : Baromètre de la santé mentale des étudiants
# Auteur : Fresnel Mbouma | Master Big Data — EPITECH 2026
# =============================================================================

library(dplyr)

# -----------------------------------------------------------------------------
# 1. Chargement des données nettoyées
# -----------------------------------------------------------------------------

df <- read.csv("data/processed/cleaned_data.csv")

cat("Dataset chargé :", nrow(df), "étudiants\n")
summary(df)

# -----------------------------------------------------------------------------
# 2. Statistiques descriptives
# -----------------------------------------------------------------------------

cat("\n--- Taux de dépression ---\n")
cat(round(mean(df$depression, na.rm = TRUE) * 100, 1), "%\n")

cat("\n--- Taux d'anxiété ---\n")
cat(round(mean(df$anxiety, na.rm = TRUE) * 100, 1), "%\n")

cat("\n--- Taux d'attaques de panique ---\n")
cat(round(mean(df$panic, na.rm = TRUE) * 100, 1), "%\n")

cat("\n--- Répartition par année d'études ---\n")
print(table(df$year))

# -----------------------------------------------------------------------------
# 3. Matrice de corrélations
# -----------------------------------------------------------------------------

cat("\n--- Matrice de corrélations (variables numériques) ---\n")

num_vars <- df |> select(age, gpa, depression, anxiety, panic, treatment)
cor_matrix <- cor(num_vars, use = "complete.obs")
print(round(cor_matrix, 3))

# Sauvegarde pour les visualisations
saveRDS(cor_matrix, "data/processed/cor_matrix.rds")

# -----------------------------------------------------------------------------
# 4. T-test — Anxiété selon le genre
# -----------------------------------------------------------------------------

cat("\n--- T-test : anxiété selon le genre ---\n")

males   <- df |> filter(gender == 1) |> pull(anxiety)
females <- df |> filter(gender == 0) |> pull(anxiety)

t_result <- t.test(females, males)
print(t_result)

cat("\nInterprétation :\n")
if (t_result$p.value < 0.05) {
  cat("✅ Différence significative (p =", round(t_result$p.value, 4), ")\n")
} else {
  cat("➡️  Pas de différence significative (p =", round(t_result$p.value, 4), ")\n")
}

# -----------------------------------------------------------------------------
# 5. ANOVA — Dépression selon l'année d'études
# -----------------------------------------------------------------------------

cat("\n--- ANOVA : dépression selon l'année d'études ---\n")

anova_result <- aov(depression ~ year, data = df)
print(summary(anova_result))

p_anova <- summary(anova_result)[[1]][["Pr(>F)"]][1]

cat("\nInterprétation :\n")
if (p_anova < 0.05) {
  cat("✅ Différence significative entre années (p =", round(p_anova, 4), ")\n")
} else {
  cat("➡️  Pas de différence significative entre années (p =", round(p_anova, 4), ")\n")
}

# -----------------------------------------------------------------------------
# 6. Synthèse des facteurs de risque
# -----------------------------------------------------------------------------

cat("\n--- Corrélations avec la dépression (tri décroissant) ---\n")

cor_depression <- cor(num_vars, use = "complete.obs")[, "depression"]
cor_depression <- sort(cor_depression, decreasing = TRUE)
print(round(cor_depression, 3))

cat("\n✅ Analyse terminée\n")