---
prev:
  text: "2.1 Expresiones y sentencias"
  link: /parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-1
next:
  text: "2.3 Transparencia referencial"
  link: /parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-3
---

# 2.2 El orden de evaluación no importa

En el mundo de las sentencias, el orden es parte del programa: en el cajero de la sección 2.1, las
mismas dos líneas en distinto orden cobraban comisiones distintas. Esta sección muestra que en el
mundo de las expresiones pasa lo contrario. Una expresión sin asignaciones se puede calcular por
cualquier parte, de izquierda a derecha, de derecha a izquierda o por varias partes a la vez, y
siempre vale lo mismo. El primer ejemplo reduce a mano una misma expresión en dos órdenes, y una
misma aplicación por tres caminos. El segundo muestra qué hace falta para romper la propiedad: una
**seudofunción**, que además de devolver su valor modifica una variable que no es suya.

::: actividad
Dos personas calculan juntas, en un pizarrón, el valor de $(2 \cdot 4 + 1) \cdot (3 \cdot 4 - 5)$:
una se ocupa del primer paréntesis y la otra del segundo, al mismo tiempo. ¿Necesitan ponerse de
acuerdo sobre quién empieza? ¿Qué tiene que esperar cada una, y qué puede hacer sin esperar a nadie?
Considerar ahora las dos líneas del cajero de la sección 2.1, `saldo := saldo - 100` y
`comision := saldo / 100`, ejecutadas por dos personas a la vez sobre la misma cuenta. ¿Qué cambió?
:::

## Dos órdenes, un valor

**Evaluar** una expresión es encontrar su valor. `(+ (* 2 3) 1)` vale 7 en cualquier lugar del
programa, pero `(* (+ (* 2 a) b) (- (* 3 a) c))` no tiene valor mientras no se sepa cuánto valen `a`,
`b` y `c`: su valor depende del **contexto** en que se evalúa. En el ejemplo, el contexto es un `let`
(sección 1.7) que liga `a` a 4, `b` a 1 y `c` a 5. La expresión se reduce a mano de dos maneras, y
cada paso de cada reducción se puede ejecutar.

::: ejemplo 2-2-dos-ordenes dos órdenes, un valor
<small>Fuentes: ML-1-ej1, FRBA-S4, BB-1-reduccion, SS-ej-plomeria.</small>
:::

- **El contexto.** El `let` da los tres valores, y la expresión vale 63. Fuera del `let`, la misma
  expresión da `✗ variable no definida`. Para poder evaluar los pasos intermedios, que todavía
  tienen nombres, el ejemplo define después `a`, `b` y `c` con los mismos valores.
- **Dos clases de pasos.** Cada paso de la reducción cambia una sola cosa: o **reemplaza un nombre
  por su valor** (`a` por 4), o **aplica una primitiva** a operandos que ya son números (`(* 2 4)`
  por 8). Es la regla de evaluación de la sección 1.4, hecha de a un paso por vez.
- **De izquierda a derecha.** Se reduce siempre lo que está más a la izquierda, y la subexpresión
  derecha espera hasta que la izquierda llega a un número:

  ```text
  (* (+ (* 2 a) b) (- (* 3 a) c))
  ⇒ (* (+ (* 2 4) b) (- (* 3 a) c))
  ⇒ (* (+ 8 b) (- (* 3 a) c))
  ⇒ (* (+ 8 1) (- (* 3 a) c))
  ⇒ (* 9 (- (* 3 a) c))
  ⇒ (* 9 (- (* 3 4) c))
  ⇒ (* 9 (- 12 c))
  ⇒ (* 9 (- 12 5))
  ⇒ (* 9 7)
  ⇒ 63
  ```

- **De derecha a izquierda.** Ahora se reduce siempre lo que está más a la derecha. El primer paso
  reemplaza `c`, que es lo último de la expresión, y la subexpresión izquierda espera:

  ```text
  (* (+ (* 2 a) b) (- (* 3 a) c))
  ⇒ (* (+ (* 2 a) b) (- (* 3 a) 5))
  ⇒ (* (+ (* 2 a) b) (- (* 3 4) 5))
  ⇒ (* (+ (* 2 a) b) (- 12 5))
  ⇒ (* (+ (* 2 a) b) 7)
  ⇒ (* (+ (* 2 a) 1) 7)
  ⇒ (* (+ (* 2 4) 1) 7)
  ⇒ (* (+ 8 1) 7)
  ⇒ (* 9 7)
  ⇒ 63
  ```

  Los dos caminos tienen la misma cantidad de pasos y se juntan en `(* 9 7)`. Hay muchos otros
  órdenes posibles, alternando entre las dos subexpresiones, y todos terminan en 63.
- **Cada paso vale lo mismo.** El ejemplo evalúa cada una de las expresiones de las dos trazas, y
  todas valen 63. No es casualidad: un paso reemplaza una subexpresión por otra que vale lo mismo, `a`
  por 4 o `(* 2 4)` por 8, y eso no puede cambiar el valor de la expresión que la contiene. La
  sección 2.3 convierte esta observación en una regla.
- **Con listas, lo mismo.** En `(cons (car '(sol luna)) (cdr '(mar rio)))` se puede calcular primero
  el `car` o primero el `cdr`. Los dos caminos pasan por expresiones distintas y llegan a
  `(cons 'sol '(rio))`, que vale `(sol rio)`.
- **Una aplicación, por tres caminos.** `cuadrado` es el de la sección 1.5. En
  `(cuadrado (+ 4 5))` hay dos maneras de empezar: calcular primero el operando, o reemplazar en el
  cuerpo de `cuadrado` el argumento nominal `x` por el argumento efectivo **sin calcularlo**, tal
  como está escrito. La primera manera es la de Scheme:

  ```text
  (cuadrado (+ 4 5))
  ⇒ (cuadrado 9)
  ⇒ (* 9 9)
  ⇒ 81
  ```

  La segunda copia `(+ 4 5)` dos veces en el cuerpo; después se puede calcular primero la copia de
  la izquierda o primero la de la derecha:

  ```text
  (cuadrado (+ 4 5))             (cuadrado (+ 4 5))
  ⇒ (* (+ 4 5) (+ 4 5))          ⇒ (* (+ 4 5) (+ 4 5))
  ⇒ (* 9 (+ 4 5))                ⇒ (* (+ 4 5) 9)
  ⇒ (* 9 9)                      ⇒ (* 9 9)
  ⇒ 81                           ⇒ 81
  ```

  Los tres caminos llegan al mismo número, pero no con el mismo trabajo: los dos últimos calculan
  `(+ 4 5)` dos veces. El dibujo reúne todos los caminos; la flecha punteada es un cuarto, que
  calcula las dos copias a la vez, en un solo paso.

  ```dot
  digraph {
    node [shape=plaintext]
    inicio [label="(cuadrado (+ 4 5))"]
    operando [label="(cuadrado 9)"]
    copias [label="(* (+ 4 5) (+ 4 5))"]
    izquierda [label="(* 9 (+ 4 5))"]
    derecha [label="(* (+ 4 5) 9)"]
    producto [label="(* 9 9)"]
    valor [label="81"]
    inicio -> operando
    inicio -> copias
    copias -> izquierda
    copias -> derecha
    copias -> producto [style=dashed]
    operando -> producto
    izquierda -> producto
    derecha -> producto
    producto -> valor
  }
  ```

  Las reglas de cada paso se escriben y se numeran en la sección 2.6, con el nombre de
  **modelo de sustitución**. Las dos maneras de empezar tienen nombre, **orden aplicativo** (el
  operando primero) y **orden normal** (el operando sin calcular): la sección 2.6 escribe las reglas
  de las dos, y la sección 6.1 estudia en qué se diferencian.

### Por qué no importa

Una expresión se puede dibujar como un árbol: cada operación es un nodo, y sus operandos cuelgan
debajo de ella (sección 1.4). El dibujo siguiente se lee de abajo hacia arriba, como una red de
caños: los valores entran por las hojas, cada nodo es una máquina que hace una cuenta con lo que le
llega, y cada flecha lleva el valor que sale de una máquina hacia la de arriba.

```dot
digraph {
  rankdir=BT
  node [shape=plaintext]
  dos [label="2"]
  a1 [label="a"]
  b [label="b"]
  tres [label="3"]
  a2 [label="a"]
  c [label="c"]
  por1 [label="*"]
  mas [label="+"]
  por2 [label="*"]
  menos [label="-"]
  por [label="*"]
  valor [label="63"]
  dos -> por1
  a1 -> por1 [label=" 4"]
  por1 -> mas [label=" 8"]
  b -> mas [label=" 1"]
  tres -> por2
  a2 -> por2 [label=" 4"]
  por2 -> menos [label=" 12"]
  c -> menos [label=" 5"]
  mas -> por [label=" 9"]
  menos -> por [label=" 7"]
  por -> valor
}
```

Cada máquina depende solo de lo que le llega por sus caños. La rama de la izquierda no tiene ningún
caño hacia la de la derecha, así que calcular una no puede cambiar lo que vale la otra. La única
regla es que una máquina trabaja cuando tiene todos sus operandos; fuera de eso, las máquinas
pueden trabajar en cualquier orden, o varias a la vez. Por eso las dos personas de la actividad no
necesitan ponerse de acuerdo, y por eso un compilador puede elegir el orden que le resulte más
barato, o repartir las partes de una expresión entre varios procesadores.

R5RS aprovecha esa libertad: no dice en qué orden se evalúan los operandos de una combinación, y
cada intérprete elige el suyo (sección 1.4). C también lo deja sin decir. Java, en cambio, fija el
orden de izquierda a derecha, y lo necesita: en Java una expresión puede tener efectos, y sin un
orden fijo el resultado cambiaría de una máquina a otra.

La propiedad tiene un nombre, **propiedad de Church-Rosser**, y se estudia en la sección 6.5, en
el cálculo lambda. Allí se ve también su límite: si dos órdenes llegan a un valor, es el mismo
valor; pero un orden puede llegar a un valor y otro no. En `((lambda (x) 1) (/ 1 0))`, el orden de
Scheme calcula primero el operando y da un error de división por cero, mientras que el orden normal
reemplaza `x` en el cuerpo, donde no aparece, y da 1. Por la misma razón, cuando una expresión tiene
dos errores, el orden decide cuál aparece primero.

Para probar una variante: cambiar el `let` para que `a` valga 10 y reducir a mano la expresión de
izquierda a derecha, comprobando cada paso con el bloque; escribir los pasos de
`(cuadrado (- 9 (* 2 3)))` por el camino de Scheme y por el que copia el operando, y contar cuántas
restas y productos hace cada uno.

::: predecir 2-2-01 El otro orden
★ **(1)** Con `p` igual a 5, `q` a 3 y `r` a 4, reducir `(- (* p (+ q 2)) (* q r))` **de derecha a
izquierda**, como la segunda traza del ejemplo: en cada paso, reducir lo que está más a la derecha,
sea un nombre, que se reemplaza por su valor, o una primitiva aplicada a números, que se reemplaza
por el resultado. Cada fila pide un paso, escrito como una expresión entera. **Comprobar** evalúa la
expresión y la compara con el valor de la de partida: comprueba que el paso no cambió el valor, pero
no que sea el paso que corresponde.

<small>Fuente: ML-1.1.</small>
:::

[Solución del ejercicio 2-2-01](./soluciones-2-2.md#ejercicio-2-2-01)

## Una seudofunción

Una expresión es **pura** si su evaluación no hace ninguna asignación: ni a la vista, ni escondida
dentro de una función que llama. La segunda condición es la que se escapa con facilidad. En Pascal,
la expresión `llamadas + 2 * cuadrado(3)` parece tan inocente como la del ejemplo, y si `cuadrado`
solo calcula `x * x`, lo es. Pero alguien que quería saber cuántas veces se llama a `cuadrado` le
agregó una línea, que suma uno a una variable global:

::: contraejemplo Una función que cuenta sus llamadas
```pascal
var llamadas: integer;   { vale 0 al empezar }

function cuadrado(x: integer): integer;
begin
  llamadas := llamadas + 1;
  cuadrado := x * x
end;

{ llamadas vale 0 }
llamadas + 2 * cuadrado(3)
{ el operando izquierdo primero:  0 + 2 * 9 = 18 }
{ el operando derecho primero:    1 + 2 * 9 = 19 }
```
:::

Ahora `cuadrado` es una **seudofunción**: devuelve un valor, como una función, pero además cambia
algo fuera de ella. Y la variable que cambia es justo una de las que lee la expresión. Si se evalúa
primero el operando izquierdo, `llamadas` todavía vale 0, y la suma es 18. Si se evalúa primero el
derecho, la llamada a `cuadrado` deja `llamadas` en 1 antes de que se lea, y la suma es 19. Las dos
ramas del árbol ya no son independientes: hay un caño escondido, la variable global, que va de una
a la otra.

Una variable global puede romper también algo más básico. La función siguiente lleva una bandera,
`par`, que cambia en cada llamada: una vez devuelve el doble de su argumento y la vez siguiente,
el argumento tal cual.

::: contraejemplo Una bandera global
```pascal
var par: boolean;   { vale true al empezar }

function alterna(x: integer): integer;
begin
  par := not par;
  if par then
    alterna := x
  else
    alterna := 2 * x
end;

{ par vale true }
alterna(1)                  { vale 2 }
alterna(1)                  { vale 1 }

{ par vale true }
alterna(1) + alterna(2)     { de izquierda a derecha: 2 + 2 = 4 }

{ par vale true }
alterna(2) + alterna(1)     { de izquierda a derecha: 4 + 1 = 5 }
```
:::

`alterna(1)` vale 2 la primera vez y 1 la segunda: la misma expresión, con el mismo argumento, da
dos resultados, y eso ninguna función matemática lo hace (sección 2.1). Por eso la suma deja de
conmutar: $a + b = b + a$ vale para cualquier par de números, pero `alterna(1) + alterna(2)` y
`alterna(2) + alterna(1)` valen 4 y 5, aun con el orden de evaluación fijo. Con un orden libre, como
el de Scheme, ni siquiera se sabría cuál de los dos valores da cada una.

La bandera es una entrada y una salida escondidas: `alterna` la lee, que es como recibirla, y la
cambia, que es como devolverla. La versión pura hace las dos cosas a la vista.

::: ejemplo 2-2-seudofuncion la bandera, a la vista
<small>Fuentes: ML-1-ej2, FRBA-S1, MIC-ej-estructuras-y-funciones.</small>
:::

- **La bandera entra.** `alternada` recibe la bandera como segundo argumento, `par`. Para saber
  qué valor da una llamada, alcanza con mirar sus argumentos.
- **La bandera sale.** El resultado es un par (sección 1.3): en el `car`, el valor que devolvía la
  función de Pascal, y en el `cdr`, la bandera nueva. `(alternada 1 #t)` vale `(2 . #f)`: el doble
  de 1, y la bandera que tiene que recibir la llamada siguiente. Nada se modifica: el par es un
  valor nuevo, y la bandera que entró sigue valiendo `#t`.
- **La misma llamada, el mismo resultado.** El ejemplo evalúa `(alternada 1 #t)` dos veces, y las
  dos veces da `(2 . #f)`. Para obtener el 1 de la segunda llamada de Pascal hay que decirlo:
  `(alternada 1 #f)`.
- **La dependencia, escrita.** En el primer `let*` (sección 1.7), la segunda llamada recibe la
  bandera que devolvió la primera, `(cdr primera)`. Esa es la única razón por la que una se calcula
  antes que la otra, y está escrita en los datos, como en el invernadero de la sección 2.1. Una vez
  calculadas las dos, la suma es de dos números, y sus operandos se pueden tomar en cualquier orden:
  la lista muestra las dos sumas, y las dos valen 4.
- **El otro orden es otro programa.** Llamar primero con 2 y después con 1, lo que en Pascal hacía
  `alterna(2) + alterna(1)`, aquí es otro `let*`, con las llamadas en otro orden, y vale 5. En Pascal
  la diferencia dependía del orden en que se evaluaba una suma; aquí está escrita en el programa, y
  se ve.

La versión pura es más larga, porque escribe lo que la de Pascal escondía. Esa es la ganancia: ya no
hay ningún caño escondido entre las ramas de una expresión, y el orden de evaluación vuelve a no
importar. La sección 2.3 muestra la misma trampa en Scheme, con un contador que usa `set!`, y la
sección 2.4 hace de esta manera de pasar el estado una regla: todo lo que una función usa entra por
sus argumentos, y todo lo que produce sale en su resultado.

Para probar una variante: calcular con `alternada` tres llamadas seguidas, con 1, 2 y 3, a partir
de la bandera `#t`, y sumar sus valores; escribir en Scheme la versión pura del `cuadrado` que
cuenta sus llamadas, que recibe la cuenta y devuelve un par con el cuadrado y la cuenta nueva.

Ejercicios de esta sección: [Práctica 2.2](./practica-2-2.md).
