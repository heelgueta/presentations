# Guía de bolsillo: tu primer repositorio en GitHub sin sufrir

**Doctorado en Psicología UTA–UCN · Diciembre 2026**  
Herman Elgueta Sepúlveda · Universidad de Magallanes (`@heelgueta`)

Esta guía acompaña la charla y está pensada para que puedas volver a ella cuando decidas subir tu primer proyecto de investigación (sin memorizar comandos raros ni ser programador/a).

---

## 1. Las únicas 5 palabras que necesitas el primer mes

No necesitas aprender todo Git para sacarle provecho. Con esto sobrevives meses:

| Palabra | En chileno / académico |
|---|---|
| **Repo** (repositorio) | La carpeta de tu proyecto con historial activado. Idealmente: **1 repo = 1 proyecto / paper / tesis**. |
| **Commit** | Un *save point* (punto de guardado) con una nota breve de qué cambiaste. Ej.: `"Agrega CFA de 2 factores"`. |
| **Clone** | Bajar una copia completa de un repo desde GitHub a tu computador (una sola vez por máquina). |
| **Push** | Subir tus *commits* locales hacia GitHub. |
| **Pull** | Traer cambios nuevos desde GitHub a tu computador (si trabajaste en otro PC o con coautores). |

*(¿`branch`, `merge`, `rebase`, `cherry-pick`? Déjalos para después. Empieza trabajando en una sola rama: `main`.)*

---

## 2. Cinco caminos para crear tu primer repo y subir archivos

No hay una única forma "correcta". Elige la que menos fricción te genere hoy:

### Camino 1: Solo navegador (`github.com`) — *0 instalaciones*
Ideal para perder el miedo hoy mismo o subir una entrega puntual de materiales.
1. Crea tu cuenta en [github.com](https://github.com) (pide también el [GitHub Education Pack](https://education.github.com/pack) gratis con tu correo UTA/UCN).
2. Haz clic en **`+` → `New repository`**.
3. Dale un nombre corto sin espacios (ej. `tesis-estres-docente`), marca **`Private`** si aún es borrador, activa **`Add a README file`** y elige una licencia (o agrégala después).
4. Adentro del repo, haz clic en **`Add file` → `Upload files`** y arrastra tus scripts o la carpeta `starter-proyecto-psicologia/`.
5. Escribe un mensaje breve en *Commit changes* y guarda.

- **Pros:** Cero instalación, funciona en cualquier PC.
- **Contras:** Incómodo si editas código todos los días (te obliga a resubir a mano).

### Camino 2: GitHub Desktop — *Recomendado para empezar en serio*
Aplicación visual oficial y gratuita ([desktop.github.com](https://desktop.github.com)).
1. Instala **GitHub Desktop** e inicia sesión con tu cuenta de GitHub.
2. `File` → `New repository` (o `Clone repository` si ya lo creaste en la web).
3. Trabaja normalmente en tu carpeta (edita en R, jamovi, Word, Python, lo que uses).
4. Vuelve a GitHub Desktop: te muestra en **verde** lo agregado y en **rojo** lo borrado.
5. Escribe una nota corta abajo a la izquierda → **`Commit to main`** → **`Push origin`**.

- **Pros:** Visual, cero terminal, casi imposible mandarse un condoro silencioso.
- **Contras:** Es una ventana extra aparte de tu editor.

### Camino 3: Directo desde RStudio (o Positron)
Si ya vives en RStudio con proyectos (`.Rproj`), puedes hacer commit y push sin salir de R.
1. Instala [Git](https://git-scm.com) en tu computador.
2. En RStudio: `Tools` → `Global Options` → `Git/SVN` → verifica que detecta Git.
3. Configura tu credencial una sola vez usando el paquete `usethis`:
   ```r
   install.packages(c("usethis", "gitcreds"))
   usethis::use_git_config(user.name = "Tu Nombre", user.email = "tu@correo.cl")
   usethis::create_github_token() # abre GitHub para generar un token
   gitcreds::gitcreds_set()       # pega el token aquí
   ```
4. Crea un proyecto nuevo (`File` → `New Project` → `Version Control` → `Git`) pegando la URL de tu repo. Aparecerá la pestaña **Git** arriba a la derecha.

- **Pros:** Flujo integrado en el mismo entorno donde haces tus análisis.
- **Contras:** La primera configuración del token/SSH toma 5 minutos de paciencia.

### Camino 4: VS Code / Positron
Excelente si mezclas **R, Python, Quarto, LaTeX o Markdown**.
- Abre tu carpeta → panel izquierdo **Source Control** (`Ctrl+Shift+G`).
- Al iniciar sesión con tu cuenta de GitHub dentro de VS Code, la autenticación suele quedar lista automáticamente.
- Marca archivos (`+`), escribe el mensaje, `Commit` y `Sync Changes`.

### Camino 5: Con asistentes / agentes de IA (Claude Code, Antigravity, Codex, Copilot)
El cambio grande de los últimos años: puedes pedirle en lenguaje natural dentro de tu carpeta:
> *"Inicializa Git aquí, crea un `.gitignore` seguro para R que bloquee `data/raw/`, ordena un `README.md` claro y prepáralo para subirlo a un repo privado en mi GitHub."*

- **Por qué es una gran combinación:** Git es tu **red de seguridad contra la IA**. Si un agente edita tu script y rompe algo, un clic (`git diff` / revert) te muestra exactamente qué cambió y te devuelve al estado anterior.
- **Advertencia crítica:** **Nunca** dejes que un agente haga `git push` a ciegas sin revisar primero qué archivos están por subirse (sobre todo si hay datos de participantes en la misma carpeta).

---

## 3. Ejemplos reales para curiosear y robar buenas ideas

### A. Análisis de investigación + datos (el uso #1 en doctorado)
- [`mvuorre/jepg-2023`](https://github.com/mvuorre/jepg-2023) — Suplemento modelo de un paper en *Journal of Experimental Psychology: General*: solo 5 piezas limpias (`README.md`, `Analysis.Rmd`, `data/`, `LICENSE`, `CITATION.cff`).
- [`heelgueta/uwlpuq`](https://github.com/heelgueta/uwlpuq) — Análisis real de encuesta socioambiental en Punta Arenas: scripts numerados (`00cleanup.R` → `31irt-2pl.R` → `33cfa-each.R` → `41sem.R` → `56map-ggplot.R`), sin exponer datos sensibles.
- [`heelgueta/mapa-eh2-rt`](https://github.com/heelgueta/mapa-eh2-rt) — Análisis de tiempos de respuesta en encuesta H2V (scripts + gráficos + cuestionario).

### B. Software y herramientas en psicología
- [`heelgueta/comparePlots`](https://github.com/heelgueta/comparePlots) — Módulo de **jamovi** para comparar distribuciones en una escala compartida (con `LICENSE`, `CITATION.cff` y DOI de Zenodo).
- [`heelgueta/psyWiz`](https://github.com/heelgueta/psyWiz) — Herramientas psicométricas abiertas.
- [`jamovi/jamovi`](https://github.com/jamovi/jamovi) · [`yrosseel/lavaan`](https://github.com/yrosseel/lavaan) · [`jspsych/jsPsych`](https://github.com/jspsych/jsPsych) · [`crsh/papaja`](https://github.com/crsh/papaja).

### C. Libros, cursos, estándares y sitios abiertos
- [`Lakens/statistical_inferences`](https://github.com/Lakens/statistical_inferences) — Libro abierto *Improving Your Statistical Inferences* ([web](https://lakens.github.io/statistical_inferences)).
- [`PsyTeachR/reprores-v6`](https://github.com/PsyTeachR/reprores-v6) — Curso abierto de ciencia reproducible en psicología (Univ. de Glasgow).
- [`djnavarro/rbook`](https://github.com/djnavarro/rbook) — *Learning Statistics with R* ([web](https://learningstatisticswithr.com)).
- [`the-turing-way/the-turing-way`](https://github.com/the-turing-way/the-turing-way) — Manual comunitario de investigación reproducible.
- [`psych-ds/psych-DS`](https://github.com/psych-ds/psych-DS) — Estándar de organización para datasets psicológicos.

### D. Trucos útiles ("clever shit") para psicología
- **OSF ↔ GitHub:** En [osf.io](https://osf.io), entra a `Add-ons` → conecta tu repo de GitHub. Tus análisis viven en GitHub, pero el proyecto completo (preregistro, materiales, datos pesados) queda centralizado en OSF.
- **Revisión doble ciego con GitHub:** Usa [Anonymous GitHub (`anonymous.4open.science`)](https://anonymous.4open.science) para generar un enlace temporal que oculta tu nombre de usuario y metadatos mientras el paper está en revisión por pares.
- **DOI citable en 2 minutos (GitHub + Zenodo):** Conecta tu cuenta en [zenodo.org](https://zenodo.org), activa el interruptor de tu repo y crea un *Release* (`v1.0-manuscript`). Zenodo archiva esa foto exacta para siempre y te entrega un DOI oficial (ejemplo: `10.5281/zenodo.24401092`).
- **Botón "Cite this repository":** Agrega un archivo [`CITATION.cff`](starter-proyecto-psicologia/CITATION.cff) en la raíz del repo y GitHub genera automáticamente la cita en APA y BibTeX.
- **GitHub Pages gratis:** Publica un informe HTML de Quarto/RMarkdown (el revisor lee código, tablas y gráficos en el navegador sin instalar R), tu sitio académico/CV, diapositivas, o un experimento de [jsPsych](https://www.jspsych.org).
- **Issues y Pull Requests para dirigir tesis:** Revisar scripts línea por línea en vez de intercambiar `analisis_v7_profe_ok.R` por correo, o usar *Issues* para llevar el control de cambios pedidos por revisores (R1/R2).
- **GitHub Actions:** Automatizaciones gratuitas. Ejemplo real: [`heelgueta/puq-weather`](https://github.com/heelgueta/puq-weather) corre un script de R todos los días para actualizar un gráfico climático automáticamente.

---

## 4. Por qué SÍ, por qué NO y alertas rojas en psicología

### Por qué SÍ
- Se acaba el caos de `tesis_final_FINAL2_ahora_si.R`.
- Puedes trabajar en **repositorios privados gratis** durante toda tu tesis y abrirlos recién al enviar o publicar el paper.
- Transparencia real frente a revisores, comités, FONDECYT/ANID y tu yo del futuro en 6 meses.
- Portafolio verificable de tu trabajo metodológico y analítico.

### Alertas rojas (cuándo NO o cuándo frenar)
1. **Datos sensibles o identificables (PII):** Nombres, RUT, correos, direcciones IP, transcripciones clínicas o combinaciones raras de variables demográficas que permitan reidentificar a alguien. **Nunca** los subas a GitHub — y recuerda que **borrar un archivo en un commit posterior NO lo borra del historial de Git**. Usa `.gitignore` desde el día 1.
2. **Archivos pesados o binarios:** Videos, audios de entrevistas, neuroimagen, bases >50–100 MB. GitHub bloquea archivos de más de 100 MB y Git no compara binarios. Guárdalos en **OSF, Zenodo o Dataverse** y enlázalos desde el `README`.
3. **Dependencia de Microsoft:** GitHub pertenece a Microsoft, pero **Git es software libre y portable**. En cualquier momento puedes mover tu repo intacto a [Codeberg](https://codeberg.org), [GitLab](https://gitlab.com) o [OSF](https://osf.io).

---

## 5. Licencias sin volverse abogado/a

> **Mito común:** *"Como el repo es público, cualquiera puede usar mi código o cuestionario."*  
> **Realidad legal:** Un repositorio público **sin archivo `LICENSE`** significa **Todos los derechos reservados**. Legalmente nadie puede reutilizarlo ni adaptarlo sin pedirte permiso por escrito.

| Qué estás compartiendo | Licencia recomendada | Qué permite |
|---|---|---|
| **Código / scripts** (R, Python, SPSS syntax, software) | **MIT** | Cualquiera puede usar y adaptar tu código citándote (sin garantía). |
| **Código** (si quieres que las mejoras sigan siendo abiertas) | **GPL-3.0** | Quien distribuya una versión modificada también debe abrir su código. |
| **Datos anonimizados, cuestionarios, textos, diapositivas** | **CC-BY 4.0** | Uso libre dando crédito a la autoría. |
| **Datasets simples / tablas** (máxima reutilización) | **CC0** | Dominio público (en academia igual se cita por norma científica). |

- Regla práctica: **no uses CC-BY para código ni MIT para cuestionarios/datos**. Si tu repo mezcla scripts + materiales/datos, usa una **licencia dual** como la de [`starter-proyecto-psicologia/LICENSE`](starter-proyecto-psicologia/LICENSE).
- Guía rápida: [choosealicense.com](https://choosealicense.com).

---

## 6. Checklist para tu primera semana

- [ ] Crear cuenta en GitHub (y activar [GitHub Education](https://education.github.com/education/students) con correo UTA/UCN).
- [ ] Elegir **un** proyecto chico o piloto (no tu tesis entera de una sola vez).
- [ ] Empezar en **Privado** si te da más tranquilidad.
- [ ] Copiar el `.gitignore` de `starter-proyecto-psicologia/` antes del primer commit.
- [ ] Escribir un `README.md` de 5 líneas explicando qué hace el proyecto.
- [ ] Hacer commits chicos y con mensajes humanos (`"Limpia NA en escala de estrés"`, no `"cambios"`).
- [ ] Antes de hacerlo público: revisar privacidad/ética, agregar `LICENSE` y `CITATION.cff`.
