# SYSTEM — Contexto Persistente del Proyecto (engram)

Engram es un binario Go para memoria persistente de agentes con SQLite + FTS5, CLI, HTTP y MCP.

## Objetivo
- Mantener un binario único, estable y portable.
- Priorizar performance, compatibilidad y UX de CLI/TUI.

## Stack y arquitectura
- **Lenguaje:** Go (go.mod).
- **Persistencia:** SQLite + FTS5.
- **Interfaces:** CLI, HTTP API, MCP server, TUI.
- **Estructura:** `cmd/` (entrypoints), `internal/` (core), `plugin/` (integraciones).

## Convenciones de código
- Go idiomático, funciones pequeñas, errores explícitos.
- Mantener compatibilidad con CLI y MCP.
- Evitar dependencias pesadas (filosofía de “single binary”).

## Testing
- Preferir tests unitarios y de integración con `go test ./...`.
- Añadir tests cuando se modifique persistencia o protocolos MCP.

## Seguridad
- Validar inputs de CLI/HTTP/MCP.
- Evitar exponer datos sensibles en logs.
- Revisar compatibilidad de SQLite y sanitizar queries.

## Calidad y validación
- Ejecutar `go test ./...` antes de cerrar PR.
- Formatear con `gofmt`.

## Git y entregas
- PRs pequeños y atómicos.
- Describir cambios en CLI/API y migraciones de DB si aplica.

## Documentación viva
- Mantener actualizado `ai_docs/continue_session/CONTINUE_SESSION.md` si existe.
- Registrar progreso en `ai_docs/state/PROGRESS.yaml` si existe.
- Registrar decisiones en `ai_docs/state/DECISIONS.md` (append-only).

## Comandos útiles
- `go test ./...`
- `gofmt -w .`
- `go build ./cmd/engram`
- `/continue-session` — sincronizar estado del proyecto.
