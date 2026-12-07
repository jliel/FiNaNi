# FiNaNi

App móvil para llevar el control de gastos con tarjetas de crédito. Proyecto de aprendizaje de Flutter, con requisitos y tareas pensadas para un principiante.

## Documentos

- [Requerimientos de producto](./docs/requerimientos.md) — alcance, reglas de negocio, modelo de datos, seguridad y criterios de aceptación.
- [Plan de tareas atómicas](./docs/plan-de-tareas.md) — 26 tareas de menos de una hora, con dependencias, Git y protocolo de enseñanza.

## Estado

- Proyecto Flutter creado en [`finani/`](./finani) con el paquete `finani`.
- `lib/main.dart` ya muestra el "¡Hola Flutter!" de la tarea T01.
- `flutter analyze` reporta 1 error: el test por defecto busca `MyApp`. Se corrige en **T02**.
- Repositorio Git: **pendiente de inicializar en T00**.
- Siguiente tarea: **T00 — Repositorio Git, ramas y primer commit**, luego T02.

## Cómo correr

```powershell
cd C:\Users\kirit\Documents\projects\FiNaNi\finani
flutter run -d edge
```

## Entorno de desarrollo

| Herramienta | Estado |
|---|---|
| Flutter 3.50.2 | ✅ instalado y en PATH |
| Git | ✅ |
| VS Code | ✅ |
| Android SDK | ❌ pendiente (necesario para T21) |
| Chrome | ❌ usar Edge |
| Visual Studio (C++) | ❌ no necesario para el MVP |

La entrega final se valida en Android. Compilar para iOS requiere macOS.

## Repositorio y Git

- Un solo repositorio en la raíz `FiNaNi/`, **privado**.
- Ramas: `main` (estable), `develop` (integración), `feature/Txx-*`, `fix/*`, `release/vX.Y.Z`.
- Commits atómicos con **Conventional Commits** (`feat:`, `fix:`, `docs:`…).
- Cada versión se integra desde `release/*` a `main` y se etiqueta con `vX.Y.Z`.
- `gitleaks` antes de cada push. Nunca se suben keystores, `.env`, tokens ni bases de datos.

Flujo completo en [requerimientos.md §16](./docs/requerimientos.md#16-flujo-de-git-y-repositorio).

## Base de datos y seguridad

- Desarrollo temprano en Edge: adaptador temporal con `shared_preferences`.
- App terminada: **SQLite local** (`sqflite`) cifrado con **SQLCipher** (AES-256).
- Llave de cifrado en **Keystore / Keychain** con `flutter_secure_storage`.
- Bloqueo con PIN/biometría y capturas deshabilitadas.
- Nunca se guardan PAN completo, CVV, NIP ni tokens bancarios.
- Backups de la base de datos desactivados/excluidos.

Detalle completo en [requerimientos.md §8.1](./docs/requerimientos.md#81-seguridad-y-privacidad-de-datos).

## Nota de versión: Material

En Flutter 3.50.2 el paquete Material se importa así:

```dart
import 'package:material_ui/material_ui.dart';
```

`package:flutter/material.dart` está **deprecado** desde Flutter 3.47. El template del proyecto ya incluye `material_ui`, así que no hay que agregarlo.

## Regla para el agente que enseña

Una tarea por sesión, un concepto nuevo a la vez, ejemplo mínimo antes de la solución, verificación con `flutter analyze` y un commit atómico al terminar. El protocolo completo está en [plan-de-tareas.md](./docs/plan-de-tareas.md).
