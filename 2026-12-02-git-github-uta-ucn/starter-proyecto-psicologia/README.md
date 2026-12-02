# Proyecto de ejemplo: análisis reproducible en psicología

Plantilla minimalista para organizar un proyecto de investigación (tesis, paper o piloto) usando Git y GitHub, sin necesidad de ser programador/a.

> **Nota sobre los datos:** `data/clean/encuesta_simulada.csv` contiene datos **100 % simulados** para fines demostrativos. Nunca subas datos reales identificables a un repositorio público.

## Estructura de carpetas

```text
starter-proyecto-psicologia/
├── README.md                     # Qué es este proyecto y cómo reproducirlo
├── .gitignore                    # Escudo: archivos que Git nunca debe subir
├── LICENSE                       # Permisos claros de reutilización (código + materiales)
├── CITATION.cff                  # Metadatos para el botón "Cite this repository"
├── data/
│   ├── raw/                      # Datos crudos LOCALES (ignorados por Git)
│   └── clean/
│       └── encuesta_simulada.csv # Datos anonimizados o simulados listos para análisis
├── scripts/
│   └── 01_analisis_ejemplo.R     # Script base-R (sin paquetes extra)
└── output/                       # Resultados y gráficos generados por el script
```

## Cómo reproducir el análisis

1. Abre R o RStudio en la carpeta raíz de este proyecto.
2. Ejecuta:

```r
source("scripts/01_analisis_ejemplo.R")
```

El script calcula puntajes de dos escalas breves (`estres` y `bienestar`), estima su consistencia interna (alfa de Cronbach), compara los grupos `control` e `intervencion`, calcula la correlación entre escalas y guarda:
- `output/resumen_por_grupo.csv`
- `output/estres_vs_bienestar.png`

## Cómo adaptar esta plantilla a tu tesis o paper

1. Edita este `README.md` con el título, pregunta de investigación y versión de R/Python que usas.
2. Reemplaza los datos en `CITATION.cff` y `LICENSE` con tu nombre, afiliación y ORCID.
3. Mantén tus datos crudos (con RUT, correos, IPs o información sensible) dentro de `data/raw/` — ya está bloqueada en `.gitignore`.
4. Numera tus scripts en orden de ejecución (`01_limpieza.R`, `02_descriptivos.R`, `03_modelos.R`).
5. Si tienes datos que no se pueden compartir (por ética o consentimiento), sube tus scripts igualmente y documenta en el `README` cómo se accede a los datos o incluye un CSV sintético con la misma estructura de columnas.

## Datos y ética

- **Datos crudos:** nunca versionados en Git (`data/raw/` está en `.gitignore`).
- **Datos compartidos:** únicamente datos anonimizados o simulados, de acuerdo con la aprobación del Comité de Ética y el consentimiento informado.

## Licencia

- Código (`scripts/`): **MIT**
- Materiales y datos simulados (`data/clean/`, documentación): **CC-BY 4.0**

Ver archivo [LICENSE](LICENSE).
