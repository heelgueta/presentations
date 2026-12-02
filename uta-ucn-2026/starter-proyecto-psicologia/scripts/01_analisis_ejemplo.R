# 01_analisis_ejemplo.R
# Ejemplo reproducible en R base (no requiere instalar paquetes extra)
# Contexto: Charla Git y GitHub - Doctorado en Psicología UTA-UCN (2026)

rm(list = ls())

# ---------- 1. Cargar datos simulados ----------
ruta_csv <- file.path("data", "clean", "encuesta_simulada.csv")
if (!file.exists(ruta_csv)) {
  stop("No encuentro data/clean/encuesta_simulada.csv. Revisa que tu directorio de trabajo sea la carpeta del proyecto.")
}

df <- read.csv(ruta_csv, stringsAsFactors = FALSE)
df$grupo <- factor(df$grupo, levels = c("control", "intervencion"))

cat("=== Chequeo inicial ===\n")
cat("Participantes (n):", nrow(df), "| Columnas:", ncol(df), "\n")
print(table(df$grupo))
cat("\n")

# ---------- 2. Consistencia interna (Alfa de Cronbach en R base) ----------
cronbach_alpha <- function(mat) {
  k <- ncol(mat)
  var_items <- sum(apply(mat, 2, var, na.rm = TRUE))
  var_total <- var(rowSums(mat, na.rm = TRUE), na.rm = TRUE)
  (k / (k - 1)) * (1 - var_items / var_total)
}

items_estres <- df[, c("estres_1", "estres_2", "estres_3", "estres_4")]
items_bienestar <- df[, c("bienestar_1", "bienestar_2", "bienestar_3", "bienestar_4")]

alpha_estres <- cronbach_alpha(items_estres)
alpha_bienestar <- cronbach_alpha(items_bienestar)

cat("=== Consistencia interna ===\n")
cat(sprintf("Alfa de Cronbach - Estrés:    %.3f\n", alpha_estres))
cat(sprintf("Alfa de Cronbach - Bienestar: %.3f\n\n", alpha_bienestar))

# ---------- 3. Puntajes compuestos ----------
df$estres <- rowMeans(items_estres, na.rm = TRUE)
df$bienestar <- rowMeans(items_bienestar, na.rm = TRUE)

# ---------- 4. Descriptivos por grupo ----------
resumen <- do.call(rbind, lapply(levels(df$grupo), function(g) {
  sub <- df[df$grupo == g, ]
  data.frame(
    grupo = g,
    n = nrow(sub),
    estres_M = round(mean(sub$estres), 2),
    estres_DE = round(sd(sub$estres), 2),
    bienestar_M = round(mean(sub$bienestar), 2),
    bienestar_DE = round(sd(sub$bienestar), 2)
  )
}))

cat("=== Descriptivos por grupo ===\n")
print(resumen, row.names = FALSE)
cat("\n")

# ---------- 5. Comparación entre grupos y correlación ----------
cat("=== Prueba t (Estrés según grupo) ===\n")
print(t.test(estres ~ grupo, data = df))

cat("=== Correlación Estrés <-> Bienestar ===\n")
cor_res <- cor.test(df$estres, df$bienestar)
print(cor_res)

# ---------- 6. Guardar resultados y gráfico ----------
if (!dir.exists("output")) dir.create("output", recursive = TRUE)

write.csv(
  resumen,
  file = file.path("output", "resumen_por_grupo.csv"),
  row.names = FALSE
)

png(
  filename = file.path("output", "estres_vs_bienestar.png"),
  width = 1100,
  height = 520,
  res = 120
)
par(mfrow = c(1, 2), mar = c(4.5, 4.5, 3, 1.5))

boxplot(
  estres ~ grupo,
  data = df,
  col = c("#f59e0b", "#38bdf8"),
  main = "Estrés percibido según grupo",
  xlab = "Grupo",
  ylab = "Puntaje promedio (1-5)",
  ylim = c(1, 5)
)

cols_pts <- ifelse(df$grupo == "control", "#d97706", "#0284c7")
plot(
  df$estres,
  df$bienestar,
  pch = 19,
  col = adjustcolor(cols_pts, alpha.f = 0.75),
  main = sprintf("Estrés vs. Bienestar (r = %.2f)", cor_res$estimate),
  xlab = "Estrés promedio (1-5)",
  ylab = "Bienestar promedio (1-5)",
  xlim = c(1, 5),
  ylim = c(1, 5)
)
abline(lm(bienestar ~ estres, data = df), col = "#1e293b", lwd = 2, lty = 2)
legend(
  "topright",
  legend = c("Control", "Intervención"),
  col = c("#d97706", "#0284c7"),
  pch = 19,
  bty = "n"
)

dev.off()

cat("\nListo. Archivos generados:\n")
cat(" - output/resumen_por_grupo.csv\n")
cat(" - output/estres_vs_bienestar.png\n")
