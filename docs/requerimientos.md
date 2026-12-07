# FiNaNi — Requerimientos de producto

**Versión:** 1.1  
**Fecha:** 2026-12-07  
**Entrega:** 1 — MVP local (Android / iOS con Flutter)  
**Estado:** listo para implementación  
**Cambios v1.1:** repositorio Git, SQLite local cifrado para la app terminada, flujo de ramas/commits y sección de seguridad de datos.  
**Documento de tareas:** [`plan-de-tareas.md`](./plan-de-tareas.md)

---

## 1. Resumen

FiNaNi es una aplicación móvil para llevar el control de gastos realizados con tarjetas de crédito. El usuario puede registrar varias tarjetas, ver cada una en un apartado propio con una representación visual tipo tarjeta física, registrar gastos y pagos, y recibir avisos de próximos vencimientos.

La primera entrega funciona **100% local y sin conexión**: no hay cuentas, backend ni sincronización. El objetivo es que sea un proyecto real, terminado y demostrable, construido por un principiante con tareas de menos de una hora.

---

## 2. Objetivos

1. Que el usuario registre y consulte todas sus tarjetas de crédito en un solo lugar.
2. Que pueda ver claramente **cuánto debe** y **cuánto crédito le queda** en cada tarjeta.
3. Que registre gastos y pagos en menos de 30 segundos.
4. Que conozca sus próximas **fechas de corte** y **fechas límite de pago**.
5. Que reciba avisos visibles cuando un pago esté por vencer o ya vencido.
6. Que los datos sobrevivan al cerrar y volver a abrir la app.

## 3. No objetivos (esta entrega)

- Inicio de sesión, cuentas o sincronización entre dispositivos.
- Backend, API o base de datos remota.
- Conexión bancaria automática u OCR de estados de cuenta.
- Guardar números completos de tarjeta, CVV o NIP. **Prohibido por diseño.**
- Estado de cuenta detallado por periodo, intereses, MSI o anualidades.
- Presupuestos, gráficas, categorías avanzadas o exportación.
- Notificaciones push del sistema (se evaluará en la siguiente entrega).

---

## 4. Usuario y escenarios

**Usuario principal:** persona con una o más tarjetas de crédito que quiere saber cuánto debe y cuándo paga, sin usar una hoja de cálculo.

**Escenarios clave**

1. *"Acabo de recibir una tarjeta nueva y quiero agregarla."*
2. *"Pagué con mi tarjeta y quiero registrar el gasto al momento."*
3. *"Hice un pago al banco y quiero que se refleje en el saldo."*
4. *"Quiero saber cuánto debo en total y cuánto me queda disponible."*
5. *"No quiero olvidar la fecha límite de pago."*

---

## 5. Glosario

| Término | Significado en FiNaNi |
|---|---|
| **Tarjeta** | Registro de una tarjeta de crédito del usuario. |
| **Deuda actual** | Suma de gastos menos suma de pagos de una tarjeta. Es lo que se debe hoy. |
| **Saldo disponible** | Límite de crédito menos deuda actual. Puede ser negativo. |
| **Corte** | Día del mes en que el banco cierra el periodo. |
| **Fecha límite de pago** | Día del mes en que vence el pago para no generar intereses. |
| **Movimiento** | Cualquier gasto o pago registrado en una tarjeta. |
| **Alerta** | Aviso calculado por la app cuando un pago está próximo o vencido. |

> **Decisión de nomenclatura:** en la interfaz nunca se mostrará solo la palabra "saldo", porque es ambigua. Se usará **"Deuda actual"** y **"Saldo disponible"**.

---

## 6. Requerimientos funcionales

Prioridad MoSCoW: **M** = debe existir, **S** = debería, **C** = podría.

| ID | Requerimiento | Prioridad |
|---|---|---|
| **RF-01** | Listar todas las tarjetas activas en la pantalla de inicio. | M |
| **RF-02** | Crear una tarjeta con alias, banco, marca, últimos 4 dígitos, titular, vencimiento, límite, día de corte y día límite de pago. | M |
| **RF-03** | Editar una tarjeta existente y archivarla/desarchivarla. | S |
| **RF-04** | Mostrar cada tarjeta con un visual tipo tarjeta física (color, banco, marca, •••• 1234, titular, vencimiento). | M |
| **RF-05** | Ver el detalle de una tarjeta: deuda actual, saldo disponible, límite, banco, próxima fecha de corte y próximo pago. | M |
| **RF-06** | Registrar un gasto con monto, descripción, fecha y tarjeta. | M |
| **RF-07** | Registrar un pago con monto, fecha y nota opcional, sin superar la deuda actual. | M |
| **RF-08** | Ver la lista de movimientos de una tarjeta, ordenada del más reciente al más antiguo. | M |
| **RF-09** | Calcular la próxima fecha de corte a partir del día configurado. | M |
| **RF-10** | Calcular la próxima fecha límite de pago a partir del día configurado. | M |
| **RF-11** | Mostrar alertas in-app de pago próximo (≤ 5 días) o vencido, solo si la deuda es mayor a cero. | M |
| **RF-12** | Persistir tarjetas, gastos y pagos localmente y restaurarlos al abrir la app. | M |
| **RF-13** | Formatear montos como moneda MXN y fechas como `dd/MM/yyyy`. | M |
| **RF-14** | Mostrar en inicio la deuda total consolidada de todas las tarjetas activas. | M |
| **RF-15** | Mostrar estados vacíos claros cuando no hay tarjetas, movimientos o alertas. | M |
| **RF-16** | Notificaciones locales del sistema para vencimientos. | C |
| **RF-17** | Guardar toda la información en una base de datos **SQLite local** dentro del teléfono, sin conexión a internet. | M |
| **RF-18** | Cifrar la base de datos en reposo y guardar la llave en el almacenamiento seguro del sistema (Keystore / Keychain). | M |
| **RF-19** | Bloquear la app con PIN o biometría al abrirla (configurable). | S |
| **RF-20** | Ocultar el contenido sensible en el selector de apps y bloquear capturas de pantalla en pantallas con datos de tarjeta. | S |

> **Alcance por etapa:** RF-01 a RF-16 se cubren en el MVP (T00–T17) y el cierre (T18–T21). RF-17 a RF-20 son obligatorios para la **app terminada** y se implementan en T22–T25. Durante el desarrollo temprano se usa un adaptador temporal de persistencia; la entrega final no se considera completa sin SQLite cifrado.

---

## 7. Reglas de negocio

| ID | Regla |
|---|---|
| **RN-01** | Todo monto se almacena como **entero en centavos** (`amountCents`). Nunca se usa `double` para guardar dinero. |
| **RN-02** | `deudaActual = Σ gastos − Σ pagos` de la tarjeta. |
| **RN-03** | `saldoDisponible = límite − deudaActual`. Si es negativo, se muestra en rojo. |
| **RN-04** | Los días de corte y de pago deben estar entre **1 y 28** para evitar problemas con febrero. |
| **RN-05** | La próxima fecha se calcula así: si el día configurado ya pasó este mes, se usa el mes siguiente. |
| **RN-06** | Si el día límite de pago es menor o igual al día de corte, el pago corresponde al **mes siguiente** al corte. |
| **RN-07** | Una alerta de "pago próximo" aparece si `deudaActual > 0` y faltan **5 días o menos**. Es "vencida" si la fecha ya pasó. |
| **RN-08** | Un gasto o pago debe ser mayor a cero. No se permiten montos negativos. |
| **RN-09** | `last4` debe tener exactamente 4 dígitos. En pantalla se muestra como `•••• 1234`. |
| **RN-10** | Una tarjeta archivada no aparece en inicio ni genera alertas, pero conserva sus movimientos. |
| **RN-11** | Los movimientos se ordenan por fecha descendente; si empatan, por fecha de creación descendente. |
| **RN-12** | Las fechas de corte y pago son fechas sin hora, en zona horaria local. |
| **RN-13** | No se permite registrar un gasto o pago sin tarjeta válida. |
| **RN-14** | El total consolidado solo suma tarjetas activas (no archivadas). |
| **RN-15** | Un pago no puede ser mayor a la deuda actual de la tarjeta. La app muestra el máximo permitido. |
| **RN-16** | Nunca se almacena el número completo de la tarjeta (PAN), CVV, NIP, pista, banda magnética ni tokens bancarios. Solo se guardan los últimos 4 dígitos. |
| **RN-17** | La base de datos y sus respaldos se cifran. La llave de cifrado nunca se escribe en el código ni en el repositorio. |
| **RN-18** | Los datos de ejemplo, pruebas y capturas usan tarjetas ficticias. Nunca datos reales del usuario. |

---

## 8. Requerimientos no funcionales

| ID | Requerimiento |
|---|---|
| **RNF-01** | **Offline first:** toda la app funciona sin internet. |
| **RNF-02** | **Privacidad:** nunca se guarda el número completo de la tarjeta, CVV ni NIP. |
| **RNF-03** | **Rendimiento:** inicio en menos de 2 s y listas fluidas con 50 tarjetas y 500 movimientos. |
| **RNF-04** | **Accesibilidad:** contraste suficiente, áreas táctiles mínimas de 48×48 y etiquetas semánticas en el visual de tarjeta. |
| **RNF-05** | **Compatibilidad:** Android 8+ e iOS 15+. El desarrollo se hace en Windows; compilar para iOS requiere una Mac. |
| **RNF-06** | **Calidad:** `flutter analyze` sin errores ni advertencias. |
| **RNF-07** | **Idioma:** español de México (`es-MX`), moneda MXN. |
| **RNF-08** | **Mantenibilidad:** separación por capas (modelos, datos, estado, pantallas, widgets). |
| **RNF-09** | **Cifrado en reposo:** la base de datos SQLite se cifra con SQLCipher (AES-256). |
| **RNF-10** | **Llaves seguras:** la llave de la base de datos se guarda en Keystore (Android) o Keychain (iOS), nunca en el código ni en `shared_preferences`. |
| **RNF-11** | **Cero secretos en Git:** el repositorio no contiene llaves, keystores, `.env`, tokens ni bases de datos con datos reales. |
| **RNF-12** | **Sin respaldos automáticos:** la base de datos se excluye de backups en la nube y de la copia de Android/iCloud. |
| **RNF-13** | **Logs limpios:** en release no se imprimen montos, tarjetas, movimientos ni datos personales. |
| **RNF-14** | **Superficie mínima:** sin permisos innecesarios y sin tráfico de red en el MVP. |
| **RNF-15** | **Dependencias revisadas:** versiones fijadas en `pubspec.lock` y revisión de vulnerabilidades antes de cada release. |

---

## 8.1 Seguridad y privacidad de datos

> Esta app maneja información financiera personal. La regla principal es **minimizar**: lo que no se guarda no se puede filtrar.

### 8.1.1 Modelo de amenazas

| Amenaza | Ejemplo | Mitigación principal |
|---|---|---|
| Pérdida o robo del teléfono | Alguien toma el dispositivo desbloqueado | Bloqueo del sistema + bloqueo de la app + cifrado de la BD |
| Curiosidad de un tercero | Un familiar abre la app | PIN/biometría y ocultar montos en el selector de apps |
| Respaldo en la nube | La BD termina en Google Drive/iCloud | Excluir la BD de backups |
| Repositorio expuesto | Repo público con keystore o `.env` | Repo privado, `.gitignore` y escaneo de secretos |
| Logs y capturas | `debugPrint` con datos de la tarjeta | Sin logs sensibles y `FLAG_SECURE` |
| Malware o root/jailbreak | Acceso a archivos privados de la app | Cifrado + llave en Keystore/Keychain; no hay defensa total |
| Ingeniería social | Alguien pide el código o la llave | Nunca compartir llaves; rotarlas si se exponen |

### 8.1.2 Información que **nunca** debe exponerse

| Dato | Por qué es peligroso | Dónde suele filtrarse |
|---|---|---|
| Número completo de tarjeta (PAN) | Permite fraude | Código, logs, BD, capturas |
| CVV / CVC | Autoriza compras | Formularios, logs, capturas |
| NIP / PIN bancario | Acceso a la cuenta | Código, notas, mensajes |
| Banda magnética / datos EMV | Clonación de tarjeta | Código o imágenes |
| Tokens o credenciales bancarias | Acceso directo | `.env`, código, CI |
| Contraseñas y API keys | Acceso a servicios | Código, historial de Git |
| Keystore `.jks` / `.keystore` | Firma apps maliciosas en tu nombre | Repositorio, backups |
| `key.properties` | Contraseñas del keystore | Repositorio |
| `.env` y variantes | Secretos de configuración | Repositorio |
| `google-services.json` / `GoogleService-Info.plist` | IDs y claves de proyecto | Repositorio público |
| Archivos `*.db`, `*.sqlite` reales | Toda la vida financiera | Repositorio, carpetas compartidas |
| Logs y capturas con datos | PII y montos | Issues, chats, PRs |
| Datos reales en pruebas | PII en el repo | Fixtures y screenshots |

**Regla:** si un dato permite mover dinero, suplantar identidad o revelar la situación financiera, no se guarda, no se loguea y no se sube.

### 8.1.3 Información que sí se guarda y cómo se protege

| Dato | Se guarda | Protección |
|---|---|---|
| Alias, banco, marca | Sí | BD cifrada |
| Últimos 4 dígitos | Sí | BD cifrada; se muestran como `•••• 1234` |
| Titular y vencimiento | Sí | BD cifrada; visibles solo dentro de la app |
| Límite, deuda, corte, pago | Sí | BD cifrada |
| Gastos y pagos | Sí | BD cifrada |
| PAN completo, CVV, NIP | **No** | Prohibido por diseño |

### 8.1.4 Controles en el dispositivo

1. **SQLCipher (AES-256)** para la base de datos. La llave se genera aleatoriamente en el primer arranque.
2. **Llave en almacenamiento seguro:** `flutter_secure_storage` respaldado por Android Keystore / iOS Keychain. Nunca en `shared_preferences` ni en el código.
3. **Bloqueo de la app:** PIN o biometría con `local_auth`, con reintento limitado y bloqueo tras varios fallos.
4. **Capturas bloqueadas:** `FLAG_SECURE` en Android y protección de pantalla en iOS para las pantallas con datos de tarjeta.
5. **Selector de apps:** ocultar montos y últimos 4 al pasar la app a segundo plano.
6. **Backups desactivados:** `android:allowBackup="false"`, `android:fullBackupContent="false"` y `android:dataExtractionRules` para Android 12+; en iOS excluir la BD de iCloud.
7. **Sin logs sensibles:** nada de `print`/`debugPrint` con montos o tarjetas; en release, sin logs.
8. **Portapapeles:** no permitir copiar números de tarjeta (no existen) ni datos sensibles.
9. **Permisos mínimos:** solo los necesarios; nada de contactos, SMS, ubicación ni almacenamiento externo.
10. **Sin red en el MVP:** si algún día se agrega, TLS obligatorio, sin datos de tarjeta en el servidor y con tokenización.
11. **Bloqueo automático:** volver a pedir PIN/biometría tras N minutos en segundo plano.
12. **Actualizaciones:** mantener Flutter, dependencias y sistema operativo al día.

### 8.1.5 Controles en Git y en el repositorio

1. **Repositorio privado.** Nunca público mientras tenga configuración o datos.
2. **`.gitignore` robusto** (ver sección 16.7).
3. **Escaneo de secretos** antes de cada commit: `gitleaks` o `detect-secrets`.
4. **Revisar `git diff --staged`** antes de confirmar.
5. **Secretos fuera del código:** usar `--dart-define`, variables de entorno o CI secrets. Nunca hardcodear.
6. **Keystore y firma fuera del repo**, en una carpeta segura y con respaldo cifrado.
7. **Nunca subir bases de datos** con datos reales ni capturas con información.
8. **Si se filtra un secreto:** rotarlo de inmediato, revocar el acceso, limpiar el historial con `git filter-repo`, forzar el push y avisar.
9. **Dependencias:** revisar `dart pub outdated` y vulnerabilidades conocidas antes de cada release.

### 8.1.6 Controles si en el futuro hay backend

- Autenticación fuerte y sesiones con expiración.
- TLS 1.2+ y certificate pinning si aplica.
- Nunca enviar PAN, CVV ni NIP al servidor; tokenización del proveedor de pagos.
- Cifrado en reposo y mínimo privilegio en la base de datos.
- Logs sin PII y retención limitada.
- Aviso de privacidad y consentimiento explícito.

### 8.1.7 Límites de la seguridad

Ninguna app es 100 % segura. El cifrado y el bloqueo protegen contra pérdida, robo casual y backups, pero **no** contra un dispositivo con root/jailbreak, malware con privilegios o acceso físico prolongado. La mitigación realista es: sistema actualizado, bloqueo de pantalla, app bloqueada y datos minimizados.

### 8.1.8 Cumplimiento y privacidad (México)

- La app maneja datos personales financieros; si se publica, debe tener **aviso de privacidad** conforme a la LFPDPPP.
- En Google Play, declarar en **Data Safety** que los datos financieros se almacenan solo en el dispositivo y no se comparten.
- No se recopilan datos para publicidad ni analítica en el MVP.

### 8.1.9 Checklist de seguridad

- [ ] No se almacena PAN completo, CVV ni NIP.
- [ ] La base de datos está cifrada con SQLCipher.
- [ ] La llave vive en Keystore/Keychain, no en el código.
- [ ] Backups de la BD desactivados/excluidos.
- [ ] `FLAG_SECURE` y ocultamiento en el selector de apps.
- [ ] Bloqueo con PIN/biometría.
- [ ] Logs sin datos sensibles.
- [ ] `.gitignore` cubre secretos y bases de datos.
- [ ] `gitleaks` sin hallazgos.
- [ ] Repositorio privado.
- [ ] Sin secretos en el historial de Git.
- [ ] Release firmado, ofuscado y sin logs de debug.
- [ ] Dependencias revisadas.
- [ ] Pruebas y capturas con datos ficticios.

---

## 9. Modelo de datos

```mermaid
erDiagram
    CREDIT_CARD ||--o{ EXPENSE : "tiene gastos"
    CREDIT_CARD ||--o{ PAYMENT : "recibe pagos"

    CREDIT_CARD {
        string id PK
        string alias
        string bank
        string brand
        string last4
        string holderName
        int expiryMonth
        int expiryYear
        int creditLimitCents
        int cutoffDay
        int paymentDueDay
        string colorHex
        bool archived
        string createdAt
    }

    EXPENSE {
        string id PK
        string cardId FK
        int amountCents
        string description
        string date
        string createdAt
    }

    PAYMENT {
        string id PK
        string cardId FK
        int amountCents
        string date
        string note
        string createdAt
    }
```

### 9.1 `CreditCard`

| Campo | Tipo | Regla |
|---|---|---|
| `id` | String | Único, generado al crear. |
| `alias` | String | Ej. "Oro personal". Obligatorio, 1–40 caracteres. |
| `bank` | String | Ej. "BBVA", "Banorte". Obligatorio. |
| `brand` | String | `visa`, `mastercard`, `amex` u `other`. |
| `last4` | String | Exactamente 4 dígitos. |
| `holderName` | String | Nombre del titular. Obligatorio. |
| `expiryMonth` | int | 1–12. |
| `expiryYear` | int | Año de 4 dígitos. |
| `creditLimitCents` | int | ≥ 0. |
| `cutoffDay` | int | 1–28. |
| `paymentDueDay` | int | 1–28. |
| `colorHex` | String | Color del visual, ej. `#1E3A8A`. |
| `archived` | bool | `false` por defecto. |
| `createdAt` | String | ISO-8601. |

### 9.2 `Expense`

| Campo | Tipo | Regla |
|---|---|---|
| `id` | String | Único. |
| `cardId` | String | Debe existir. |
| `amountCents` | int | > 0. |
| `description` | String | 1–80 caracteres. |
| `date` | String | `yyyy-MM-dd`. |
| `createdAt` | String | ISO-8601. |

### 9.3 `Payment`

| Campo | Tipo | Regla |
|---|---|---|
| `id` | String | Único. |
| `cardId` | String | Debe existir. |
| `amountCents` | int | > 0. |
| `date` | String | `yyyy-MM-dd`. |
| `note` | String? | Opcional, máximo 120 caracteres. |
| `createdAt` | String | ISO-8601. |

### 9.4 Datos derivados (no se guardan)

```text
deudaActualCents   = Σ gastos(cardId) − Σ pagos(cardId)
saldoDisponible    = creditLimitCents − deudaActualCents
proximoCorte       = próxima ocurrencia de cutoffDay desde hoy
proximoPago        = próxima ocurrencia de paymentDueDay después del proximoCorte
diasParaPago       = proximoPago − hoy (en días)
```

### 9.5 Esquema SQLite (app terminada)

```sql
PRAGMA foreign_keys = ON;
PRAGMA user_version = 1;

CREATE TABLE cards (
  id                 TEXT PRIMARY KEY,
  alias              TEXT NOT NULL,
  bank               TEXT NOT NULL,
  brand              TEXT NOT NULL,
  last4              TEXT NOT NULL CHECK (length(last4) = 4),
  holder_name        TEXT NOT NULL,
  expiry_month       INTEGER NOT NULL CHECK (expiry_month BETWEEN 1 AND 12),
  expiry_year        INTEGER NOT NULL,
  credit_limit_cents INTEGER NOT NULL CHECK (credit_limit_cents >= 0),
  cutoff_day         INTEGER NOT NULL CHECK (cutoff_day BETWEEN 1 AND 28),
  payment_due_day    INTEGER NOT NULL CHECK (payment_due_day BETWEEN 1 AND 28),
  color_hex          TEXT NOT NULL,
  archived           INTEGER NOT NULL DEFAULT 0 CHECK (archived IN (0, 1)),
  created_at         TEXT NOT NULL
);

CREATE TABLE expenses (
  id           TEXT PRIMARY KEY,
  card_id      TEXT NOT NULL REFERENCES cards(id) ON DELETE CASCADE,
  amount_cents INTEGER NOT NULL CHECK (amount_cents > 0),
  description  TEXT NOT NULL,
  date         TEXT NOT NULL,
  created_at   TEXT NOT NULL
);

CREATE TABLE payments (
  id           TEXT PRIMARY KEY,
  card_id      TEXT NOT NULL REFERENCES cards(id) ON DELETE CASCADE,
  amount_cents INTEGER NOT NULL CHECK (amount_cents > 0),
  date         TEXT NOT NULL,
  note         TEXT,
  created_at   TEXT NOT NULL
);

CREATE INDEX idx_expenses_card_date ON expenses(card_id, date DESC);
CREATE INDEX idx_payments_card_date ON payments(card_id, date DESC);
```

**Notas de persistencia**

- El archivo de la app terminada es `finani.db`, cifrado con SQLCipher.
- La llave de 256 bits se genera en el primer arranque y se guarda en Keystore/Keychain.
- Las migraciones de esquema usan `PRAGMA user_version` y viven en `data/migrations.dart`.
- Durante el desarrollo temprano en Edge se usa un adaptador temporal con `shared_preferences`; en T22 se migra a SQLite sin cambiar las pantallas.

---

## 10. Pantallas y navegación

```text
[Bloqueo] (si está activado)
└── Inicio ("Mis tarjetas")
    ├── [+ Tarjeta] .................. Formulario de tarjeta
    ├── [Tarjeta] .................... Detalle de tarjeta
    │   ├── [Registrar gasto] ....... Formulario de gasto
    │   ├── [Registrar pago] ........ Formulario de pago
    │   └── Movimientos
    └── [Alertas] .................... Pantalla de alertas
```

| Pantalla | Contenido |
|---|---|
| **S0 Bloqueo** | PIN o biometría antes de mostrar cualquier dato (opcional configurable). |
| **S1 Inicio** | Deuda total, lista de tarjetas con visual, botón flotante para agregar, icono de alertas con badge. |
| **S2 Detalle** | Visual de tarjeta grande, deuda actual, saldo disponible, límite, próximo corte, próximo pago, botones de gasto/pago, movimientos. |
| **S3 Formulario de tarjeta** | Alta y edición con validación. |
| **S4 Formulario de gasto** | Monto, descripción y fecha. |
| **S5 Formulario de pago** | Monto, fecha y nota opcional. |
| **S6 Alertas** | Lista de tarjetas con pago próximo/vencido y estado vacío. |

**Navegación:** `Navigator.push` / `pop` estándar de Flutter. No se usa `go_router` en esta entrega.

---

## 11. Criterios de aceptación de la entrega

### CA-01 — Alta de tarjeta
```gherkin
Dado que no tengo tarjetas registradas
Cuando abro la app
Entonces veo un estado vacío con el botón "Agregar tarjeta"

Cuando lleno alias, banco, marca, últimos 4, titular, vencimiento, límite, corte y pago
Y guardo
Entonces la tarjeta aparece en inicio con su visual
Y veo "Deuda actual $0.00" y "Saldo disponible" igual al límite
```

### CA-02 — Registro de gasto
```gherkin
Dado que tengo una tarjeta con límite de $10,000.00
Cuando registro un gasto de $1,250.50 en esa tarjeta
Entonces la deuda actual pasa a $1,250.50
Y el saldo disponible pasa a $8,749.50
Y el movimiento aparece en la lista del detalle
```

### CA-03 — Registro de pago
```gherkin
Dado que tengo una deuda de $1,250.50
Cuando registro un pago de $250.50
Entonces la deuda actual pasa a $1,000.00
Y el saldo disponible aumenta en $250.50
```

### CA-04 — Fechas
```gherkin
Dado que hoy es 7 de diciembre y mi corte es el día 15
Entonces el próximo corte es el 15 de diciembre
Y si mi pago es el día 10, el próximo pago es el 10 de enero
```

### CA-05 — Alertas
```gherkin
Dado que mi próximo pago es en 3 días y debo $500.00
Cuando abro la app
Entonces veo una alerta de "Pago próximo" para esa tarjeta

Dado que la deuda es $0.00
Entonces no veo alerta de pago
```

### CA-06 — Persistencia
```gherkin
Dado que registré tarjetas, gastos y pagos
Cuando cierro y vuelvo a abrir la app
Entonces toda la información sigue ahí y los totales son correctos
```

### CA-07 — Calidad
- `flutter analyze` sin errores ni advertencias.
- Pruebas unitarias de deuda y fechas en verde.
- La app corre en Edge durante el desarrollo y en un dispositivo/emulador Android para la entrega.

### CA-08 — SQLite local y sin conexión
```gherkin
Dado que tengo la app instalada en el teléfono
Cuando la pongo en modo avión y registro una tarjeta, un gasto y un pago
Entonces todo funciona igual
Y al cerrar y reabrir la app los datos siguen ahí
Y la información vive en una base SQLite dentro del dispositivo
```

### CA-09 — Seguridad de datos
```gherkin
Dado que la base de datos contiene información de tarjetas
Cuando intento abrir el archivo con una herramienta de SQLite sin la llave
Entonces no puedo leer su contenido

Dado que la app está en segundo plano
Cuando reviso el selector de aplicaciones
Entonces no se ven montos ni datos de la tarjeta

Dado que el repositorio está en Git
Cuando reviso el código y el historial
Entonces no hay keystores, llaves, .env ni bases de datos reales
```

### CA-10 — Git y trazabilidad
- El repositorio es privado y tiene ramas `main` y `develop`.
- Cada tarea tiene al menos un commit atómico con mensaje Conventional Commits.
- Cada versión se integra desde `release/vX.Y.Z` a `main` y se etiqueta con `vX.Y.Z`.
- `gitleaks` no encuentra secretos en el historial.

---

## 12. Decisiones técnicas

| Decisión | Elección | Motivo |
|---|---|---|
| Framework | Flutter 3.50.2 + Material 3 | Un solo código para Android e iOS. |
| Paquete Material | `package:material_ui/material_ui.dart` | En Flutter 3.50.2 `package:flutter/material.dart` está deprecado desde 3.47. El template ya incluye `material_ui`. |
| Estado | `ChangeNotifier` + `ListenableBuilder` | Sin dependencias externas; enseña el patrón correcto para principiantes. |
| Persistencia (dev) | `shared_preferences` con JSON, detrás de un repositorio | Permite desarrollar en Edge antes de tener Android SDK. Es un adaptador temporal. |
| Persistencia (app terminada) | **SQLite** con `sqflite` | Base local en el teléfono, sin conexión, estándar en móvil. |
| Cifrado en reposo | **SQLCipher** (AES-256) | Protege la BD si el teléfono se pierde o se extrae el archivo. |
| Llave de cifrado | `flutter_secure_storage` (Keystore / Keychain) | La llave no vive en el código ni en preferencias planas. |
| Bloqueo de app | `local_auth` (PIN/biometría) | Evita que un tercero vea los datos con el teléfono desbloqueado. |
| Protección de pantalla | `FLAG_SECURE` / `screen_protector` | Bloquea capturas y oculta el contenido en el selector de apps. |
| Dinero | Enteros en centavos | Evita errores de redondeo de `double`. |
| Formato | `intl` | Moneda MXN y fechas `es-MX`. |
| IDs | Timestamp en microsegundos | Sin dependencia extra; colisión improbable en uso personal. |
| Navegación | `Navigator` nativo | Menos conceptos nuevos para el alumno. |
| Notificaciones | Solo in-app en el MVP | Las notificaciones locales requieren configuración extra de Android/iOS. |
| Control de versiones | Git + GitHub privado, Git Flow simplificado | Historial atómico, ramas por tarea y releases trazables. |
| Commits | Conventional Commits | Mensajes legibles y automatizables (`feat:`, `fix:`, `docs:`…). |
| Escaneo de secretos | `gitleaks` en pre-commit | Evita subir llaves o tokens por accidente. |
| Release | `--obfuscate --split-debug-info`, keystore fuera del repo | Dificulta ingeniería inversa y protege la firma. |

### Estructura de carpetas propuesta

```text
FiNaNi/                      ← raíz del repositorio Git
├── .gitignore
├── .gitleaks.toml
├── .github/
│   └── workflows/
│       └── ci.yml            ← analyze + test en cada push
├── docs/
│   ├── requerimientos.md
│   └── plan-de-tareas.md
├── README.md
└── finani/                  ← proyecto Flutter (paquete "finani")
    ├── pubspec.yaml
    ├── lib/
    │   ├── main.dart
    │   ├── app.dart
    │   ├── core/
    │   │   ├── money.dart
    │   │   ├── dates.dart
    │   │   ├── ids.dart
    │   │   └── security/
    │   │       └── secure_key_store.dart
    │   ├── models/
    │   │   ├── credit_card.dart
    │   │   ├── expense.dart
    │   │   └── payment.dart
    │   ├── data/
    │   │   ├── local_repository.dart   ← interfaz; adaptador temporal
    │   │   ├── database.dart           ← SQLite + SQLCipher
    │   │   ├── migrations.dart
    │   │   ├── card_dao.dart
    │   │   └── movement_dao.dart
    │   ├── state/
    │   │   └── app_store.dart
    │   ├── screens/
    │   │   ├── lock_screen.dart
    │   │   ├── cards_screen.dart
    │   │   ├── card_detail_screen.dart
    │   │   ├── card_form_screen.dart
    │   │   ├── expense_form_screen.dart
    │   │   ├── payment_form_screen.dart
    │   │   └── alerts_screen.dart
    │   └── widgets/
    │       ├── credit_card_visual.dart
    │       ├── movement_tile.dart
    │       ├── empty_state.dart
    │       └── summary_card.dart
    └── test/
        ├── money_test.dart
        ├── card_balance_test.dart
        ├── dates_test.dart
        └── database_test.dart
```

> **Nota de estructura:** el proyecto ya fue creado con `flutter create finani` y vive en `FiNaNi/finani/`. Todas las rutas `lib/`, `test/` y `pubspec.yaml` que aparecen en las tareas son relativas a esa carpeta.
>
> **Nota de versión:** en Flutter 3.50.2 el import correcto es `package:material_ui/material_ui.dart`. No usar `package:flutter/material.dart`, que está deprecado.

---

## 13. Riesgos

| Riesgo | Impacto | Mitigación |
|---|---|---|
| No hay Android SDK instalado | No se puede probar en Android | Desarrollar en Edge; instalar Android Studio antes de T21. |
| iOS requiere macOS | No se puede compilar iOS en Windows | Documentarlo; la entrega se valida en Android. |
| `shared_preferences` no escala | Lento con muchos datos | Es solo el adaptador de desarrollo; T22 migra a SQLite. |
| Migración a SQLite con datos existentes | Pérdida de datos | T22 incluye migración probada y respaldo previo. |
| Pérdida de la llave de cifrado | La BD queda ilegible | Respaldo cifrado de la llave; no borrar la app sin exportar. |
| Secreto filtrado en Git | Acceso a servicios o firma | Repo privado, `gitleaks`, rotación y `git filter-repo`. |
| Respaldo automático de la BD | Datos en la nube sin control | `allowBackup=false` y exclusión de iCloud. |
| Teléfono con root/jailbreak | El cifrado puede debilitarse | Bloqueo del sistema, updates y aceptar el límite. |
| Alertas del sistema complejas | Retrasan la entrega | Alertas in-app en el MVP. |
| Alcance creciente | Nunca se termina | Todo lo que no esté en RF-01…RF-20 queda fuera. |

---

## 14. Guion de demo (5 minutos)

1. Abrir la app con el estado vacío.
2. Agregar la tarjeta "BBVA Oro" con límite de $20,000.
3. Registrar un gasto de $1,250.50.
4. Mostrar que la deuda y el disponible se actualizan.
5. Registrar un pago de $250.50.
6. Mostrar el próximo corte y el próximo pago.
7. Abrir alertas y mostrar el aviso de pago próximo.
8. Poner el teléfono en modo avión y registrar otro gasto.
9. Cerrar y reabrir la app para demostrar la persistencia offline.
10. Mostrar el bloqueo con PIN/biometría y que no se pueden tomar capturas.
11. Mostrar en GitHub las ramas, commits atómicos, PR/merge y el tag de versión.
12. Ejecutar `gitleaks detect` y mostrar que no hay secretos.

---

## 15. Definición de terminado (entrega)

- [ ] Todos los RF marcados **M** implementados.
- [ ] Criterios CA-01 a CA-10 cumplidos.
- [ ] `flutter analyze` limpio.
- [ ] Pruebas unitarias de dinero, deuda, fechas y base de datos en verde.
- [ ] App instalada y ejecutándose en Android, sin conexión.
- [ ] Base de datos SQLite cifrada con SQLCipher.
- [ ] Llave en Keystore/Keychain, no en el código.
- [ ] Backups de la BD desactivados/excluidos.
- [ ] Bloqueo con PIN/biometría y capturas bloqueadas.
- [ ] Repositorio Git privado con `main`, `develop`, ramas y tags.
- [ ] Commits atómicos con Conventional Commits.
- [ ] `gitleaks` sin hallazgos y sin secretos en el historial.
- [ ] README con instrucciones, flujo de Git y guion de demo.
- [ ] Sin números completos de tarjeta, CVV ni NIP almacenados.

---

## 16. Flujo de Git y repositorio

### 16.1 Repositorio

- Un solo repositorio en la raíz `FiNaNi/` (incluye `docs/` y `finani/`).
- **Privado** en GitHub (o el proveedor que se elija).
- `main` siempre estable y protegida; `develop` es la rama de integración.

### 16.2 Ramas

| Rama | Uso | Nace de | Se integra a |
|---|---|---|---|
| `main` | Versiones entregadas | `release/*` o `hotfix/*` | — |
| `develop` | Integración continua | `main` (inicial) | `release/*` |
| `feature/Txx-descripcion` | Una tarea del plan | `develop` | `develop` |
| `fix/descripcion` | Corrección de un bug | `develop` | `develop` |
| `release/vX.Y.Z` | Preparar una versión | `develop` | `main` y `develop` |
| `hotfix/descripcion` | Arreglo urgente en producción | `main` | `main` y `develop` |

**Regla:** nunca se trabaja directo en `main` ni en `develop`. Cada tarea abre su rama.

### 16.3 Flujo por tarea

```bash
git checkout develop
git pull origin develop
git checkout -b feature/T05-persistencia-tarjetas

# ... implementar y probar ...

git add -A
git commit -m "feat(data): persistencia local de tarjetas"
git push -u origin feature/T05-persistencia-tarjetas
```

Luego se abre un Pull Request (o se hace merge local con `--no-ff`) hacia `develop`, se revisa y se elimina la rama.

### 16.4 Commits atómicos

- Un commit = **un cambio lógico completo**. No mezclar refactor, formato y feature.
- Si el commit necesita "y" en la descripción, probablemente son dos commits.
- Cada commit debe dejar el proyecto compilando y con `flutter analyze` limpio.
- Formato **Conventional Commits**:

| Prefijo | Uso | Ejemplo |
|---|---|---|
| `feat:` | Nueva funcionalidad | `feat(cards): formulario de alta de tarjeta` |
| `fix:` | Corrección de bug | `fix(balance): restar pagos del total` |
| `docs:` | Documentación | `docs: agregar flujo de Git` |
| `test:` | Pruebas | `test(dates): cubrir cambio de año` |
| `refactor:` | Reestructura sin cambiar comportamiento | `refactor(data): extraer DAO de tarjetas` |
| `chore:` | Configuración o dependencias | `chore: agregar gitleaks` |

### 16.5 Versiones y releases

- Versionado **SemVer**: `MAJOR.MINOR.PATCH` (ej. `1.0.0`).
- Al cerrar una versión:
  ```bash
  git checkout -b release/v1.0.0 develop
  # ajustar versión en pubspec.yaml, probar, corregir
  git commit -m "chore(release): preparar v1.0.0"
  git checkout main
  git merge --no-ff release/v1.0.0
  git tag -a v1.0.0 -m "FiNaNi v1.0.0"
  git push origin main --tags
  git checkout develop
  git merge --no-ff release/v1.0.0
  ```
- Cada versión entregada debe tener su tag y su release notes.

### 16.6 Bugs

1. Abrir un issue con pasos para reproducir.
2. Crear `fix/descripcion` desde `develop`.
3. Escribir primero una prueba que falle (si aplica).
4. Corregir, verificar y commitear con `fix:`.
5. Merge a `develop`; si está en producción, `hotfix/*` a `main` y tag de parche.

### 16.7 `.gitignore` obligatorio

Además de lo que ya genera Flutter, agregar en la raíz:

```gitignore
# Secretos y configuración
.env
.env.*
!.env.example
*.jks
*.keystore
key.properties
*.pem
*.p12
secrets/
**/google-services.json
**/GoogleService-Info.plist

# Bases de datos y datos reales
*.db
*.sqlite
*.sqlite3
*.db-journal
*.db-wal

# Capturas y artefactos con datos
screenshots/
*.log

# Sistema
.DS_Store
Thumbs.db
```

> `android/local.properties` ya está ignorado por `finani/android/.gitignore`. No quitarlo.

### 16.8 Escaneo de secretos

- Instalar `gitleaks` y ejecutarlo antes de cada push:
  ```bash
  gitleaks detect --source . --verbose
  ```
- Opcional: hook de pre-commit con `gitleaks protect --staged`.
- Nunca desactivar el escaneo "porque es rápido".

### 16.9 Si se filtra un secreto

1. **Rotarlo de inmediato** (contraseña, token, llave).
2. Revocar accesos y revisar logs del servicio.
3. Limpiar el historial:
   ```bash
   git filter-repo --path ruta/al/secreto --invert-paths
   git push --force --all
   ```
4. Avisar a quien colabore y volver a clonar.
5. Documentar el incidente.

### 16.10 Checklist de Git

- [ ] Repositorio privado creado.
- [ ] `main` y `develop` existen.
- [ ] `.gitignore` con secretos, keystores y bases de datos.
- [ ] `gitleaks` instalado y sin hallazgos.
- [ ] Commits atómicos y con Conventional Commits.
- [ ] Cada tarea en su rama y con merge a `develop`.
- [ ] Cada versión con `release/*`, merge a `main` y tag.
- [ ] Keystore y `key.properties` fuera del repo.
- [ ] Sin `.env`, tokens ni bases de datos en el historial.
