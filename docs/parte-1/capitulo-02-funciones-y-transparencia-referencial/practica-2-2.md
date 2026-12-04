# Práctica de la sección 2.2

Ejercicios de la sección «[2.2 El orden de evaluación no importa](./seccion-2-2.md)» del
[capítulo 2](./index.md). El ejercicio marcado con ★, «El otro orden», está en el texto de la
sección; el de esta página es la práctica sugerida, de unos quince minutos. La dificultad (2) indica
que pide seguir con cuidado un cálculo que la sección no hizo. La solución, explicada paso a paso,
está en la [página de soluciones](./soluciones-2-2.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Las dos funciones siguientes están escritas en seudo-Pascal, y cada una modifica una variable
global. `siguiente` no recibe argumentos y devuelve 1 la primera vez que se la llama, 2 la segunda,
3 la tercera, y así. `acumulado` suma su argumento a `total` y devuelve el total nuevo, como una
caja registradora.

::: contraejemplo Dos seudofunciones
```pascal
var contador: integer;   { vale 0 al empezar }
var total: integer;      { vale 0 al empezar }

function siguiente(): integer;
begin
  contador := contador + 1;
  siguiente := contador
end;

function acumulado(x: integer): integer;
begin
  total := total + x;
  acumulado := total
end;
```
:::

::: predecir 2-2-02 Cuando el orden sí importa
**(2)** Para cada expresión, con `contador` y `total` en 0 al empezar, elegir su valor cuando sus
operandos se evalúan en el orden que se indica. Cada fila empieza de nuevo, con las dos variables
en 0.

<small>Fuentes: ML-1.2, UA06-C1-E9.</small>
:::

[Solución del ejercicio 2-2-02](./soluciones-2-2.md#ejercicio-2-2-02)
