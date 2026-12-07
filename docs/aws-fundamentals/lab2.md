# Lab 02 – Networking y bases de datos en AWS

## Objetivos

Al finalizar este laboratorio podrás:

- Explorar una Amazon VPC y sus subredes.
- Comprender el propósito de los Security Groups.
- Crear una base de datos administrada con Amazon RDS.
- Crear una instancia Amazon EC2.
- Configurar conectividad segura entre EC2 y RDS.
- Ejecutar consultas SQL sencillas sobre una base de datos MySQL.
- Eliminar correctamente todos los recursos creados.

## Información del laboratorio

!!! info "Información del laboratorio"
    | Elemento | Valor |
    |---|---|
    | Tiempo estimado | 60 minutos; el aprovisionamiento puede prolongarlo |
    | Dificultad | Beginner |
    | Prerrequisitos | Cuenta AWS activa con una Default VPC y subredes disponibles en la Región asignada<br>Acceso a AWS Management Console<br>Permisos para crear y eliminar recursos EC2 y RDS, modificar Security Groups y usar EC2 Instance Connect (`ec2-instance-connect:SendSSHPublicKey` y `ec2:DescribeInstances`)<br>Conocimientos básicos de servicios cloud |
    | Entorno | AWS Management Console · Amazon VPC · Amazon EC2 · Amazon RDS · Región asignada al proyecto |

## Escenario

Una empresa está desarrollando una aplicación para gestionar información de clientes.

La aplicación se ejecutará en una instancia Amazon EC2 y almacenará información en una base de datos MySQL administrada por AWS.

Por motivos de seguridad, la base de datos no debe estar accesible desde Internet. Únicamente la aplicación podrá conectarse a ella.

Implementarás este escenario utilizando Amazon VPC, Amazon EC2 y Amazon RDS.

## Información del entorno

!!! info "Información del entorno"
    | Elemento | Valor |
    |---|---|
    | Inicio de sesión | Cuenta individual AWS Free plan |
    | Herramientas y versiones | Navegador web · AWS Management Console · Amazon Linux 2023 |
    | Recursos iniciales | Ninguno |

!!! info "Región del proyecto"
    Utiliza durante todo el laboratorio la Región asignada a tu proyecto.

    Si utilizas la nueva experiencia de AWS, comprueba la Región en AWS Settings antes de crear recursos.

    No cambies manualmente a otra Región durante el laboratorio.

!!! warning "Costes y eliminaciones"
    Este laboratorio utiliza recursos que pueden superar la oferta gratuita según el tipo de cuenta, la antigüedad de la cuenta y el uso.

    Mantén solo los recursos necesarios, completa la limpieza y revisa AWS Billing & Cost Management antes de salir.

!!! note "Valores predeterminados"
    Deja todos los valores que no se indiquen expresamente en las instrucciones con sus valores predeterminados.

---

## Tarea 1 – Crear una instancia Amazon RDS

Amazon RDS puede tardar varios minutos en aprovisionarse.

Por este motivo comenzarás el laboratorio creando la base de datos y continuarás con las tareas de networking mientras AWS completa el despliegue.

### Paso 1 – Abrir Amazon RDS

1. En AWS Management Console selecciona la barra de búsqueda.
2. Escribe:

   `RDS`

3. Selecciona **Aurora and RDS**.
4. En el panel de navegación, selecciona **Databases**.
5. Desde **Create with full configuration**, selecciona **Create database**.

### Paso 2 – Seleccionar el motor

1. En **Engine type**, selecciona **MySQL**.
2. Mantén la versión predeterminada recomendada por AWS.
3. En **Choose a database creation method**, selecciona **Full configuration**.

### Paso 3 – Seleccionar la plantilla

1. En **Templates**, selecciona **Free tier** si está disponible para tu cuenta.
2. Si no aparece, selecciona la opción de menor coste permitida por tu entorno (por ejemplo, **Sandbox**) y confirma con el instructor antes de continuar.

### Paso 4 – Configurar la instancia

| Parámetro | Valor |
|---|---|
| DB instance identifier | customer-db |
| Master username | admin |
| Master password | Contraseña definida por el alumno |
| DB instance class | db.t3.micro, si está disponible en la plantilla seleccionada |
| Storage type | General Purpose SSD (gp3) |

!!! tip "Guarda la contraseña"
    La utilizarás posteriormente para conectarte desde Amazon EC2.

!!! warning "Contraseña"
    Usa una contraseña de al menos ocho caracteres que contenga mayúsculas, minúsculas, números y símbolos permitidos.

    No uses espacios ni caracteres como `/`, `"` o `@`.

### Paso 5 – Configuración de conectividad

En **Connectivity**, configura la conexión manualmente. Como EC2 se creará en una tarea posterior, no selecciones **Connect to an EC2 compute resource**.

Comprueba:

| Parámetro | Valor |
|---|---|
| VPC | Default VPC |
| DB subnet group | Default |
| Public access | No |
| VPC security group | Create new |
| New VPC security group name | customer-db-sg |

!!! warning "No habilites acceso público"
    La base de datos debe permanecer privada durante todo el laboratorio.

!!! note "La plantilla disponible puede variar"
    Los nombres y opciones de las plantillas dependen del tipo y la antigüedad de la cuenta. La etiqueta **Free tier** no garantiza que el uso esté cubierto por la capa gratuita.

    Si no puedes seleccionar `db.t3.micro`, no elijas una clase mayor sin autorización: podría generar cargos.

!!! note "Configuración adicional"
    En **Additional configuration**, puedes mantener los valores predeterminados.

    No habilites **Deletion protection** y desactiva cualquier opción que duplique o amplíe significativamente el almacenamiento o el monitoreo.

### Paso 6 – Crear la base de datos

1. Revisa las opciones de **Additional configuration** y confirma que **Deletion protection** está desactivada para poder eliminar la instancia al final.
2. Desplázate al final de la página.
3. Selecciona **Create database**.

### Resultado esperado

✅ La instancia aparece en Amazon RDS.

✅ El estado muestra **Creating**.

✅ AWS inicia el aprovisionamiento de la base de datos.

!!! tip "Continúa mientras se aprovisiona RDS"
    Al terminar la Tarea 1, puedes abrir una ventana nueva de AWS Management Console y realizar la Tarea 2 mientras la instancia RDS se aprovisiona.

    Cuando el estado cambie a **Available**, vuelve a la Tarea 5.

---

## Tarea 2 – Explorar la Amazon VPC predeterminada

### Paso 1 – Abrir Amazon VPC

1. En la barra de búsqueda escribe: `VPC`

2. Selecciona **Amazon VPC**.

### Paso 2 – Revisar las VPC

1. En el panel izquierdo selecciona **Your VPCs**.
2. Localiza la VPC marcada como **Default**.

### Paso 3 – Revisar la configuración

Identifica:

- VPC ID
- State
- IPv4 CIDR

!!! note "¿Qué es una VPC?"

    Una Amazon VPC es una red virtual aislada donde se implementan recursos AWS.

    - **VPC ID**: identificador único que permite distinguir esta VPC de las demás.
    - **State**: estado actual de la VPC; para una VPC lista para usar debe aparecer **Available**.
    - **IPv4 CIDR**: rango de direcciones IPv4 asignado a la VPC, expresado en formato CIDR.

### Resultado esperado

✅ Existe una VPC predeterminada.

✅ La VPC dispone de direccionamiento IP privado.

---

## Tarea 3 – Explorar subredes y Security Groups

### Paso 1 – Revisar las subredes

1. En el panel izquierdo selecciona **Subnets**.
2. Revisa las subredes disponibles.

Identifica:

- Availability Zone
- CIDR Block
- VPC asociada

### Paso 2 – Revisar Security Groups

1. En el panel izquierdo selecciona **Security Groups**.
2. Localiza el Security Group predeterminado de la VPC.

!!! note "Subredes"

    Las subredes permiten distribuir recursos entre distintas Availability Zones.

    - **Availability Zone**: ubicación aislada dentro de una Región de AWS donde reside la subred.
    - **CIDR Block**: rango de direcciones IP asignado a la subred; forma parte del rango de la VPC.
    - **VPC asociada**: VPC a la que pertenece la subred y cuyos recursos de red comparte.

!!! note "Security Groups"

    Los Security Groups actúan como firewalls virtuales que permiten o bloquean tráfico.

### Resultado esperado

✅ Existen varias subredes dentro de la VPC.

✅ Existe al menos un Security Group asociado a la VPC.

---

## Tarea 4 – Crear una instancia Amazon EC2

### Paso 1 – Abrir Amazon EC2

1. Busca:   `EC2`

2. Selecciona **Amazon EC2**.
3. Selecciona **Launch Instance**.

### Paso 2 – Configuración básica

| Parámetro | Valor |
|---|---|
| Name | app-server |
| AMI | Amazon Linux 2023 |
| Instance type | t2.micro o t3.micro |
| Key Pair | Proceed without a key pair |
| Network settings | Default VPC |
| Auto-assign public IP | Enable |

### Paso 3 – Configurar el Security Group

En **Network settings**, dentro de **Firewall (security groups)**:

1. Deja seleccionada la opción **Create security group**.
2. La consola asigna un nombre automáticamente, por ejemplo `launch-wizard-2`. En esta interfaz no hay un campo para cambiarlo; puedes dejar ese nombre.
3. En **Allow SSH traffic from**, deja activada la casilla de SSH.
4. Abre el selector de origen que aparece a su derecha. Si muestra **Anywhere** (`0.0.0.0/0`), cámbialo a **My IP**.

El resultado debe ser:

| Tipo | Puerto | Origen |
|---|---|---|
| SSH | 22 | My IP |

No añadas otras reglas de entrada:

- Deja desactivado **Allow HTTP traffic from the internet**.
- Deja desactivado **Allow HTTPS traffic from the internet**.

!!! warning "No necesitas HTTP"
    La instancia solo se utilizará para conectarse a RDS. No se instalará un servidor web, así que no hace falta permitir tráfico HTTP ni HTTPS.

!!! note "EC2 Instance Connect"
    Esta práctica utiliza EC2 Instance Connect desde la consola y no crea un key pair. Por eso no se necesita una regla **My IP** para SSH directo desde tu equipo.

!!! warning "No dejes SSH abierto a todo Internet"
    No permitas SSH desde **Anywhere** (`0.0.0.0/0`). Después añadirás una regla limitada al prefix list IPv4 del servicio EC2 Instance Connect.

### Paso 4 – Lanzar la instancia

1. Selecciona **Launch Instance**.
2. Espera a que el estado sea **Running**.
3. Comprueba que la instancia tiene una **Public IPv4 address**.
4. En los detalles de la instancia, abre **Security** y copia el **Security group ID** (`sg-...`). Lo necesitarás en el paso siguiente y en la Tarea 5.

### Paso 5 – Permitir conexiones mediante EC2 Instance Connect

1. En Amazon EC2, abre **Security Groups**.
2. Selecciona el Security Group de la instancia usando el ID que copiaste.
3. Abre **Inbound rules** y selecciona **Edit inbound rules**.
4. Selecciona **Add rule** y configura:

| Tipo | Protocolo | Puerto | Origen |
|---|---|---:|---|
| SSH | TCP | 22 | Prefix list IPv4 de EC2 Instance Connect |

5. En **Source type**, deja seleccionado **Custom**. En **Source**, busca el prefix list de EC2 Instance Connect de la Región asignada al proyecto y selecciona el nombre con este formato:

   `com.amazonaws.<region>.ec2-instance-connect`

   Por ejemplo, en `eu-north-1`, selecciona `com.amazonaws.eu-north-1.ec2-instance-connect`.

6. Selecciona **Save rules**.

!!! warning "Selecciona el prefix list IPv4"
    No selecciones el prefix list cuyo nombre contiene `.ipv6.` (`com.amazonaws.<region>.ipv6.ec2-instance-connect`). El prefix list correcto termina en `.ec2-instance-connect` y no incluye `.ipv6.`.

### Resultado esperado

✅ La instancia EC2 está en ejecución.

✅ Se ha asignado una dirección IP pública.

✅ El Security Group permite SSH únicamente por TCP 22 desde el prefix list IPv4 de EC2 Instance Connect.

✅ No se ha abierto SSH a `0.0.0.0/0` ni se ha añadido una regla **My IP** o el prefix list IPv6.

---

## Tarea 5 – Configurar conectividad entre EC2 y RDS

### Paso 1 – Comprobar que RDS está disponible

1. Vuelve a **Aurora and RDS** y abre **Databases**.
2. Comprueba que el estado es:   `Available`

   El aprovisionamiento puede tardar varios minutos.

### Paso 2 – Abrir la configuración de conectividad

1. Selecciona la instancia RDS.
2. Abre **Connectivity & security**.

### Paso 3 – Permitir acceso desde EC2

1. En **Connectivity & security**, selecciona el ID del Security Group asociado a RDS para abrirlo en la consola de EC2.
2. Selecciona **Edit inbound rules**.
3. Si aparece una regla entrante con origen **My IP** o una dirección IPv4 pública, pulsa **Delete** en esa fila. Esa regla permite el acceso desde tu equipo y no es necesaria para esta práctica.
4. Añade esta regla:

| Tipo | Puerto | Origen |
|---|---|---|
| MySQL/Aurora | 3306 | ID del Security Group de EC2 (`sg-...`) |

5. Comprueba que la regla de MySQL permite el tráfico únicamente desde el Security Group de EC2.
6. Selecciona **Save rules**. No cambies las reglas de salida.

!!! tip "Selecciona el Security Group de EC2"
    En **Source**, selecciona el Security Group de EC2 y confirma que coincide con el ID `sg-...` que copiaste. No uses una dirección IP ni `0.0.0.0/0`.

!!! warning "No utilices 0.0.0.0/0"

    La base de datos debe aceptar conexiones únicamente desde la instancia EC2.

### Resultado esperado

✅ EC2 puede acceder a RDS.

✅ RDS continúa siendo privada.

---

## Tarea 6 – Conectarse a la base de datos

### Paso 1 – Abrir EC2 Instance Connect

1. Abre Amazon EC2.
2. Selecciona la instancia app-server.
3. Selecciona **Connect**.
4. Selecciona **EC2 Instance Connect**.
5. Selecciona **Connect**.

### Paso 2 – Instalar el cliente MySQL

```bash
sudo dnf install mariadb105 -y
```

Si Amazon indica que el nombre del paquete no existe, prueba:

```bash
sudo dnf install mariadb -y
```

### Paso 3 – Obtener el endpoint de RDS

1. Vuelve a **Aurora and RDS** → **Databases**.
2. Copia el valor **Endpoint**.

### Paso 4 – Conectarse

Sustituye `ENDPOINT_RDS` por el valor **Endpoint** que copiaste. Usa solo el nombre DNS, sin `https://` ni `:3306`.

```bash
mysql --host=ENDPOINT_RDS --port=3306 --user=admin --password
```

Introduce la contraseña configurada previamente.

### Resultado esperado

✅ La conexión se establece correctamente.

✅ Aparece el prompt de MySQL.

---

## Tarea 7 – Crear datos de prueba

### Paso 1 – Crear la base de datos

```sql
CREATE DATABASE appdb;
```

### Paso 2 – Seleccionar la base de datos

```sql
USE appdb;
```

### Paso 3 – Crear una tabla

```sql
CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100)
);
```

### Paso 4 – Insertar un registro

```sql
INSERT INTO customers (name)
VALUES ('Ana');
```

### Paso 5 – Consultar la información

```sql
SELECT * FROM customers;
```

### Resultado esperado

✅ La tabla ha sido creada.

✅ Existe al menos un registro.

✅ La consulta devuelve resultados.

---

## Validación

### Comprobación 1 – Networking

**Resultado esperado**

EC2 y RDS utilizan la misma VPC.

**Método de verificación**

Revisar la configuración de red de ambos recursos.

### Comprobación 2 – Seguridad

**Resultado esperado**

RDS no tiene acceso público y el Security Group de EC2 permite SSH por TCP 22 únicamente desde el prefix list IPv4 de EC2 Instance Connect.

**Método de verificación**

Revisa el valor **Public access** de RDS y las reglas de entrada del Security Group de EC2. Confirma que el origen de EC2 Instance Connect termina en `.ec2-instance-connect`, no contiene `.ipv6.` y no hay una regla SSH desde **My IP** ni `0.0.0.0/0`.

### Comprobación 3 – Conectividad

**Resultado esperado**

EC2 puede conectarse a RDS mediante MySQL.

**Método de verificación**

Conexión exitosa desde EC2 Instance Connect.

### Comprobación 4 – Datos

**Resultado esperado**

La tabla customers contiene registros.

**Método de verificación**

```sql
SELECT * FROM customers;
```

---

## Limpieza

!!! warning "Realiza estos pasos únicamente cuando se indique"

    Mantener instancias EC2 o RDS activas puede generar costes.

### Paso 1 – Eliminar EC2

1. Selecciona la instancia `app-server`.
2. Selecciona **Instance state** → **Terminate instance**.
3. Confirma la terminación.
4. Espera a que el estado sea **Terminated**.

### Paso 2 – Eliminar RDS

1. En **Aurora and RDS** → **Databases**, selecciona `customer-db`.
2. Selecciona **Actions** → **Delete**.
3. Desactiva **Create final snapshot**.
4. Desmarca **Retain automated backups**.
5. Confirma que has entendido las consecuencias de eliminar la base de datos.
6. Escribe el texto de confirmación que indique la consola (puede variar según la interfaz).
7. Selecciona **Delete**.

### Paso 3 – Eliminar los Security Groups

Después de que EC2 y RDS hayan desaparecido, elimina los Security Groups creados para el laboratorio:

1. Abre Amazon EC2 y selecciona **Security Groups**.
2. Busca el Security Group de EC2 por el ID `sg-...` que anotaste y elimínalo.
3. Elimina `customer-db-sg`.

Si AWS indica que un Security Group sigue asociado a un recurso, confirma que la instancia EC2 o RDS correspondiente ya está eliminada y vuelve a intentarlo.

### Paso 4 – Verificar recursos restantes

Comprueba directamente en las consolas de EC2 y RDS que la instancia, la base de datos y los Security Groups del laboratorio se hayan eliminado.

Si AWS Resource Explorer está habilitado en la cuenta y dispones de una vista con esos recursos, también puedes usarlo para localizarlos y abrirlos en la consola correspondiente. Resource Explorer no elimina recursos.

1. En la búsqueda de AWS Management Console, escribe `Resource Explorer` y abre el servicio.
2. Mantén seleccionada la Región asignada al laboratorio.
3. En el campo de búsqueda, escribe la consulta siguiente y sustituye `<código-de-región>` por el código de la Región asignada (por ejemplo, `eu-north-1`):

   `service:ec2 region:<código-de-región>`

4. Revisa los resultados de Amazon EC2 y busca únicamente la instancia `app-server` y el Security Group cuyo ID anotaste.
5. Repite la búsqueda con:

   `service:rds region:<código-de-región>`

6. Busca `customer-db` entre los resultados.
7. Si encuentras alguno de esos recursos, abre su resultado para ir a la consola del servicio y elimínalo allí siguiendo los pasos anteriores.

!!! warning "No elimines recursos predeterminados"
    Elimina solo los recursos creados para este laboratorio. No elimines la VPC predeterminada, sus subredes ni el Security Group predeterminado.

!!! note "Si Resource Explorer no está disponible"
    Omite las búsquedas de Resource Explorer. La verificación en las consolas EC2 y RDS es suficiente. Si los resultados tardan en actualizarse o no aparecen, confirma igualmente el estado de los recursos en esas consolas.

### Verificación

Confirma que:

- no existen instancias EC2 activas;
- no existen instancias RDS activas;
- no existen Security Groups creados para este laboratorio;
- no existen recursos RDS o EC2 creados específicamente para este laboratorio;
- el entorno ha vuelto a su estado inicial.

## Ideas clave

Después de completar este laboratorio puedes:

- Comprender el propósito de Amazon VPC.
- Identificar el papel de las subredes.
- Utilizar Security Groups para controlar el tráfico.
- Implementar una base de datos administrada con Amazon RDS.
- Conectar una aplicación ejecutándose en EC2 con una base de datos privada.

## Recursos adicionales

- [Amazon VPC — ¿Qué es Amazon VPC?](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html)
- [Amazon RDS — Crear y conectar una instancia MySQL](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_GettingStarted.CreatingConnecting.MySQL.html)
- [Amazon RDS — Crear una base de datos MySQL](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_CreateDBInstance.html)
- [Amazon EC2 — Conectarse a una instancia Linux](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/connect.html)
- [Amazon EC2 Instance Connect](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-connect-methods.html)
- [Amazon EC2 — Requisitos previos de EC2 Instance Connect](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-connect-prerequisites.html)
- [AWS Resource Explorer — Buscar recursos](https://docs.aws.amazon.com/resource-explorer/latest/userguide/using-search.html)
- [AWS — Precios de AWS Free Tier](https://aws.amazon.com/free/)
