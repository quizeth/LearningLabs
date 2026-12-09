---
hide:
  - toc
---

<div class="landing-page" markdown>

<div class="hero">

<div class="hero-badge">
Formación práctica
</div>

<h1>Introducción a Azure Databricks</h1>

<p>
Descubre los fundamentos de Azure Databricks y aprende a procesar datos con Python, PySpark y SQL. A través de laboratorios prácticos, construirás un pequeño lakehouse utilizando Delta Lake y la arquitectura Bronze, Silver y Gold.</p>

</div>

---

## Laboratorios

<div class="grid cards" markdown>

-   **Lab 01 · Explorar Azure Databricks**

    Explora el workspace, carga un CSV en un volumen de Unity Catalog e importa el notebook oficial.

    **Tiempo estimado:** 30 minutos

    [Abrir laboratorio](instructions/lab-01-explore-databricks.md)

-   **Lab 02 · Ingesta de datos en Unity Catalog**

    Ingresa archivos CSV con PySpark y SQL, y crea una tabla de resumen con CTAS.

    **Tiempo estimado:** 40 minutos

    [Abrir laboratorio](instructions/lab-02-ingest-data-into-unity-catalog.md)

-   **Lab 03 · Limpieza y transformación de datos**

    Perfila anuncios inmobiliarios, elige tipos de datos y trata duplicados y valores ausentes.

    **Tiempo estimado:** 30 minutos

    [Abrir laboratorio](instructions/lab-03-transform-load-into-unity-catalog.md)

-   **Lab 04 · Lakehouse Bronze, Silver y Gold**

    Transforma datos de reservas, aplica reglas de calidad y prepara métricas de negocio.

    **Tiempo estimado:** 50 minutos

    [Abrir laboratorio](instructions/lab-04-data-pipelines-with-databricks.md)

</div>

---

## Antes de empezar

- Necesitarás acceso al **workspace de Azure Databricks** y al compute habilitado para la formación.
- Trabajarás con **Python, PySpark y SQL**. Se recomiendan conocimientos básicos de Python y SQL.
- Utiliza únicamente el **catálogo y esquema** asignados o autorizados para tu cuenta.
- Los laboratorios están diseñados para realizarse **en orden**, con instrucciones guiadas.

!!! warning "Acceso al entorno"
    Si no puedes iniciar sesión, ejecutar un notebook o crear tablas en tu esquema, avisa al instructor. No modifiques la configuración del workspace ni recursos de otros participantes.

---

## Recursos del curso

Los datos de ejemplo están incluidos en el código de los laboratorios. No necesitas descargar conjuntos de datos externos.

Puedes [ver la presentación del curso](powerpoints/presentacion.md) en el visor web.

</div>
