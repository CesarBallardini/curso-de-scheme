---
prev:
  text: "8.2 Consultas con orden superior"
  link: /parte-1/capitulo-08-una-base-de-datos/seccion-8-2
next:
  text: "8.4 Un álgebra relacional"
  link: /parte-1/capitulo-08-una-base-de-datos/seccion-8-4
---

# 8.3 Consultas que devuelven consultas

En la sección 8.2, cada consulta recibe su pregunta como argumento, pero la pregunta se escribe cada
vez con una `lambda`: los libros de un género piden una, los de otro género piden otra igual con
otro símbolo adentro, y los libros de un autor, otra más. Esta tercera etapa del proyecto da un paso
más: las preguntas se **fabrican**. Una función recibe el género y devuelve la pregunta que lo usa;
otra recibe dos preguntas y devuelve la que las junta; y al final, una consulta entera, desde la base
hasta el resumen, también es un valor que una función arma y devuelve.

Es lo que hace la sección 5.3 con `mayor-que`, que recibe un número y devuelve el predicado «es
mayor que ese número». También es la forma del ejercicio 3 de los parciales de la cátedra, una
función que devuelve una función (`los-que-cumplen`, `reduceIz`), aplicada al dominio del ejercicio
4, los registros.

::: actividad Antes de empezar
Estas dos formas eligen libros de la base del barrio, como en la sección 8.2:

```scheme sin-ejecutar
(filtrar (lambda (l) (eq? (libro-genero l) 'novela)) libros)
(filtrar (lambda (l) (eq? (libro-genero l) 'cuentos)) libros)
```

1. ¿Qué cambia de una a la otra?
2. Escribir una función `del-genero` que reciba un género y devuelva la `lambda` que hay que pasarle
   a `filtrar`. ¿Cuál es su firma?
3. Con ella, ¿cómo se escribe la primera forma? ¿Qué valor tiene `(del-genero 'novela)`, solo, sin
   pasarlo a `filtrar`?
4. ¿Por qué el nombre `del-genero` no termina en `?`, si lo que devuelve es un predicado?

El ejemplo de la sección responde las cuatro.
:::

## Criterios como valores

Un **criterio** es un predicado sobre un registro: recibe un libro, un socio o un préstamo y responde
si cumple una condición. En la sección 8.2, `prestamo-abierto?` es un criterio con nombre, y los
demás son `lambda` escritas en el lugar. Cuando la condición depende de un dato (un género, un autor,
un año), el criterio se puede pedir a una **fábrica de criterios**: una función que recibe el dato y
devuelve el criterio.

```scheme sin-ejecutar
; firma: simbolo -> (libro -> booleano)
(define (del-genero genero)
  (lambda (l) (eq? (libro-genero l) genero)))
```

La firma dice todo: `del-genero` recibe un símbolo y devuelve una función del libro al booleano. Esa
función es la `lambda` del cuerpo, que **recuerda** el género que recibió `del-genero`: en `(del-genero
'novela)`, `genero` vale `novela`, y la `lambda` que sale lo lleva adentro. Como `mayor-que`, el
nombre no termina en `?`: `del-genero` no responde sí ni no, sino que devuelve algo que responde. Las
fábricas del capítulo se llaman por la condición que arman: `del-genero`, `con-autor`,
`publicado-antes-de`.

Una vez que los criterios son valores, también se pueden **combinar**. `o-bien` recibe dos criterios
y devuelve el criterio que cumple un registro si cumple alguno de los dos. No sabe de libros: sirve
para cualquier clase de registro, porque solo le pasa el registro a los dos criterios que recibió.

## Criterios y consultas como valores

El ejemplo trae las barreras de la 8.1, la base del barrio, `filtrar` de la sección 5.4,
`seccion-izquierda` de la 5.3 y `componer` de la 5.5, y arma con ellos criterios y consultas.

::: ejemplo 8-3-fabricas-de-consultas criterios y consultas como valores
<small>Propio. Es la forma del ejercicio 3 de los parciales de Paradigmas de Programación de la UTN
Santa Fe, una función que devuelve una función, con los registros del ejercicio 4.</small>
:::

- **Lo que se trae.** Las barreras y la base son las de la sección 8.1. `filtrar`, `seccion-izquierda`
  y `componer` son las del capítulo 5; R5RS no las tiene, así que el bloque las define. `map` es de
  R5RS. `libros` es la lista de libros de la base, con un nombre corto.
- **Dos preguntas a mano.** Las dos primeras formas son las de la actividad. Las dos `lambda` son
  iguales salvo el símbolo del género: eso es lo que va a recibir la fábrica.
- **La fábrica.** `del-genero` devuelve la `lambda`, y `procedure?` confirma que lo que devuelve es
  un procedimiento. Escrito solo, `(del-genero 'novela)` no es `#t` ni `#f`: todavía no le preguntó
  nada a ningún libro. La pregunta se hace cuando ese procedimiento se aplica a un libro. Paso a paso,
  con el modelo de sustitución:

  ```scheme sin-ejecutar
  ((del-genero 'novela) (car libros))
  ((lambda (l) (eq? (libro-genero l) 'novela)) (car libros))
  ((lambda (l) (eq? (libro-genero l) 'novela)) '(101 "El faro de arena" ferreyra 1987 novela))
  (eq? (libro-genero '(101 "El faro de arena" ferreyra 1987 novela)) 'novela)
  (eq? 'novela 'novela)
  #t
  ```

  El operador de la primera línea es una llamada: se calcula primero, y da la `lambda` con `genero`
  reemplazado por `novela`. Después, esa `lambda` se aplica al primer libro. Con `'poemas`, la última
  comparación es `(eq? 'novela 'poemas)`, y da `#f`.
- **Pasarle el criterio a `filtrar`.** `(filtrar (del-genero 'novela) libros)` hace lo mismo que la
  primera forma, sin escribir la `lambda`: la escribió la fábrica. Lo fabricado no necesita nombre,
  como el `(multiplicador 10)` del ejemplo 5-3-fabricas.
- **Más fábricas.** `con-autor` es igual, con otro selector. `publicado-antes-de` recibe un año y
  pregunta por los libros anteriores, sin contarlo: con 1985, los libros de 1979, 1968 y 1984, que
  son el 102, el 105 y el 107.
- **Una lista de criterios.** Los criterios son valores como cualquier otro, así que pueden ir en una
  lista. La forma que sigue recorre una lista de tres criterios con `map`, y a cada uno le pasa el
  primer libro: «El faro de arena» es una novela, no es de ibarra y es anterior a 1990, así que el
  resultado es `(#t #f #t)`. Una lista de criterios es justamente lo que recibe una de las funciones
  de la etapa.
- **Combinar dos criterios.** `o-bien` recibe dos criterios y devuelve una `lambda` que le pregunta
  al registro por los dos, con `or`. Los poemas o los ensayos de la base son el 104, el 105 y el 108,
  en el orden de la lista: `filtrar` no recorre dos veces la lista, una por criterio, sino una sola
  vez con el criterio combinado.
- **La misma consulta, tres veces.** Los títulos de los libros de ibarra o de molina:
  1. con la pregunta entera en una `lambda`, con `or` y dos comparaciones;
  2. con la pregunta armada por `o-bien` y `con-autor`, que se lee casi como el enunciado;
  3. sin nombrar la lista: una **tubería**, `titulos-de-ibarra-o-molina`, definida con `componer`.

  En la tercera, `(seccion-izquierda filtrar criterio)` es la función que recibe una lista y la
  filtra con ese criterio, y `(seccion-izquierda map libro-titulo)`, la que recibe una lista y da
  sus títulos. `componer` aplica primero la de la derecha, así que la tubería elige las filas y
  después la columna, como en la sección 8.2. El `define` no tiene parámetros: lo que se define es
  el valor que devuelve `componer`, que ya es una función de la lista de libros. Es la manera de la
  sección 5.5, la de `nombres-de-deudores` en el ejemplo 5-5-componer.
- **La tubería crece.** Por delante, `base-libros` es otra función más: compuesta con la tubería, da
  una función que recibe la **base** entera. Por detrás, `length` resume: compuesta con todo lo
  anterior, la consulta cuenta los títulos, que son 4. Cada pieza recibe lo que devuelve la anterior.
- **Otra lista, la misma idea.** `del-socio` es una fábrica de criterios sobre préstamos, y
  `prestamos-del-socio-1` es una tubería que va de la base a un número: los préstamos, los del socio
  1, cuántos son. La socia Ana Lucero tiene 4.

Para probar una variante: escribir la fábrica `publicado-despues-de`; con ella y `o-bien`, los libros
anteriores a 1980 o posteriores a 2000; y una tubería que dé los títulos de los poemas de la base,
aplicada a la base y no a la lista de libros.

## La tubería de una consulta

La consulta del ejemplo, completa, tiene cuatro piezas, una detrás de la otra: la que saca de la base
la lista que se consulta, la que elige las filas, la que elige la columna y la que resume.

```mermaid
flowchart LR
    base(["base"]) -- "base-libros" --> registros["libros"]
    registros -- "elegir filas: filtrar con el criterio" --> filas["libros de ibarra o de molina"]
    filas -- "elegir la columna: map con el selector" --> valores["sus títulos"]
    valores -- "resumir: length" --> resultado(["4"])
```

Cada flecha es una función: la primera recibe la base, y las otras tres, una lista. La consulta
entera es la composición de las cuatro. Lo que cambia de una consulta a otra son cuatro datos: qué
lista de la base, qué criterio, qué selector y qué resumen. Una función que reciba esos cuatro datos
y devuelva la composición arma cualquier consulta de esta forma. Es la `consulta` del ejercicio de
esta etapa.

La sección 5.5 tiene una primera versión, en el ejercicio 5-5-23: su `consulta` recibe un predicado
y una función, y devuelve la que filtra una lista de productos y transforma lo que quedó. La de esta
etapa le agrega las dos puntas, la lista que sale de la base y el resumen.

## Del primer orden a las consultas como valores

Las tres primeras etapas del proyecto escriben la misma clase de consulta, cada vez más general. En
cada paso, lo que cambiaba entre dos consultas parecidas pasa a ser un argumento, como en la
abstracción funcional de la sección 5.2:

| Etapa | Cómo se escribe la pregunta | Ejemplo |
|---|---|---|
| 8.1 | adentro de la recursión, en el `cond` | `(libros-de-autor 'ibarra libros)` |
| 8.2 | como argumento de `filtrar`, escrita con una `lambda` | `(filtrar (lambda (l) (eq? (libro-autor l) 'ibarra)) libros)` |
| 8.3 | fabricada por una función, y la consulta entera como valor | `((seleccion (con-autor 'ibarra)) libros)` |

En la última fila, `seleccion` es una de las funciones de la etapa: recibe el criterio y devuelve la
función que filtra. La pregunta ya no se escribe, se pide; y la consulta tampoco se aplica
enseguida: se puede guardar con un nombre, pasar a otra función o incluir en una lista, y aplicarla
después a cualquier base.

## La consulta del parcial

El ejercicio 4 del parcial de la cátedra del segundo cuatrimestre de 2022, el de la planilla de
notas (el ejercicio 8-2-02), tiene un ítem d, `filtraPlanilla`, que la sección 8.2 dejó para esta.
Recibe una condición, `aprobado` o `no-aprobado`, y devuelve una función que recibe la planilla y da
los apellidos de los alumnos con esa condición. Con las fábricas de la etapa, y con el nombre del
valor que devuelve, como pide la regla de nombres del curso:

```scheme sin-ejecutar
; Una fila de la planilla: (alumno total condicion).
; firma: fila -> simbolo
(define (fila-alumno f) (car f))
; firma: fila -> simbolo
(define (fila-condicion f) (caddr f))

; firma: simbolo -> ((lista-de fila) -> (lista-de simbolo))
(define (alumnos-con-condicion condicion)
  (componer (proyeccion fila-alumno)
            (seleccion (lambda (f) (eq? (fila-condicion f) condicion)))))
```

Con la planilla `((acosta 65 aprobado) (benitez 41 no-aprobado) (escobar 60 aprobado))`,
`((alumnos-con-condicion 'aprobado) planilla)` da `(acosta escobar)`, y
`(alumnos-con-condicion 'aprobado)`, solo, es un procedimiento, que es lo que el parcial muestra
primero. Así corrige la cátedra un ejercicio 3: primero mira que el resultado sea una función, y
después la aplica. **Verificar** hace lo mismo con las funciones de esta etapa.

## La tercera etapa

Las cinco funciones de la etapa devuelven funciones: las piezas de la tubería, una manera de juntar
criterios, y la tubería entera. El bloque trae las barreras, las dos bases, `filtrar` y `todos?` de
la sección 5.4, `plegar-derecha` de la 5.6, `componer` de la 5.5, tres de las fábricas del ejemplo
(`del-genero`, `con-autor` y `publicado-antes-de`) y `prestamo-abierto?`, de la etapa 8.1.
**Verificar** comprueba primero que cada función devuelva un procedimiento, y después lo aplica a
las tres bases, incluida la que no se ve, y compara el resultado con el de las consultas escritas a
mano del ejercicio 8-2-01, que tiene en las pruebas ocultas.

::: ejercicio 8-3-01 Fábricas de consultas
★ **(2)** Escribir cinco funciones que devuelven funciones:

- `seleccion`, que recibe un criterio y devuelve la función que, aplicada a una lista de registros,
  da los que lo cumplen, en su orden;
- `proyeccion`, que recibe un selector y devuelve la función que, aplicada a una lista de registros,
  da el valor del selector en cada uno;
- `y-tambien`, que recibe dos criterios y devuelve el que cumplen los registros que cumplen los dos;
- `todos-los-criterios`, que recibe una lista de criterios y devuelve el que cumplen los registros que
  los cumplen todos; con la lista vacía, lo cumple cualquier registro;
- `consulta`, que recibe cuatro funciones, en el orden de la tubería: la que saca de la base la lista
  que se consulta (`base-libros`, `base-socios` o `base-prestamos`), un criterio, un selector y un
  resumen; devuelve la función que, aplicada a una base, elige las filas, elige la columna y resume.

En la base del barrio, `((proyeccion libro-anio) (base-libros biblioteca-del-barrio))` es
`(1987 1979 1995 2003 1968 2011 1984 1999)`, y las novelas anteriores a 2000 son el 101 y el 103. En
la base escolar, `((consulta base-prestamos prestamo-abierto? prestamo-codigo length)
biblioteca-escolar)` cuenta los préstamos abiertos: 6. Para no resumir, el resumen puede ser una
función que devuelve lo que recibe, `(lambda (valores) valores)`.

<small>Propio, con el formato del ejercicio 3 de los parciales de la cátedra (una función que
devuelve una función) y los registros del ejercicio 4.</small>
:::

[Solución del ejercicio 8-3-01](./soluciones-8-3.md#ejercicio-8-3-01)

## Lo que viene

La práctica lleva las fábricas a otros dominios: los artículos de un diario, elegidos por una lista
de criterios, y un juego de minigolf de un parcial de otra facultad, donde los palos y los obstáculos
son funciones y una fábrica da toda una familia de palos. Una tabla para predecir el valor repasa las
consultas armadas: cuáles devuelven un procedimiento, cuáles un resultado, y cuál falla porque sus
piezas están en el orden equivocado.

Hasta aquí, la biblioteca son tres listas de registros, y cada consulta sabe por las barreras dónde
está cada campo. La sección 8.4 la mira como un conjunto de **tablas con esquema**, con el nombre de
cada columna a la vista, y escribe sobre ellas un álgebra: seleccionar, proyectar, unir y reunir.

Ejercicios de esta sección: [Práctica 8.3](./practica-8-3.md).
