# Práctica de la sección 9.3

Ejercicios de la sección «[9.3 Sustitución sin captura](./seccion-9-3.md)» del
[capítulo 9](./index.md). El marcado con ★, «La sustitución sin captura», es la tercera etapa del
proyecto y está en el texto de la sección. Los de esta página son variaciones y ampliaciones de la
etapa, ordenadas por dificultad: no hacen falta para seguir con el proyecto, y quedan fuera del
tiempo de la semana. Si sobra tiempo, **9-3-02** es el que más enseña, unos treinta minutos: es la
sustitución con el número de cada regla, como la piden las resoluciones de la cátedra. Las
soluciones, explicadas paso a paso, están en la [página de soluciones](./soluciones-9-3.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Cada bloque trae la interfaz de los términos del ejercicio 6-4-06, las funciones de conjuntos de la
sección 3.8 (`pertenece?`, `agregado`, `sin-todos`, `union`), `libre-en?` y `libres` de la etapa
9.2, `cifra?` de la 9.1, y `nombre-nuevo` y `sustituido` de esta etapa, en su solución de referencia.
Verificar prueba cada función con términos fijos y con las tres colecciones de términos del capítulo.

## Dificultad (2)

::: ejercicio 9-3-02 Las reglas de cada paso
**(2)** Las resoluciones de la cátedra escriben una sustitución paso por paso, con el número de la
regla que justifica cada paso, como la sección 6.4:
$[(g\,z)/x]\;\lambda w.(w\,x)$ se resuelve con las reglas 5, 3, 2 y 1.

Escribir `sustitucion-con-reglas`, que recibe `n`, `x` y `m` y devuelve la lista
`(resultado regla …)`: el resultado de $[N/x]M$, el mismo que da `sustituido`, y la lista de los
números de las reglas en el orden en que se aplican.

- El orden es el de la resolución a mano: primero la regla del término, después las de su operador y
  las de su operando, o las de su cuerpo.
- En la regla 6, primero el 6, después las reglas del renombre $[z/y]M$, y después las de la
  sustitución $[N/x]$ sobre el cuerpo renombrado. El nombre nuevo es el de `sustituido`.
- La regla 5 entra siempre en el cuerpo, aunque $x$ no esté libre en él: sigue con las reglas de las
  variables que encuentra.

```scheme sin-ejecutar
(sustitucion-con-reglas '(g z) 'x '(λ w (w x)))  ; ⇒ ((λ w (w (g z))) 5 3 2 1)
(sustitucion-con-reglas 'y 'x '(λ y (x y)))      ; ⇒ ((λ y1 (y y1)) 6 3 2 1 3 1 2)
```

En el segundo, el 6 renombra $y$ por $y_1$; $[y_1/y](x\,y)$ aplica la 3, la 2 y la 1, y
$[y/x](x\,y_1)$, la 3, la 1 y la 2.

Verificar compara la lista de reglas letra por letra, y el resultado, salvo renombre.

<small>Ejercicio propio del curso, en el formato de las resoluciones de la cátedra (sustitución con
el número de cada regla), que el ejercicio 6-4-03 pidió a mano.</small>
:::

[Solución del ejercicio 9-3-02](./soluciones-9-3.md#ejercicio-9-3-02)

::: ejercicio 9-3-03 Encontrar la captura
**(2)** El bloque trae dos sustituciones que no son `sustituido`:

- `reemplazado`, del ejemplo 9-3-captura, que tiene las reglas 1 a 5 y aplica la 5 a toda λ que no
  liga $x$;
- `renombrado-siempre`, que renombra el parámetro de toda λ que no liga $x$, haga falta o no, con un
  nombre que no está libre en `n` ni en el cuerpo.

Trae también `alfa-equivalentes?`, del ejercicio 6-4-21, para comparar dos términos salvo renombre.

**A.** Definir `caso-que-captura`, una terna `(n x m)` en la que `reemplazado` captura: su resultado
no es el de `sustituido`, ni siquiera salvo renombre.

**B.** Definir `caso-que-renombra-de-mas`, una terna `(n x m)` en la que el resultado de
`renombrado-siempre` no es, letra por letra, el de `sustituido`.

**C.** En la tabla de abajo, decir qué pasa en cada llamada, comparada con la misma llamada a
`sustituido`. ¿Cuál de las dos funciones da siempre un término α-equivalente al de `sustituido`?

<small>Ejercicio propio del curso.</small>
:::

::: predecir 9-3-03 Parte C
:::

[Solución del ejercicio 9-3-03](./soluciones-9-3.md#ejercicio-9-3-03)

## Dificultad (3)

::: ejercicio 9-3-04 Sustitución simultánea
**(3)** La **sustitución simultánea** $[N_1/x_1, N_2/x_2, \ldots]M$ cambia cada $x_i$ libre en $M$
por su $N_i$, todas a la vez. Se escribe como una tabla de la sección 3.9, `((x1 . n1) (x2 . n2) …)`,
con claves distintas, y el bloque trae `valor-de`, `sin-clave` y `dominio`, de esa sección.

**A.** Escribir `sustituido-a-la-vez`, que recibe la tabla y `m`, y devuelve el término sustituido.
Las reglas son las de la cátedra, para cada par a la vez: una λ que liga una de las claves la saca de
la tabla en su cuerpo, y una λ cuyo parámetro capturaría una variable libre de algún término que
entra se renombra antes.

```scheme sin-ejecutar
(sustituido-a-la-vez '((x . y) (y . x)) '(x y))      ; ⇒ (y x)
(sustituido-a-la-vez '((x . a) (y . b)) '(λ x (x y))) ; ⇒ (λ x (x b))
```

**B.** En la tabla de abajo, decir si sustituir a la vez da lo mismo, salvo renombre, que sustituir de
a una: primero $[N_1/x_1]$ y después $[N_2/x_2]$ sobre el resultado. ¿Cuándo dan otro término?

Verificar compara los resultados salvo renombre, y comprueba que con una tabla de un par se obtiene
lo mismo que con `sustituido`.

<small>Ejercicio propio del curso.</small>
:::

::: predecir 9-3-04 Parte B
:::

[Solución del ejercicio 9-3-04](./soluciones-9-3.md#ejercicio-9-3-04)
