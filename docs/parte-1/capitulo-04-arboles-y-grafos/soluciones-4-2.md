---
search: false
---

# Soluciones de la sección 4.2

Soluciones de los ejercicios de la sección «[4.2 Árboles binarios](./seccion-4-2.md)» del
[capítulo 4](./index.md): los tres ★ del texto y los de su [práctica](./practica-4-2.md), en el orden
de la práctica.

## Ejercicio 4-2-01 — Contar hojas {#ejercicio-4-2-01}

**Ejemplos primero.** Con el árbol de la sección, `(6 (2 (7 () ()) (4 () ())) (9 () ()))`, las hojas
son el 7, el 4 y el 9: `(cantidad-hojas ejemplo)` es 3. Una hoja sola tiene una hoja, ella misma. El
árbol vacío no tiene ninguna. Y un nodo con un solo hijo **no** es hoja:
`(cantidad-hojas (crea-arbol 1 (crea-hoja 2) arbol-vacio))` es 1, la del 2.

**Los casos salen de los datos.** Un árbol es vacío o un nodo, y entre los nodos, las hojas se
tratan aparte, porque cuentan 1. Son tres casos, y la plantilla del árbol crece de un `if` a un
`cond` con una pregunta en el medio, como dice su última viñeta:

1. vacío: 0 hojas;
2. una hoja: 1;
3. cualquier otro nodo: las hojas del izquierdo más las del derecho. La raíz no es hoja, y no suma.

**El orden de las preguntas importa.** `hoja?` pide el izquierdo de su argumento, así que con el
árbol vacío da un error. Por eso la pregunta por el vacío va primero: cuando el `cond` llega a
`hoja?`, el árbol ya no está vacío.

**Pensar en una capa.** En el tercer caso se supone que `(cantidad-hojas (arbol-izq a))` ya da las
hojas del izquierdo (2, para el izquierdo del ejemplo) y lo mismo con el derecho (1). Sumarlas da 3.

**Una versión intermedia que falla.** Copiando `cantidad-nodos` y cambiando el 1 por una pregunta, es
tentador escribir:

```scheme sin-ejecutar
(define (cantidad-hojas a)
  (if (arbol-vacio? a)
      1
      (+ (cantidad-hojas (arbol-izq a))
         (cantidad-hojas (arbol-der a)))))
```

La idea es «cada vacío está debajo de una hoja», y no es cierto: los vacíos cuelgan de cualquier
nodo que tenga un hijo de menos. Con una hoja sola da 2 (sus dos vacíos), y con el árbol vacío, 1.
Las pruebas «una hoja sola» y «el árbol vacío no tiene hojas» fallan. Una hoja no se reconoce desde
abajo, por los vacíos, sino desde el nodo: es el nodo cuyos dos hijos están vacíos.

**Otra que falla con `nil`.** Si en lugar de `arbol-vacio?` se pregunta `(null? a)`, las primeras
pruebas pasan, porque usan `'()`. Las tres que empiezan «con nil» fallan: con `nil` como vacío,
`(null? 'nil)` es `#f`, la función trata a `nil` como un nodo y le pide su izquierdo, `(cadr 'nil)`,
que es un error. Es la regla de oro, comprobada: la barrera deja cambiar la notación, si nadie la
saltea.

::: solucion 4-2-01
:::

**Otras soluciones.** Cada nodo es una hoja o un nodo interno, uno de los que tienen algún hijo. Si se
cuentan los internos con la misma plantilla (la hoja cuenta 0, y el nodo interno, 1 más que los de sus
hijos), las hojas son todos los nodos menos los internos. Da lo mismo, con dos recorridos en lugar de
uno:

::: solucion 4-2-01 nodos-menos-internos
:::

En un árbol en el que cada nodo interno tiene **dos** hijos, hay siempre una hoja más que nodos
internos: el árbol lleno de siete nodos tiene 4 hojas y 3 internos. Con un solo hijo la cuenta ya no
vale: la cadena del ejemplo 4-2-medir tiene 1 hoja y 6 internos.

**Referencias.** `hoja?` y la traza de la suma están en el ejemplo 4-2-medir; `cantidad-nodos`, en
4-2-constructores-y-selectores. La práctica pide la lista de las hojas, en lugar de su cantidad, en el
ejercicio 4-2-04.

## Ejercicio 4-2-02 — Nodos de un nivel {#ejercicio-4-2-02}

**Ejemplos primero.** En el árbol de la sección:

- `(etiquetas-del-nivel ejemplo 1)` es `(6)`, la raíz;
- `(etiquetas-del-nivel ejemplo 2)` es `(2 9)`;
- `(etiquetas-del-nivel ejemplo 3)` es `(7 4)`: el 9 no tiene hijos, así que todo el nivel 3 está a
  la izquierda;
- `(etiquetas-del-nivel ejemplo 4)` es `()`, porque el árbol no llega a ese nivel.

**Los casos.** La recursión es sobre el árbol, pero el número `n` también cambia. Hay tres casos:

1. el árbol está vacío: no tiene nodos en ningún nivel, y la respuesta es `'()`;
2. `n` es 1: el nivel 1 es la raíz sola, `(list (arbol-raiz a))`;
3. si no, el nivel `n` del árbol está formado por los nodos que están en el nivel `n - 1` **de cada
   subárbol**, porque la raíz de un subárbol está un nivel más abajo que la del árbol.

**El diseño del tercer caso, en cuatro pasos**, con `(etiquetas-del-nivel ejemplo 3)`:

1. El resultado esperado es `(7 4)`.
2. El árbol es la raíz 6 con el izquierdo `(2 (7 () ()) (4 () ()))` y el derecho `(9 () ())`.
3. Con un nivel menos en cada subárbol: el nivel 2 del izquierdo es `(7 4)`, y el nivel 2 del
   derecho es `()`.
4. Juntándolos, en orden, con `append`: `(7 4)`.

El orden de izquierda a derecha sale solo: el izquierdo va primero en el `append`.

**Una ambigüedad.** El enunciado empieza a contar los niveles en 1, como L-99. Otros textos llaman
**profundidad** a la distancia a la raíz y empiezan en 0. Con la otra convención, el caso base sería
`n = 0`, y nada más cambia. Un `n` de 0 o negativo, con esta convención, no es un nivel: la función
bajaría hasta los vacíos y devolvería `()`.

**Una versión intermedia que falla.** Si se olvida el caso del vacío y se empieza por `(= n 1)`,
`(etiquetas-del-nivel ejemplo 3)` llega al derecho vacío del 9 con `n` igual a 2, y pide su
izquierdo: `(cadr '())`, un error. La guarda del vacío tiene que ir antes que cualquier selector.

::: solucion 4-2-02
:::

**Otras soluciones.** Cada `append` copia la lista de su izquierda. Con un parámetro `resto`, como
`preorden-sobre` del ejemplo 4-2-recorridos, las etiquetas del izquierdo se ponen delante de las del
derecho sin copiar nada: primero se arma el nivel del derecho sobre `resto`, y después el del
izquierdo sobre eso.

::: solucion 4-2-02 sobre
:::

**Referencias.** Con `etiquetas-del-nivel` y `altura` de 4-2-medir se lista un árbol nivel por
nivel, pidiendo cada nivel desde 1 hasta la altura más uno. El ejercicio 4-2-24 lo hace sin recorrer
el árbol una vez por nivel, con una lista de árboles pendientes usada como cola.

## Ejercicio 4-2-03 — ¿Es simétrico? {#ejercicio-4-2-03}

**Ejemplos primero.**

- `(crea-arbol 1 (crea-hoja 2) (crea-hoja 3))` es simétrico: dos hijos hoja. Los valores 2 y 3 son
  distintos, pero no se miran.
- `(crea-arbol 1 (crea-hoja 2) arbol-vacio)` no lo es: tiene un hijo a la izquierda y nada a la
  derecha.
- El árbol de la sección no lo es: el izquierdo tiene dos hijos y el derecho, ninguno.
- Este sí lo es, aunque sus dos ramas no son iguales, sino reflejadas:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  x [label="x"]
  y1 [label="y"]
  y2 [label="y"]
  z1 [label="z"]
  v1 [style=invis]
  v2 [style=invis]
  z2 [label="z"]
  x -> y1
  x -> y2
  y1 -> z1
  y1 -> v1 [style=invis]
  y2 -> v2 [style=invis]
  y2 -> z2
}
```

**Por qué no alcanza con un argumento.** La pregunta natural, «¿el izquierdo es simétrico y el
derecho también?», no es la pregunta del enunciado: el árbol de las dos ramas `y` de arriba es
simétrico, y ninguna de sus dos ramas lo es. Lo que hay que comparar es **un subárbol con el otro**: si
el izquierdo es el espejo del derecho. Esa pregunta recibe **dos** árboles, y se escribe aparte:
`espejos?`.

**Los casos de `espejos?`.** Con dos árboles hay cuatro combinaciones de vacío y nodo:

1. los dos vacíos: son espejos, `#t`;
2. uno vacío y el otro no: no tienen la misma forma, `#f`;
3. los dos son nodos: son espejos si el izquierdo de uno es espejo del derecho del otro, **y** el
   derecho del primero es espejo del izquierdo del segundo. Las dos llamadas van cruzadas, como en
   `espejo` del ejemplo 4-2-espejo.

La segunda pregunta del `cond`, con `or`, solo se hace si la primera falló, así que significa «uno
vacío y el otro no». En el tercer caso ninguno de los dos está vacío, y se pueden usar sus selectores.

**`simetrico?`, con el auxiliar.** El vacío es simétrico; un nodo lo es si su izquierdo y su derecho
son espejos. `simetrico?` no recurre: la recursión está en `espejos?`.

**Una versión intermedia que falla.** Si `espejos?` compara los lados sin cruzarlos,
`(and (espejos? (arbol-izq a) (arbol-izq b)) (espejos? (arbol-der a) (arbol-der b)))`, pregunta si
los dos árboles tienen **la misma** forma. Con eso, el árbol de las dos ramas iguales de las pruebas
(«dos ramas iguales no se reflejan») daría `#t`, y el de las dos ramas reflejadas, `#f`: justo al
revés. Las dos pruebas fallan, y el error se ve dibujando las dos ramas.

**Lo que no se mira.** `espejos?` nunca usa `arbol-raiz`: los valores no importan. Si se quisiera
que también los valores se reflejen, el tercer caso agregaría `(equal? (arbol-raiz a) (arbol-raiz b))`.

::: solucion 4-2-03
:::

**Otras soluciones.** `espejo`, del ejemplo 4-2-espejo, ya arma el reflejo de un árbol. Entonces un
árbol es simétrico si su izquierdo tiene **la misma forma** que el espejo de su derecho, y «la misma
forma» es la comparación sin cruzar, `misma-forma?`, la de la versión que fallaba antes. Construye un
árbol que después descarta, pero separa las dos ideas: reflejar y comparar formas.

::: solucion 4-2-03 con-espejo
:::

**Referencias.** El ejercicio 4-2-26 compara dos árboles con sus valores y busca uno dentro de otro;
4-2-13 pregunta por otras formas: completo, balanceado, con las hojas a la misma profundidad.

## Ejercicio 4-2-04 — Hojas y nodos internos {#ejercicio-4-2-04}

**Ejemplos primero.** En el árbol de la sección, `(6 (2 (7 () ()) (4 () ())) (9 () ()))`, las hojas
son el 7, el 4 y el 9, y los nodos internos, el 6 y el 2:

- `(hojas ejemplo)` es `(7 4 9)`, y `(suma-de-hojas ejemplo)`, 20;
- `(nodos-internos ejemplo)` es `(6 2)`: la raíz primero, como en el preorden;
- con una hoja sola, `(hojas (crea-hoja 8))` es `(8)` y `(nodos-internos (crea-hoja 8))`, `()`;
- con el árbol vacío, las dos listas son vacías y la suma es 0.

Un nodo con un solo hijo es interno: en `(1 (2 () (5 () ())) (3 (6 () ()) ()))` las hojas son el 5 y
el 6, y los internos, el 1, el 2 y el 3.

**Los casos salen de los datos.** Son los tres de `cantidad-hojas` (4-2-01): el vacío, la hoja y
cualquier otro nodo. Las tres funciones solo cambian lo que hace cada caso:

| caso | `hojas` | `nodos-internos` | `suma-de-hojas` |
|---|---|---|---|
| vacío | `'()` | `'()` | 0 |
| hoja | la lista de su valor | `'()` | su valor |
| otro nodo | las del izquierdo seguidas de las del derecho | su valor delante de los del izquierdo y los del derecho | la suma de las dos |

**A. Los huecos de `hojas`.** El primero es `'()`. El segundo es `(list (arbol-raiz a))`, una lista
de un elemento, no el valor solo: el resultado es siempre una lista, y `append` junta listas. Los dos
últimos son `(hojas (arbol-izq a))` y `(hojas (arbol-der a))`, en ese orden, para que las hojas
salgan de izquierda a derecha.

**Pensar en una capa.** En el árbol de la sección se supone que `(hojas (arbol-izq ejemplo))` ya da
`(7 4)` y que `(hojas (arbol-der ejemplo))` ya da `(9)`. El nodo no aporta nada, porque no es hoja, y
el resultado es `(append '(7 4) '(9))`, `(7 4 9)`.

**B. `nodos-internos`** es el preorden con un filtro: el nodo interno se pone delante, con `cons`, de
los internos de sus dos hijos, como la raíz en `preorden`; la hoja no aporta nada. En el ejemplo, el 6
va delante de `(append '(2) '())`, y da `(6 2)`.

**C. `suma-de-hojas`** cambia las listas por números: 0 en lugar de `'()`, el valor en lugar de su
lista, y `+` en lugar de `append`.

**Una versión intermedia que falla.** Como el caso de la hoja es el interesante, es tentador
ponerlo primero:

```scheme sin-ejecutar
(define (hojas a)
  (cond ((hoja? a) (list (arbol-raiz a)))
        ((arbol-vacio? a) '())
        (else (append (hojas (arbol-izq a))
                      (hojas (arbol-der a))))))
```

Con el árbol de la sección funciona, porque nunca llega a un vacío: cada nodo tiene dos hijos o ninguno.
Con el árbol de arriba que tiene huecos, en cambio, el 2 tiene un solo hijo, la función baja a su izquierdo vacío y
`(hoja? '())` pide `(cadr '())`, que es un error. `hoja?` solo se puede preguntar a un árbol que no
está vacío: la pregunta por el vacío va primero.

**Con `nil`.** Las tres últimas pruebas redefinen el vacío como `nil`. Si `nodos-internos`
pregunta `(null? a)` en lugar de `(arbol-vacio? a)`, falla con la segunda: trata a `nil` como un nodo
y le pide sus hijos. A `hojas` y a `suma-de-hojas` esas pruebas no las delatan, porque en el árbol de
la sección no llegan a ningún vacío.

::: solucion 4-2-04
:::

**Otras soluciones.** Cada `append` copia su primera lista. Con un parámetro `resto`, como
`preorden-sobre` de la sección, las listas se arman sin copiar nada: `hojas-sobre` pone las hojas de un
árbol delante de `resto`, recorriendo primero el derecho sobre `resto` y después el izquierdo sobre lo
que dio. La suma lleva un acumulador con lo sumado hasta ahora, que pasa por el izquierdo y después por
el derecho. El ejercicio 4-2-17 hace lo mismo con el inorden.

::: solucion 4-2-04 sobre
:::

**Otra representación: datos solo en las hojas.** En algunos árboles los nodos internos no guardan
ningún valor: solo unen dos subárboles, y los datos están en las hojas. Es el caso de un árbol escrito
como una lista de listas, donde cada hoja es el dato mismo. Con un constructor y selectores propios
(una rama es un par de dos subárboles, y todo lo que no es una rama es una hoja), `hojas` tiene dos
casos y ninguno vacío:

```scheme
; Una rama sin valor propio: solo sus dos hijos. Una hoja es el dato.
(define (crea-rama i d)
  (list i d))
(define (rama? t)
  (pair? t))
(define (rama-izq r)
  (car r))
(define (rama-der r)
  (cadr r))

(define (hojas t)
  (if (rama? t)
      (append (hojas (rama-izq t))
              (hojas (rama-der t)))
      (list t)))

(hojas (crea-rama (crea-rama 7 4) 9))
```

Da `(7 4 9)`, la misma lista que el árbol de la sección, sin el 6 ni el 2: en esta representación no
hay dónde ponerlos. Un dato que fuera una lista se confundiría con una rama; por eso esta forma sirve
para hojas que son números o símbolos.

**Referencias.** `cantidad-hojas` (4-2-01) cuenta lo que `hojas` lista; `preorden` y
`preorden-sobre` están en el ejemplo de los recorridos de la sección; `invertida-sobre` (3.7) es la
misma idea sobre una lista.

## Ejercicio 4-2-05 — Escribir el árbol del dibujo {#ejercicio-4-2-05}

**Del dibujo a la lista, de afuera hacia adentro.** Cada nodo se escribe con la misma receta: abrir un
paréntesis, escribir su valor, escribir su izquierdo, escribir su derecho y cerrar. Cada hijo es otro
nodo, que se escribe con la misma receta, o un vacío. Conviene empezar por las hojas, que siempre
tienen la misma forma, `(valor () ())`, y subir:

- en A, las hojas son `(1 () ())`, `(4 () ())` y `(2 () ())`;
- el 3 tiene un solo hijo, a la izquierda: `(3 (1 () ()) ())`, con el vacío en el lugar del derecho;
- el 5 tiene dos hojas: `(5 (4 () ()) (2 () ()))`;
- la raíz junta los dos: `(8 (3 (1 () ()) ()) (5 (4 () ()) (2 () ())))`.

**Lo que el dibujo no muestra.** Un hijo único está a un lado, y del otro cuelga un vacío que no se
dibuja. En la lista sí se escribe: cada nodo tiene exactamente tres elementos. El error más común es
olvidarlo y escribir `(3 (1 () ()))`, una lista de dos elementos, que no es un árbol (`arbol?` de la
sección lo rechaza). Otro es poner el hijo del lado equivocado: en B, `(a (b …) ())` sería el árbol
con el b a la izquierda.

**Contar los vacíos.** Un árbol de $n$ nodos tiene $n + 1$ vacíos: cada nodo tiene dos lugares para
hijos, y todos menos la raíz ocupan uno. A tiene seis nodos y siete vacíos; B, tres nodos y cuatro
vacíos. Contar los `()` de la respuesta es una buena comprobación.

**Con `nil`.** La lista es la misma, con cada `()` cambiado por `nil`. Las dos notaciones escriben el
mismo árbol; solo cambia el dato. Si se arma el árbol con `crea-arbol` y `crea-hoja` en lugar de
escribirlo, Verificar lo acepta también para las filas con `()`, porque la barrera del contexto usa
`'()`; para las filas con `nil` hace falta la lista citada.

**`pertenece-arbol?` sobre árboles sin orden.** Los valores de `p` y `q` no siguen ningún orden, así
que la búsqueda no puede elegir un lado: mira la raíz, después todo el izquierdo y después todo el
derecho, hasta encontrar el valor o agotar el árbol. El `or` se detiene en la primera respuesta `#t`:
para el 6 no mira ningún hijo, y para el 7 no mira el derecho de `p`. Cuando el valor no está, como el
4, visita todos los nodos. La sección 4.3 ordena los valores para que la búsqueda baje por una sola
rama.

**La última fila** es una trampa: la hoja del 2 está en `p` como subárbol, pero `pertenece-arbol?`
busca valores, y compara `x` con cada raíz. Ninguna raíz es la lista `(2 () ())`. Buscar un subárbol
entero es otra función, `subarbol?`, del ejercicio 4-2-26.

::: solucion 4-2-05
:::

**Referencias.** El ejemplo de los dos árboles vacíos de la sección escribe el mismo árbol en las dos
notaciones, y `arbol?` reconoce una lista que es un árbol; `pertenece-arbol?` está en el ejemplo de
la barrera.

## Ejercicio 4-2-06 — Un árbol de ancestros {#ejercicio-4-2-06}

**Ejemplos primero.** Con `lucia`, la familia del dibujo, y 2026 como año actual:

| Llamada | Valor | Por qué |
|---|---|---|
| `(cantidad-personas lucia)` | 7 | Lucía, sus padres, Ernesto, Raúl, Elena y Clara |
| `(cantidad-con-desconocidos lucia)` | 15 | las 7 personas y 8 desconocidos |
| `(colores-de-ojos lucia)` | `(verde negro azul miel negro verde gris)` | Lucía; la rama de Martín; la de Sofía |
| `(edad-promedio lucia 2026)` | `449/7` | $(21 + 51 + 48 + 78 + 76 + 74 + 101) / 7$ |

Para `desconocido`, las cuentas dan 0 personas y 1 lugar, y los colores, la lista vacía. Ernesto
solo, con sus dos padres desconocidos, tiene 1 persona, 3 lugares y edad promedio 78.

**Los casos salen de los datos.** Un árbol de ancestros es `desconocido` o una persona: la plantilla
del árbol de la sección, con `desconocido?` en lugar de `arbol-vacio?`, `persona-padre` en lugar de
`arbol-izq` y `persona-madre` en lugar de `arbol-der`. Cada función tiene una pregunta por el
desconocido y una llamada recursiva por cada padre.

**Diseño en cuatro pasos,** con `cantidad-personas` y el árbol de Sofía:

1. Un ejemplo: el árbol de Sofía tiene 4 personas.
2. Su estructura: Sofía, el árbol de su padre (Raúl) y el de su madre (Elena y Clara).
3. El resultado para las partes: 1 persona del lado del padre y 2 del de la madre.
4. Cómo se combina: $1 + 1 + 2 = 4$, uno por Sofía más los de cada lado. Es `cantidad-nodos` del
   ejemplo 4-2-constructores-y-selectores con otros nombres.

**Las otras tres, en una capa.**

- `cantidad-con-desconocidos` es la misma función con un solo cambio: el desconocido ocupa un lugar,
  así que vale 1 y no 0. Es `llamadas-de-suma` del ejemplo 4-2-medir, que contaba una llamada por
  cada vacío.
- `colores-de-ojos` es el preorden del ejemplo 4-2-recorridos: el color de la persona va adelante con
  `cons`, y detrás van, concatenados con `append`, los colores del lado del padre y los del de la
  madre. Si se supone que `(colores-de-ojos (persona-padre lucia))` ya da `(negro azul)` y el de la
  madre `(miel negro verde gris)`, solo falta poner `verde` adelante.
- `edad-promedio` no es recursiva: es la suma de las edades dividida por la cantidad de personas. La
  recursión está en `suma-de-edades`, que sigue la plantilla con la edad de la persona,
  `(- periodo-actual (persona-nacimiento a))`, en lugar del 1. El año se llama `nacimiento` y el año
  actual `periodo-actual`, porque la eñe no puede ir en un nombre.

::: solucion 4-2-06
:::

**El promedio es un racional.** `/` entre dos enteros exactos da un entero exacto si la división es
justa, y si no, un racional: 449 entre 7 es `449/7`, no `64.14…`. Las pruebas lo comparan con
`probar`, sin tolerancia, porque es un número exacto.

**Una versión intermedia que falla.** Una `cantidad-personas` que pregunta `(null? a)` en lugar de
`(desconocido? a)` pasa todas las pruebas con `'()`. Las tres que empiezan «con nadie» redefinen
`desconocido` como el símbolo `nadie`: `(null? 'nadie)` es `#f`, la función trata a `nadie` como una
persona y le pide su padre, `(car (cddddr 'nadie))`, que es un error. Es la regla de oro de la
sección, con otro nombre para el vacío.

**Ambigüedades del enunciado.** La edad se calcula con los años solos, como si todos ya hubieran
cumplido años en el año actual, y cuenta igual a los que ya murieron: Clara tendría 101. Con
`desconocido`, la edad promedio no existe (no hay personas, y dividir por 0 es un error): el enunciado
pide un árbol con al menos una persona. El orden de `colores-de-ojos` lo fija el enunciado; sin él,
cualquier orden de los mismos colores sería una respuesta razonable.

**Lo que Verificar no ve.** Las pruebas cambian la representación del desconocido, no la de la
persona: una función que lee el padre con `(car (cddddr a))` en lugar de `persona-padre` pasa igual.
Que se usen los selectores se revisa leyendo el código.

**Otras soluciones.**

- La cuenta con desconocidos sale de la de personas: cada persona tiene dos lugares para sus padres,
  y todos menos el de la raíz los ocupa una persona del árbol. Con $n$ personas hay $2n$ lugares de
  padres, $n - 1$ ocupados, y $n + 1$ desconocidos: en total, $2n + 1$ lugares, como el árbol de
  $n$ nodos con $n + 1$ vacíos de la sección.
- Los colores, sin `append`: `colores-sobre` recibe además una lista `resto` y le pone delante los
  colores del árbol, como `preorden-sobre` del ejemplo 4-2-recorridos.
- El promedio de las edades es el año actual menos el promedio de los años de nacimiento, así que
  basta sumar los nacimientos, que no dependen del año actual.

::: solucion 4-2-06 formula-y-acumulador
:::

**Referencias.** El árbol de ancestros vuelve en el ejercicio 4-2-09, que busca ancestros de ojos
azules y el antepasado más lejano. La concatenación es la de `concatenada` de la sección 3.3, y el
parámetro «sobre», el de `invertida-sobre` de la sección 3.7.

## Ejercicio 4-2-07 — Edificios de ladrillos {#ejercicio-4-2-07}

**Ejemplos primero.** En `muro`, el ladrillo 1, rojo, está arriba de todo; debajo, a su izquierda,
el 2, azul, que se apoya en el suelo y en el 3, rojo; a su derecha, el 4, gris, sobre el suelo:

- `(cantidad-ladrillos muro)` es 4, y `(cantidad-ladrillos suelo)`, 0;
- `(altura-de-edificio muro)` es 30: la columna más alta es la de los ladrillos 1, 2 y 3;
- `(hay-ladrillo-de-color? 'gris muro)` es `#t`, y con `'verde`, `#f`;
- `(ladrillo-de-color 'azul muro)` es el ladrillo `(ladrillo 2 azul)`, y con `'verde`, `#f`.

**La plantilla.** El árbol de cadenas del comentario tiene los datos en las hojas: su caso base es
una cadena, que se usa, y su nodo no tiene más que dos subárboles. El edificio es al revés, como el
árbol de la sección: el caso base, el suelo, no trae nada, y cada ladrillo apoyado tiene un dato, el
ladrillo, además de los dos edificios. La plantilla es la de la sección con otros nombres:

```scheme sin-ejecutar
(define (f e)
  (cond ((suelo? e) ...)
        (else (... (edificio-ladrillo e)
                   (f (edificio-izq e))
                   (f (edificio-der e)) ...))))
```

**Las cuatro funciones, en una capa.**

- `cantidad-ladrillos` es `cantidad-nodos` del ejemplo 4-2-constructores-y-selectores: el suelo no
  tiene ladrillos, y un edificio tiene uno más que sus dos partes.
- `altura-de-edificio` se parece a `altura` del ejemplo 4-2-medir, con dos diferencias. Mide en
  unidades de 10, y no en aristas, y por eso el suelo mide 0 y no −1: un ladrillo solo mide 10, no
  0. Si se supone que el edificio de la izquierda del muro mide 20 y el de la derecha 10, el muro
  mide $10 + \max(20, 10) = 30$.
- `hay-ladrillo-de-color?` es `pertenece-arbol?` de la sección: el edificio no es el suelo, y el
  ladrillo de arriba es del color, o hay uno a la izquierda, o a la derecha. Los colores son
  símbolos, y se comparan con `eq?`.
- `ladrillo-de-color` devuelve el ladrillo en lugar de `#t`. Si el de arriba es del color, es ese.
  Si no, busca a la izquierda y, solo si no encontró, a la derecha.

::: solucion 4-2-07
:::

**`or` devuelve el valor, no `#t`.** `(or x y)` da el primer valor que no es `#f`, tal cual: si la
búsqueda a la izquierda encuentra `(ladrillo 3 rojo)`, eso devuelve el `or`, sin mirar la derecha.
Por eso `ladrillo-de-color` puede usar `or` igual que la pregunta por sí o por no: `#f` hace de «no
hay», y cualquier ladrillo, de «sí, este». Es un tipo con dos variantes, un ladrillo o `#f`, que
HtDP llama «quizás un ladrillo».

**Una versión intermedia que falla el pedido, pero no las pruebas.** Una versión que pregunta
primero `(hay-ladrillo-de-color? color (edificio-izq e))` y, si da `#t`, vuelve a buscar ahí con
`ladrillo-de-color`, recorre dos veces la parte izquierda: da los mismos valores, con más trabajo.
En una columna de $n$ ladrillos con el del color abajo de todo, la pregunta baja $n$ pisos en cada
nivel, y la búsqueda hace del orden de $n^2$ pasos en lugar de $n$.

**Ambigüedades del enunciado.** «Algún ladrillo» no dice cuál cuando hay varios. La solución
devuelve el primero que encuentra mirando primero arriba, después a la izquierda y al final a la
derecha (el preorden), pero cualquiera sirve: con los dos rojos del muro, las pruebas aceptan el 1 o
el 3. Los números de los ladrillos no se piden distintos; si se repitieran, el ladrillo devuelto
seguiría siendo uno del color.

**Lo que Verificar no ve.** Las pruebas miran valores: no ven si `ladrillo-de-color` usa
`hay-ladrillo-de-color?`, si mira dos veces una parte, ni si sigue buscando después de encontrar. Se
revisa leyendo el código. Tampoco ven la plantilla del punto A, que es un comentario. Repiten tres
pruebas con la lista vacía como suelo, así que una función que pregunta `(eq? e 'suelo)` en lugar
de `(suelo? e)` falla.

**Otras soluciones.** La altura cuenta los ladrillos de la columna más alta y multiplica por 10 al
final. La búsqueda se escribe con un `if` por pregunta y `let` para nombrar lo que encontró a la
izquierda, que se mira una sola vez. Y como `ladrillo-de-color` ya busca, `hay-ladrillo-de-color?`
se escribe con ella: hay uno si lo que encuentra es un ladrillo.

::: solucion 4-2-07 con-let
:::

**Referencias.** `assoc`, en el ejemplo 3-9-asociacion, busca igual en una tabla: devuelve el par
que encuentra, o `#f`. Un tipo con variantes cuyos datos son registros es el de la sección 4.1.

## Ejercicio 4-2-08 — Suma y máximo de un árbol con valores en las hojas {#ejercicio-4-2-08}

**Ejemplos primero.** Con `ejemplo`, que es `(5 (8 3 -2) 11)`:

- `(aparece? 3 ejemplo)` es `#t` (una hoja), `(aparece? 8 ejemplo)` también (un nodo), y
  `(aparece? 4 ejemplo)`, `#f`;
- `(suma-total ejemplo)` es $5 + 8 + 3 + (-2) + 11 = 25$;
- `(valor-maximo ejemplo)` es 11, que está en una hoja.

Un árbol que es una hoja sola, como `(crea-hoja-valor 6)`, que se escribe `6`, suma 6 y su máximo
es 6.

**Los casos salen de los datos.** Este árbol no tiene vacío: sus dos variantes son la hoja y el
nodo, y la plantilla pregunta por la hoja en lugar de por el vacío.

```scheme sin-ejecutar
(define (f a)
  (if (es-hoja? a)
      (... (hoja-valor a))
      (... (nodo-valor a)
           (f (nodo-izq a))
           (f (nodo-der a)) ...)))
```

La diferencia con la plantilla de la sección está en el caso base: allí el vacío no traía nada, y
aquí la hoja trae un valor, que se usa.

**Las tres, en una capa.**

- `aparece?`: en una hoja, el valor buscado es el de la hoja o no está; en un nodo, está en el nodo,
  en el izquierdo o en el derecho. Compara con `equal?`, como `pertenece-arbol?` de la sección, para
  que sirva con números y con símbolos.
- `suma-total`: una hoja suma su valor; un nodo, su valor más las sumas de los dos lados. Es
  `suma-de-arbol` del ejemplo 4-2-medir, con la hoja en lugar del 0 del vacío.
- `valor-maximo`: una hoja es su propio máximo; en un nodo, `max` elige entre el valor del nodo y los
  máximos de los dos lados. Si se supone que el izquierdo de `ejemplo` da 8 y el derecho 11, el
  máximo es `(max 5 8 11)`, 11.

::: solucion 4-2-08
:::

**Sin vacío, el máximo siempre existe.** En el árbol de la sección, el máximo del árbol vacío no
tiene un valor razonable: 0 sería falso en un árbol de negativos. Aquí cada árbol tiene al menos
un valor, porque el caso base es una hoja, y el máximo de una hoja es su valor. Por eso la prueba
«todos negativos» da −3, y no 0.

**Una versión intermedia que falla.** Una `suma-total` que suma solo las hojas, copiada de una
cuenta de hojas, da $3 + (-2) + 11 = 12$ en lugar de 25: en esta representación, los nodos también
tienen valor. La fuente lo dice en su definición: una hoja con un valor, o un nodo con un valor y dos
hijos.

**Otra que falla con las hojas etiquetadas.** Si en lugar de `es-hoja?` se pregunta `(number? a)`,
las pruebas con números pasan, pero no la de los símbolos ni las dos últimas. Las tres últimas
redefinen la hoja como `(hoja 3)`: `(number? '(hoja 3))` es `#f`, y la función trata a la hoja
como un nodo y le pide su derecho, `(caddr '(hoja 3))`, un error. Lo mismo le pasa a una función que devuelve `a` en lugar de
`(hoja-valor a)`. Es la regla de oro: el constructor `crea-hoja-valor` y el selector `hoja-valor` no
hacen nada en la primera representación, y sin embargo son los que la dejan cambiar.

**Ambigüedades del enunciado.** La representación no puede guardar listas como valores: una hoja
`(1 2 3)` se leería como un nodo. La fuente escribe la función con un `match` cuyo caso del nodo va
primero, porque el patrón de la hoja, una variable sola, acepta cualquier cosa; aquí lo decide
`es-hoja?`, que pregunta si el árbol es un par. El máximo de un árbol de símbolos no se pide: `max`
solo compara números.

**Otras soluciones.** La suma y el máximo con un parámetro que acumula: `suma-sobre` lleva lo ya
sumado, y `maximo-sobre`, el mayor visto hasta ahora. El máximo necesita un valor inicial, y no
sirve 0, porque falla con los negativos; sirve el valor de la raíz, que es uno de los valores del
árbol.

::: solucion 4-2-08 con-acumulador
:::

La fuente pide además el `map` y el plegado de este árbol, funciones que reciben otra función como
argumento: llegan en el capítulo 5, que escribe una sola vez todas las sumas y los máximos de esta
página.

**Referencias.** La plantilla del árbol con el vacío está en el texto de la sección; `suma-de-arbol`,
en el ejemplo 4-2-medir. El acumulador es el de `invertida-sobre` de la sección 3.7. El ejercicio
4-2-11 tiene otro árbol numérico cuyas hojas son números.

## Ejercicio 4-2-26 — Igualdad y contención de árboles binarios {#ejercicio-4-2-26}

**Ejemplos primero.** Con el árbol de la sección, `(6 (2 (7 () ()) (4 () ())) (9 () ()))`:

- es igual a otro armado por separado con los mismos valores en los mismos lugares;
- no es igual si cambia un valor (el 4 por un 5), ni si un hijo cambia de lado: `(2 (1 () ()) ())`
  y `(2 () (1 () ()))` tienen los mismos valores y no son iguales;
- sus subárboles son él mismo, `(2 (7 () ()) (4 () ()))`, las tres hojas y el vacío;
- `(2 (7 () ()) ())` **no** es subárbol suyo: coincide con la parte de arriba del subárbol del 2, pero
  le falta el 4. Tampoco lo es `(2 () ())`: el 2 está en el árbol, pero no como hoja.

**A. Los casos de `arboles-iguales?`.** Son dos árboles, y cada uno es vacío o un nodo: cuatro
combinaciones, que se reducen a tres casos, como en `espejos?` del ejercicio 4-2-03.

1. Los dos vacíos: iguales.
2. Uno vacío y el otro no: distintos.
3. Los dos nodos: iguales si las raíces son iguales, los izquierdos son iguales y los derechos son
   iguales. Las dos últimas preguntas son las llamadas recursivas.

El orden importa: si falta el segundo caso, el tercero pide la raíz de un vacío y da un error. El
`and` del tercero se detiene en la primera diferencia.

**B. `subarbol?` con `arboles-iguales?`.** `s` está en `a` si es igual a `a` entero, o si está en el
izquierdo, o si está en el derecho. Es la forma de `pertenece-arbol?`, con `arboles-iguales?` en lugar
de comparar con la raíz. Con `a` vacío, solo queda la primera pregunta: el vacío contiene únicamente
al vacío.

**Una versión intermedia que falla.** Sin la guarda del vacío:

```scheme sin-ejecutar
(define (subarbol? s a)
  (or (arboles-iguales? s a)
      (subarbol? s (arbol-izq a))
      (subarbol? s (arbol-der a))))
```

Cuando `s` aparece antes de que la búsqueda toque un vacío, el `or` responde `#t`. En los demás
casos, la búsqueda baja hasta un vacío, pregunta `arboles-iguales?` (que da `#f`) y después pide su
izquierdo: error. Lo muestran las pruebas con respuesta `#f` y también la de la hoja del 4, que está
en el árbol: antes de llegar a ella se pasa por los vacíos de la hoja del 7.

**C. De mayor a menor.** En un árbol de búsqueda, los mayores que la raíz están en el derecho. El
recorrido de mayor a menor es el inorden con los hijos intercambiados: el derecho, la raíz, el
izquierdo. En un árbol que no es de búsqueda da lo mismo, el inorden al revés: con el de la sección,
`(9 6 4 2 7)`.

::: solucion 4-2-26
:::

**¿Por qué no `equal?`?** Con los dos árboles armados por la misma barrera, `(equal? a b)` responde lo
mismo que `arboles-iguales?`: compara las dos listas elemento por elemento, y la lista es el árbol.
Pero eso es saber cómo está guardado el árbol, lo que la regla de oro prohíbe, y la respuesta deja
de ser cierta en cuanto la representación admite dos escrituras del mismo árbol. Las dos últimas
pruebas lo muestran: con un `arbol-vacio?` que acepta los dos vacíos, `()` y `nil`, el árbol de la
sección escrito de las dos maneras es el mismo árbol, y `equal?` dice que no:

```scheme
(equal? '(7 () ()) '(7 nil nil))
```

Da `#f`. `arboles-iguales?` responde `#t`, porque pregunta por el vacío con `arbol-vacio?` y no
mira cómo está escrito. Pasa lo mismo con un árbol que guarda en cada nodo algo más que el valor y
los hijos (su cantidad de nodos, por ejemplo, para no recalcularla), o con los valores: `(= 2 2.0)` es
`#t` y `(equal? 2 2.0)` es `#f`.

**Otras soluciones.** El espejo, del ejemplo de la sección, pone los mayores a la izquierda, y su
inorden va de mayor a menor: es la actividad del final de la sección, «el inorden del espejo es la
reversa del inorden». Arma un árbol nuevo para recorrerlo una vez.

::: solucion 4-2-26 con-espejo
:::

Sin `append`, con un parámetro que junta los valores visitados: se recorre de menor a mayor, en el
orden de lectura, y cada valor se pone delante de los anteriores, así que quedan al revés. Es la
versión que fallaba en el ejercicio 4-2-17, ahora como la respuesta buscada.

::: solucion 4-2-26 sobre
:::

**Referencias.** `pertenece-arbol?` (el ejemplo de la barrera) busca un valor; `espejos?` (4-2-03)
compara dos árboles con los mismos cuatro casos; el árbol de búsqueda y su inorden están en el ejemplo
de los recorridos, y la sección 4.3 los estudia.

## Ejercicio 4-2-09 — Ancestros de ojos azules y el más lejano {#ejercicio-4-2-09}

**Ejemplos primero.** Con la familia de Lucía del ejercicio 4-2-06, en la que solo Ernesto, el
abuelo paterno, tiene ojos azules:

| Llamada | Valor | Por qué |
|---|---|---|
| `(ancestro-de-ojos-azules? lucia)` | `#t` | Ernesto es su abuelo |
| `(ancestro-de-ojos-azules? (persona-padre lucia))` | `#t` | Ernesto es el padre de Martín |
| `(ancestro-de-ojos-azules? (persona-madre lucia))` | `#f` | nadie del lado de Sofía |
| `(ancestro-de-ojos-azules? ernesto)` | `#f` | él tiene ojos azules, pero no es su propio ancestro |
| `(ancestro-de-mayor-generacion lucia)` | `("Clara" . 3)` | bisabuela, por Sofía y Elena |
| `(ancestro-de-mayor-generacion (persona-padre lucia))` | `("Ernesto" . 1)` | el padre de Martín |
| `(ancestro-de-mayor-generacion ernesto)` | `("Ernesto" . 0)` | no tiene ancestros conocidos |

**Dos propósitos con la misma firma.** `de-ojos-azules?` y `ancestro-de-ojos-azules?` tienen la
misma firma, `ancestros -> booleano`, y casi el mismo nombre, pero responden preguntas distintas:
la primera cuenta a la persona de la raíz, y la segunda no. Con Ernesto, la diferencia se ve: `#t`
y `#f`. La firma no alcanza para saber qué hace una función; hace falta el propósito, en una frase,
y un ejemplo que distinga.

**A, en una capa.** Los ancestros de una persona son las personas del árbol de su padre y las del
árbol de su madre, el padre y la madre incluidos. Así que la pregunta por los ancestros de la raíz es
la pregunta por **alguien** en cada uno de esos dos árboles, y esa función ya está escrita:
`ancestro-de-ojos-azules?` no es recursiva, llama a `de-ojos-azules?` con cada padre.

**Una versión intermedia que falla.** Copiar la plantilla y hacer la recursión con la misma función
parece natural:

```scheme sin-ejecutar
(define (ancestro-de-ojos-azules? a)
  (and (not (desconocido? a))
       (or (ancestro-de-ojos-azules? (persona-padre a))
           (ancestro-de-ojos-azules? (persona-madre a)))))
```

Devuelve `#f` con **cualquier** árbol: el único caso que no hace una llamada recursiva es el del
desconocido, que da `#f`, y un `or` de valores `#f` es `#f`. Ninguna parte de la función mira un
color de ojos. Fallan todas las pruebas que esperan `#t`. La versión correcta
cambia la recursión por una llamada a la función que sí mira los ojos.

**B, con la altura.** El ancestro más lejano está en el extremo del camino más largo desde la raíz,
y el largo de ese camino es la altura del árbol, como `altura` del ejemplo 4-2-medir:
`generaciones-arriba` da −1 para el desconocido y 0 para una persona sin ancestros conocidos. Para
una persona con algún ancestro, se comparan las generaciones de los dos lados y se baja por el más
alto, por el padre si empatan; lo que devuelve el lado elegido tiene la generación contada desde el
padre (o la madre), y `alejado` le suma 1, el paso de la persona a su padre. Con Lucía: el lado
de Martín llega a 1 y el de Sofía a 2; se baja por Sofía, que da `("Clara" . 2)`, y con el paso de
Lucía queda `("Clara" . 3)`.

::: solucion 4-2-09
:::

**Ambigüedades del enunciado.** La fuente no dice qué hacer con los empates. Tomás, de las pruebas,
tiene a su padre Diego y a su madre Ana, ninguno con ancestros conocidos: los dos están a la misma
distancia, y cualquiera sería «el» más lejano. El enunciado elige el lado del padre en cada persona,
y la prueba del empate espera `("Diego" . 1)`.
Tampoco dice qué es el más lejano de alguien sin ancestros; el enunciado elige a la persona misma,
con 0, para que la función tenga siempre un par que devolver.

**Lo que Verificar no ve.** Las pruebas cambian la representación del desconocido, no la de la
persona, y no ven cuántas veces se recorre cada parte del árbol.

**Otras soluciones.** La pregunta por los ancestros también se puede escribir recursiva sin
`de-ojos-azules?`, arreglando la versión que fallaba: el padre o la madre tienen ojos azules, o
tienen algún ancestro que los tiene. Y el más lejano, en una sola pasada: cada lado devuelve su más
lejano, o `#f` si es desconocido, y la persona elige entre los dos pares. La solución con la altura
calcula `generaciones-arriba` en cada persona del camino, y en un árbol que es una cadena eso
recorre la cadena muchas veces, del orden de $n^2$ pasos; la de una sola pasada visita cada persona
una vez.

::: solucion 4-2-09 en-una-pasada
:::

**Referencias.** `altura` y `llamadas-de-suma` están en el ejemplo 4-2-medir. Una función que
devuelve un dato o `#f`, como `de-mayor-generacion-o-falso`, es la de `ladrillo-de-color` del ejercicio
4-2-07.

## Ejercicio 4-2-10 — Caminos de izquierda y derecha {#ejercicio-4-2-10}

**Ejemplos primero.** Con el árbol del dibujo, el de raíz 8:

- `(subarbol-en a '())` es el árbol entero: un camino vacío no se mueve.
- `(subarbol-en a '(izq der))` baja al 3 y después al 6: es `(6 (5 () ()) ())`.
- `(subarbol-en a '(der der))` baja al 12 y después a su hijo derecho, que es el árbol vacío: el
  resultado es `()`, un árbol como cualquier otro.
- `(subarbol-en a '(der der izq))` pide el hijo izquierdo de ese árbol vacío, que no existe: error.

**A. Los casos salen de los dos datos.** Hay dos datos con forma, el árbol (vacío o nodo) y el
camino (vacío o un símbolo seguido de otro camino), así que la primera tabla tiene cuatro casillas:

| | camino vacío | camino que sigue |
|---|---|---|
| árbol vacío | el árbol vacío | error |
| nodo | el nodo | bajar al hijo que dice el primer símbolo |

Escrita tal cual, la tabla da cuatro cláusulas, con la del error escrita a mano, como en la
alternativa `cuatro-casos` de más abajo. Pero la columna del camino vacío da lo mismo en las dos
filas, el árbol que se recibió, y la casilla del error no hace falta escribirla: si el camino sigue
y el árbol está vacío, `arbol-izq` o `arbol-der` fallan solos. Quedan dos casos, los del camino. La
función sigue la forma del camino, no la del árbol: es el dato que se achica en cada llamada. Esa es
la simplificación de HtDP: mirar la tabla entera antes de escribir y juntar las casillas que dan lo
mismo.

```scheme sin-ejecutar
(cond ((null? camino) a)
      ((eq? (car camino) 'izq) (subarbol-en (arbol-izq a) (cdr camino)))
      (else (subarbol-en (arbol-der a) (cdr camino))))
```

`null?`, `car` y `cdr` sobre el camino no rompen la regla de oro: el camino es una lista, no un
árbol. Sobre el árbol, solo los selectores de la barrera.

**B. Un símbolo más.** `tomar` agrega una cláusula: guarda `(arbol-raiz a)` delante de lo que junte
el resto del camino, y el resto empieza **en el mismo nodo**. La versión intermedia que falla
sigue bajando también con `tomar`, por costumbre:

```scheme sin-ejecutar
((eq? (car camino) 'tomar)
 (cons (arbol-raiz a) (valores-tomados (arbol-izq a) (cdr camino))))   ; mal
```

Con `(der tomar tomar izq tomar)` debería dar `(12 12 10)`: guarda el 12 y baja al 10 sin que nadie
se lo pida; el segundo `tomar` guarda el 10 y baja otra vez, al hijo vacío de esa hoja, y el `izq`
siguiente falla.

**C. El bosque, sin saber cómo está hecho.** Un lugar se parece a un árbol, pero el ejercicio no
dice cómo se guarda: solo da sus seis operaciones. Los casos de `hay-camino-a-casa?` son:

- el lugar es la casa: `#t`, sin moverse;
- es un lugar sin salida (y no es la casa): `#f`;
- es un cruce: hay camino si lo hay desde la senda izquierda **o** desde la derecha.

El orden de las dos primeras preguntas importa. La versión que pregunta primero si el lugar no
tiene salida contesta `#f` cuando la casa misma está al final de un camino sin salida, que es lo
más común:

```scheme sin-ejecutar
(cond ((sin-salida? l) #f)          ; mal: la casa puede no tener salida
      ((casa? l) #t)
      (else (or (hay-camino-a-casa? (lugar-izq l))
                (hay-camino-a-casa? (lugar-der l)))))
```

`camino-a-casa` tiene los mismos casos, pero devuelve más que una respuesta: desde la casa, el
camino vacío; sin salida, `#f`; en un cruce, se busca el camino desde la izquierda, y si lo hay se
le antepone `izq`; si no, desde la derecha, con `der`. El `let` guarda el resultado para no buscar
dos veces. Un detalle de Scheme decide que esto funcione: **solo `#f` es falso**. Cuando la casa
está justo a la izquierda, el camino desde ahí es `()`, y `(if por-izq …)` lo toma como verdadero,
que es lo que corresponde. Una versión que preguntara `(null? por-izq)` para saber si falló
confundiría «la casa está acá» con «no hay camino».

::: solucion 4-2-10
:::

**Ambigüedades del enunciado.** Si hay más de una casa, o más de un camino, `camino-a-casa` da el
primero que encuentra probando por la izquierda, aunque haya otro más corto por la derecha: así lo
pide el enunciado, y las pruebas lo comprueban con un bosque de dos casas. En `subarbol-en`, un
símbolo que no es `izq` cae en el `else` y baja a la derecha; el enunciado no dice qué hacer con
él.

**Otras soluciones.** La versión de cuatro casos escribe la casilla del error con `error`, que no
es de R5RS (lo trae Hoot): el mensaje es más claro que el de `cadr`, pero la función es más larga y dice lo mismo.

::: solucion 4-2-10 cuatro-casos
:::

`camino-a-casa` también se puede escribir preguntando primero, con `hay-camino-a-casa?`, por qué
lado se llega. Se lee bien, pero recorre cada senda dos veces en cada cruce: primero para saber si
hay camino y después para armarlo.

::: solucion 4-2-10 con-hay-camino
:::

**Lo que Verificar no ve.** Las pruebas de A y B repiten algunos casos con `nil` como árbol vacío, y
las de C cambian la representación del lugar por un árbol de la barrera, con la marca como valor y
cada lugar sin salida como hoja: una función que mire el lugar con `car` o `cadr` falla con la
segunda. Lo que no se comprueba es que `subarbol-en` dé el error en el lugar justo: cualquier error
pasa la prueba.

La parte B es la primera mitad de un ejercicio de la Universidad de Alicante; la segunda, insertar
en un árbol de búsqueda devolviendo un árbol nuevo, está en la sección 4.3.

## Ejercicio 4-2-11 — Buscar sin orden {#ejercicio-4-2-11}

**Ejemplos primero.** En la agenda de las pruebas, con Lucía (431) en la raíz, Tomás (87) a la
izquierda con Irene (902) debajo, y Bruno (15) a la derecha con Ana (560) y Ramiro (233):

- `(nombre-de 431 agenda)` es `"Lucía"`: está en la raíz.
- `(nombre-de 233 agenda)` es `"Ramiro"`: hay que mirar el izquierdo entero, sin suerte, y después el
  derecho.
- `(nombre-de 100 agenda)` es `#f`: se recorre todo el árbol.

**A. Sin orden, se busca en los dos lados.** El molde «árbol» de la sección da los casos:

- el árbol vacío no tiene ninguna entrada: `#f`;
- si la entrada de la raíz tiene la clave, su nombre;
- si no, la respuesta está en el izquierdo o en el derecho.

El último caso se escribe con `or`, que hace justo lo que hace falta: devuelve el **primer valor que
no es `#f`**, no solo `#t`. Si el izquierdo da `"Irene"`, `or` da `"Irene"` y ni mira el derecho; si
da `#f`, el valor de `or` es el del derecho, sea un nombre o `#f`. Funciona porque ningún nombre es
`#f`: si lo fuera, «no está» y «está con nombre `#f`» se confundirían.

La entrada es un registro como los de la sección 4.1, guardado como valor del nodo: para llegar a la
clave hacen falta dos capas de selectores, `(entrada-clave (arbol-raiz a))`, una por cada tipo. Con
un árbol de búsqueda, ordenado por clave, alcanzaría con bajar por un solo lado: es lo que hace la
sección 4.3.

**B. Otra forma de árbol.** El árbol numérico no tiene vacío: el caso base es la hoja, que es el
número mismo. Por eso cada función pregunta primero `(rama? t)`, y en el caso de la hoja usa `t`
como número. Los casos:

- `valor-de-la-raiz`: de una rama, su valor; de una hoja, ella misma.
- `valor-del-extremo-izquierdo`: el nodo de más a la izquierda se encuentra bajando siempre por la
  izquierda. Cada rama tiene sus dos hijos, así que ese camino termina en una hoja. Las dos
  funciones de los extremos bajan por un solo lado: no combinan nada, solo siguen.
- `contiene-valor?`: en una rama, su valor o alguno de sus dos subárboles; en una hoja, comparar.

La versión intermedia que falla trata la rama como un nodo del curso y pregunta por el vacío:

```scheme sin-ejecutar
(define (valor-del-extremo-izquierdo t)
  (if (null? (rama-izq t))           ; mal: no hay árbol vacío
      (rama-valor t)
      (valor-del-extremo-izquierdo (rama-izq t))))
```

Llega a una hoja, que es un número, y le pide `(rama-izq 2)`: error. En esta representación, la
pregunta que separa los casos es «¿es una rama?», y no «¿es vacío?».

**C. Contar con una condición fija.** `cantidad-hojas-pares` sigue la forma de `cantidad-hojas`
(ejercicio 4-2-01), pero en el caso de la hoja suma 1 solo si el número es par. El valor de una
rama no cuenta, aunque sea par: en el dibujo, el 4 y el 12. El examen del que sale el ejercicio
recibía la condición como argumento («contar las hojas que cumplen un predicado»); recibir una
función como argumento es el tema del capítulo 5, y aquí la condición queda fija en `even?`.

::: solucion 4-2-11
:::

**Ambigüedades del enunciado.** Si dos entradas tuvieran la misma clave, `nombre-de` daría la que
encuentra primero en preorden: la raíz, después el izquierdo, después el derecho. El enunciado dice
que las claves son distintas, así que no pasa. La fuente del árbol numérico pide también una
segunda implementación con `define-type`, una forma de declarar tipos con variantes que R5RS no
tiene: aquí queda la de listas.

**Otras soluciones.** El libro del que sale la parte A sugiere escribir antes `contiene-clave?` y
usarla para elegir el lado. Se lee bien, pero mira cada subárbol dos veces: una para saber si la
clave está y otra para buscar el nombre. La versión con `or` hace las dos cosas en un solo
recorrido.

::: solucion 4-2-11 con-contiene
:::

**Lo que Verificar no ve.** Las pruebas repiten casos de A con `nil` como árbol vacío, y de B y C
con otra representación de la rama, `(rama 7 i d)`, con una etiqueta adelante: una función que mire
el árbol numérico con `car` o `cadr` falla. Lo que no se comprueba es la representación de la
entrada, que no cambia.

## Ejercicio 4-2-12 — La altura con acumulador {#ejercicio-4-2-12}

**Ejemplos primero.** En el árbol de la sección, el 6 está a profundidad 0, el 2 y el 9 a
profundidad 1, y el 7 y el 4 a profundidad 2. La mayor es 2, la altura. Con el acumulador:

- `(profundidad-maxima ejemplo 0)` es 2, la altura del árbol entero;
- `(profundidad-maxima (arbol-izq ejemplo) 1)` también es 2: el subárbol del 2, visto como parte del
  árbol entero, tiene su raíz a profundidad 1 y sus hojas a profundidad 2;
- `(profundidad-maxima (crea-hoja 8) 3)` es 3: una hoja a profundidad 3 no tiene nada más abajo;
- `(profundidad-maxima arbol-vacio 4)` es 3, la profundidad del padre de ese vacío.

**Qué representa el acumulador.** `p` no es un resultado parcial, como en `invertida-sobre`: es un
dato del contexto, cuánto se bajó desde la raíz del árbol entero hasta llegar a `a`. Cada llamada
recursiva baja un nivel, así que sus dos hijos reciben `(+ p 1)`. Al empezar no se bajó nada: la
llamada de `altura` pasa 0.

**El caso del vacío.** Un vacío no es un nodo y no tiene profundidad propia; devuelve la de su padre,
`(- p 1)`, que sí es un nodo. Así una hoja a profundidad `p` recibe `p` de sus dos vacíos, y su
resultado es `p`, como debe ser. Y el árbol vacío entero, con `p` igual a 0, da −1, la altura que la
sección le asigna al vacío. Los cuatro huecos son `(- p 1)`, `(+ p 1)`, `(+ p 1)` y `0`.

**Una versión intermedia que falla.** Si el vacío devuelve `p`, como en HtDP, todas las alturas
salen una más grande: la hoja da 1 y el árbol de la sección, 3. Es la otra convención, la que cuenta
nodos en lugar de aristas: HtDP mide así árboles sin valores, y su vacío tiene altura 0. Con la de
este curso, la hoja tiene altura 0, y el vacío tiene que devolver un nivel menos.

**Una traza corta.** Con la hoja del 7 como árbol entero:

$$
\begin{aligned}
&(\texttt{profundidad-maxima}\ (7\ ()\ ())\ 0) \\
&\Rightarrow (\texttt{max}\ (\texttt{profundidad-maxima}\ ()\ 1)\ (\texttt{profundidad-maxima}\ ()\ 1)) \\
&\Rightarrow (\texttt{max}\ 0\ 0) \Rightarrow 0
\end{aligned}
$$

::: solucion 4-2-12
:::

**La relación con la altura sin acumulador.** Una raíz a profundidad `p` baja todos los nodos de su
árbol `p` niveles, así que `(profundidad-maxima a p)` es siempre `(+ p (altura a))`. Con esa igualdad,
cualquiera de las dos funciones se escribe con la otra. La versión de la sección (4-2-medir) suma 1 al
subir; esta suma 1 al bajar. Las dos hacen una llamada por nodo y una por vacío.

::: solucion 4-2-12 sin-acumulador
:::

**Otras soluciones.** HtDP propone un segundo acumulador: además de `p`, la mayor profundidad `m` de
los nodos ya visitados, los que están a la izquierda de `a`. El vacío devuelve `m`, lo visto hasta
ahí; el nodo actualiza `m` con su propia profundidad, recorre el izquierdo, y lo que este devuelve es
el `m` con el que recorre el derecho. El resultado sale del último vacío visitado. Es más difícil de
leer que la primera versión y no ahorra nada: sirve para ver que un mismo problema admite varios
acumuladores, y que cada uno se describe con una frase sobre lo que guarda.

::: solucion 4-2-12 dos-acumuladores
:::

**Referencias.** `altura` está en el ejemplo de las medidas de la sección; `etiquetas-del-nivel`
(4-2-02) lleva el nivel de la raíz al revés, como un contador que baja hasta 1; `invertida-sobre`
(3.7) lleva un acumulador que sí es el resultado parcial.

## Ejercicio 4-2-13 — Completo, balanceado, con las hojas a la misma profundidad {#ejercicio-4-2-13}

**Ejemplos primero.** Cinco árboles chicos separan las tres propiedades:

| árbol | hojas al mismo nivel | completo | balanceado |
|---|---|---|---|
| `(5 (2 () ()) (8 () ()))`, una raíz con dos hojas | sí | sí | sí |
| `(5 (2 () ()) ())`, un solo hijo | sí | no | sí |
| `(5 (2 (1 () ()) ()) ())`, una cadena de tres | sí | no | no |
| `(5 (2 (1 () ()) (3 () ())) (8 () ()))`, un escalón | no | no | sí |
| `(5 (2 (1 (0 () ()) ()) ()) (8 () ()))` | no | no | no |

Las tres no son independientes. Un árbol completo cumple las otras dos: sus hojas están todas en el
último nivel, y en cada nodo los dos hijos tienen la misma altura. Por eso la tabla de clasificar no
tiene una opción «solo completo», y sus dos últimas filas son imposibles. Las otras dos sí son
independientes: la cadena tiene sus hojas (una sola) al mismo nivel y no está balanceada, y el
escalón al revés.

**A. Las hojas a la misma profundidad.** La primera idea es comparar las alturas de los dos hijos,
pero falla con un nodo de un solo hijo: `(5 (2 () ()) ())` tiene alturas 0 y −1, y su única hoja
está al mismo nivel que sí misma. El hijo vacío no es una hoja; no tiene profundidad que
comparar.

Hace falta otra pregunta: ¿a qué profundidad tienen que estar las hojas? El nodo más hondo de un
árbol es siempre una hoja (si tuviera un hijo, el hijo sería más hondo), y su profundidad es la
altura del árbol. Así que todas las hojas tienen que estar a profundidad `(altura a)`. La auxiliar
`hojas-a-profundidad?` recibe esa profundidad y la va descontando al bajar:

- el árbol vacío no tiene hojas: `#t`;
- una hoja: la profundidad que falta tiene que ser 0;
- un nodo interno: los dos hijos, con una profundidad menos.

**B. Completo, con la altura.** La guía de la cátedra sugiere una auxiliar de altura. Pensando en una
capa: un árbol no vacío es completo si sus dos hijos son completos **y tienen la misma altura**. Si
solo se mira la raíz, `(0 seis siete)`, con dos subárboles de altura 2 pero uno al que le falta un
nodo, pasa por completo; la recursión en los dos hijos lo descubre.

La guía cuenta la altura en niveles, con el árbol vacío de altura 0; la sección usa aristas, con el
vacío en −1. Para `completo?` da lo mismo: se comparan dos alturas medidas igual.

**C. Balanceado.** La misma forma que `completo?`, con otra condición en la raíz: las alturas de los
hijos difieren a lo sumo en 1, `(<= (abs (- hi hd)) 1)`. Y otra vez la versión que mira solo la
raíz falla: un árbol con dos cadenas iguales colgando, `(0 cadena cadena)`, está parejo en la raíz,
pero cada cadena está desbalanceada.

::: solucion 4-2-13
:::

**Ambigüedades del enunciado.** «Completo» no quiere decir lo mismo en todos los libros. Aquí es el
de la guía de la cátedra, que otros llaman *lleno* o *perfecto*. En L-99, y en el ejercicio 4-2-14,
«completo» es más débil: todos los niveles llenos salvo el último, que se llena de izquierda a
derecha. Y «balanceado» también varía: la definición de aquí es la de los árboles AVL; otras, como
la de L-99 (P55, «completamente balanceado»), comparan cantidades de nodos en lugar de alturas: en
cada nodo, los dos subárboles tienen casi la misma cantidad.

**El costo.** `completo?` y `balanceado?` llaman a `altura` en cada nodo que visitan, y `altura`
recorre todo el subárbol: cada nodo se recorre una vez por él mismo y otra por cada antepasado. En un
árbol completo de $n$ nodos, eso da del orden de $n \log_2 n$ pasos. Con una cadena terminan
enseguida, porque la raíz ya no cumple. La forma de contar es la de la sección 3.10.

**Otras soluciones.** Un árbol completo de altura $h$ tiene $2^{h+1} - 1$ nodos, y es el único de
esa altura con tantos: `completo?` puede contar y comparar. Con el árbol vacío también vale: altura
−1, $2^0 - 1 = 0$ nodos.

::: solucion 4-2-13 por-cantidad
:::

La segunda alternativa calcula la altura y la respuesta en un solo recorrido: una auxiliar devuelve
la altura del árbol si cumple la propiedad, o `#f` si no la cumple. Cada nodo se mira una vez, y el
`#f` de un hijo se propaga hasta arriba. Es la misma idea que en `camino-a-casa` del ejercicio
4-2-10: un valor que es una respuesta o `#f`.

::: solucion 4-2-13 en-una-pasada
:::

## Ejercicio 4-2-14 — Un árbol completo de n nodos {#ejercicio-4-2-14}

**Ejemplos primero.**

- `(arbol-completo-de 0)` es el árbol vacío, y `(arbol-completo-de 1)`, la hoja `(1 () ())`.
- `(arbol-completo-de 3)` es `(1 (2 () ()) (3 () ()))`: la raíz y sus dos hijos.
- `(arbol-completo-de 6)` es el del dibujo: los nodos 4, 5 y 6 están en el último nivel, y la
  dirección 7, a la derecha del 6, queda vacía.

**A. Construir desde la dirección.** La idea de la dirección da la recursión: el subárbol que empieza
en la dirección $k$ tiene su raíz en $k$, y sus hijos empiezan en $2k$ y en $2k + 1$. Si $k$ pasa de
$n$, ahí no hay nodo, y como los hijos de $k$ tienen direcciones todavía mayores, tampoco hay nada
debajo: el subárbol es vacío. Así, `arbol-desde-direccion` recibe $k$ y $n$ y tiene dos casos:

- $k > n$: el árbol vacío;
- si no, el nodo $k$ con los subárboles que empiezan en $2k$ y en $2k + 1$.

Y `(arbol-completo-de n)` es el que empieza en la dirección 1. A diferencia de `espejo` y de
`cuadrados-de-arbol`, que arman un árbol nuevo recorriendo otro, esta función lo arma desde un
número: la recursión no achica un dato, sino que agranda $k$ hasta pasar de $n$. Termina porque $k$ se duplica en cada nivel.

**B. Decidir con las direcciones.** Un árbol de $n$ nodos tiene $n$ direcciones distintas. Si la
mayor es $n$, las $n$ direcciones son justo 1, 2, …, $n$; si alguna falta, la mayor pasa de $n$.
Basta entonces con calcular la mayor dirección y compararla con la cantidad de nodos.
`direccion-maxima` recibe el árbol y la dirección de su raíz, como `arbol-desde-direccion`, y
devuelve el máximo entre $k$ y lo que den los dos hijos, con 0 para el vacío.

Por ejemplo, `(1 (2 () (5 () ())) (3 () ()))` tiene cuatro nodos, pero su mayor dirección es 5: le
falta la 4, el hijo izquierdo del 2.

La versión intermedia que falla compara la forma con la del 4-2-13, mirando que las hojas difieran a
lo sumo en un nivel y que no haya nodos de un solo hijo. Esa idea deja pasar
`(1 (2 () ()) (3 (6 () ()) (7 () ())))`, con el último nivel lleno por la **derecha**: tiene las
direcciones 1, 2, 3, 6 y 7, y su mayor dirección, 7, pasa de 5. La regla «de izquierda a derecha»
es la difícil de escribir con alturas, y con las direcciones sale sola.

::: solucion 4-2-14
:::

**Ambigüedades del enunciado.** En L-99, los nodos del árbol construido llevan todos el mismo
símbolo, `x`; aquí llevan su dirección, que se puede comprobar en las pruebas. Y, como en el
ejercicio 4-2-13, «completo» tiene más de un sentido: el de aquí (también llamado *casi completo*)
es el que se usa para guardar un montículo en un arreglo, donde la dirección de cada nodo es su
posición.

**Otras soluciones.** Hay un solo árbol completo por direcciones de cada tamaño: el que arma
`arbol-completo-de`. Un árbol de $n$ nodos lo es si tiene la misma forma que
`(arbol-completo-de n)`, y `misma-forma?` del ejercicio 4-2-03 lo compara sin mirar los valores. Es
la solución que sugiere L-99, y arma un árbol nuevo solo para compararlo.

::: solucion 4-2-14 por-la-forma
:::

## Ejercicio 4-2-15 — Móviles {#ejercicio-4-2-15}

**Ejemplos primero.** Con `chico`, un móvil con una pesa de 6 a largo 2 y una de 4 a largo 3, y
`grande`, que cuelga `chico` a largo 4 y una pesa de 8 a largo 5:

- `(peso-total chico)` es $6 + 4 = 10$, y `(peso-total grande)`, $10 + 8 = 18$.
- `chico` está equilibrado: $2 \cdot 6 = 3 \cdot 4 = 12$. `grande` también: arriba,
  $4 \cdot 10 = 5 \cdot 8 = 40$, y el móvil de la izquierda es `chico`.
- `(promedio-de-pesas grande)` es $18 / 3 = 6$; con pesas de 3 y 4, el promedio es `7/2`, un
  racional exacto.
- `(aligerado chico)` es `(movil (rama 2 3) (rama 3 2))`: los largos quedan, las pesas se reducen a
  la mitad.

**Tres tipos, una función para cada uno.** El dato tiene tres tipos que se nombran entre sí: un
móvil tiene dos ramas, una rama tiene una carga, y una carga es una pesa o un móvil. Cada función
sigue esa forma: `peso-total` recibe un móvil y le pide el peso a la carga de cada rama;
`peso-de-carga` recibe una carga y pregunta por la variante con `movil?`: una pesa pesa lo que dice
su número, y un móvil, su `peso-total`. Las dos funciones se llaman una a la otra, como
`en-posiciones-impares` y `en-posiciones-pares` en el ejercicio 3-2-22: son **mutuamente
recursivas**. Un móvil es un árbol binario cuyos nodos son las varillas y cuyas hojas son las pesas,
con un dato más en cada arista, el largo.

**Pensar en una capa.** Para `grande` se supone que la carga de la izquierda, `chico`, ya informa su
peso, 10, y la de la derecha, 8. El peso total es la suma; no hace falta seguir la llamada que pesa
`chico`.

**¿Equilibrado?** La definición tiene dos partes, y la función también: los momentos de las dos ramas
son iguales, **y** cada carga está equilibrada. `momento` multiplica el largo por el peso de la carga,
y `carga-equilibrada?` dice que una pesa siempre lo está y un móvil, si cumple la definición. El
`and` se detiene en la primera parte que falla.

**Una versión intermedia que falla.** Mirar solo los momentos de arriba:

```scheme sin-ejecutar
(define (equilibrado? m)
  (= (momento (movil-izq m)) (momento (movil-der m))))
```

pasa con `chico` y `grande`, y con `torcido`, que tiene $1 \cdot 10 \ne 1 \cdot 5$. Pero `tramposo`
cuelga a largo 2 un móvil de pesas 3 y 7 (peso 10), y a largo 4 una pesa de 5: arriba
$2 \cdot 10 = 4 \cdot 5$, y abajo $1 \cdot 3 \ne 1 \cdot 7$. La prueba «equilibrado arriba, pero no
el submóvil» falla: un móvil torcido por dentro cuelga derecho y se ve equilibrado desde arriba.

**El promedio.** Es el peso total dividido por la cantidad de pesas, que se cuenta con el mismo par
de funciones: una pesa cuenta 1, y un móvil, las de sus dos ramas. Con datos enteros, `/` da un
entero o un racional exacto, como `7/2`.

**Aligerado.** Un móvil nuevo con la misma forma, armado con los constructores, como `espejo` y
`cuadrados-de-arbol` en el ejemplo 4-2-espejo. Las tres funciones vuelven a seguir los tres tipos:
`aligerado` arma un móvil con las dos ramas aligeradas, `rama-aligerada` arma una rama con el mismo
largo y la carga aligerada, y `carga-aligerada` divide la pesa por 2 o aligera el móvil. Un móvil
equilibrado sigue equilibrado después: cada momento se reduce a la mitad, y la igualdad se mantiene.

**La parte B.** Es el cambio de representación que propone SICP: el constructor usa `cons` en lugar
de `list`, y desaparecen las etiquetas. `movil-b-izq` y `rama-b-largo` pasan de `cadr` a `car`, y
`movil-b-der` y `rama-b-carga`, de `caddr` a `cdr`. `movil-b?` ya no tiene etiqueta que mirar:
una carga es una pesa, un número, o un móvil, un par, así que `pair?` alcanza. Hoot escribe el móvil
`chico` como `((2 . 6) 3 . 4)`: el `cdr` del par de afuera es otro par, y se escribe sin su punto.

::: solucion 4-2-15
:::

**Cómo prueba Verificar las dos.** Las pruebas corren primero con la representación A. Después
definen otra vez los dos constructores, los cuatro selectores y `movil?` con los de la B, vuelven a
armar los móviles y repiten las preguntas. Las funciones de la parte A no cambian una letra. Una
`peso-total` que tome la rama derecha con `caddr` falla con los pares, y una `peso-de-carga` que
pregunte `(number? c)` en lugar de `(movil? c)` pasa con las dos, porque las pesas son números en
las dos: respeta la regla de oro por casualidad, porque la representación de la pesa no cambió.

**Otras soluciones.** `equilibrado?` pesa cada submóvil una vez en cada nivel de arriba: el peso de
la pesa más honda se suma tantas veces como móviles tiene encima. Una sola función puede responder
las dos preguntas: `peso-si-equilibrada` devuelve el peso de una carga equilibrada, o `#f` si no lo
está. El `and` aprovecha que un número cuenta como verdadero: si los dos pesos existen y los
momentos coinciden, su último valor es la suma, el peso del móvil. Así cada pesa se mira una sola
vez. El promedio sigue la misma idea: `peso-y-pesas` devuelve el peso y la cantidad en un par, y
recorre el móvil una vez.

::: solucion 4-2-15 en-una-pasada
:::

**Lo que quedó de cada fuente.** De la tarea 5 de CS61A (SICP 2.29): los constructores y los
selectores, el peso total, el equilibrio y el cambio de representación. De la tarea de C211, que
trae más preguntas sobre los móviles de Calder: el promedio de las pesas y el móvil aligerado. Las
otras quedan para probar como variantes:

- **Los desequilibrios:** cuántas varillas tienen momentos distintos a cada lado, con las mismas
  dos funciones que el peso (`tramposo` tiene una, `torcido` también).
- **El móvil agrandado:** con cada largo multiplicado por un número; sigue equilibrado.
- **Un móvil equilibrado para un peso dado:** por ejemplo, dos ramas del mismo largo con la mitad
  del peso en cada una, y así hacia abajo hasta una profundidad pedida.

Aligerar, agrandar y transformar las pesas de otro modo son la misma función con otra operación: el
capítulo 5 la recibe como argumento.

**Referencias.** El circuito de la sección 4.1 también era un tipo recursivo con dos variantes; la
parte B repite la idea del ejercicio 4-1-02, la misma interfaz sobre dos representaciones.

## Ejercicio 4-2-16 — Reconstruir desde dos recorridos {#ejercicio-4-2-16}

**Ejemplos primero.** El árbol de la sección tiene preorden `(6 2 7 4 9)` e inorden `(7 2 4 6 9)`.
Leídas juntas, las dos listas lo devuelven entero:

- el preorden empieza por la raíz: el 6;
- en el inorden, lo que está antes del 6, `(7 2 4)`, es el inorden del izquierdo, y lo que está
  después, `(9)`, el del derecho;
- el izquierdo tiene tres nodos, así que en el preorden, después del 6, los tres siguientes,
  `(2 7 4)`, son el preorden del izquierdo, y el resto, `(9)`, el del derecho.

Con `(2 7 4)` y `(7 2 4)` se repite la cuenta: raíz 2, izquierdo `(7)`, derecho `(4)`. Y una lista de
un elemento es una hoja.

**Los casos salen de los datos.** Las dos listas tienen siempre el mismo largo, el de los nodos del
árbol. Si están vacías, el árbol es el vacío. Si no, hay una raíz y dos subárboles, cada uno con su
propio par de recorridos, más cortos: la recursión termina.

**El diseño en cuatro pasos.**

1. **Un ejemplo:** `(reconstruido '(6 2 7 4 9) '(7 2 4 6 9))` es el árbol de la sección.
2. **La estructura:** la raíz, el 6, y dos pares de listas: `(2 7 4)` con `(7 2 4)`, y `(9)` con
   `(9)`.
3. **El resultado sobre las partes,** aceptado como dado: el subárbol `(2 (7 () ()) (4 () ()))` y la
   hoja `(9 () ())`.
4. **Cómo combinar:** `crea-arbol` con la raíz y los dos subárboles.

**Partir las listas.** `antes-de` y `despues-de` parten el inorden en la raíz; son el molde
«buscar» de la sección 3.2, que devuelve lo que recorrió o lo que queda. El largo de la parte de
la izquierda dice dónde partir el preorden, y eso es lo que hacen `primeros` y `sin-los-primeros`
sobre `(cdr pre)`, el preorden sin la raíz. `let*` nombra las partes en orden, porque cada una usa la
anterior. `car`, `cdr` y `null?` aparecen solo sobre las listas de recorridos: la regla de oro habla
de los árboles, y el árbol se arma solo con `crea-arbol` y `arbol-vacio`.

**Una versión intermedia que falla.** Partir el preorden en la mitad, como si los dos subárboles
tuvieran el mismo tamaño, funciona cuando los dos tienen la misma cantidad de nodos, como en el árbol
lleno de siete, y falla con los demás: con
`(1 2 3)` y `(3 2 1)`, el izquierdo tiene dos nodos y el derecho ninguno. Y devolver `'()` en lugar
de `arbol-vacio` pasa las pruebas con listas, pero las tres que empiezan «con nil» fallan: el árbol
`(1 nil (2 nil nil))` sale `(1 () (2 () ()))`.

::: solucion 4-2-16
:::

**Por qué hacen falta valores distintos.** Si un valor se repite, el inorden no dice cuál de sus
apariciones es la raíz. Con preorden `(1 1)` e inorden `(1 1)`, la raíz es un 1 y el otro 1 puede
ser su hijo izquierdo o el derecho: los dos árboles tienen los mismos dos recorridos. Con valores
distintos, en cambio, cada paso de la construcción es forzado, y por eso el árbol es único: es una
demostración por inducción en la cantidad de nodos, como las del capítulo 6.

**¿Y con otros dos recorridos?** El inorden y el posorden también alcanzan: la raíz es el
**último** del posorden. El preorden y el posorden no: la cadena `1 → 2` con el 2 a la izquierda y la
que lo tiene a la derecha dan `(1 2)` y `(2 1)` en los dos casos. Lo que el inorden aporta es dónde
termina el izquierdo y empieza el derecho.

**Ambigüedades del enunciado.** Si las dos listas no son los recorridos de un mismo árbol (tienen
otros valores, o un orden imposible), la función devuelve un árbol cualquiera o da un error: el
enunciado supone datos válidos.

**Otras soluciones.** Partir el preorden obliga a contar y a copiar. La alternativa no lo parte:
`arbol-y-sobrante` arma el árbol cuyo inorden es `in` tomando valores del principio del preorden, y
devuelve, junto con el árbol, la parte del preorden que no usó. El izquierdo se arma primero y deja
como sobrante justo el preorden del derecho, que se arma con eso; lo que sobre después es para el
que llamó. El par `(árbol . sobrante)` es la misma idea que `preorden-sobre` del ejemplo 4-2-recorridos,
al revés: allí el parámetro extra junta una lista, aquí la función la consume.

::: solucion 4-2-16 consumiendo-el-preorden
:::

**Cuánto cuesta.** En cada nodo, `antes-de`, `despues-de` y `length` recorren el inorden del
subárbol. En un árbol casi lleno eso suma unas $n \log n$ operaciones; en una cadena, unas $n^2/2$,
como la reversa ingenua de la sección 3.10.

**Referencias.** Los recorridos están en el ejemplo 4-2-recorridos; `primeros` y `sin-los-primeros`, en
el ejercicio 3-2-08. En un árbol de búsqueda, el de la sección 4.3, el inorden es el preorden
ordenado de menor a mayor: el preorden solo ya alcanza.

## Ejercicio 4-2-17 — Inorden sin concatenar {#ejercicio-4-2-17}

**Ejemplos primero.** Con el árbol de la sección, cuyo inorden es `(7 2 4 6 9)`:

- `(inorden-sobre ejemplo '(fin))` es `(7 2 4 6 9 fin)`;
- `(inorden-sobre ejemplo '())` es `(7 2 4 6 9)`, el inorden mismo: por eso `inorden` es
  `(inorden-sobre a '())`;
- `(inorden-sobre arbol-vacio '(a b))` es `(a b)`: un árbol vacío no agrega nada;
- `(inorden-sobre (crea-hoja 5) '(6 7))` es `(5 6 7)`.

**Construir de atrás para adelante.** Con `cons` una lista crece por adelante, así que lo que va al
final se arma primero. El inorden de un nodo, delante de `resto`, termina con el inorden del derecho:

1. se pone el inorden del **derecho** delante de `resto`: `(inorden-sobre (arbol-der a) resto)`;
2. se pone la **raíz** delante de eso, con `cons`;
3. se pone el inorden del **izquierdo** delante de todo lo anterior: otra llamada a
   `inorden-sobre`, con esa lista como su `resto`.

El vacío devuelve `resto` sin tocarlo. Es la misma plantilla que `preorden-sobre`; solo cambia
dónde se pone la raíz: en el preorden, delante del izquierdo; en el inorden, entre los dos.

**Pensar en una capa.** En el árbol de la sección, con `resto` igual a `(fin)`, se supone que el
derecho ya da `(9 fin)`. La raíz delante: `(6 9 fin)`. Y el izquierdo, el subárbol del 2, sobre esa
lista, da `(7 2 4 6 9 fin)`.

**Una traza corta.** Con el árbol `(2 (1 () ()) (3 () ()))` y `resto` vacío:

```scheme sin-ejecutar
(inorden-sobre (2 (1 () ()) (3 () ())) ())
= (inorden-sobre (1 () ()) (cons 2 (inorden-sobre (3 () ()) ())))
= (inorden-sobre (1 () ()) (cons 2 (3)))
= (inorden-sobre (1 () ()) (2 3))
= (1 2 3)
```

Cada hoja hace lo mismo en pequeño: `(inorden-sobre (3 () ()) ())` pone el derecho vacío sobre `()`,
el 3 delante, y el izquierdo vacío sobre `(3)`.

**Una versión intermedia que falla.** Si se recorre en el orden de lectura, primero el izquierdo:

```scheme sin-ejecutar
(define (inorden-sobre a resto)
  (if (arbol-vacio? a)
      resto
      (inorden-sobre (arbol-der a)
                     (cons (arbol-raiz a)
                           (inorden-sobre (arbol-izq a) resto)))))
```

el árbol de la traza da `(3 2 1)`: cada valor visitado queda **delante** de los anteriores, como en
`invertida-sobre`, y la lista sale al revés. La primera prueba falla con `(9 6 4 2 7 fin)`. Esta
versión no es inútil: es el inorden invertido, de mayor a menor en un árbol de búsqueda, que pide el
ejercicio 4-2-26.

**Lo que Verificar no ve.** Las pruebas comparan la lista que resulta: una `inorden-sobre` escrita
con `append`, como `(append (inorden a) resto)`, también pasa. Que no haya ningún `append` ni
`concatenada` lo controla quien resuelve.

**Por qué importa.** Cada `append` copia su primera lista. En el `inorden` de la sección, cada nodo
copia el inorden de su izquierdo; en una cadena de $n$ nodos que baja hacia la izquierda, eso suma
$0 + 1 + \cdots + (n - 1)$ pares copiados, del orden de $n^2$. `inorden-sobre` hace exactamente un
`cons` por nodo: $n$ pares para $n$ nodos, sea cual sea la forma del árbol.

::: solucion 4-2-17
:::

**Otras soluciones.** La versión que falla se puede aprovechar: recorre en el orden de lectura y
deja la lista al revés, y `invertida-sobre`, del ejercicio 3-7-01, la da vuelta delante de `resto`.
Hace el doble de `cons`, pero cada paso se lee en el orden natural.

::: solucion 4-2-17 al-reves
:::

**Referencias.** `preorden-sobre` está en el ejemplo de los recorridos de la sección; `invertida` e
`invertida-sobre` son del ejercicio 3-7-01; el costo de `append` se midió en la sección 3.10.

## Ejercicio 4-2-18 — Listado con sangría {#ejercicio-4-2-18}

**Ejemplos primero.** Con el árbol del texto, el de raíz 6, `(listado ejemplo)` es

```scheme sin-ejecutar
((0 6) (1 2) (2 7) (3 vacio) (3 vacio) (2 4) (3 vacio) (3 vacio)
 (1 9) (2 vacio) (2 vacio))
```

y sus renglones, uno debajo del otro, muestran el árbol acostado:

```text
6
  2
    7
      vacío
      vacío
    4
      vacío
      vacío
  9
    vacío
    vacío
```

Cada hoja aparece con sus dos árboles vacíos, un nivel más adentro. El listado tiene una línea por
cada llamada de `suma-de-arbol`: once, las que contaba `llamadas-de-suma` en el ejemplo de la
sección.

**A. Un dato más que el preorden.** El orden es el de `preorden`: la raíz, el izquierdo, el derecho.
Pero cada línea necesita la profundidad del nodo, y el nodo no la sabe: depende de dónde esté
colgado. Pensando en una capa, si la raíz de un árbol está a profundidad $p$, las raíces de sus
hijos están a $p + 1$. Por eso hace falta una auxiliar con un parámetro más, `listado-desde a p`, y
`listado` la llama con 0. Los casos:

- el árbol vacío: una sola línea, `(p vacio)`;
- un nodo: su línea, `(p valor)`, delante de las líneas del izquierdo y del derecho, las dos con
  profundidad $p + 1$.

La versión intermedia que falla es la que copia `preorden` tal cual, con `'()` para el árbol vacío:
da bien los nodos, pero pierde las líneas `vacio`, y con ellas se pierde la forma. En el listado de
`(1 () (3 () ()))` y en el de `(1 (3 () ()) ())` solo `(1 vacio)` dice de qué lado cuelga el 3.

**B. Un selector fijo.** `listado-de-titulos` es la misma función con `(libro-titulo (arbol-raiz a))`
en lugar de `(arbol-raiz a)`: dos capas de selectores, una por cada tipo. El libro del que sale el
ejercicio escribe una sola función que recibe el selector como argumento; recibir funciones como
argumento es el tema del capítulo 5, y aquí cada listado tiene su función, con el selector fijo. Las
dos funciones casi iguales son el síntoma que el capítulo 5 cura.

**C. De líneas a cadenas.** `renglones` es una recursión sobre una lista, como las del capítulo 3,
con una auxiliar para cada línea. `renglon` arma la sangría con `make-string`, que da una cadena de
$n$ veces el mismo carácter, y la pega con el valor, pasado a cadena con `number->string`.
Una línea es una lista de dos elementos, no un árbol: leerla con `car` y `cadr` no rompe la regla de
oro.

::: solucion 4-2-18
:::

**Ambigüedades del enunciado.** Si un árbol tiene el símbolo `vacio` como valor, su línea no se
distingue de la de un árbol vacío; en un árbol de números o de libros no pasa. El libro muestra
también, en cada renglón, un dato propio de los árboles rojinegros, su rango; aquí los árboles no lo
tienen, y queda fuera. Y el libro escribe los renglones en la pantalla; aquí la función devuelve las
cadenas, y mostrarlas queda para cuando el curso use la salida, en la Parte II.

**Otras soluciones.** Como `preorden-sobre` del texto, el listado se puede armar sin `append`: la
auxiliar recibe además el resto, la lista que va detrás, y lista primero el derecho sobre el resto y
después el izquierdo sobre lo que quedó.

::: solucion 4-2-18 sobre
:::

**Lo que Verificar no ve.** Las pruebas repiten el listado con `nil` como árbol vacío: una función
que pregunte `null?` no reconoce los vacíos y falla. Que la línea de un árbol vacío diga `vacio`, y
no `nil` ni `()`, también se comprueba.

## Ejercicio 4-2-19 — El cuadro de un torneo {#ejercicio-4-2-19}

**Ejemplos primero.**

- `(en-posiciones-impares '(a b c d e))` es `(a c e)`, y `(en-posiciones-pares '(a b c d e))`,
  `(b d)`.
- `(cuadro '(a b))` es `(partido (a () ()) (b () ()))`: la final, y nada más.
- `(cuadro '(a b c d))` reparte `(a c)` a la izquierda y `(b d)` a la derecha, y cada mitad es un
  partido: `a` juega con `c`, `b` con `d`, y los ganadores, la final.
- `(primera-ronda (cuadro '(a b c d e f g h)))` es `((a e) (c g) (b f) (d h))`: el primero juega con
  el quinto, y el primero y el segundo están en mitades distintas.

**A. Dos funciones que se llaman entre sí.** Las posiciones de `(cdr l)` están corridas en uno
respecto de las de `l`: el segundo de `l` es el primero de su `cdr`. Por eso los de las posiciones
impares de `l` son el primero y los de las posiciones **pares** del resto, y los de las posiciones
pares de `l` son los de las **impares** del resto. Cada definición usa a la otra, y las dos
terminan con la lista vacía. Es la recursión mutua de la solución del ejercicio 3-2-22.

**B. El cuadro.** Los casos salen de la lista: un solo equipo es una hoja, y una lista más larga se
parte en dos, cada mitad es un cuadro, y un partido las junta. Es recursión **generativa**, como el
ordenamiento por mezcla de la sección 3.6: la llamada no recibe el `cdr`, sino una lista armada para
la ocasión, más corta que la original. La pregunta por el caso base mira `(cdr equipos)`, porque la
lista tiene al menos un equipo.

**Pensar en una capa.** Para `(a b c d e f g h)` se supone que `(cuadro '(a c e g))` ya es el cuadro
de la mitad de arriba, con `a` y `c` en lados distintos, y lo mismo con `(b d f h)`. El partido de
arriba los junta: `a` y `b` solo se encuentran en la final, `a` y `c` en la semifinal.

**Un pase libre.** Con tres equipos, las mitades son `(a c)` y `(b)`: el cuadro de `(b)` es una hoja,
y `b` llega a la final sin jugar. Con seis, pasan libres `c` y `d`, los segundos de cada mitad. Con
una potencia de 2 no pasa nadie libre: cada partido reparte la lista en dos mitades iguales.

**C. La primera ronda.** El cuadro nunca tiene un vacío como hijo de un partido, así que la plantilla
pregunta por las hojas en lugar de por el vacío. Una hoja no es un partido: nada. Un nodo cuyos dos
hijos son hojas es un partido que se puede jugar: la lista con ese partido. Cualquier otro nodo junta
los partidos listos de sus dos lados, con `append`, en orden.

**Una versión intermedia que falla.** Una `primera-ronda` que pregunta primero
`(arbol-vacio? c)` y después pide los hijos de los hijos funciona con potencias de 2; con tres equipos
llega a `(hoja? (arbol-izq b))`, el izquierdo de la hoja `b`, que es el vacío, y `hoja?` le pide su
izquierdo al vacío: un error. El orden de las preguntas importa, como en `cantidad-hojas`.

::: solucion 4-2-19
:::

**Ambigüedades del enunciado.** «La primera ronda» se definió como los partidos que se pueden jugar
ya. Con cinco equipos, `(b d)` es uno de ellos aunque esté a un paso de la final: en el cuadro, `b` y
`d` no esperan a nadie. Otra definición posible, los partidos del nivel más bajo, daría solo `(a e)`.
La lista vacía no es un torneo: `(cuadro '())` da un error, al pedir `(cdr '())`.

**Otras soluciones.** Las dos funciones de la parte A recorren la lista dos veces, y la
`repartidas` del ejercicio 3-2-22 llamaba a las dos. Esta `repartidas` devuelve las dos listas en
un solo recorrido: las de `(cdr l)` ya están, y solo hay que agregar el primero a la de los pares
del resto, que pasa a ser la de los impares, y cambiarlas de lugar. Es la misma recursión mutua,
escrita como una sola función que devuelve las dos respuestas.

::: solucion 4-2-19 en-una-pasada
:::

**El resto de la fuente.** La tarea original simula además los resultados al azar. En un curso sin
efectos se hace con `aleatorio` de la biblioteca, pasando la semilla de partido en partido: cada
partido devuelve su ganador **y** la semilla siguiente, en un par, y el de arriba usa la semilla que
dejó el de la izquierda para jugar el de la derecha. Queda como variante para probar.

**Referencias.** La recursión mutua y `repartidas` vienen del ejercicio 3-2-22; el reparto en dos y la
recursión generativa, del ordenamiento por mezcla de la sección 3.6.

## Ejercicio 4-2-20 — El árbol de menor peso {#ejercicio-4-2-20}

**Ejemplos primero.** Con las mismas cuatro pesas, 2, 3, 5 y 7, en tres árboles distintos:

| Árbol | Profundidades | Peso |
|---|---|---|
| `parejo`: las cuatro hojas a profundidad 2 | 2, 2, 2, 2 | $2 \cdot (2 + 3 + 5 + 7) = 34$ |
| `escalera`: el 7 arriba, después el 5, abajo el 2 y el 3 | 1, 2, 3, 3 | $7 + 10 + 6 + 9 = 32$ |
| `al-reves`: el 2 arriba, después el 3, abajo el 5 y el 7 | 1, 2, 3, 3 | $2 + 6 + 15 + 21 = 44$ |

`(arbol-de-menor-peso (list parejo escalera al-reves))` es `escalera`. Una hoja sola pesa 0: su
profundidad es 0.

**La profundidad viaja hacia abajo.** La profundidad de una hoja no es una propiedad de la hoja,
sino del lugar del árbol donde está, y el subárbol solo no la conoce. Por eso el peso no se calcula
con la plantilla tal cual: hace falta un auxiliar, `peso-desde`, que recibe además la profundidad a
la que está la raíz del subárbol. Cada llamada recursiva le pasa a sus hijos una más. La función
pedida empieza en la raíz, a profundidad 0. Es un acumulador que baja, como el nivel en
`etiquetas-del-nivel` (que cuenta hacia abajo hasta 1) y la profundidad del ejercicio 4-2-12.

**Los casos salen de los datos.** Tres, como en `cantidad-hojas`: el vacío pesa 0; una hoja, su peso
por la profundidad; un nodo interno, la suma de sus dos lados, cada uno una arista más abajo. El
valor del nodo interno no se usa: la prueba «el valor de los nodos internos no cuenta» pone un 100
en la raíz.

**El de menor peso.** Es el molde «máximo» de la sección 3.4 con la comparación cambiada: una lista
de un árbol tiene su único árbol como el menor; en una más larga, se compara el primero con el
menor del resto. `<=` deja al primero cuando empatan, como pide el enunciado.

**Una versión intermedia que falla.** Comparar con `<` en lugar de `<=` devuelve el **último** de los
empatados: `escalera-espejada`, el espejo de `escalera`, pesa lo mismo, 32, y la prueba del empate
espera el primero. Y un `peso-de-arbol` que suma los pesos sin la profundidad, como
`suma-de-arbol`, da 17 en los tres árboles: no distingue ninguno.

::: solucion 4-2-20
:::

**Para qué sirve este peso.** Si cada hoja es una letra, su peso la cantidad de veces que aparece en
un texto, y su profundidad la cantidad de bits de su código (izquierda 0, derecha 1), el peso del
árbol es la cantidad de bits del texto codificado. El árbol de menor peso posible para unas pesas
dadas es el que arman los códigos de Huffman, del ejercicio 4-2-25: `escalera` es el de las pesas 2,
3, 5 y 7.

**Ambigüedades del enunciado.** La fuente pide al menos dos hojas; con una sola, el peso es 0, y la
función lo acepta igual. Un nodo interno con un solo hijo no es un árbol de pesos en la fuente, pero
la plantilla lo trata sin pedir nada: su vacío pesa 0.

**Otras soluciones.** El peso también se cuenta de arriba hacia abajo sin pasar la profundidad: una
hoja a profundidad 3 tiene tres nodos internos encima, y suma su peso una vez por cada uno. Así que
el peso de un árbol es la suma de las pesas que cuelgan de cada nodo interno, y en cada nodo, todas
las de sus hojas más el peso de sus dos subárboles. Es más corta, pero `suma-de-hojas` recorre cada
subárbol otra vez. La alternativa elige además el menor con un acumulador, `menor-entre`, que lleva
el mejor árbol y su peso: cada árbol se pesa una vez, mientras que la solución vuelve a pesar el
menor del resto en cada comparación.

::: solucion 4-2-20 por-subarboles
:::

**Referencias.** El molde «máximo» viene de la sección 3.4; el acumulador que baja, de
`etiquetas-del-nivel` (ejercicio 4-2-02). El árbol con pesos vuelve en los códigos de Huffman, el
ejercicio 4-2-25.

## Ejercicio 4-2-21 — Disposición en el plano {#ejercicio-4-2-21}

**Ejemplos primero.** Se usa un árbol de ocho nodos con huecos, `irregular`, cuyo inorden es
`(1 3 4 6 8 10 13 14)`:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  n8 [label="8"]
  n3 [label="3"]
  n10 [label="10"]
  n1 [label="1"]
  n6 [label="6"]
  v10 [style=invis]
  n14 [label="14"]
  n4 [label="4"]
  v6 [style=invis]
  n13 [label="13"]
  v14 [style=invis]
  n8 -> n3
  n8 -> n10
  n3 -> n1
  n3 -> n6
  n10 -> v10 [style=invis]
  n10 -> n14
  n6 -> n4
  n6 -> v6 [style=invis]
  n14 -> n13
  n14 -> v14 [style=invis]
}
```

- La $y$ es la misma en las dos disposiciones: 1 para el 8; 2 para el 3 y el 10; 3 para el 1, el 6 y
  el 14; 4 para el 4 y el 13.
- Por inorden, la $x$ es el lugar en esa lista: el 1 va en 1, el 3 en 2, …, el 14 en 8. La raíz va
  en 5, porque su izquierdo tiene cuatro nodos.
- Espaciada, el árbol tiene altura 3: la raíz está a distancia 4 de sus hijos, los del nivel 2 a
  distancia 2 de los suyos, y los del nivel 3, a distancia 1. El primer nodo de la izquierda es el 1,
  en $x = 1$; el 3 está 2 más a la derecha, en 3, y el 8, 4 más allá, en 7. Desde ahí, el 10 va en
  $7 + 4 = 11$, el 14 en 13, el 13 en 12, el 6 en 5 y el 4 en 4.

Por inorden (cada columna tiene un solo nodo):

```dot
digraph {
  layout=neato
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  n8 [label="8", pos="2.5,-0.7!"]
  n3 [label="3", pos="1.0,-1.4!"]
  n10 [label="10", pos="3.0,-1.4!"]
  n1 [label="1", pos="0.5,-2.1!"]
  n6 [label="6", pos="2.0,-2.1!"]
  n14 [label="14", pos="4.0,-2.1!"]
  n4 [label="4", pos="1.5,-2.8!"]
  n13 [label="13", pos="3.5,-2.8!"]
  n8 -> n3
  n8 -> n10
  n3 -> n1
  n3 -> n6
  n10 -> n14
  n6 -> n4
  n14 -> n13
}
```

Espaciada (cada nodo, en el medio de sus dos hijos posibles):

```dot
digraph {
  layout=neato
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  n8 [label="8", pos="2.8,-0.7!"]
  n3 [label="3", pos="1.2,-1.4!"]
  n10 [label="10", pos="4.4,-1.4!"]
  n1 [label="1", pos="0.4,-2.1!"]
  n6 [label="6", pos="2.0,-2.1!"]
  n14 [label="14", pos="5.2,-2.1!"]
  n4 [label="4", pos="1.6,-2.8!"]
  n13 [label="13", pos="4.8,-2.8!"]
  n8 -> n3
  n8 -> n10
  n3 -> n1
  n3 -> n6
  n10 -> n14
  n6 -> n4
  n14 -> n13
}
```

**Una ambigüedad: dónde empieza $y$.** El capítulo dice que la raíz tiene profundidad 0, pero aquí
la raíz va en $y = 1$, como en los problemas de L-99 en que se basa el ejercicio. Así las dos
coordenadas empiezan en 1.

**A. Por inorden: generalizar.** La $x$ de un nodo no se puede calcular mirando solo su subárbol: el
4 es el tercero del inorden de todo el árbol, pero el primero del inorden de su propio subárbol. Lo
que le falta saber a cada llamada es **desde qué posición** empieza a numerar, y la profundidad de su
raíz. `ubicado-por-inorden` recibe las dos cosas, `x0` e `y`:

- el vacío no tiene nodos, y da `arbol-vacio`;
- en un nodo, antes que la raíz van todos los nodos del izquierdo: la raíz está en
  `x0 + (cantidad-nodos (arbol-izq a))`;
- el izquierdo empieza a numerar en `x0`, y el derecho, en la posición siguiente a la de la raíz;
  los dos, un nivel más abajo.

`disposicion-por-inorden` empieza en `(ubicado-por-inorden a 1 1)`. Es la idea de dar un parámetro
más a la función, como `etiquetas-del-nivel` (4-2-02) lleva el nivel.

**Una versión intermedia que falla.** Sin el parámetro `x0`, la raíz se pone en
`1 + (cantidad-nodos (arbol-izq a))` y los dos hijos se ubican cada uno por su cuenta:

```scheme sin-ejecutar
(define (ubicado-por-inorden a y)
  (if (arbol-vacio? a)
      arbol-vacio
      (crea-arbol (crea-ubicado (arbol-raiz a) (+ 1 (cantidad-nodos (arbol-izq a))) y)
                  (ubicado-por-inorden (arbol-izq a) (+ y 1))
                  (ubicado-por-inorden (arbol-der a) (+ y 1)))))
```

En el árbol de la sección, el 4 queda en $x = 1$, en el mismo lugar que el 7, y el 9 también va en
1: cada subárbol vuelve a contar desde 1, como si estuviera solo. La prueba «por inorden: el árbol
de la sección» lo encuentra.

**B. Espaciada: la distancia de cada nivel.** La distancia de un nodo a sus hijos es 1 cuando los
hijos están en el nivel más hondo; un nivel más arriba, 2; y así: en un árbol de altura $h$, la raíz
está a distancia $2^{h-1}$ de los suyos, y cada nivel hacia abajo, a la mitad. En `irregular`,
$h = 3$: 4, 2 y 1.
`ubicado-espaciado` recibe la $x$ de la raíz y esa distancia `d`, pone a los hijos en $x - d$ y
$x + d$, y les pasa la mitad. `quotient` mantiene los números enteros: en el nivel más hondo,
`(quotient 1 2)` es 0, pero los nodos de ese nivel no tienen hijos y el 0 no se usa.

**Dónde va la raíz.** Falta la $x$ de la raíz, que depende de qué tan a la izquierda llega el árbol.
El nodo de más a la izquierda es el último de la rama de los hijos izquierdos: todo lo que cuelga del
derecho de un nodo queda a la derecha de él, porque las distancias, que se achican a la mitad, suman
menos que la distancia al hijo. `corrimiento-izquierdo` suma las distancias por esa rama: en
`irregular`, $4 + 2 = 6$, y la raíz va en $1 + 6 = 7$.

::: solucion 4-2-21
:::

**Con `nil`.** Las tres últimas pruebas redefinen el vacío. `crea-ubicado` arma solo el valor del
nodo, que no es un árbol, y el árbol se arma con `crea-arbol`: las dos disposiciones pasan con `nil`
si nunca preguntan `null?` por un árbol.

**Cuánto cuesta.** `disposicion-por-inorden` llama a `cantidad-nodos` en cada nodo, y cada nodo se
cuenta una vez por cada antepasado del que está a la izquierda. En un árbol de $n$ nodos y altura
$h$, son a lo sumo unos $n \cdot h$ pasos: en un árbol casi lleno, $n \log n$; en una cadena hacia la
izquierda, del orden de $n^2$, como la reversa con `append` de la sección 3.10.

**Otras soluciones.** Para contar cada nodo una sola vez, la función devuelve, además del árbol, la
posición que le toca al nodo que sigue en el inorden: un par `(arbol . siguiente)`. El izquierdo
empieza en `x0` y dice dónde quedó la cuenta; esa es la $x$ de la raíz, y el derecho empieza en la
siguiente. El par es un dato de la función, no un árbol, y por eso se lee con `car` y `cdr`. La
disposición espaciada, en esta versión, pone primero la raíz en $x = 0$ y después corre todo el árbol
para que el nodo de más a la izquierda quede en 1: `menor-x` lo busca bajando por la rama izquierda
del árbol ya ubicado, y `corrido` arma el árbol con cada $x$ sumada.

::: solucion 4-2-21 con-pares
:::

**Referencias.** La sección 4.3 vuelve sobre el inorden: en un árbol de búsqueda, la $x$ de la
disposición por inorden ordena los valores de izquierda a derecha. El ejercicio 4-2-22 aprieta la
disposición espaciada todo lo posible.

## Ejercicio 4-2-22 — Disposición compacta {#ejercicio-4-2-22}

**Ejemplos primero.** Con dos hojas como hijos, la distancia es 1: los hijos quedan en $-1$ y $+1$
respecto del padre, a distancia 2 entre sí. Con un árbol lleno de siete nodos, la raíz no puede
poner a sus hijos a distancia 1: el 3, hijo derecho del 2, quedaría en $-1 + 1 = 0$, en el mismo
lugar que el 5, hijo izquierdo del 6. Con distancia 2, el 3 queda en $-1$ y el 5 en $+1$, y los nietos
ocupan las columnas 1, 3, 5 y 7 una vez corrido todo. En `irregular`, el árbol de 4-2-21, la
distancia de la raíz vuelve a ser 1, porque los dos subárboles tienen huecos que se encajan:

```dot
digraph {
  layout=neato
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  n8 [label="8", pos="1.8,-0.7!"]
  n3 [label="3", pos="1.2,-1.4!"]
  n10 [label="10", pos="2.4,-1.4!"]
  n1 [label="1", pos="0.6,-2.1!"]
  n6 [label="6", pos="1.8,-2.1!"]
  n14 [label="14", pos="3.0,-2.1!"]
  n4 [label="4", pos="1.2,-2.8!"]
  n13 [label="13", pos="2.4,-2.8!"]
  n8 -> n3
  n8 -> n10
  n3 -> n1
  n3 -> n6
  n10 -> n14
  n6 -> n4
  n14 -> n13
}
```

Ocupa cinco columnas, contra las ocho de la disposición por inorden y las trece de la espaciada.

**Por qué hace falta el contorno.** La distancia de un nodo a sus hijos depende de cómo quedaron
dibujados sus dos subárboles, y no alcanza con sus alturas: hay que saber, nivel por nivel, hasta
dónde llega cada uno hacia el otro. Eso es el contorno: para cada nivel, el borde izquierdo y el
derecho, medidos desde la raíz del subárbol. El ejercicio se arma de abajo hacia arriba: primero
la distancia a partir de dos contornos (A), después el contorno de un árbol, que la usa (B), y al
final la disposición (C).

**A. La separación.** Si los hijos van en $-s$ y $+s$, en un nivel que tienen los dos subárboles
el nodo de más a la derecha del izquierdo queda en $der_i - s$, y el de más a la izquierda del
derecho, en $izq_d + s$. Que el primero quede por lo menos 1 a la izquierda del segundo es

$$
izq_d + s - (der_i - s) \ge 1, \quad \text{es decir,} \quad 2s > der_i - izq_d .
$$

Con $m$ la mayor diferencia $der_i - izq_d$ entre los niveles comunes, o 0 si no hay ninguno o si
todas son negativas, el menor $s$ entero que cumple $2s > m$ es `(+ 1 (quotient m 2))`: para $m = 0$
da 1, para $m = 2$ da 2, para $m = 3$ da 2 ($2 \cdot 2 = 4 > 3$), para $m = 4$ da 3.
`mayor-diferencia` recorre los dos contornos a la vez y termina en cuanto uno se acaba: un nivel que
tiene uno solo de los subárboles no puede chocar con nada. Su caso base, 0, es también el piso que
pide el enunciado.

**B. El contorno.** El vacío no tiene niveles: `()`. Un nodo tiene su propio nivel, `(0 . 0)`, y
debajo, los contornos de sus hijos corridos en $-s$ y $+s$ (`desplazado`) y juntados nivel por
nivel (`contornos-juntados`). En un nivel que tienen los dos, el borde izquierdo es el del
izquierdo y el derecho, el del derecho: la separación garantiza que no se cruzan. En los niveles
que tiene uno solo, queda el suyo. Para el árbol de la sección:

| subárbol | contorno |
|---|---|
| 7, 4, 9 (hojas) | `((0 . 0))` |
| 2 | $s = 1$: `((0 . 0) (-1 . 1))` |
| 6 | $m = 0$, $s = 1$: `((0 . 0) (-1 . 1) (-2 . 0))` |

El último nivel es el del 7 y el 4, que cuelgan del 2, corrido en $-1$: de $-2$ a $0$.

**C. La disposición.** De arriba hacia abajo, como `ubicado-espaciado` de 4-2-21, pero con la
distancia de cada nodo calculada con los contornos de sus hijos. La raíz va en
$1 - (\text{menor borde izquierdo del contorno})$: en el árbol de la sección, $1 - (-2) = 3$.

Un contorno es una lista de pares de números, no un árbol: se lee con `car` y `cdr`. La regla de oro
vale para el árbol, que se sigue leyendo solo con la barrera.

**Una versión intermedia que falla.** Si solo se miran las raíces de los dos subárboles, la
distancia es siempre 1:

```scheme sin-ejecutar
(define (separacion ci cd)
  1)
```

Pasa las pruebas con dos hojas, con un solo hijo y con la cadena, pero en el árbol lleno pone el 3 y
el 5 en el mismo lugar. La prueba «separación: dos árboles de tres nodos» lo encuentra.

::: solucion 4-2-22
:::

**Cuánto cuesta.** `contorno` hace un trabajo proporcional a la altura en cada nodo (correr y juntar
listas de un par por nivel), y `ubicado-compacto` lo vuelve a pedir para los hijos de cada nodo: cada
subárbol se mide una vez por cada antepasado. Con $n$ nodos y altura $h$, del orden de $n \cdot h^2$.

**Otras soluciones.** Las separaciones se pueden calcular una sola vez, de abajo hacia arriba, y
guardarlas en el árbol. `con-separaciones` devuelve un par: el árbol con el valor de cada nodo
acompañado de su separación, `(valor . s)`, y el contorno. Después, `ubicado-con-separaciones` baja
leyendo la separación guardada en cada nodo, sin medir nada. Son dos pasadas, y el costo baja a
$n \cdot h$. Es la técnica de los lenguajes perezosos, como Haskell, que escriben la disposición
compacta en una sola pasada aparente: la $x$ de la raíz se usa antes de calcularse, y la evaluación
perezosa la resuelve; el capítulo 6 trata esa evaluación.

::: solucion 4-2-22 una-pasada
:::

**Referencias.** El contorno es la idea del algoritmo clásico de Reingold y Tilford (1981) para
dibujar árboles ordenados, que además centra cada nodo entre hijos de distinto tamaño. El ejercicio
4-2-21 tiene las otras dos disposiciones, y `etiquetas-del-nivel` (4-2-02) recorre un árbol nivel
por nivel, como el contorno.

## Ejercicio 4-2-23 — Un conjunto que también es un árbol {#ejercicio-4-2-23}

**Dos lecturas de una lista.** `agregado` y `arbol?` no saben nada uno del otro. El conjunto mira
qué elementos tiene la lista, sin importarle el orden ni qué es cada uno; el árbol mira cuántos
elementos tiene y qué hay en el segundo y el tercer lugar, sin importarle si se repiten. Una lista es
las dos cosas cuando cumple las dos condiciones a la vez:

- **como árbol**, es `()` o tiene exactamente tres elementos, y el segundo y el tercero son árboles;
- **como conjunto**, sus elementos son distintos según `equal?`, que es lo que asegura `agregado`.

**Las filas de predecir.** Tres números nunca forman un árbol, porque un número no es un árbol. El
conjunto vacío sí lo es: es la misma lista vacía. Dos subárboles iguales no caben en un conjunto: el
segundo `()`, o la segunda hoja `(2 () ())`, ya pertenece cuando se lo quiere agregar, y la lista
queda con dos elementos. Y el orden importa para el árbol aunque no importe para el conjunto:
`(4 () (2 () ()))` y `((2 () ()) 4 ())` son el mismo conjunto, pero solo el primero es un árbol.

::: solucion 4-2-23
:::

**El conjunto de menor suma.** El conjunto vacío es un árbol, pero el pedido es un conjunto no vacío,
así que el árbol tiene una raíz y tres elementos: el valor de la raíz y los dos subárboles.

1. La raíz es un entero positivo: vale por lo menos 1.
2. Los dos subárboles son elementos del conjunto, así que tienen que ser **distintos**: no pueden ser
   los dos vacíos. Uno, como mínimo, tiene un nodo, que vale por lo menos 1.
3. Con un vacío y una hoja 1, la suma es $1 + 1 = 2$, y no se puede menos.

¿Puede la hoja valer 1, igual que la raíz? Sí: los elementos del conjunto son `1` y `(1 () ())`, que
son datos distintos. Lo que no se puede repetir son los **elementos** del conjunto, no los valores de
los nodos. En el examen de Berkeley en que se basa el ejercicio, las hojas de un árbol eran átomos, y
el conjunto de menor suma era el de tres números distintos, 1, 2 y 3; con los árboles del curso,
donde una hoja es una lista de tres, la respuesta cambia.

**Dónde queda la hoja.** `agregado` pone cada elemento nuevo adelante, así que el primero que se
agrega queda último. Para que la hoja sea el hijo derecho, se agrega primero:
`(agregado 1 (agregado '() (agregado '(1 () ()) conjunto-vacio)))` es `(1 () (1 () ()))`. Agregando
primero el vacío, la hoja queda a la izquierda. Sin el pedido del lado, las dos respuestas valen, y
por eso el enunciado lo fija.

**El árbol que resulta**, dibujado:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  r [label="1"]
  v [style=invis]
  h [label="1"]
  r -> v [style=invis]
  r -> h
}
```

Escrito como dato es `'(1 () (1 () ()))`, y con los constructores,
`(crea-arbol 1 arbol-vacio (crea-hoja 1))`: la misma lista.

**Con valores distintos.** Si además los valores de los nodos tienen que ser distintos, el menor par
de enteros positivos distintos es 1 y 2, y la suma es 3; con la raíz menor que su hijo, el conjunto es
`(1 () (2 () ()))`.

**Lo que Verificar no ve.** La tabla de escribir compara valores: una lista escrita directamente con
quote, como `'(1 () (1 () ()))`, da el mismo valor que la expresión con `agregado`, y Verificar la
acepta. Armarla con `agregado` es lo que muestra que es un conjunto: `agregado` no deja pasar un
repetido.

**Por qué importa.** Un dato no dice qué representa: lo dice el código que lo lee, como el número de
la sección 4.1 que era un estado distinto en cada representación. Si un programa guarda conjuntos y
árboles como listas sueltas, nada impide pasarle un conjunto a una función de árboles, y a veces
funciona por casualidad, como `suma-de-arbol` en la fila que da 6. Las etiquetas de los registros de
la sección 4.1 (`(punto 3 4)`) son la defensa: con ellas, un conjunto y un árbol se distinguen.

**Referencias.** `agregado` es el de la sección 3.8, y `arbol?`, el del ejemplo
`4-2-dos-arboles-vacios`.

## Ejercicio 4-2-24 — Recorrido por niveles {#ejercicio-4-2-24}

**Ejemplos primero.** Con el árbol de la sección, `(por-niveles ejemplo)` es `(6 2 9 7 4)`: la raíz,
el nivel 2 y el nivel 3. El preorden del mismo árbol es `(6 2 7 4 9)`: baja por la izquierda hasta el
fondo antes de pasar al 9. El árbol vacío da `()`, y una hoja, la lista de su valor.

**La lista de pendientes, a mano.** Así avanza con el árbol de la sección; cada árbol se nombra por
su raíz, y `·` es un vacío:

| Pendientes | Se anota |
|---|---|
| `6` | 6 |
| `2 9` | 2 |
| `9 7 4` | 9 |
| `7 4 · ·` | 7 |
| `4 · · · ·` | 4 |
| `· · · · · ·` | (nada: los vacíos se descartan de a uno) |

Los hijos de cada nodo esperan **detrás** de todos los que ya estaban, y los que estaban son los del
nivel del nodo o del siguiente. Por eso un nivel entero sale antes que el que sigue. La lista se usa
como una **cola**: se saca por adelante y se agrega por atrás, como en la fila de un banco.

**Los casos salen de los datos.** El auxiliar recibe una lista de árboles, no un árbol, y los casos
son de la lista y de su primer elemento:

1. sin pendientes: no queda nada que anotar, `'()`;
2. el primero es el vacío: se descarta, y se sigue con los demás;
3. el primero es un nodo: su raíz va adelante del resultado, y se sigue con los demás seguidos de
   sus dos subárboles.

`por-niveles` empieza con un solo pendiente, el árbol entero. `car`, `cdr` y `null?` se aplican a la
lista de pendientes, que es una lista; cada árbol se mira con la barrera, y por eso el auxiliar
funciona con `nil`.

**Por qué termina.** La recursión no es estructural: la llamada recibe una lista que puede ser **más
larga** que la que llegó. Lo que se achica es otra cosa, la cantidad de nodos y vacíos que quedan en
los árboles pendientes, contando todos: cada llamada saca uno, un nodo (que entrega sus dos hijos,
pero él ya no está) o un vacío. Es recursión generativa, como la del ordenamiento por mezcla, y su
medida hay que buscarla, como en la sección 3.6.

**Una versión intermedia que falla.** Agregar los hijos **adelante**, con `cons`, en lugar de al
final:

```scheme sin-ejecutar
(por-niveles-de (cons (arbol-izq a) (cons (arbol-der a) (cdr pendientes))))
```

Con la lista usada como **pila** sale el preorden: `(6 2 7 4 9)`. Las pruebas del árbol del texto y
«no es el preorden» fallan. Una sola línea separa los dos recorridos: dónde esperan los hijos. Y
olvidar el caso del vacío da un error cuando llega al frente de la lista el primer vacío, un hijo de
la primera hoja visitada: se le pide la raíz a `'()`.

::: solucion 4-2-24
:::

**Cuánto cuesta.** Cada `append` copia la lista de pendientes entera, y en un árbol lleno, en el
último nivel, esa lista tiene la mitad de los vacíos y nodos del árbol. El recorrido hace del orden de
$n^2$ pasos para $n$ nodos, cuando la idea pide solo $n$.

**Otras soluciones.** La cola se puede guardar en **dos listas**: `adelante`, los que salen primero, en
orden, y `atras`, los que llegaron, del último al primero. Llegar es un `cons` sobre `atras`, sin
copiar nada; cuando `adelante` se termina, `atras` se invierte una sola vez y pasa a ser `adelante`.
`reverse` es la primitiva de R5RS que hace lo que `invertida` de la sección 3.7. Cada árbol entra en
`atras` una vez y se invierte una vez, así que el total es lineal: es la cola de los lenguajes
funcionales, sin ningún dato que cambie.

::: solucion 4-2-24 con-dos-listas
:::

La otra solución sí sigue la forma del árbol: junta `(etiquetas-del-nivel a 1)`,
`(etiquetas-del-nivel a 2)` y así hasta el último nivel, que es la altura más 1. Es la que se lee más
directamente, y la más cara: cada nivel vuelve a bajar desde la raíz.

::: solucion 4-2-24 con-etiquetas-del-nivel
:::

**Una variante.** Con la misma cola, la lista de los niveles por separado, `((k) (m n) (q r s) (v w
x))`, se arma llevando cada árbol pendiente junto con su nivel, en un par, y empezando una lista
nueva cuando el nivel cambia.

**Referencias.** `etiquetas-del-nivel` es el ejercicio 4-2-02, y `altura`, el ejemplo 4-2-medir. El
recorrido en anchura de un grafo, en la sección 4.7, es este mismo recorrido con una diferencia: un
grafo puede llevar dos veces al mismo nodo, y hay que recordar los visitados.

## Ejercicio 4-2-25 — Códigos de Huffman {#ejercicio-4-2-25}

**Ejemplos primero.** Con el árbol del enunciado, `dado` en las pruebas:

- `(codigo-de 'p dado)` es `(0)`: la hoja de `p` es el hijo izquierdo de la raíz.
  `(codigo-de 's dado)` es `(1 0)`, y `(codigo-de 'q dado)`, `(1 1 0 0)`. `(codigo-de 'z dado)` es
  `#f`.
- `(codificado '(s p r) dado)` pega los tres códigos: `(1 0)`, `(0)` y `(1 1 1)` dan
  `(1 0 0 1 1 1)`.
- `(decodificado '(1 0 0 1 1 1) dado)` hace el camino inverso: 1 baja a la derecha, 0 a la izquierda
  y llega a la hoja de `s`; vuelve a la raíz, 0 llega a `p`; 1, 1, 1 llegan a `r`. Da `(s p r)`.

Ningún código es el principio de otro: cada símbolo está en una hoja, y el camino a una hoja no pasa
por otra. Por eso los bits se pueden pegar sin separadores, y decodificar no tiene ambigüedad.

**Los casos salen de los datos.** Un árbol de Huffman tiene dos variantes, hoja y nodo, como las
figuras de la sección 4.1, y cada función pregunta `hoja-huffman?` antes de usar los selectores de
una de ellas. A diferencia de los árboles de la sección, no hay árbol vacío: un nodo tiene siempre
dos hijos.

**A. Decodificar.** La función necesita recordar dos árboles: la rama a la que llegó, para seguir
bajando, y la raíz, para volver a empezar. `decodificado-desde` los recibe a los dos. Con cada bit
elige el hijo de la rama; si es una hoja, anota su símbolo y sigue desde la raíz con el resto de los
bits; si no, sigue desde ese hijo. Cuando se acaban los bits, termina: si quedó a mitad de camino,
esos bits se pierden, como pide el enunciado.

**B. El código de un símbolo.** Primero, si el símbolo no está entre los de la raíz, `#f`. Si está,
`camino-a` baja: en una hoja, el camino terminó, `()`; en un nodo, pregunta con `memq` si el símbolo
está entre los del hijo izquierdo, y pone un 0 delante del camino por la izquierda, o un 1 delante
del camino por la derecha. La lista de símbolos de cada nodo es lo que permite elegir el lado sin
recorrer el subárbol.

**C. Codificar** es `concatenada` de la sección 3.3 sobre los códigos de cada símbolo, con `append`.

**D, E y F. Construir el árbol.** `insertado-en-orden` es el de la sección 3.6 con una sola
diferencia: compara los **pesos** de los árboles, `(<= (peso-de t) (peso-de (car l)))`, en lugar de
los números. Con `<=`, un árbol nuevo queda delante de los de igual peso. `hojas-ordenadas` es la
`ordenada-por-insercion` de esa sección, aplicada a las hojas de las frecuencias. Para el árbol, el
paso que se repite (`arbol-fundido`) toma los dos primeros de la lista ordenada, que son los más
livianos, los junta en un nodo y lo inserta en el resto. Con las frecuencias del enunciado:

| lista ordenada (pesos) | se juntan |
|---|---|
| q 2, t 4, r 7, s 12, p 20 | q y t: 6 |
| 6, r 7, s 12, p 20 | el 6 y r: 13 |
| s 12, 13, p 20 | s y el 13: 25 |
| p 20, 25 | p y el 25: 45 |
| 45 | queda uno: es el árbol |

**Una versión intermedia que falla.** Como el nodo nuevo pesa más que los dos que junta, es tentador
ponerlo adelante, con `cons`, en lugar de insertarlo:

```scheme sin-ejecutar
(define (arbol-fundido l)
  (if (null? (cdr l))
      (car l)
      (arbol-fundido (cons (crea-nodo-huffman (car l) (cadr l))
                           (cddr l)))))
```

La lista deja de estar ordenada, y los dos primeros ya no son los más livianos. Con cuatro símbolos
de peso 1, junta dos y obtiene un 2, y después junta ese 2 con un 1 en lugar de juntar los otros dos
1: el mensaje `(a b c d)` ocupa 9 bits en lugar de 8. Las pruebas «árbol: cinco símbolos sin
empates» y «árbol: cuatro símbolos de igual peso, ocho bits» lo encuentran.

**G. La tabla.** `tabla-desde` recorre el árbol llevando el camino hasta el nodo actual: al bajar a
la izquierda le agrega un 0 al final, y a la derecha, un 1. En una hoja, el par del símbolo y su
camino. Las tablas de los dos hijos se juntan con `append`, primero la del izquierdo.

**Los pares no son árboles.** Las frecuencias y la tabla son listas de pares, y se leen con `car` y
`cdr`. Los árboles de Huffman, en cambio, se leen solo con sus selectores: los registros de la
sección 4.1.

::: solucion 4-2-25
:::

**Una ambigüedad: los empates.** Cuando dos árboles pesan lo mismo, la regla de insertar delante de
los iguales decide cuál queda primero, y con otra regla el árbol sería otro. Con las frecuencias de
`(a b r a c a d a b r a)`, que tienen empates, hay varios árboles posibles. Pueden dar códigos
distintos, pero todos dan la misma longitud total, 23 bits para la frase: eso es lo que garantiza el método de
Huffman, que ningún otro código de prefijos da menos bits. Por eso las pruebas con empates no miran
el árbol, sino propiedades: el peso total, que decodificar lo codificado devuelve la frase, que el
símbolo más frecuente usa un bit, y la longitud del código.

**Cuánto ahorra.** Con cinco símbolos, un código de longitud fija necesita 3 bits por símbolo: un
mensaje con las frecuencias del enunciado (45 símbolos) ocupa 135 bits. Con el árbol de Huffman ocupa
$20 \cdot 1 + 12 \cdot 2 + 7 \cdot 3 + 2 \cdot 4 + 4 \cdot 4 = 89$, que es también la suma de los pesos
de los nodos internos, $6 + 13 + 25 + 45$: cada nodo interno agrega un bit a cada símbolo que está
debajo de él.

**Cuánto cuesta.** Con $n$ símbolos:

- **decodificar** da un paso por bit: es lineal en la longitud del mensaje codificado;
- **codificar un símbolo** baja un nivel por bit, y en cada nivel `memq` recorre una lista de
  símbolos, de largo $n$ como mucho. Con frecuencias 1, 2, 4, …, $2^{n-1}$, el árbol es una cadena:
  el símbolo más frecuente tiene un código de un bit y cuesta del orden de $n$ pasos (las dos
  búsquedas de la raíz); el menos frecuente tiene $n - 1$ bits, pero es el primero de cada lista de
  símbolos y también cuesta del orden de $n$; los más caros son los del medio, con unos $n/2$ bits
  y una búsqueda de unos $n/2$ pasos en cada nivel: del orden de $n^2$;
- **construir el árbol** hace $n$ inserciones para ordenar las hojas y $n - 1$ fusiones, cada una
  con una inserción y un `append` de símbolos de largo $n$ como mucho: del orden de $n^2$.

**Lo que Verificar no ve.** Las pruebas no codifican un mensaje con un símbolo que no está en el
árbol: el enunciado lo excluye, y en esta solución `append` recibiría `#f` y daría un error.

**Otras soluciones.** Si se van a codificar muchos símbolos, conviene armar la tabla una sola vez y
buscar en ella cada código con `valor-de`, de la sección 3.9: cada búsqueda recorre una lista de $n$
pares, en lugar de bajar por el árbol preguntando `memq` en cada nivel. `codigo-de` es la búsqueda en
la tabla, con `#f` como valor por omisión, y `codificado` arma la tabla una vez y la pasa a un
auxiliar.

::: solucion 4-2-25 con-la-tabla
:::

**Referencias.** El árbol se construye con la inserción ordenada de la sección 3.6, y el capítulo 5
la generaliza: un solo `insertado-en-orden` que recibe como argumento la comparación, en lugar de
uno para números y otro para pesos. La tabla es una lista de asociación, como las de la sección 3.9.
