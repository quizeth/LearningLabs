---
hide:
  - toc
---

<div class="landing-page" markdown>

<div class="hero">

<div class="hero-badge">
Formación práctica en Azure Databricks
</div>

<h1>Azure Databricks</h1>

<p>
Bienvenido este curso de introducción a Azure Databricks.
</p>

<p>
Descubre los fundamentos de Azure Databricks y aprende a procesar datos con Python, PySpark y SQL. A través de laboratorios prácticos, construirás un pequeño lakehouse utilizando Delta Lake y la arquitectura Bronze, Silver y Gold.</p>

</div>

---

## Laboratorios

<div class="grid cards" markdown>

-   **Lab 01 · Primeros pasos en Databricks**

    Explora el workspace, crea un notebook, ejecuta Python y SQL y comprueba el acceso a tu catálogo y esquema de trabajo.

    **Tiempo estimado:** 30 minutos

    [Abrir laboratorio](instructions/lab-01-primeros-pasos-databricks.md.md)

-   **Lab 02 · Transformación de datos con Spark y Delta**

    Crea y transforma DataFrames con PySpark, valida pedidos y guarda el resultado como una tabla Delta consultable mediante SQL.

    **Tiempo estimado:** 45 minutos

    [Abrir laboratorio](instructions/lab-02-transformacion-spark-delta.md.md)

-   **Lab 03 · De datos raw a un pequeño lakehouse**

    Implementa un flujo Bronze → Silver → Gold, aplica reglas de calidad y comprueba las métricas resultantes.

    **Tiempo estimado:** 60 minutos

    [Abrir laboratorio](instructions/lab-03-lakehouse-medallion.md.md)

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
