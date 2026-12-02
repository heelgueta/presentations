# Flujos reproducibles con Git y GitHub

Este repositorio reúne materiales de distintas versiones de la charla/taller sobre **Git y GitHub para investigación en psicología y ciencias sociales**.

## Nueva versión: Doctorado en Psicología UTA–UCN (Diciembre 2026)

Carpeta: [`uta-ucn-2026/`](uta-ucn-2026/) (Arica presencial + UCN online)

- [`uta-ucn-2026/index.html`](uta-ucn-2026/index.html) — Diapositivas renovadas en Reveal.js (charla + demos en vivo, ~50–60 min, con notas de expositor con la tecla `S`).
- [`uta-ucn-2026/GUIA-PRIMER-REPO.md`](uta-ucn-2026/GUIA-PRIMER-REPO.md) — Guía de bolsillo: 5 palabras clave, 5 caminos para subir tu primer repo (web, GitHub Desktop, RStudio, VS Code, agentes IA), ejemplos reales en psicología, ética/privacidad y licencias.
- [`uta-ucn-2026/starter-proyecto-psicologia/`](uta-ucn-2026/starter-proyecto-psicologia/) — Plantilla lista para clonar o subir por web (`.gitignore` seguro, `LICENSE` dual MIT + CC-BY 4.0, `CITATION.cff`, datos simulados y script en R base).

---

## Versión original: ACMME 2026 @ ULS (raíz del repo)

Repo de apoyo para el workshop:
**“Flujos reproducibles con Git y GitHub para investigaciones psicológicas y sociales (cómo dejar de perder tus análisis, archivos y scripts)”**

### Qué hay en la raíz
- `index.html` — Diapositivas originales (Reveal.js). Se pueden abrir directo en el navegador.
- `analysis.R` — Script simple de R para demo (carga `iris_dataset.csv`, hace 2 gráficos y un par de outputs).
- `iris_dataset.csv` — Dataset en CSV (Iris).
- `output/` — Carpeta donde el script guarda un archivo de salida para demostrar commits.

### Uso rápido (sin instalación extra)
1. Descarga o clona el repo.
2. Abre `uta-ucn-2026/index.html` (versión UTA–UCN) o `index.html` (versión ACMME) en tu navegador.

### Correr el análisis de ejemplo en R
Requisitos: R instalado (sin paquetes adicionales).

```r
# Versión UTA-UCN (desde uta-ucn-2026/starter-proyecto-psicologia/):
source("scripts/01_analisis_ejemplo.R")

# Versión ACMME (desde la raíz):
source("analysis.R")
```
