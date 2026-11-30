# Lab 01 – Trabajar con objetos en Amazon S3

## Objetivos

Al finalizar este laboratorio podrás:

- Crear un general purpose bucket de Amazon S3.
- Almacenar, revisar y recuperar un objeto.
- Utilizar S3 Versioning para conservar diferentes versiones de un objeto.
- Compartir temporalmente un objeto privado mediante una presigned URL.
- Eliminar correctamente todos los recursos creados durante la actividad.

## Información del laboratorio

!!! info "Información del laboratorio"
    | Elemento | Valor |
    |---|---|
    | Tiempo estimado | 40 minutos |
    | Dificultad | Beginner |
    | Nivel de audiencia | 200 |
    | Prerrequisitos | Cuenta AWS Free plan activa<br>Acceso a AWS Management Console<br>Conocimientos básicos de object storage |
    | Entorno | AWS Management Console · Amazon S3 · Región asignada al proyecto |

## Escenario

Un equipo de desarrollo necesita almacenar archivos de una aplicación sin administrar un file server.

Los archivos deben permanecer privados, pero el equipo necesita:

- almacenarlos y recuperarlos;
- conservar versiones anteriores cuando un archivo se sobrescribe;
- proporcionar acceso temporal a usuarios externos sin hacer público el bucket.

Implementarás este escenario utilizando Amazon S3.

## Información del entorno

!!! info "Información del entorno"
    | Elemento | Valor |
    |---|---|
    | Inicio de sesión | Cuenta individual AWS Free plan |
    | Herramientas y versiones | Navegador web · AWS Management Console |
    | Recursos iniciales | Ninguno |

!!! info "Región del proyecto"
    Utiliza durante todo el laboratorio la Región asignada a tu proyecto.

    Si utilizas la nueva experiencia de AWS, comprueba la Región en AWS Settings antes de crear recursos.

    En el entorno europeo utilizado para validar este laboratorio, AWS ha asignado **Europe (Stockholm) (`eu-north-1`)**.

    No cambies manualmente a otra Región durante el laboratorio.

---

## Tarea 1 – Crear un bucket de Amazon S3

### Paso 1 – Acceder a AWS Management Console

Si acabas de crear tu cuenta mediante la nueva experiencia de AWS:

1. Abre **AWS Settings**.
2. En el menú de navegación, selecciona **Projects**.
3. Abre el proyecto que utilizarás para el curso.
4. Comprueba la Región asignada al proyecto.
5. Selecciona **AWS Console** para abrir AWS Management Console.

Si ya estás dentro de AWS Management Console, continúa con el siguiente paso.

### Paso 2 – Abrir la lista de buckets

1. En la parte superior de AWS Management Console, selecciona la barra de búsqueda.
2. Escribe:

   `S3`

3. En los resultados, localiza **S3 — Scalable Storage in the Cloud**.
4. Dentro de **Top features**, selecciona **Buckets**.
5. Se abrirá la página **Buckets** de Amazon S3.

### Paso 3 – Iniciar la creación

1. En **General purpose buckets**, selecciona **Create bucket**.
2. Comprueba que **AWS Region** coincide con la Región asignada a tu proyecto.
3. Mantén **General purpose** como tipo de bucket.

### Paso 4 – Asignar un nombre

1. En **Bucket name**, introduce un nombre único.

   Utiliza el siguiente patrón:

   `aws-fundamentals-<identificador-unico>`

   Por ejemplo:

   `aws-fundamentals-cq-01`

2. Mantén sin cambios todas las demás opciones de creación del bucket.
3. Desplázate hasta el final de la página.
4. Selecciona **Create bucket**.

!!! tip "El nombre del bucket debe ser único"
    Si AWS indica que el nombre ya existe, modifica el identificador final e inténtalo de nuevo.

!!! note "Configuración del bucket"
    En esta actividad no necesitas modificar las opciones avanzadas durante la creación.

    Conserva sus valores predeterminados.

### Resultado esperado

✅ El bucket aparece en **General purpose buckets**.

✅ El nombre coincide con el definido durante la tarea.

✅ La columna **AWS Region** muestra la Región asignada a tu proyecto.

---

## Tarea 2 – Cargar, revisar y descargar un objeto

### Paso 1 – Preparar el archivo

1. En tu equipo, crea un archivo de texto llamado:

   `sample.txt`

2. Abre `sample.txt` con un editor de texto.
3. Escribe exactamente:

   `AWS Fundamentals - Amazon S3 Lab`

4. Guarda y cierra el archivo.

### Paso 2 – Abrir el bucket

1. En **General purpose buckets**, selecciona el nombre del bucket creado en la Tarea 1.
2. Comprueba que estás en la pestaña **Objects**.
3. Como el bucket acaba de crearse, la lista de objetos debería estar vacía.

### Paso 3 – Iniciar la carga

1. Selecciona **Upload**.
2. En la página **Upload**, selecciona **Add files**.
3. Localiza `sample.txt` en tu equipo.
4. Selecciona `sample.txt`.
5. Comprueba que aparece en **Files and folders**.

### Paso 4 – Cargar el objeto

1. Mantén sin cambios las restantes opciones de la página **Upload**.
2. Selecciona **Upload**.
3. Espera a que AWS confirme que la carga ha finalizado correctamente.
4. Vuelve a la lista **Objects** del bucket.

### Paso 5 – Revisar el objeto

1. En **Objects**, comprueba que aparece `sample.txt`.
2. Selecciona `sample.txt`.
3. En la página de detalles del objeto, localiza:
   - **Key**
   - **Size**
   - **Last modified**

!!! note "Bucket, objeto y key"
    El **bucket** es el contenedor.

    `sample.txt` es un **objeto** almacenado dentro del bucket.

    La **key** identifica el objeto dentro del bucket.

### Paso 6 – Descargar y verificar el objeto

1. Desde la página de `sample.txt`, selecciona **Download**.
2. Guarda el archivo si el navegador solicita una ubicación.
3. Abre el archivo descargado.
4. Comprueba que contiene exactamente:

   `AWS Fundamentals - Amazon S3 Lab`

!!! note "No modifiques el acceso"
    No cambies los permisos del bucket ni del objeto.

    Para verificar el objeto utiliza **Download**.

### Resultado esperado

✅ `sample.txt` aparece en la lista **Objects** del bucket.

✅ Puedes identificar la key y metadata básica del objeto.

✅ `sample.txt` puede descargarse correctamente.

✅ El archivo descargado contiene `AWS Fundamentals - Amazon S3 Lab`.

---

## Tarea 3 – Proteger objetos con S3 Versioning

Amazon S3 puede conservar diferentes versiones de un objeto que utiliza la misma key.

En esta tarea habilitarás S3 Versioning y comprobarás qué ocurre cuando una aplicación sobrescribe un objeto.

### Paso 1 – Habilitar S3 Versioning

1. Abre el bucket del laboratorio.
2. Selecciona la pestaña **Properties**.
3. Localiza **Bucket Versioning**.
4. Selecciona **Edit**.
5. Selecciona **Enable**.
6. Guarda los cambios.

!!! note "Propagación de Versioning"
    AWS recomienda esperar **15 minutos** después de habilitar S3 Versioning por primera vez antes de realizar nuevas operaciones de escritura o eliminación.

    Utiliza ese intervalo para completar la Tarea 4.

    No sobrescribas todavía `sample.txt`.

!!! note "Versioning y coste"
    Cada versión almacenada es un objeto completo, no únicamente las diferencias respecto a la versión anterior.

    Mantener versiones adicionales aumenta el almacenamiento utilizado.

---

## Tarea 4 – Compartir temporalmente un objeto privado

El bucket y `sample.txt` continúan siendo privados.

Ahora generarás una URL temporal que permita recuperar `sample.txt` sin convertir el bucket en público.

### Paso 1 – Seleccionar el objeto

1. Vuelve a la pestaña **Objects**.
2. Selecciona `sample.txt`.
3. Abre **Object actions**.

### Paso 2 – Crear una presigned URL

1. En **Object actions**, selecciona **Share with a presigned URL**.
2. Configura la URL para que sea válida durante:

   `5 minutes`

3. Selecciona **Create presigned URL**.
4. Copia la URL generada.

!!! warning "Trata la URL como una credencial temporal"
    Durante su período de validez, cualquier persona que disponga de la presigned URL puede utilizar el permiso que contiene.

    No publiques la URL ni la compartas fuera del laboratorio.

### Paso 3 – Comprobar el acceso

1. Abre una ventana privada o de incógnito del navegador.
2. Pega la presigned URL.
3. Accede a la URL.
4. Comprueba que puedes recuperar `sample.txt` sin iniciar sesión en AWS.
5. Cierra la ventana privada.

!!! note "El bucket continúa siendo privado"
    Una presigned URL proporciona acceso temporal al objeto sin hacer público el bucket y sin modificar su bucket policy.

### Resultado esperado

✅ El bucket continúa siendo privado.

✅ No has modificado Block Public Access ni la bucket policy.

✅ La presigned URL permite recuperar `sample.txt` durante el período configurado.

✅ El receptor puede utilizar la URL sin disponer de credenciales AWS.

---

## Tarea 5 – Crear y comparar versiones del objeto

Antes de continuar, asegúrate de que han transcurrido aproximadamente **15 minutos desde que habilitaste S3 Versioning**.

### Paso 1 – Modificar el archivo

1. Abre el archivo `sample.txt` de tu equipo.
2. Sustituye el contenido por:

   `AWS Fundamentals - Amazon S3 Lab - Version 2`

3. Guarda y cierra el archivo.

### Paso 2 – Sobrescribir el objeto

1. Vuelve a la pestaña **Objects** del bucket.
2. Selecciona **Upload**.
3. Selecciona **Add files**.
4. Selecciona nuevamente `sample.txt`.
5. Completa la carga manteniendo las demás opciones sin cambios.
6. Vuelve a **Objects**.

La key continúa siendo:

`sample.txt`

### Paso 3 – Mostrar las versiones

1. En la lista **Objects**, activa **Show versions**.
2. Localiza las versiones disponibles de `sample.txt`.
3. Compara:
   - **Version ID**
   - **Last modified**
4. Identifica la versión más reciente.

### Paso 4 – Recuperar la versión anterior

1. Selecciona la versión anterior de `sample.txt`.
2. Utiliza la acción **Download**.
3. Abre el archivo descargado.
4. Comprueba que contiene:

   `AWS Fundamentals - Amazon S3 Lab`

5. Compara el contenido con la versión actual:

   `AWS Fundamentals - Amazon S3 Lab - Version 2`

!!! note "Misma key, distintas versiones"
    Las versiones utilizan la misma key, `sample.txt`, pero Amazon S3 asigna un Version ID diferente a cada versión almacenada después de habilitar Versioning.

### Resultado esperado

✅ S3 Versioning está habilitado en el bucket.

✅ `sample.txt` dispone de diferentes versiones.

✅ Las versiones comparten la misma key y tienen diferentes Version ID.

✅ La versión actual contiene `AWS Fundamentals - Amazon S3 Lab - Version 2`.

✅ Puedes descargar la versión anterior y recuperar `AWS Fundamentals - Amazon S3 Lab`.

---

## Validación

### Comprobación 1 – Bucket y objeto

**Resultado esperado**

Existe un general purpose bucket de Amazon S3 en la Región asignada al proyecto.

`sample.txt` existe dentro del bucket.

**Método de verificación**

Abre **General purpose buckets**, selecciona el bucket y confirma que `sample.txt` aparece en **Objects**.

### Comprobación 2 – Versioning

**Resultado esperado**

S3 Versioning está habilitado y existen diferentes versiones de `sample.txt`.

**Método de verificación**

En **Objects**, activa **Show versions** y confirma que existen diferentes Version ID para `sample.txt`.

Descarga la versión anterior y confirma que contiene:

`AWS Fundamentals - Amazon S3 Lab`

### Comprobación 3 – Acceso temporal

**Resultado esperado**

El objeto privado puede recuperarse mediante una presigned URL sin realizar un inicio de sesión en AWS.

**Método de verificación**

Genera una presigned URL de corta duración y comprueba el acceso desde una ventana privada del navegador.

---

## Limpieza

!!! warning "Realiza estos pasos únicamente cuando se indique"
    Al vaciar un bucket versionado se eliminan permanentemente todas las versiones de los objetos y los delete markers.

    Esta operación no puede deshacerse.

### Paso 1 – Volver a la lista de buckets

1. En Amazon S3, vuelve a **General purpose buckets**.
2. Localiza el bucket utilizado en el laboratorio.

### Paso 2 – Vaciar el bucket

1. Selecciona la opción situada junto al nombre del bucket.
2. Selecciona **Empty**.
3. En **Empty bucket**, introduce el nombre del bucket cuando AWS solicite confirmación.
4. Selecciona **Empty**.
5. Espera a que AWS confirme que el bucket se ha vaciado.

Al vaciar un bucket con S3 Versioning habilitado se eliminan:

- los objetos actuales;
- las versiones anteriores;
- los delete markers.

### Paso 3 – Eliminar el bucket

1. Vuelve a **General purpose buckets**.
2. Selecciona el bucket vacío.
3. Selecciona **Delete**.
4. Introduce el nombre del bucket cuando AWS solicite confirmación.
5. Selecciona **Delete bucket**.

### Verificación

Confirma que:

- el bucket ya no aparece en **General purpose buckets**;
- `sample.txt` y todas sus versiones han sido eliminados;
- no quedan recursos de Amazon S3 creados específicamente para este laboratorio;
- el entorno ha vuelto al estado anterior a la actividad.

## Ideas clave

Después de completar este laboratorio puedes:

- Crear y utilizar un general purpose bucket de Amazon S3.
- Almacenar y recuperar objetos identificados mediante una key.
- Utilizar S3 Versioning para conservar y recuperar versiones anteriores.
- Compartir temporalmente un objeto privado mediante una presigned URL.
- Limpiar correctamente un bucket versionado y sus objetos.

## Recursos adicionales

- [Amazon S3 — S3 Versioning](https://docs.aws.amazon.com/AmazonS3/latest/userguide/Versioning.html)
- [Amazon S3 — Listing objects in a versioning-enabled bucket](https://docs.aws.amazon.com/AmazonS3/latest/userguide/list-obj-version-enabled-bucket.html)
- [Amazon S3 — Sharing objects with presigned URLs](https://docs.aws.amazon.com/AmazonS3/latest/userguide/ShareObjectPreSignedURL.html)
- [Amazon S3 — Emptying a general purpose bucket](https://docs.aws.amazon.com/AmazonS3/latest/userguide/empty-bucket.html)
- [AWS Account Management — AWS Regions for your projects](https://docs.aws.amazon.com/accounts/latest/reference/project-regions.html)
