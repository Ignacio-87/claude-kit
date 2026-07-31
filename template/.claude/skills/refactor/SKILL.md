---
name: refactor
description: Refactoriza sin cambiar comportamiento, verificando en cada paso.
argument-hint: [qué refactorizar]
disable-model-invocation: true
---

# Refactor seguro

Refactor = cambiar la **estructura** sin cambiar el **comportamiento**. Si el comportamiento cambia, no es un refactor: es una feature, y va por `/tdd`.

## Procedimiento

1. **Red de seguridad primero.** ¿Hay tests que cubran lo que vas a tocar?
   - Sí → corrélos y confirmá que están verdes **antes** de tocar nada. Ese es tu baseline.
   - No → escribí *characterization tests*: tests que capturan lo que el código hace **hoy**, incluidos los comportamientos raros. No estás juzgando si está bien, estás fijándolo.
   - Si no se puede testear → decíselo al usuario y pedile permiso antes de seguir a ciegas.

2. **Nombrá el olor concreto** que estás arreglando antes de empezar. "Está feo" no alcanza. Ejemplos: "esta clase tiene tres razones para cambiar", "esta condicional se repite en cuatro lugares".

3. **Pasos chicos, verificados.** Un movimiento a la vez — extraer método, renombrar, mover, invertir dependencia. Corré los tests después de **cada** uno.

4. **Si algo se pone rojo, revertí ese paso.** No lo arregles encima: perdés el baseline y ya no sabés qué está pasando.

5. Al terminar, mostrá el diff y confirmá que la API pública no cambió.

## Reglas

- Prohibido mezclar refactor con cambio de comportamiento en el mismo commit. Son dos commits.
- Prohibido "aprovechar el viaje" para arreglar bugs. Si encontrás uno, anotalo y decíselo al usuario.
- Si el refactor crece más allá de lo pedido, pará y mostrá lo que llevás.
