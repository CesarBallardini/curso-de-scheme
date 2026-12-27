# Práctica de la sección 9.1

Ejercicios de la sección «[9.1 Leer la notación de la cátedra](./seccion-9-1.md)» del
[capítulo 9](./index.md). Los marcados con ★, «Fichas» y «El lector», son la primera etapa del
proyecto y están en el texto de la sección. Los de esta página son variaciones y ampliaciones de la
etapa, ordenadas por dificultad: no hacen falta para seguir con el proyecto, y quedan fuera del
tiempo de la semana. Si sobra tiempo, **9-1-04** es el que más enseña, unos cuarenta minutos. Las
soluciones, explicadas paso a paso, están en la [página de soluciones](./soluciones-9-1.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Cada bloque trae los constructores de los términos del ejercicio 6-4-06, `texto-del-termino` del
ejemplo 6-4-terminos y `fichas`, de la etapa 9.1, en su solución de referencia: λ es el símbolo `λ`,
el punto y los paréntesis son los caracteres `#\.`, `#\(` y `#\)`, y cada nombre es un símbolo.
Verificar prueba cada lector con textos fijos y con la ida y la vuelta sobre las tres colecciones de
términos del capítulo.

## Dificultad (2)

::: ejercicio 9-1-03 Abreviaturas
**(2)** La cátedra escribe cada λ y cada par de paréntesis, pero muchos libros usan dos
abreviaturas, que la sección 6.4 nombró:

- **varios parámetros:** $\lambda x\,y.M$ es $\lambda x.\lambda y.M$, y así con más nombres;
- **una aplicación de varios términos:** $(M\,N\,P)$ es $((M\,N)\,P)$: la aplicación asocia a la
  izquierda, y con más términos se sigue igual.

Escribir `termino-de-texto-abreviado`, que lee un texto que puede usar las dos abreviaturas y
devuelve el término sin abreviar, o `#f` si el texto no es un término. Los textos sin abreviar se
leen como con `termino-de-texto`. La gramática:

```text
termino      =  variable  |  abstraccion  |  aplicacion
abstraccion  =  λ variable { variable } . termino
aplicacion   =  ( termino termino { termino } )
```

Una aplicación tiene al menos dos términos: `"(f)"` sigue sin ser un término.
`(termino-de-texto-abreviado "λx y.(x y)")` es `(λ x (λ y (x y)))`, y
`(termino-de-texto-abreviado "(f a b)")` es `((f a) b)`.
:::

[Solución del ejercicio 9-1-03](./soluciones-9-1.md#ejercicio-9-1-03)

::: ejercicio 9-1-04 Un lector que explica el error
**(2)** Un `#f` dice que el texto no es un término, pero no dice por qué. Escribir
`termino-o-error`, que devuelve el término, como `termino-de-texto`, o, si el texto no es un
término, la lista `(error k esperado)`: `k` es la posición de la primera ficha que no encaja,
contando desde 1, y `esperado` dice qué tendría que haber en su lugar:

- `nombre`, después de una λ;
- `punto`, después del nombre de una λ;
- `termino`, donde tiene que empezar un término: al principio, después del punto y en las dos
  partes de una aplicación;
- `cierra`, después de las dos partes de una aplicación;
- `fin`, cuando el término ya terminó y sobran fichas.

Si el texto se acaba antes, `k` es la cantidad de fichas más uno. Si el texto tiene un carácter no
admitido, la respuesta es `(error k caracter)`, con `k` la posición de ese carácter en la cadena,
contando desde 1 y con los espacios. `(termino-o-error "λx(x y)")` es `(error 3 punto)`,
`(termino-o-error "(x y")` es `(error 4 cierra)` y `(termino-o-error "λx.(x+y)")` es
`(error 6 caracter)`.

<small>Como los reconocedores que informan del ejercicio 5-9-33, que dicen qué esperaban y dónde.</small>
:::

[Solución del ejercicio 9-1-04](./soluciones-9-1.md#ejercicio-9-1-04)

## Dificultad (3)

::: ejercicio 9-1-05 Los paréntesis justos
**(3)** La mayoría de los libros escriben los términos con menos paréntesis que la cátedra, con dos
convenciones:

- la aplicación no lleva paréntesis y asocia a la izquierda: $f\;a\;b$ es $((f\,a)\,b)$, y para
  decir $(f\,(a\,b))$ se escribe $f\;(a\;b)$;
- el cuerpo de una λ llega hasta el final: $\lambda x.x\;y$ es $\lambda x.(x\,y)$, y una λ que no
  está al final va entre paréntesis, como en $(\lambda x.x)\;y$.

**A.** Escribir `texto-convencional`, el texto de un término con esas convenciones y sin
paréntesis de más. Las partes de una aplicación van separadas por un espacio, y cada λ se escribe
sola: `λx.λy.x`, sin juntar los parámetros. `(texto-convencional '((λ x x) (λ y y)))` es
`"(λx.x) λy.y"`, y `(texto-convencional '((f (λ x x)) y))` es `"f (λx.x) y"`.

**B.** Escribir `termino-de-texto-convencional`, que lee un texto escrito así y devuelve el término,
o `#f`. La gramática, donde los átomos y la abstracción del final se aplican de izquierda a derecha:

```text
termino      =  abstraccion  |  atomo { atomo } [ abstraccion ]
abstraccion  =  λ variable . termino
atomo        =  variable  |  ( termino )
```

Verificar comprueba que leer lo que escribe `texto-convencional` da el mismo término, para todos los
términos de las tres colecciones.

<small>Como el ejercicio 4-6-12 hizo con los paréntesis de las expresiones aritméticas.</small>
:::

[Solución del ejercicio 9-1-05](./soluciones-9-1.md#ejercicio-9-1-05)
