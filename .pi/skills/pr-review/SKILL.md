---
name: pr-review
description: Checklist para leer PRs, resumir cambios y detectar riesgos
---

## Purpose

Guía rápida para analizar un PR y extraer contexto accionable.

## Flujo de lectura del PR

1. **Resumen inicial**
   - Lee el título, descripción y enlaces a issues/epics.
   - Identifica alcance (feature, bugfix, refactor, infra).
2. **Cambios clave**
   - Lista los archivos críticos y módulos impactados.
   - Identifica cambios en contratos (APIs, modelos, DB, config).
3. **Tests y checks**
   - Revisa si hay tests nuevos o actualizados.
   - Verifica estado de checks CI y cobertura.
4. **Riesgos y deuda**
   - Detecta riesgos (migraciones, breaking changes, performance).
   - Anota posibles regresiones.
5. **Contexto técnico**
   - Mapea el cambio con la arquitectura y el stack actual.
   - Marca dependencias externas.

## CLI útil (gh)

```bash
gh pr view <id> --web
gh pr view <id> --json title,body,files,commits

gh pr checks <id>
```

## Entregables sugeridos

- Resumen ejecutivo del PR.
- Lista priorizada de riesgos y gaps.
- Preguntas abiertas para el autor.
- Checklist de validación.
