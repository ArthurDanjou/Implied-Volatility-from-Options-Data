# Liste des packages nécessaires
packages <- c(
  "brulee",
  "car",
  "carData",
  "caret",
  "class",
  "corrplot",
  "DataExplorer",
  "data.table",
  "dplyr",
  "fitdistrplus",
  "glmnet",
  "ggfortify",
  "ggplot2",
  "glue",
  "grid",
  "gridExtra",
  "hexbin",
  "kableExtra",
  "MASS",
  "lightgbm",
  "lme4",
  "lmerTest",
  "pacman",
  "paletteer",
  "plotly",
  "pls",
  "randomForest",
  "ranger",
  "rBayesianOptimization",
  "reshape2",
  "rlang",
  "ROCR",
  "rsample",
  "shapviz",
  "scales",
  "skimr",
  "tibble",
  "tidyr",
  "tidymodels",
  "tidyverse",
  "xgboost"
)

# Fonction pour installer les packages manquants
install_if_missing <- function(p) {
  if (!require(p, character.only = TRUE)) {
    install.packages(p, dependencies = TRUE)
  }
}

# Application de la fonction sur toute la liste
invisible(sapply(packages, install_if_missing))

# Chargement de toutes les librairies
invisible(lapply(packages, library, character.only = TRUE))

message("Tous les packages ont été installés et chargés avec succès !")
