# Práctica de la sección 9.6

Ejercicios de la sección «[9.6 El grafo de reducción](./seccion-9-6.md)» del
[capítulo 9](./index.md). El marcado con ★, «El grafo de un término chico», es la sexta etapa del
proyecto y está en el texto de la sección. Los de esta página son variaciones y ampliaciones de la
etapa, ordenadas por dificultad: no hacen falta para seguir, y quedan fuera del tiempo de la semana.
Si sobra tiempo, la tabla de **9-6-04** se hace en unos quince minutos y muestra que la reducción
más corta no es siempre la de una estrategia. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-9-6.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Los bloques de código traen las funciones de las etapas anteriores en su solución de referencia: la
interfaz de los términos del ejercicio 6-4-06, los conjuntos de la sección 3.8, `libre-en?` y
`libres` de la etapa 9.2, `nombre-nuevo` y `sustituido` de la 9.3, los redex y los dos pasos de la
9.4, `alfa-equivalentes?` del ejercicio 6-4-21, la cola del ejemplo 4-7-anchura, y `sucesores`,
`fila-de` (la fila cuyo nodo es α-equivalente a un término), `grafo-de-reduccion` y
`formas-normales-del-grafo` del ★ de esta etapa. Cada enunciado dice qué más trae.

## Dificultad (2)

::: ejercicio 9-6-03 El grafo como diagrama
**(2)** Los diagramas de la sección salen de la tabla: un nodo por fila y una flecha por sucesor. Este
ejercicio escribe su texto en el lenguaje de Mermaid, con la notación de la cátedra en los nodos. El
bloque trae, además, `texto-del-termino` del ejemplo 6-4-terminos.

**A.** Escribir `numero-de-nodo`, que da el número de la fila de una tabla cuyo nodo es
α-equivalente a un término, contando desde 1; `#f` si no hay ninguna.

**B.** Escribir `lineas-mermaid`, que da las líneas del diagrama de una tabla, una cadena por línea:

- primero `"flowchart TB"`;
- después una por fila, en el orden de las filas: `nk["texto"]`, con `k` el número de la fila y el
  texto de su nodo escrito con `texto-del-termino`;
- al final, una por cada sucesor de cada fila, fila por fila y en el orden de los sucesores:
  `nk --> nj`, con `k` el número de la fila y `j` el de la fila del sucesor.

**C.** Escribir `texto-mermaid`, que da las mismas líneas en una sola cadena, cada una seguida de un
salto de línea, `(string #\newline)`.

```scheme sin-ejecutar
(numero-de-nodo '(λ y y) '((((λ x x) (λ y y)) (λ y y)) ((λ z z))))   ; ⇒ 2
(lineas-mermaid '((((λ x x) (λ y y)) (λ y y)) ((λ z z))))
; ⇒ ("flowchart TB" "n1[\"(λx.x λy.y)\"]" "n2[\"λz.z\"]" "n1 --> n2")
```

Verificar prueba las tres con tablas escritas en las pruebas: la de $\Omega$, la de una forma normal,
la del grafo de 6-5-06, la del término de la cátedra, con dos flechas iguales, y la del término que
renombra, donde un sucesor está escrito con otros nombres que la fila de su nodo.

<small>Ejercicio propio del curso: los diagramas de la sección 6.5, escritos por el programa.</small>
:::

[Solución del ejercicio 9-6-03](./soluciones-9-6.md#ejercicio-9-6-03)

::: ejercicio 9-6-04 La reducción más corta
**(2)** En el grafo de reducción, una reducción hasta la forma normal es un camino desde el primer
nodo hasta un nodo sin sucesores, y la más corta es la de menos flechas: la que encuentra la anchura
de la sección 4.7. El bloque trae, además, `pertenece-salvo-alfa?`, que dice si algún término de una
lista es α-equivalente a otro.

**A.** Escribir `reduccion-mas-corta`, que recibe la tabla completa de un grafo de reducción, como
la que da `grafo-de-reduccion`, y da una reducción con la menor cantidad de pasos desde el nodo de
la primera fila hasta una forma normal: la lista de los términos, del primero a la forma normal, cada
uno sucesor del anterior en la tabla, salvo α. Si el grafo no tiene forma normal, el símbolo
`sin-forma-normal`.

**B.** Escribir `menor-cantidad-de-pasos`, con el mismo argumento, que da la cantidad de pasos de
esa reducción, o `sin-forma-normal`.

```scheme sin-ejecutar
(reduccion-mas-corta (grafo-de-reduccion '((λ x (x x)) ((λ y y) a)) 20))
; ⇒ (((λ x (x x)) ((λ y y) a)) ((λ x (x x)) a) (a a))
(menor-cantidad-de-pasos (grafo-de-reduccion '((λ x (x x)) ((λ y y) a)) 20))   ; ⇒ 2
(menor-cantidad-de-pasos (grafo-de-reduccion '((λ x (x x)) (λ x (x x))) 10))   ; ⇒ sin-forma-normal
```

Verificar comprueba cada reducción por sus propiedades, porque puede haber más de una con la menor
cantidad de pasos: empieza en el primer nodo, cada término es un sucesor del anterior, el último no
tiene sucesores y no hay otra más corta. Usa grafos de términos con un argumento que se copia, con
$\Omega$, con un ciclo de dos nodos, tablas escritas a mano y los grafos de las colecciones.

<small>Ejercicio propio del curso, con el camino más corto del ejemplo 4-7-anchura.</small>
:::

::: predecir 9-6-04 Más corta que las dos estrategias
Antes o después de escribir el código, la tabla compara las estrategias con la reducción más corta.
Las definiciones de arriba son el reductor de las etapas 9.3 a 9.6 en pocas líneas, sin la interfaz
de los términos: `pasos` cuenta los pasos de una estrategia hasta la forma normal, con a lo sumo
`tope`, y `pasos-mas-corto` da la menor cantidad de pasos en cualquier orden, con a lo sumo `tope`,
recorriendo el grafo por niveles: los términos a un paso, después los nuevos a dos, y así. Las dos
dan `sin-forma-normal`, que se escribe tal cual, si no llegan. Conviene dibujar el grafo de cada
término en un papel.

<small>Ejercicio propio del curso.</small>
:::

[Solución del ejercicio 9-6-04](./soluciones-9-6.md#ejercicio-9-6-04)

## Dificultad (3)

::: ejercicio 9-6-02 Grafos de términos autoaplicados
**(3)** Barendregt y Barendsen proponen examinar los grafos de reducción de términos que se aplican
a sí mismos, como $\Omega$: algunos son finitos, otros crecen sin fin, y en algunos se puede dar
vueltas para siempre aunque haya una forma normal. Con el grafo, el programa distingue esos casos
cuando el grafo entra en el tope.

**A.** Escribir `con-ciclo?`, que dice si en una tabla completa algún nodo vuelve a sí mismo,
siguiendo una flecha o más. Cada sucesor es, salvo α, el nodo de una fila.

**B.** Escribir `clase-del-grafo`, que recibe un término y un tope, y da, según el grafo de reducción
del término, uno de estos símbolos:

- `demasiados-nodos`, si el grafo tiene más nodos que el tope;
- `sin-forma-normal`, si ningún nodo es una forma normal;
- `puede-no-terminar`, si hay una forma normal y también un ciclo: alguna reducción no termina;
- `termina-siempre`, si hay una forma normal y ningún ciclo: toda reducción llega a ella.

```scheme sin-ejecutar
(con-ciclo? '((a b) (b c) (c a)))                                ; ⇒ #t
(con-ciclo? '((a b c) (b c) (c)))                                ; ⇒ #f
(clase-del-grafo '((λ x (x x)) (λ y y)) 10)                      ; ⇒ termina-siempre
(clase-del-grafo '((λ x a) ((λ x (x x)) (λ x (x x)))) 10)        ; ⇒ puede-no-terminar
(clase-del-grafo '((λ x (x x)) (λ x (x x))) 10)                  ; ⇒ sin-forma-normal
```

Verificar prueba `con-ciclo?` con tablas escritas a mano (un ciclo que no pasa por el primer nodo,
un lazo, un sucesor escrito con otros nombres) y con grafos de términos, y `clase-del-grafo` con
términos de cada clase, con el borde del tope y con las colecciones del capítulo.

<small>Fuente: BB-ej-4.6, el ejercicio 4.6 de *Introduction to Lambda Calculus*, de Henk Barendregt y
Erik Barendsen, que atribuyen a Corrado Böhm: examinar los grafos de reducción de tres términos
autoaplicados. Aquí, con términos propios del mismo estilo.</small>
:::

::: predecir 9-6-02 Finitos e infinitos
La tabla pide la forma de cada grafo, que el programa no siempre puede decir: `demasiados-nodos`
muestra que el grafo pasa el tope, no que sea infinito. Para decidir, conviene reducir a mano unos
pasos y ver si los términos se repiten o crecen. Los términos van en la notación de la cátedra.
:::

[Solución del ejercicio 9-6-02](./soluciones-9-6.md#ejercicio-9-6-02)
