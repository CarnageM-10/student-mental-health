# =============================================================================
# 01_cleaning.R — Nettoyage et préparation du dataset
# Projet : Baromètre de la santé mentale des étudiants
# Auteur : Fresnel Mbouma | Master Big Data — EPITECH 2026
# =============================================================================

library(dplyr)
library(tidyr)

# -----------------------------------------------------------------------------
# 1. Chargement des données
# -----------------------------------------------------------------------------

raw <- read.csv("data/raw/student_mental_health.csv",
                stringsAsFactors = FALSE,
                na.strings = c("", "NA", "N/A"))

cat("Dimensions brutes :", nrow(raw), "lignes x", ncol(raw), "colonnes\n")
glimpse(raw)

# -----------------------------------------------------------------------------
# 2. Nettoyage des noms de colonnes
# -----------------------------------------------------------------------------

colnames(raw) <- colnames(raw) |>
  tolower() |>
  trimws() |>
  gsub(pattern = " ", replacement = "_") |>
  gsub(pattern = "[^a-z0-9_]", replacement = "")

# -----------------------------------------------------------------------------
# 3. Recodage des variables catégorielles → numériques
# -----------------------------------------------------------------------------

recode_yn <- function(x) {
  x <- trimws(tolower(x))
  case_when(
    x %in% c("yes", "oui") ~ 1L,
    x %in% c("no", "non")  ~ 0L,
    TRUE                   ~ NA_integer_
  )
}

df <- raw |>
  mutate(
    depression  = recode_yn(doyouhavedepression),
    anxiety     = recode_yn(doyouhaveanxiety),
    panic       = recode_yn(doyouhavepanicattack),
    treatment   = recode_yn(didyouseekanyspecialistforatreatment),
    gender_bin  = case_when(
      tolower(trimws(chooseyourgender)) == "female" ~ 0L,
      tolower(trimws(chooseyourgender)) == "male"   ~ 1L,
      TRUE ~ NA_integer_
    )
  )
# -----------------------------------------------------------------------------
# 4. Nettoyage du GPA (ex: "3.50 - 4.00" → valeur médiane)
# -----------------------------------------------------------------------------

parse_gpa <- function(x) {
  x <- trimws(x)
  ifelse(grepl("-", x),
         rowMeans(do.call(rbind, strsplit(x, " - ")) |>
                    apply(2, as.numeric), na.rm = TRUE),
         as.numeric(x))
}

df <- df |>
  mutate(gpa_clean = parse_gpa(whatisyourcgpa))

# -----------------------------------------------------------------------------
# 5. Gestion des valeurs manquantes
# -----------------------------------------------------------------------------

# Taux de NA par colonne
na_rate <- colMeans(is.na(df)) * 100
cat("\n--- Taux de valeurs manquantes ---\n")
print(round(na_rate[na_rate > 0], 2))

# Suppression des lignes avec NA sur les variables clés
df_clean <- df |>
  filter(
    !is.na(depression),
    !is.na(anxiety),
    !is.na(gpa_clean),
    !is.na(gender_bin)
  )

cat("\nAprès nettoyage :", nrow(df_clean), "lignes conservées sur", nrow(df), "\n")

# -----------------------------------------------------------------------------
# 6. Sélection et renommage des colonnes finales
# -----------------------------------------------------------------------------

df_clean <- df |>
  select(
    age          = age,
    gender       = gender_bin,
    year         = yourcurrentyearofstudy,
    gpa          = gpa_clean,
    depression,
    anxiety,
    panic,
    treatment
  )
  
# -----------------------------------------------------------------------------
# 7. Export
# -----------------------------------------------------------------------------

write.csv(df_clean, "data/processed/cleaned_data.csv", row.names = FALSE)
cat("\n✅ cleaned_data.csv exporté dans data/processed/\n")