# FiNaNi

Aplicación móvil **100% local y sin conexión** para llevar el control de gastos y pagos de tarjetas de crédito, desarrollada con Flutter.

## Funcionalidades de la app

- **Gestión de tarjetas:** registro, edición y archivo de múltiples tarjetas de crédito, con representación visual tipo tarjeta física (color, banco, marca, últimos 4 dígitos `•••• 1234`, titular y vencimiento).
- **Control de saldos:** cálculo claro de **deuda actual** (`Σ gastos − Σ pagos`), **saldo disponible** (`límite − deuda actual`) y deuda total consolidada de tarjetas activas.
- **Registro rápido de movimientos:** alta de gastos y pagos con validación de montos (sin permitir pagos mayores a la deuda actual) e historial unificado ordenado cronológicamente.
- **Fechas y alertas:** cálculo automático de la próxima fecha de corte y fecha límite de pago, con alertas visibles dentro de la app cuando un pago está próximo (≤ 5 días) o vencido.
- **Privacidad y seguridad:**
  - Base de datos **SQLite local** cifrada en reposo con **SQLCipher (AES-256)**.
  - Llave de cifrado generada en el primer arranque y almacenada en **Keystore (Android) / Keychain (iOS)** mediante `flutter_secure_storage`.
  - Bloqueo de la aplicación con PIN o biometría (`local_auth`) y ocultamiento de contenido sensible en capturas de pantalla y selector de apps.
  - Exclusión de respaldos automáticos en la nube y prohibición por diseño de almacenar números completos de tarjeta (PAN), CVV o NIP.

## Cómo fue desarrollado

- **Framework y diseño:** Flutter 3.50.2 con **Material 3** (`package:material_ui/material_ui.dart`) y localización en español de México (`es-MX`, moneda `MXN`).
- **Arquitectura por capas:** separación de responsabilidades en `core/` (utilidades de dinero en centavos e IDs), `models/` (modelos y validaciones), `data/` (persistencia local), `state/` (gestión de estado), `screens/` (pantallas) y `widgets/` (componentes reutilizables).
- **Precisión financiera:** todos los montos se almacenan como enteros en centavos (`int`) para evitar errores de redondeo en punto flotante.
- **Flujo de trabajo y calidad:** desarrollo incremental por tareas en ramas `feature/*` integradas a `develop` y `main` mediante **Conventional Commits**, respaldado por pruebas unitarias y verificación continua con `flutter analyze`.

## Documentación

- [Requerimientos de producto](./docs/requerimientos.md) — alcance, reglas de negocio, modelo de datos y seguridad.
- [Plan de tareas](./docs/plan-de-tareas.md) — desglose técnico e hitos de implementación.

## Estado actual

- Repositorio Git inicializado con ramas `main` y `develop`.
- Completadas: estructura base de la app, tema Material 3, utilidades de dinero en centavos (`MXN`) e IDs, y pruebas unitarias iniciales (`flutter analyze` y `flutter test` en verde).

## Cómo ejecutar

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
| Android SDK | ❌ pendiente (necesario para build Android) |
| Chrome | ❌ usar Edge |

La entrega final se valida en Android. Compilar para iOS requiere macOS.
