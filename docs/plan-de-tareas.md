# FiNaNi — Plan de tareas atómicas

**Documento base:** [`requerimientos.md`](./requerimientos.md)  
**Regla de oro:** una tarea por sesión. No se avanza si los criterios de aceptación no se cumplen.

> **Rutas:** todas las referencias a `lib/`, `test/` y `pubspec.yaml` son relativas a `FiNaNi/finani/`, donde vive el proyecto Flutter ya creado.
>
> **Import de Material:** en Flutter 3.50.2 usar `import 'package:material_ui/material_ui.dart';`. `package:flutter/material.dart` está deprecado desde 3.47.
>
> **Git:** cada tarea se trabaja en su propia rama (`feature/Txx-...` o `fix/...`) y termina con al menos un commit atómico. El flujo completo está en `requerimientos.md` §16.

---

## 1. Protocolo de enseñanza para Antigravity

Estas reglas son obligatorias. Si no se cumplen, la tarea no cuenta como terminada.

1. **Una tarea a la vez.** Leer la tarea completa antes de escribir código.
2. **Contexto primero.** Explicar en 3–5 líneas qué se va a aprender y para qué sirve, con una analogía.
3. **Ejemplo mínimo, no solución.** Mostrar un ejemplo pequeño y distinto a la tarea. Nunca pegar la solución completa antes de que el alumno lo intente.
4. **El alumno escribe.** Antigravity guía, corrige y explica; no reemplaza el teclado del alumno.
5. **Un concepto nuevo por tarea.** Si aparece otro concepto, se pospone.
6. **Verificar siempre.** Al terminar: `flutter analyze`, correr la app y revisar los criterios de aceptación uno por uno.
7. **Errores con evidencia.** Leer el mensaje real de la terminal, explicar la causa y corregir lo mínimo. No reescribir archivos completos sin explicar.
8. **Ayuda escalonada.** Si el alumno se traba:
   - 15 min → pista conceptual.
   - 30 min → ejemplo parcial.
   - 45 min → explicación línea por línea.
9. **Actualizar el checklist** de la sección 5 al terminar.
10. **Español claro.** Sin jerga sin explicar. Nada de "simplemente hazlo así".
11. **Git en cada tarea:** crear la rama, hacer commits atómicos y mergear a `develop` antes de cerrar. Nunca trabajar directo en `main`.
12. **Explicar cada pieza nueva antes de usarla:** cuando aparezca por primera vez una palabra clave, parámetro o concepto de Dart/Flutter (como `@override`, `Widget`, `BuildContext`, `const`, `child` vs `body`, `home:`, `int?`), explicarlo primero en lenguaje sencillo antes de pedirle al alumno que escriba el código; nunca saltarse esos detalles ni darlos por sabidos. Responder cualquier duda puntual antes de avanzar al siguiente paso.

### Prompt para iniciar cada sesión

```text
Vamos a trabajar la tarea T__ del archivo docs/plan-de-tareas.md.

1. Lee la tarea completa y confirma el objetivo y los criterios de aceptación.
2. Explícame el concepto con una analogía breve.
3. Muéstrame un ejemplo mínimo relacionado, NO la solución de la tarea.
4. Guíame para que yo escriba el código.
5. Al terminar, corre flutter analyze y revisa los criterios conmigo.

No avances a la siguiente tarea hasta que yo confirme.
```

### Definición de tarea terminada

- [ ] Los criterios de aceptación se cumplen.
- [ ] `flutter analyze` no reporta errores ni advertencias.
- [ ] La app corre y se probó el flujo manualmente.
- [ ] El alumno puede explicar con sus palabras qué hizo y por qué.
- [ ] Rama creada y mergeada a `develop`; al menos un commit atómico con Conventional Commits.
- [ ] El checklist está actualizado.

---

## 2. Resumen del backlog

**Base obligatoria:** T00 (Git).  
**Entrega 1 (MVP):** T00–T17.  
**Cierre funcional:** T18–T21.  
**App terminada y segura (SQLite + cifrado):** T22–T25.

| ID | Tarea | RF | Aprender | Hacer | Depende de |
|---|---|---|---|---|---|
| T00 | Repositorio Git, ramas y primer commit | RNF-11 | 20 min | 45 min | — |
| T01 | Verificar el proyecto y correr en Edge ✅ | — | 15 min | 25 min | — |
| T02 | Shell de la app, tema y estructura | RF-01 | 20 min | 40 min | T00, T01 |
| T03 | Dinero en centavos y formato MXN | RF-13 | 20 min | 45 min | T01 |
| T04 | Modelo `CreditCard` + validación + JSON | RF-02 | 25 min | 50 min | T03 |
| T05 | Persistencia local de tarjetas | RF-12 | 25 min | 55 min | T04 |
| T06 | `AppStore` y deuda total | RF-14 | 20 min | 45 min | T05 |
| T07 | Visual de tarjeta física | RF-04 | 25 min | 55 min | T04 |
| T08 | Pantalla "Mis tarjetas" + estado vacío | RF-01, RF-15 | 20 min | 50 min | T06, T07 |
| T09 | Formulario para agregar tarjeta | RF-02 | 25 min | 55 min | T08 |
| T10 | Modelos `Expense`/`Payment` y cálculo de deuda | RF-06, RF-07 | 25 min | 50 min | T04 |
| T11 | Detalle de tarjeta con resumen | RF-05 | 25 min | 55 min | T07, T10 |
| T12 | Formulario de gasto | RF-06 | 20 min | 45 min | T11 |
| T13 | Formulario de pago | RF-07 | 20 min | 45 min | T11 |
| T14 | Lista de movimientos unificada | RF-08 | 20 min | 50 min | T12, T13 |
| T15 | Persistencia de gastos y pagos | RF-12 | 20 min | 50 min | T05, T14 |
| T16 | Fechas de corte y pago + tests | RF-09, RF-10 | 25 min | 55 min | T04 |
| T17 | Alertas in-app y badge | RF-11 | 25 min | 55 min | T16 |
| T18 | Editar y archivar tarjeta | RF-03 | 20 min | 50 min | T09 |
| T19 | Pruebas y `flutter analyze` limpio | RNF-06 | 20 min | 45 min | T03, T10, T16 |
| T20 | Pulido de UI/UX y accesibilidad | RF-15, RNF-04 | 20 min | 50 min | T08–T17 |
| T21 | Build Android + README + demo | RNF-05 | 20 min | 50 min | T19, T20 |
| T22 | Migrar la persistencia a SQLite local | RF-17 | 25 min | 55 min | T21 |
| T23 | Cifrado SQLCipher + llave en secure storage | RF-18, RNF-09, RNF-10 | 25 min | 55 min | T22 |
| T24 | Bloqueo de app, capturas y backups | RF-19, RF-20, RNF-12 | 20 min | 50 min | T23 |
| T25 | Release firmado, ofuscado y CI con escaneo de secretos | RNF-11, RNF-15 | 20 min | 50 min | T24 |

**Total estimado:** ~9.5 h de aprendizaje + ~21 h de práctica, repartidas en sesiones de 40–75 min.

---

## 3. Detalle de tareas

### M0 — Preparación

#### T00 — Repositorio Git, ramas y primer commit

- **Aprende:** qué es Git, repositorio local vs remoto, `init`, `status`, `add`, `commit`, `branch`, `checkout`, `merge`, `push`, `pull`, `.gitignore` y Conventional Commits.
- **Entregable:** repositorio Git en `FiNaNi/`, `.gitignore` raíz, commit inicial, remoto privado y ramas `main`/`develop`.
- **Pasos clave:**
  ```powershell
  cd C:\Users\kirit\Documents\projects\FiNaNi
  git init
  # crear el .gitignore raíz con la sección 16.7 de requerimientos.md
  git add .
  git commit -m "chore: estructura inicial de FiNaNi"
  git branch -M main
  git checkout -b develop
  # Crear el repo privado en GitHub y luego:
  git remote add origin https://github.com/TU_USUARIO/finani.git
  git push -u origin main
  git push -u origin develop
  ```
- **Aceptación:**
  - [ ] `git status` limpio.
  - [ ] `git log --oneline` muestra el commit inicial.
  - [ ] Existen `main` y `develop`.
  - [ ] El remoto `origin` apunta a un repositorio **privado**.
  - [ ] `.gitignore` raíz cubre `.env`, keystores, `key.properties`, `*.db` y `*.sqlite`.
  - [ ] `gitleaks detect --source .` no encuentra secretos (si está instalado).
- **Nota:** el repositorio se inicializa en la raíz `FiNaNi/`, no dentro de `finani/`. `build/`, `.dart_tool/` y `local.properties` ya están ignorados por los `.gitignore` de Flutter.
- **Seguridad:** revisar `git diff --staged` antes del primer commit. Nunca subir bases de datos, keystores ni `.env`.

#### T01 — Crear el proyecto y correr en Edge

- **Aprende:** qué es Flutter, qué es un proyecto, la terminal, `flutter doctor`, `flutter devices`, `flutter run` y hot reload (`r`).
- **Entregable:** verificar el proyecto ya creado en `FiNaNi/finani/` y correrlo en Edge.
- **Pasos clave:**
  ```powershell
  cd C:\Users\kirit\Documents\projects\FiNaNi\finani
  flutter --version
  flutter doctor
  flutter devices
  flutter run -d edge
  ```
- **Aceptación:**
  - [ ] `flutter --version` funciona en una terminal **nueva**.
  - [ ] `flutter doctor` muestra Flutter en verde.
  - [ ] La app abre en Edge.
  - [ ] El hot reload funciona al presionar `r`.
- **Estado:** ✅ completado. El proyecto ya existe (se creó con `flutter create finani`) y `lib/main.dart` muestra "¡Hola Flutter!".
- **Nota:** no volver a ejecutar `flutter create`; sobrescribiría la configuración actual.

#### T02 — Shell de la app, tema y estructura

- **Aprende:** `main.dart` vs `app.dart`, `runApp`, `MaterialApp`, `ThemeData`, `Scaffold`, `const` e imports relativos. El import de Material es `package:material_ui/material_ui.dart`.
- **Entregable:** `lib/main.dart`, `lib/app.dart`, `lib/screens/cards_screen.dart` (placeholder) y carpetas `core/`, `models/`, `data/`, `state/`, `screens/`, `widgets/`.
- **Aceptación:**
  - [ ] `main.dart` tiene menos de 20 líneas y solo arranca la app.
  - [ ] `app.dart` define el tema Material 3 con un color semilla.
  - [ ] La pantalla placeholder muestra "FiNaNi".
  - [ ] `test/widget_test.dart` actualizado (o eliminado) para que no referencie `MyApp`.
  - [ ] `flutter analyze` limpio.
- **Nota:** ahora mismo `flutter analyze` falla con un error en `test/widget_test.dart` porque el test por defecto busca `MyApp` y el `main.dart` actual define `MiApp`. Corregirlo es parte de esta tarea.

#### T03 — Dinero en centavos y formato MXN

- **Aprende:** por qué no usar `double` para dinero, enteros en centavos, `NumberFormat.currency` de `intl`, parseo de entrada.
- **Entregable:** `lib/core/money.dart` con `formatCents(int)`, `parseAmountToCents(String)` y `lib/core/ids.dart`.
- **Aceptación:**
  - [ ] `0` → `$0.00`.
  - [ ] `123456` → `$1,234.56`.
  - [ ] `"1,234.56"` → `123456`; entrada inválida → `null`.
  - [ ] Pruebas unitarias de los tres casos.
- **Nota:** `flutter pub add intl`.

#### T04 — Modelo `CreditCard` + validación + JSON

- **Aprende:** clase, `final`, constructor, `enum`, `toJson`/`fromJson`, validación de datos.
- **Entregable:** `lib/models/credit_card.dart` con validaciones y serialización.
- **Aceptación:**
  - [ ] Rechaza `last4` que no tenga 4 dígitos.
  - [ ] Rechaza días de corte/pago fuera de 1–28.
  - [ ] Rechaza límite negativo.
  - [ ] `fromJson(toJson(card))` devuelve los mismos datos.
  - [ ] Al menos 6 pruebas unitarias.

---

### M1 — Tarjetas

#### T05 — Persistencia local de tarjetas

- **Aprende:** `async`/`await`, `shared_preferences`, guardar JSON, patrón repositorio.
- **Entregable:** `lib/data/local_repository.dart` con `loadCards()` y `saveCards()`.
- **Aceptación:**
  - [ ] Guarda 2 tarjetas y al recargar devuelve las mismas.
  - [ ] Si el JSON está corrupto, devuelve lista vacía sin crashear.
  - [ ] La clave incluye versión (ej. `finani.cards.v1`).
- **Nota:** `flutter pub add shared_preferences`. Es un adaptador **temporal** para desarrollar en Edge; T22 lo reemplaza por SQLite sin tocar las pantallas.

#### T06 — `AppStore` y deuda total

- **Aprende:** `ChangeNotifier`, `notifyListeners`, `ListenableBuilder`, elevar el estado.
- **Entregable:** `lib/state/app_store.dart` con tarjetas, alta/edición y `totalDebtCents`.
- **Aceptación:**
  - [ ] Agregar una tarjeta actualiza la UI sin `setState` en la pantalla.
  - [ ] El total suma solo tarjetas activas.
  - [ ] El store se inicializa con los datos del repositorio.

#### T07 — Visual de tarjeta física

- **Aprende:** `Container`, gradientes, `AspectRatio`, `Stack`, `Text`, `FittedBox` para evitar desbordes.
- **Entregable:** `lib/widgets/credit_card_visual.dart` con tamaños grande y mini.
- **Aceptación:**
  - [ ] Se ve como una tarjeta: color, banco, marca, `•••• 1234`, titular y vencimiento.
  - [ ] No hay overflow a 320 px de ancho.
  - [ ] Tiene etiqueta semántica: "Tarjeta BBVA terminación 1234".
  - [ ] Es data-driven: recibe un `CreditCard`.

#### T08 — Pantalla "Mis tarjetas" + estado vacío

- **Aprende:** `ListView.builder`, `FloatingActionButton`, `Navigator.push`, estados vacíos.
- **Entregable:** `lib/screens/cards_screen.dart` con total, lista y estado vacío.
- **Aceptación:**
  - [ ] Muestra todas las tarjetas activas con su visual mini.
  - [ ] Sin tarjetas, muestra mensaje y botón "Agregar tarjeta".
  - [ ] El total coincide con la suma de deudas.
  - [ ] El FAB navega al formulario (puede ser placeholder).

#### T09 — Formulario para agregar tarjeta

- **Aprende:** `Form`, `TextFormField`, `validator`, teclados numéricos, `DropdownButtonFormField`, guardar y `pop`.
- **Entregable:** `lib/screens/card_form_screen.dart` para crear tarjeta.
- **Aceptación:**
  - [ ] Todos los campos obligatorios se validan con mensajes claros.
  - [ ] Al guardar, la tarjeta aparece en inicio y persiste.
  - [ ] Cancelar no guarda nada.
  - [ ] El día de corte y de pago se eligen de forma sencilla (1–28).

---

### M2 — Gastos y pagos

#### T10 — Modelos `Expense`/`Payment` y cálculo de deuda

- **Aprende:** composición de modelos, `where`, `fold`, getters derivados y separación de la lógica.
- **Entregable:** `lib/models/expense.dart`, `lib/models/payment.dart` y cálculo de saldo en `lib/core/card_balance.dart`.
- **Aceptación:**
  - [ ] `deuda = Σ gastos − Σ pagos`.
  - [ ] `disponible = límite − deuda`.
  - [ ] Funciona con listas vacías y con gastos y pagos mezclados.
  - [ ] Pruebas unitarias de los casos anteriores.

#### T11 — Detalle de tarjeta con resumen

- **Aprende:** composición de widgets, `SingleChildScrollView`, paso de datos por `id`, `ListenableBuilder`.
- **Entregable:** `lib/screens/card_detail_screen.dart` con visual grande y resumen.
- **Aceptación:**
  - [ ] Muestra deuda actual, saldo disponible, límite, banco y los días de corte/pago configurados.
  - [ ] La próxima fecha calculada se agrega en T16, no en esta tarea.
  - [ ] Si el disponible es negativo, se muestra en rojo.
  - [ ] Los botones de gasto y pago navegan a sus formularios.
  - [ ] Volver a inicio conserva los datos.

#### T12 — Formulario de gasto

- **Aprende:** formularios numéricos, `showDatePicker`, `TextEditingController` y `dispose`.
- **Entregable:** `lib/screens/expense_form_screen.dart`.
- **Aceptación:**
  - [ ] Monto mayor a cero y descripción obligatoria.
  - [ ] La fecha por defecto es hoy y se puede cambiar.
  - [ ] Al guardar, la deuda se actualiza de inmediato.
  - [ ] El formulario se cierra y regresa al detalle.

#### T13 — Formulario de pago

- **Aprende:** reutilizar patrones de formulario y semántica de un pago.
- **Entregable:** `lib/screens/payment_form_screen.dart`.
- **Aceptación:**
  - [ ] Monto mayor a cero.
  - [ ] No permite un pago mayor a la deuda actual (mensaje claro).
  - [ ] La nota es opcional.
  - [ ] Al guardar, la deuda disminuye.

#### T14 — Lista de movimientos unificada

- **Aprende:** unir dos listas, ordenar, `enum` de tipo de movimiento y widgets reutilizables.
- **Entregable:** `lib/widgets/movement_tile.dart` y la lista dentro del detalle.
- **Aceptación:**
  - [ ] Gastos y pagos aparecen juntos, ordenados por fecha descendente.
  - [ ] Gasto en rojo con signo `−`; pago en verde con signo `+`.
  - [ ] Estado vacío: "Aún no hay movimientos".
  - [ ] La fecha se muestra como `dd/MM/yyyy`.

#### T15 — Persistencia de gastos y pagos

- **Aprende:** serializar listas, claves versionadas y consistencia de datos.
- **Entregable:** extender el repositorio y el store para gastos y pagos.
- **Aceptación:**
  - [ ] Al cerrar y reabrir, se conservan gastos y pagos.
  - [ ] Los totales coinciden después de recargar.
  - [ ] Datos corruptos no rompen la app.
- **Nota:** igual que T05, esta persistencia es temporal; T22 la migra a SQLite.

---

### M3 — Fechas y alertas

#### T16 — Fechas de corte y pago + tests

- **Aprende:** aritmética con `DateTime`, comparación por fecha, cambio de mes, casos límite y pruebas.
- **Entregable:** `lib/core/dates.dart` con `nextOccurrence(day, from)` y `nextPaymentDate(card, from)`.
- **Aceptación:**
  - [ ] Si el día ya pasó, devuelve el mes siguiente.
  - [ ] Funciona en diciembre → enero.
  - [ ] Funciona en febrero y con día 28.
  - [ ] Si `paymentDueDay <= cutoffDay`, el pago cae al mes siguiente.
  - [ ] Al menos 8 pruebas unitarias.

#### T17 — Alertas in-app y badge

- **Aprende:** estado derivado, filtros, `Badge` y navegación.
- **Entregable:** `lib/screens/alerts_screen.dart`, motor de alertas y badge en el `AppBar`.
- **Aceptación:**
  - [ ] Alerta "Pago próximo" si faltan 5 días o menos y la deuda es mayor a cero.
  - [ ] Alerta "Pago vencido" si la fecha ya pasó.
  - [ ] Sin deuda, no hay alerta.
  - [ ] El badge muestra el número correcto y abre la pantalla.
  - [ ] Estado vacío: "No tienes pagos próximos".

---

### M4 — Cierre de entrega

#### T18 — Editar y archivar tarjeta

- **Aprende:** reutilizar formulario para crear/editar, precargar controladores y filtrar por estado.
- **Entregable:** edición, archivar/desarchivar y acceso a "Archivadas".
- **Aceptación:**
  - [ ] El formulario se precarga con los datos actuales.
  - [ ] Guardar actualiza la tarjeta en todas las pantallas.
  - [ ] Archivar la oculta de inicio y de alertas, sin borrar movimientos.
  - [ ] Se puede desarchivar desde la sección "Archivadas".

#### T19 — Pruebas y `flutter analyze` limpio

- **Aprende:** `flutter test`, `expect`, organización de pruebas y análisis estático.
- **Entregable:** pruebas de dinero, deuda y fechas; `flutter analyze` sin hallazgos.
- **Aceptación:**
  - [ ] Al menos 12 pruebas unitarias en verde.
  - [ ] `flutter analyze` sin errores ni advertencias.
  - [ ] Las pruebas cubren casos límite, no solo el caso feliz.

#### T20 — Pulido de UI/UX y accesibilidad

- **Aprende:** estados de carga/vacío/error, teclados correctos, `SafeArea`, scroll con teclado y semántica.
- **Entregable:** pasada de pulido en todas las pantallas.
- **Aceptación:**
  - [ ] Sin overflow en pantallas pequeñas ni con el teclado abierto.
  - [ ] Montos usan teclado numérico decimal.
  - [ ] Botones deshabilitados cuando el formulario es inválido.
  - [ ] Contraste y áreas táctiles correctas.
  - [ ] Todos los estados vacíos están cuidados.

#### T21 — Build Android + README + demo

- **Aprende:** `flutter build apk --debug`, instalación en dispositivo y documentación.
- **Entregable:** APK funcional, `README.md` con instrucciones y guion de demo.
- **Aceptación:**
  - [ ] El APK se instala y corre en un Android real o emulador.
  - [ ] El README explica cómo correr el proyecto.
  - [ ] El guion de demo de la sección 14 se ejecuta sin errores.
  - [ ] No se almacenan números completos de tarjeta ni CVV.

---

### M5 — Base de datos y seguridad de la app terminada

#### T22 — Migrar la persistencia a SQLite local

- **Aprende:** SQL básico, SQLite, `sqflite`, DAOs, transacciones, `PRAGMA user_version` y migraciones.
- **Entregable:** `lib/data/database.dart`, `migrations.dart`, `card_dao.dart`, `movement_dao.dart`; el repositorio deja de usar `shared_preferences`.
- **Aceptación:**
  - [ ] Tarjetas, gastos y pagos se guardan y leen desde SQLite.
  - [ ] La migración importa una sola vez los datos existentes de `shared_preferences`.
  - [ ] Funciona sin conexión y sobrevive a cerrar/reabrir.
  - [ ] El esquema usa `PRAGMA user_version` y migraciones ordenadas.
  - [ ] Las pantallas no cambian: solo se reemplaza la capa de datos.
  - [ ] Pruebas de DAO con `sqflite_common_ffi`.
- **Nota:** `flutter pub add sqflite path`; para pruebas en Windows/CI, `flutter pub add --dev sqflite_common_ffi`. `sqflite` no funciona en web: a partir de aquí se prueba en Android/emulador.
- **Seguridad:** la BD aún no está cifrada; eso es T23.

#### T23 — Cifrado SQLCipher + llave en secure storage

- **Aprende:** cifrado en reposo, SQLCipher, generación de llaves, Keystore/Keychain y `flutter_secure_storage`.
- **Entregable:** base de datos cifrada, llave de 256 bits en almacenamiento seguro y migración desde la BD plana.
- **Aceptación:**
  - [ ] El archivo `.db` no se puede leer con `sqlite3` sin la llave.
  - [ ] La llave se genera una vez y se guarda en Keystore/Keychain.
  - [ ] La app abre la BD cifrada correctamente tras reiniciar.
  - [ ] La migración exporta la BD plana, crea la cifrada, importa y elimina la plana.
  - [ ] La llave no aparece en código, logs ni `shared_preferences`.
- **Nota:** `flutter pub add flutter_secure_storage` y el paquete SQLCipher elegido (`sqflite_sqlcipher` o `sqlcipher_flutter_libs`). Verificar que compile con Flutter 3.50 y que siga mantenido; si no, usar `drift` + `sqlcipher_flutter_libs`.
- **Seguridad:** probar con una copia de la BD y un archivo de prueba; nunca con datos reales en el repo.

#### T24 — Bloqueo de app, capturas y backups

- **Aprende:** `local_auth`, ciclo de vida de la app, `FLAG_SECURE`, `screen_protector` y reglas de backup.
- **Entregable:** pantalla de bloqueo, auto-bloqueo, protección de pantalla y backups desactivados.
- **Aceptación:**
  - [ ] Si el bloqueo está activado, pide PIN/biometría al abrir.
  - [ ] Se vuelve a bloquear tras N minutos en segundo plano.
  - [ ] No se pueden tomar capturas y el contenido no se ve en el selector de apps.
  - [ ] Android: `allowBackup="false"`, `fullBackupContent="false"` y `dataExtractionRules` para Android 12+.
  - [ ] iOS: la BD se excluye de iCloud.
  - [ ] Se puede activar/desactivar el bloqueo en ajustes.
- **Nota:** `flutter pub add local_auth screen_protector` (validar compatibilidad). En iOS agregar `NSFaceIDUsageDescription` en `Info.plist`.
- **Seguridad:** incluir fallback con PIN si la biometría no está disponible y limitar intentos.

#### T25 — Release firmado, ofuscado y CI con escaneo de secretos

- **Aprende:** firma Android, keystore, `--obfuscate --split-debug-info`, GitHub Actions, `gitleaks` y `dart pub outdated`.
- **Entregable:** appbundle de release, keystore fuera del repo, CI con analyze/test y release notes.
- **Aceptación:**
  - [ ] `flutter build appbundle --release --obfuscate --split-debug-info=build/symbols` compila.
  - [ ] El keystore y `key.properties` están fuera del repositorio y con respaldo seguro.
  - [ ] GitHub Actions corre `flutter analyze` y `flutter test` en cada push/PR.
  - [ ] `gitleaks` no encuentra secretos.
  - [ ] `dart pub outdated` revisado y dependencias actualizadas o justificadas.
  - [ ] Tag `v1.0.0` y release notes publicadas.
- **Nota:** si se pierde el keystore, no se puede actualizar la app publicada. Guardarlo cifrado y fuera del repo.
- **Seguridad:** nunca commitear el keystore, `key.properties` ni los símbolos de depuración.

---

## 4. Ruta mínima si hay poco tiempo

Si solo hay un fin de semana, hacer **T00 → T17** en orden. Eso ya es una app demostrable. T18–T21 son el cierre profesional y T22–T25 convierten el MVP en la app terminada, con SQLite cifrado y seguridad. Se pueden posponer sin romper el MVP, pero **no se considera entrega final** sin T22 y T23.

**No se puede saltar:** T00, T03, T04, T10, T16, T22 y T23, porque son la base lógica y de seguridad de todo lo demás.

---

## 5. Checklist de progreso

### M0 — Preparación
- [x] T00 Repositorio Git, ramas y primer commit
- [x] T01 Verificar proyecto y correr en Edge
- [x] T02 Shell, tema y estructura
- [x] T03 Dinero en centavos y formato
- [ ] T04 Modelo de tarjeta

### M1 — Tarjetas
- [ ] T05 Persistencia de tarjetas
- [ ] T06 `AppStore` y total
- [ ] T07 Visual de tarjeta
- [ ] T08 Pantalla de inicio
- [ ] T09 Formulario de tarjeta

### M2 — Gastos y pagos
- [ ] T10 Modelos y cálculo de deuda
- [ ] T11 Detalle de tarjeta
- [ ] T12 Formulario de gasto
- [ ] T13 Formulario de pago
- [ ] T14 Lista de movimientos
- [ ] T15 Persistencia de movimientos

### M3 — Fechas y alertas
- [ ] T16 Fechas de corte y pago
- [ ] T17 Alertas y badge

### M4 — Cierre
- [ ] T18 Editar y archivar
- [ ] T19 Pruebas y analyze
- [ ] T20 Pulido UI/UX
- [ ] T21 Build Android y demo

### M5 — App terminada y segura
- [ ] T22 Migrar persistencia a SQLite
- [ ] T23 Cifrado SQLCipher y llave segura
- [ ] T24 Bloqueo, capturas y backups
- [ ] T25 Release firmado, ofuscado y CI
