---
name: tdd
description: Implementa un cambio con el ciclo red-green-refactor, verificando cada paso contra el runner de tests.
argument-hint: [qué implementar]
disable-model-invocation: true
---

# TDD — red, green, refactor

Implementá "$ARGUMENTS" siguiendo el ciclo. **Un solo comportamiento por vuelta.**

## RED

1. Escribí **un** test que describa el comportamiento deseado. Uno solo.
2. **Corré el test y mostrá el output del fallo.**
3. Verificá que falla *por la razón correcta* — que el comportamiento no existe, no porque hay un typo o un import roto. Un test que falla por la razón equivocada no prueba nada.

Este paso no es negociable. Si saltás a implementar sin ver el fallo, no sabés si el test realmente cubre algo.

## GREEN

4. Escribí **lo mínimo** para que pase. Está permitido que sea feo. Nada de generalizar de antemano.
5. Corré los tests y mostrá el resultado. Verde antes de seguir.

## REFACTOR

6. Ahora limpiá: nombres, duplicación, estructura. Consultá `design-principles`.
7. Corré los tests de nuevo. Tienen que seguir verdes.
8. Si algo se puso rojo, revertí el refactor — no lo arregles encima.

## Repetir

Volvé a RED con el siguiente comportamiento hasta cubrir lo pedido.

## Reglas

- Nunca cambies test y código de producción en el mismo paso.
- Nunca ajustes un test para que pase. Si el test está mal, arreglá el test **en su propio paso** y explicá por qué estaba mal.
- Reportá los resultados como son. Si algo quedó rojo, decilo con el output — no lo escondas ni lo describas como "casi funciona".
- Si no encontrás el runner de tests, preguntá cuál es antes de arrancar.
