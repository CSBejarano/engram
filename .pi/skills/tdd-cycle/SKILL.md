---
name: tdd-cycle
description: Aplicación del ciclo TDD (red/green/refactor) por tarea
---

## Purpose

Aplicar TDD de forma consistente en cada tarea.

## Ciclo TDD

1. **Red**
   - Escribe un test que falle y represente el comportamiento esperado.
   - Nombra el test con intención clara.
2. **Green**
   - Implementa el mínimo código para pasar el test.
   - Evita optimizaciones prematuras.
3. **Refactor**
   - Limpia el código, mejora nombres y reduce duplicación.
   - Mantén tests verdes.

## Buenas prácticas

- Usa AAA (Arrange/Act/Assert).
- Mantén tests unitarios rápidos; integra tests de integración cuando sea necesario.
- Si el cambio es async, valida con tests async.

## Evidencia requerida

- Lista de tests añadidos/actualizados por tarea.
- Referencia a los archivos de test y cobertura.
