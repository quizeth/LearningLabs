# Lab 03 – Identidad y permisos con AWS IAM

## Objetivos

Al finalizar este laboratorio podrás:

- Explicar el modelo de responsabilidad compartida de AWS.
- Diferenciar autenticación y autorización.
- Asignar permisos a un grupo IAM y agregarle un usuario.
- Simular permisos permitidos y denegados con IAM Policy Simulator.
- Reducir permisos desde una política administrada amplia a una política específica.
- Explicar por qué los usuarios humanos deben acceder mediante identidades federadas y credenciales temporales.

## Información del laboratorio

!!! info "Información del laboratorio"
    | Elemento | Valor |
    |---|---|
    | Tiempo estimado | 45 minutos |
    | Dificultad | Beginner |
    | Prerrequisitos | Cuenta AWS de laboratorio o sandbox<br>Acceso administrativo a AWS IAM |
    | Entorno | AWS Management Console · AWS IAM · IAM Policy Simulator |

## Escenario

Una organización necesita conceder a un miembro del equipo acceso de solo lectura a Amazon S3. El equipo quiere asignar permisos por grupo, comprobar qué acciones permite una política y reducirlos al mínimo necesario.

Al revisar el caso, el equipo confirma que el usuario solo necesita ver los nombres de los buckets, no leer sus objetos. Crearás un grupo y un usuario de prueba sin credenciales de inicio de sesión. Usarás IAM Policy Simulator para evaluar los permisos sin ejecutar acciones reales en AWS.

## Información del entorno

!!! info "Información del entorno"
    | Elemento | Valor |
    |---|---|
    | Inicio de sesión | Identidad administrativa del entorno de laboratorio |
    | Herramientas y versiones | Navegador web · AWS Management Console |
    | Recursos iniciales | Ninguno |
    | Región | IAM es un servicio global; las identidades no pertenecen a una Región |

!!! warning "Usa solo una cuenta de laboratorio"
    No crees usuarios ni cambies políticas en una cuenta compartida de trabajo o producción. Si no dispones de permisos para administrar IAM, solicita un entorno de laboratorio al instructor.

!!! note "Sin credenciales para el usuario de prueba"
    AWS recomienda que las personas accedan mediante federación, como IAM Identity Center, usando credenciales temporales. En la nueva experiencia de AWS no se pueden crear usuarios IAM con acceso a la consola.

    Este laboratorio crea `lab3-user` sin contraseña de consola ni claves de acceso y usa IAM Policy Simulator para probar sus permisos. No es una configuración de acceso para usuarios reales.

!!! note "Valores predeterminados"
    Deja todos los valores que no se indiquen expresamente en las instrucciones con sus valores predeterminados.

---

## Tarea 1 – Explorar el modelo de responsabilidad compartida

### Paso 1 – Leer la documentación

1. Abre la página oficial del [modelo de responsabilidad compartida de AWS](https://aws.amazon.com/compliance/shared-responsibility-model/).
2. Lee el apartado **Understanding the AWS Shared Responsibility Model**.
3. Revisa el diagrama **Security of the Cloud / Security in the Cloud**.

### Paso 2 – Identificar las responsabilidades

Anota ejemplos de cada categoría:

| Responsable | Ejemplos |
|---|---|
| AWS | Seguridad física de las instalaciones, hardware, red e infraestructura que ejecuta los servicios |
| Cliente | Datos, identidades y permisos IAM, configuración de los servicios y, según el servicio, sistema operativo y aplicaciones |

!!! note "La responsabilidad depende del servicio"
    Con Amazon EC2, el cliente administra el sistema operativo invitado y las aplicaciones. En servicios más administrados, AWS opera más componentes. El cliente sigue siendo responsable de configurar el acceso y proteger sus datos.

### Paso 3 – Distinguir autenticación y autorización

- **Autenticación**: comprobar qué identidad intenta acceder.
- **Autorización**: decidir qué acciones puede realizar esa identidad sobre determinados recursos.

### Paso 4 – Responder

1. ¿Quién protege físicamente los centros de datos de AWS?
2. ¿Quién define qué acciones permite una política IAM?
3. ¿Quién decide qué identidades pueden acceder a los datos almacenados en S3?
4. ¿Por qué las tareas diarias no deben depender de las credenciales del usuario raíz?

### Resultado esperado

✅ Puedes explicar qué significa **Security of the Cloud** y **Security in the Cloud**.

✅ Puedes distinguir autenticación de autorización.

---

## Tarea 2 – Crear un grupo IAM con permisos de lectura de S3

### Paso 1 – Abrir IAM

1. En AWS Management Console, busca `IAM`.
2. Abre **IAM**.
3. En el panel de navegación, selecciona **User groups**.
4. Selecciona **Create group**.

### Paso 2 – Configurar el grupo

1. En **User group name**, escribe:

   `Lab3-S3-ReadOnly`

2. En la lista de políticas, busca `AmazonS3ReadOnlyAccess`.
3. Selecciona esa política.
4. Comprueba que no hay otras políticas seleccionadas.
5. Selecciona **Create group**.

!!! warning "Permisos amplios para una demostración"
    `AmazonS3ReadOnlyAccess` permite listar y leer datos de todos los buckets a los que la cuenta tenga acceso. Úsala solo en este entorno de prueba; no representa por sí sola el mínimo privilegio para una organización.

### Resultado esperado

✅ Existe el grupo `Lab3-S3-ReadOnly`.

✅ El grupo tiene asociada únicamente la política administrada `AmazonS3ReadOnlyAccess`.

---

## Tarea 3 – Crear una identidad IAM de prueba

### Paso 1 – Crear el usuario

1. En el panel de IAM, selecciona **Users**.
2. Selecciona **Create user**.
3. En **User name**, escribe:

   `lab3-user`

4. No habilites **AWS Management Console access** ni crees claves de acceso.
5. Continúa con **Next**.

!!! note "La identidad no podrá iniciar sesión"
    El usuario se crea únicamente para asociar y simular permisos. No le asignes una contraseña ni claves de acceso.

### Paso 2 – Agregar el usuario al grupo

1. Si el asistente ofrece **Add user to group**, selecciona esa opción.
2. Marca `Lab3-S3-ReadOnly`.
3. Continúa, revisa el resumen y selecciona **Create user**.

Si el asistente no permite agregarlo durante la creación, termina de crear el usuario sin credenciales. Después abre `lab3-user`, selecciona **Add permissions** y agrégalo al grupo `Lab3-S3-ReadOnly`.

### Resultado esperado

✅ Existe el usuario IAM `lab3-user`.

✅ El usuario pertenece a `Lab3-S3-ReadOnly`.

✅ El usuario no tiene acceso a la consola ni claves de acceso.

---

## Tarea 4 – Simular los permisos iniciales

IAM Policy Simulator evalúa permisos sin enviar solicitudes a S3 ni cambiar recursos.

### Paso 1 – Abrir el simulador

1. En el panel de navegación de IAM, selecciona **Policy simulator**.
2. Selecciona el modo **Principal**.
3. Busca y selecciona el usuario `lab3-user`.
4. Comprueba que la simulación incluye la política `AmazonS3ReadOnlyAccess`, heredada de su grupo.

### Paso 2 – Elegir acciones de Amazon S3

1. En la lista de servicios, selecciona **Amazon S3**.
2. Selecciona estas acciones. En el selector pueden aparecer sin el prefijo `s3:`:

   | Nombre en el selector | Acción IAM |
   |---|---|
   | `ListAllMyBuckets` | `s3:ListAllMyBuckets` |
   | `GetObject` | `s3:GetObject` |
   | `CreateBucket` | `s3:CreateBucket` |
   | `DeleteObject` | `s3:DeleteObject` |

3. Para los recursos, selecciona `*` (todos los recursos) si el simulador lo solicita.
4. Selecciona **Run simulation**.

No se crea ningún bucket ni objeto: el simulador solo calcula la decisión de autorización.

### Paso 3 – Interpretar los resultados

| Acción | Resultado esperado |
|---|---|
| `s3:ListAllMyBuckets` | Allowed |
| `s3:GetObject` | Allowed |
| `s3:CreateBucket` | Denied |
| `s3:DeleteObject` | Denied |

!!! note "Denegación implícita"
    Una acción que ninguna política permite se deniega de forma implícita. No significa que exista una regla explícita **Deny**; significa que falta un permiso **Allow** aplicable.

### Resultado esperado

✅ La política permite listar y leer datos de S3.

✅ La política no permite crear buckets ni eliminar objetos.

✅ Has comprobado los resultados sin modificar recursos reales.

---

## Tarea 5 – Reducir los permisos al mínimo necesario

En esta tarea reemplazarás el acceso general de lectura de S3 por un permiso limitado a listar nombres de buckets. `s3:ListAllMyBuckets` requiere `"Resource": "*"`, porque es una acción de ámbito de cuenta; no concede acceso a los objetos.

### Paso 1 – Crear una política administrada por el cliente

1. En el panel de IAM, selecciona **Policies** y después **Create policy**.
2. Abre el editor **JSON**.
3. Sustituye el contenido por esta política:

   ```json
   {
     "Version": "2012-10-17",
     "Statement": [
       {
         "Sid": "ListBucketNames",
         "Effect": "Allow",
         "Action": "s3:ListAllMyBuckets",
         "Resource": "*"
       }
     ]
   }
   ```

4. Selecciona **Next**.
5. En **Policy name**, escribe:

   `Lab3-ListBucketsOnly`

6. Revisa la política y selecciona **Create policy**.

### Paso 2 – Reemplazar la política del grupo

1. En IAM, selecciona **User groups** y abre `Lab3-S3-ReadOnly`.
2. En **Permissions**, elimina `AmazonS3ReadOnlyAccess`.
3. Selecciona **Add permissions** o **Attach policies**.
4. Busca y selecciona `Lab3-ListBucketsOnly`.
5. Aplica los cambios.
6. Comprueba que `Lab3-ListBucketsOnly` es la única política asociada al grupo.

### Paso 3 – Volver a simular los permisos

1. Regresa a **Policy simulator**.
2. Vuelve a seleccionar `lab3-user` para cargar la política actualizada del grupo.
3. Ejecuta de nuevo las acciones de la Tarea 4.

| Acción | Resultado esperado |
|---|---|
| `s3:ListAllMyBuckets` | Allowed |
| `s3:GetObject` | Denied |
| `s3:CreateBucket` | Denied |
| `s3:DeleteObject` | Denied |

### Resultado esperado

✅ El usuario conserva únicamente el permiso necesario para listar nombres de buckets.

✅ Ya no puede leer objetos ni crear buckets.

✅ Puedes explicar cómo la política específica reduce el acceso respecto a la política administrada amplia.

!!! note "El simulador no sustituye una prueba real"
    Los resultados del simulador pueden diferir de una solicitud real si intervienen otros controles, como políticas de recursos, políticas de organización o condiciones no incluidas en la simulación. En este laboratorio no se ejecutan acciones reales.

---

## Validación

### Comprobación 1 – Grupo e identidad

**Resultado esperado**

`lab3-user` pertenece al grupo `Lab3-S3-ReadOnly` y no tiene credenciales de acceso.

**Método de verificación**

En IAM, revisa los detalles del usuario y los miembros del grupo.

### Comprobación 2 – Política final

**Resultado esperado**

El grupo tiene asociada únicamente `Lab3-ListBucketsOnly`.

**Método de verificación**

Abre el grupo y revisa **Permissions**.

### Comprobación 3 – Permisos efectivos simulados

**Resultado esperado**

La simulación permite `s3:ListAllMyBuckets` y deniega `s3:GetObject`, `s3:CreateBucket` y `s3:DeleteObject`.

**Método de verificación**

En **Policy simulator**, selecciona `lab3-user` y revisa el resultado de cada acción.

---

## Limpieza

!!! warning "Elimina solo los recursos de este laboratorio"
    Comprueba los nombres antes de borrar. No elimines grupos, usuarios o políticas que pertenezcan a otras actividades.

### Paso 1 – Eliminar el usuario de prueba

1. En IAM, selecciona **Users**.
2. Selecciona `lab3-user`.
3. Selecciona **Delete** o **Delete user**.
4. Confirma la eliminación.

### Paso 2 – Eliminar el grupo

1. En IAM, selecciona **User groups**.
2. Selecciona `Lab3-S3-ReadOnly`.
3. Selecciona **Delete** y confirma.

### Paso 3 – Eliminar la política de prueba

1. En IAM, selecciona **Policies**.
2. Busca `Lab3-ListBucketsOnly`.
3. Confirma que ya no está asociada a ninguna identidad.
4. Selecciona **Delete** y confirma.

### Verificación

Confirma que:

- `lab3-user` ya no existe;
- `Lab3-S3-ReadOnly` ya no existe;
- `Lab3-ListBucketsOnly` ya no existe;
- no se crearon claves de acceso ni recursos de S3 para este laboratorio.

---

## Ideas clave

Después de completar este laboratorio puedes:

- Explicar cómo se reparten las responsabilidades de seguridad entre AWS y el cliente.
- Diferenciar autenticación de autorización.
- Asociar políticas a grupos en lugar de asignar permisos repetidamente a cada usuario.
- Interpretar permisos **Allowed** y **Denied** con IAM Policy Simulator.
- Reducir permisos de una política administrada general a una política específica.
- Explicar por qué el acceso humano debe utilizar federación y credenciales temporales, no credenciales IAM permanentes.

## Recursos adicionales

- [Modelo de responsabilidad compartida de AWS](https://aws.amazon.com/compliance/shared-responsibility-model/)
- [Mejores prácticas de seguridad de IAM](https://docs.aws.amazon.com/IAM/latest/UserGuide/best-practices.html)
- [Crear un usuario IAM](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_users_create.html)
- [Crear grupos IAM](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_groups_create.html)
- [Probar políticas con IAM Policy Simulator](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_testing-policies.html)
- [Política administrada AmazonS3ReadOnlyAccess](https://docs.aws.amazon.com/aws-managed-policy/latest/reference/AmazonS3ReadOnlyAccess.html)
- [AWS managed policies e inicio del mínimo privilegio](https://docs.aws.amazon.com/IAM/latest/UserGuide/best-practices.html#bp-use-aws-defined-policies)
