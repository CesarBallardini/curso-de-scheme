---
search: false
---

# Soluciones de la sección 9.5

Soluciones de los ejercicios de la sección «[9.5 La forma normal con un tope](./seccion-9-5.md)»
del [capítulo 9](./index.md): el ★ del texto y los de su [práctica](./practica-9-5.md), en el orden
de la práctica.

## Ejercicio 9-5-01 — La forma normal con un tope {#ejercicio-9-5-01}

**Ejemplos primero.** Con el término de la sección, que necesita tres pasos en orden normal y dos en
aplicativo:

| Llamada | Valor |
|---|---|
| `(forma-normal '((λ x (x x)) ((λ y y) a)) paso-normal 3)` | `(a a)` |
| `(forma-normal '((λ x (x x)) ((λ y y) a)) paso-normal 2)` | `sin-forma-normal` |
| `(forma-normal '((λ x (x x)) ((λ y y) a)) paso-aplicativo 2)` | `(a a)` |
| `(forma-normal '(λ f (λ x (f x))) paso-normal 0)` | `(λ f (λ x (f x)))` |
| `(forma-normal omega paso-normal 20)` | `sin-forma-normal` |
| `(reduccion '((λ x (x x)) ((λ y y) a)) paso-aplicativo 10)` | `(((λ x (x x)) ((λ y y) a)) ((λ x (x x)) a) (a a))` |
| `(reduccion '(λ f (λ x (f x))) paso-normal 0)` | `((λ f (λ x (f x))))` |

**Los casos.** No salen de la forma del término, sino de lo que responde el paso, y del contador:

- el paso da `#f`: el término es la forma normal;
- el paso da un término, y el tope es cero: no queda permiso para darlo;
- el paso da un término, y queda tope: se sigue desde ese término, con un paso menos.

El paso se calcula una sola vez, con `let`, y se usa en los tres casos. El orden de las preguntas
importa: primero si hay paso, después el tope. Así, una forma normal llega aun con tope 0, y un
término que necesita exactamente `tope` pasos también.

**El diseño en cuatro pasos**, con `reduccion` y `((λ x (x x)) ((λ y y) a))` en orden aplicativo:

1. El resultado esperado es la lista de tres términos de arriba.
2. El paso da un término, `((λ x (x x)) a)`, y el tope, 10, no es cero.
3. Se supone que `reduccion` ya da la lista desde `((λ x (x x)) a)`, con tope 9:
   `(((λ x (x x)) a) (a a))`.
4. El término dado va adelante, con `cons`. Si la reducción de lo que sigue hubiera sido
   `sin-forma-normal`, la respuesta sería ese símbolo, sin agregar nada: no se puede hacer `cons` de
   un término con un símbolo y llamarlo reducción.

**Una versión intermedia que falla.** Preguntar primero por el tope:

```scheme sin-ejecutar
(define (forma-normal t paso tope)
  (cond ((= tope 0) 'sin-forma-normal)
        ((not (paso t)) t)
        (else (forma-normal (paso t) paso (- tope 1)))))
```

Con tope 3, el término de tres pasos llega al tercero con el contador en 1, lo da, y llega a la
forma normal con el contador en 0: la primera pregunta responde `sin-forma-normal`, aunque ya no
quedaba nada por hacer. La función permite un paso menos de lo que dice el enunciado, y una forma
normal con tope 0 da `sin-forma-normal`. Otra versión que falla al revés pregunta `(< tope 0)`, y
permite un paso de más: con tope 2, el mismo término llega.

::: solucion 9-5-01
:::

**Las ambigüedades.** «Con un tope de pasos» puede querer decir cuántos pasos se permiten o cuántos
términos tiene la reducción. El enunciado fija lo primero, que es lo que hace el motor de Verificar:
con tope 1000, un término que necesita exactamente 1000 pasos llega, y la reducción tiene a lo sumo
1001 términos. La otra pregunta es qué devolver cuando no se llega: el enunciado pide el símbolo,
también en `reduccion`, en lugar de la lista cortada en el tope. La lista cortada serviría para ver
qué pasó, pero entonces su último término no sería una forma normal, y quien la usa tendría que
preguntarlo.

Hay un caso raro: un término que es la variable `sin-forma-normal` es su propia forma normal, y
`forma-normal` lo devuelve, así que la respuesta se confunde con la del tope. Ningún término de las
colecciones usa ese nombre. `reduccion` no tiene el problema: su forma normal vendría en una lista.

**Lo que Verificar no ve.** Las pruebas usan `paso-normal` y `paso-aplicativo`, y comparan las
formas normales salvo el nombre de las variables ligadas. Cada `reduccion` se comprueba por sus
propiedades, no contra una lista fija: el primer término es el dado, cada uno sale del anterior por
un paso de la estrategia, el último no tiene paso y no hay más de `tope` más un términos. Verificar no
prueba otras estrategias, así que no ve si la solución pregunta `forma-normal?` en lugar de mirar el
`#f` del paso: con esas dos da lo mismo, como muestra la tercera de las otras soluciones.

**Otras soluciones.** La forma normal es el último término de la reducción, así que alcanza con
escribir `reduccion` y tomar el último. Hace más trabajo, porque arma la lista entera, pero solo
hay un lugar donde se cuenta el tope.

::: solucion 9-5-01 con-la-reduccion
:::

`reduccion` con un acumulador: `hechos` junta los términos ya recorridos, del último al primero, y
al llegar se da vuelta con `reverse`. La llamada recursiva es lo último que se hace (la sección 3.7),
así que mil pasos no dejan mil `cons` pendientes. Si el contador se acaba, la lista acumulada se
descarta.

::: solucion 9-5-01 con-acumulador
:::

Y preguntando antes, con `forma-normal?` de la etapa 9.4: si el término no tiene redex, ya está; si
no, se da el paso sin mirar si es `#f`. Es correcta con `paso-normal` y `paso-aplicativo`, que dan
`#f` exactamente en las formas normales. Con la llamada por valor de la práctica 9-4-03, que se
detiene antes, en una λ con un redex adentro, `paso` daría `#f` y la siguiente llamada recibiría
`#f` como término.

::: solucion 9-5-01 preguntando-antes
:::

**Referencias.** El ejercicio 11.2 de MacLennan pide pasar a Scheme su reductor, que guarda las
ligaduras en un contexto en lugar de sustituir, reduce operador y operando antes de aplicar y no
entra en las λ; el de esta etapa repite el paso con sustitución, como la reducción a mano que
describe su sección 11.2. El tope adapta la idea de *Total Functional Programming*, de David Turner,
que la propone para los algoritmos con una cota conocida. La reducción como lista de términos es la
respuesta del inciso c del ejercicio 2 de los parciales de la cátedra y del ejercicio 6 de su
Guía 1.

## Ejercicio 9-5-03 — Normal frente a aplicativo {#ejercicio-9-5-03}

**Cómo se cuenta.** Reducir en un papel, un paso por renglón, con la estrategia de la fila, y contar
los renglones. Antes de empezar, conviene mirar el argumento: si la función lo descarta, el orden
normal no lo reduce nunca; si lo copia, el orden normal lo reduce una vez por copia, y el aplicativo
una sola vez, antes de copiarlo. Si el argumento no tiene forma normal, el aplicativo no termina de
reducirlo, y la respuesta es `sin-forma-normal`.

::: solucion 9-5-03
:::

**Por programa.** Cada fila se puede comprobar con `reduccion` del ejercicio 9-5-01: su largo es la
cantidad de pasos más uno.

```scheme sin-ejecutar
(reduccion '((λ x (x (x x))) ((λ y y) z)) paso-normal 100)
; ⇒ (((λ x (x (x x))) ((λ y y) z)) (((λ y y) z) (((λ y y) z) ((λ y y) z)))
;    (z (((λ y y) z) ((λ y y) z))) (z (z ((λ y y) z))) (z (z z)))
```

**Lo que Verificar no ve.** Cada casilla se compara con el valor que escribe Scheme: un número o el
símbolo. No ve si el número se contó o se adivinó: para eso está el papel.

**Referencias.** Los términos son los de las estrategias de la cátedra y del ejemplo
6-5-estrategias; la autoaplicación que crece es la de la colección `terminos-ocultos`.

## Ejercicio 9-5-02 — El ejercicio 2 entero {#ejercicio-9-5-02}

**Ejemplos primero.** El análisis de `(λx.z (λx.(x x) λx.(x x)))` en orden normal es el del
enunciado. En orden aplicativo, la cuarta parte cambia: el aplicativo reduce $\Omega$ antes de
descartarlo, y la respuesta es `(... ... ((x 0 4) (z 1 0)) sin-forma-normal)`. Y un texto que no es
un término, como `λx.(x y z)`, da `#f`: la gramática de la cátedra no tiene aplicaciones de tres.

**Los casos.** Hay dos: el texto es un término, o no. `termino-de-texto` decide los dos de una vez:
devuelve el término o `#f`. Si es un término, cada parte del ejercicio es una llamada a una función
del bloque, y la respuesta es la lista de los cuatro resultados.

**El diseño.** Leer una sola vez, con `let`, y separar lo que se hace con el término en
`analisis-del-termino`, que no sabe de textos. La parte B toma la cuarta parte del análisis, con
`cadddr`, y la escribe término por término con `map`, salvo en los dos casos especiales.

**Una versión intermedia que falla.** Escribir B sin los casos especiales:

```scheme sin-ejecutar
(define (reduccion-en-texto texto paso tope)
  (map texto-del-termino (cadddr (analisis texto paso tope))))
```

Con un texto inválido, `analisis` da `#f`, y `cadddr` de `#f` es un error. Con $\Omega$, la cuarta
parte es el símbolo `sin-forma-normal`, y `map` sobre un símbolo también: cada caso que no es una
lista tiene que pasar antes.

::: solucion 9-5-02
:::

**Las ambigüedades.** La primera parte del análisis podría ser un booleano: si el texto es un
término válido. Como un texto inválido ya da `#f`, el enunciado pide en su lugar el término
leído, que responde lo mismo y muestra además cómo se leyó: dónde quedó cada paréntesis.

**Lo que Verificar no ve.** Las pruebas comparan el término leído, los redex y la tabla letra por
letra, porque los dan las funciones del bloque, y la reducción salvo el nombre de las variables
ligadas. Los textos de la parte B se comparan letra por letra: el enunciado fija
`texto-del-termino` y la reducción del bloque, que elige los mismos nombres nuevos que Verificar.

**Otras soluciones.** La parte B sin pasar por el análisis: leer el texto y reducir directamente.
Hace menos trabajo, porque no calcula los redex ni la tabla, y repite la lectura que `analisis` ya
hace.

::: solucion 9-5-02 sin-pasar-por-el-analisis
:::

**Referencias.** El ejercicio 2 de los parciales de la cátedra (redex, tabla de apariciones y
reducción con la estrategia indicada), precedido por la pregunta del ejercicio 1 de su Guía 1: si
el texto es un término válido. La tabla sigue la cuenta de apariciones del curso; la de la cátedra
suma, a las ligadas de cada variable, una por cada λ que la liga (sección 9.2).

## Ejercicio 9-5-04 — Leer un numeral {#ejercicio-9-5-04}

**Ejemplos primero.**

| Término | `numero-de-numeral` | `booleano-de-termino` |
|---|---|---|
| `(λ f (λ x x))` | `0` | `#f`: el cero es el falso |
| `(λ f (λ x (f (f x))))` | `2` | `no-es-booleano` |
| `(λ x (λ x1 (x (x x1))))` | `2` | `no-es-booleano` |
| `(λ x (λ x x))` | `0` | `#f` |
| `(λ x (λ x (x x)))` | `#f` | `no-es-booleano` |
| `(λ a (λ b a))` | `#f` | `#t` |
| `(λ f (λ x (x f)))` | `#f` | `no-es-booleano` |

**`numero-de-numeral`: los casos.** Un numeral son dos λ y un cuerpo. El cuerpo es $x$, o una
aplicación de $f$ a otro cuerpo de numeral: es una definición recursiva, como la de los naturales
de la sección 2.5, y la función que cuenta sigue sus dos casos. `aplicaciones-de` recibe los dos
nombres y el cuerpo: si el cuerpo es la variable $x$, son 0 aplicaciones; si es $(f\;C)$, una más
que las de $C$; si es otra cosa, `#f`, y el `#f` de adentro sube sin sumarle nada.

**El diseño en cuatro pasos**, con `(λ g (λ y (g (g y))))`:

1. El resultado esperado es 2.
2. Hay dos λ, con parámetros `g` e `y`; el cuerpo es `(g (g y))`, una aplicación de `g`.
3. Se supone que `aplicaciones-de` ya cuenta las de `(g y)`: 1.
4. Se suma uno: 2.

**Una versión intermedia que falla.** No mirar si los nombres son iguales. En $\lambda x.\lambda
x.(x\,x)$, $f$ y $x$ son los dos `x`, y el cuerpo `(x x)` parece una aplicación de $f$ a $x$: daría
1. Pero las dos apariciones son de la λ de adentro, y el término es la autoaplicación $\lambda
y.(y\,y)$ con un parámetro de más afuera que no se usa. Cuando los nombres coinciden, la única
aparición posible de $x$ es la de adentro, y solo el cero, $\lambda x.\lambda x.x$, es un numeral.
Con la misma idea, `booleano-de-termino` mira primero si el cuerpo es la variable de adentro: en
$\lambda a.\lambda a.a$, la $a$ es la segunda, y el término es el falso.

**`numeral-de-numero`** es la vuelta: el cuerpo de $n$ es $x$ si $n$ es 0, y $f$ aplicada al cuerpo
de $n - 1$ si no. **`calculado`** junta todo: arma la aplicación currificada con los constructores,
la reduce con `forma-normal` y la lee. `sin-forma-normal` no es una abstracción, así que
`numero-de-numeral` le da `#f` sin un caso aparte.

::: solucion 9-5-04
:::

**Las ambigüedades.** La potencia da numerales con otros nombres: $((\mathsf{POTENCIA}\;2)\;3)$
llega a $\lambda x.\lambda x_1.(x\,(x\,\ldots\,x_1))$, porque la sustitución renombra. Por eso el
enunciado pide leer cualquier nombre. Y hay términos que se comportan como un numeral sin tener su
forma: `(calculado potencia 2 0)` da `#f`, porque $(\mathsf{CERO}\;m)$ llega a $\lambda x.x$, que
aplicada a $f$ y a $x$ hace lo mismo que el uno, pero no tiene dos λ. Son iguales por la reducción η
(la sección 6.7), que este reductor no usa.

**Lo que Verificar no ve.** `numeral-de-numero` se compara salvo el nombre de los parámetros, aunque
el enunciado pide `f` y `x`. Verificar no prueba términos que no están en forma normal: para
`booleano-de-termino`, $(\lambda y.y\;\;\lambda a.\lambda b.a)$ no es el verdadero, aunque se reduzca
a él.

**Otras soluciones.** Contar hacia adelante, con un contador que sube hasta llegar a $x$ y entonces
es la respuesta; y armar el numeral con un acumulador que envuelve $x$ en $n$ aplicaciones. Las dos
recursiones son de cola.

::: solucion 9-5-04 contando-hacia-adelante
:::

Y `booleano-de-termino` por lo que el booleano **hace**, como en la sección 6.6: un booleano
codificado es una elección, así que aplicado a dos variables da una de las dos. Las variables se
eligen con `nombre-nuevo` para que no choquen con una libre del término: en $\lambda a.\lambda
b.si$, la variable `si` está libre, y con ella el término parecería el verdadero. Esta versión
difiere de la otra en los términos que no están en forma normal: a $(\lambda y.y\;\;\lambda
a.\lambda b.a)$ lo reconoce como el verdadero, porque lo reduce.

::: solucion 9-5-04 aplicandolo
:::

**Referencias.** `como-natural` y `como-booleano` son las conversiones de la sección 6.6; la suma, el
producto y la potencia son las de su tabla y las del ejercicio 6-6-12.

## Ejercicio 9-5-05 — Como en Verificar {#ejercicio-9-5-05}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(binario '(f a b c))` | `(((f a) b) c)` |
| `(binario '(f (g a b) c))` | `((f ((g a) b)) c)` |
| `(cantidad-de-nodos '((λ x (x x)) (λ x (x x))))` | `9` |
| `(forma-normal-como-verificar '((λ x (+ x 5)) 3))` | `((+ 3) 5)` |
| `(forma-normal-como-verificar '((λ f (f 1 2)) (λ a (λ b b))))` | `2` |

**A: las constantes.** Sin el caso nuevo, una constante cae en la última cláusula de cada función,
la de la aplicación, y `operador-de` de un número es un error. Cada función recibe su cláusula,
antes que las otras: `libre-en?` da `#f`, `libres` da `()`, `sustituido` devuelve la constante, y
`paso-normal` da `#f`. `redex?` no cambia: un número aplicado, como $(3\;x)$, no es un redex, porque
su operador no es una abstracción.

**B: `binario`, los casos.** Una variable o una constante queda igual; una abstracción pasa a binario
su cuerpo; una lista de más de dos elementos es una aplicación currificada. El operador se pasa a
binario y se aplica al primer operando, el resultado al segundo, y así: un acumulado que crece por
la izquierda, como `plegar-izquierda` de la sección 5.6. Cada operando también se pasa a binario,
porque puede tener aplicaciones currificadas adentro.

**Una versión intermedia que falla.** Aplicar a la derecha, con el operador y la lista del resto:
`(f a b c)` daría `(f (a (b c)))`, que aplica `a` a algo, cuando el que aplica es `f`. Otra que falla
pasa a binario la raíz y no los operandos: `(f (g a b) c)` daría `((f (g a b)) c)`, que no es un
término.

**D: los topes.** El tamaño se mira **antes** de cada paso, en el término que se tiene, y por eso
también en la forma normal, que es el último término que se tiene. Una versión que mira el tamaño
solo cuando hay paso devolvería una forma normal de 2003 nodos.

::: solucion 9-5-05
:::

**Las ambigüedades.** Si el tope de nodos se pasa con «más de» o con «al menos»: el enunciado dice
«más de», como el motor de Verificar, y las pruebas miran el borde, un término de exactamente
`tope-de-nodos` nodos que tiene que pasar. Y si la forma normal también se mide: sí, el primero y el
último incluidos.

**Lo que Verificar no ve.** Las formas normales se comparan salvo el nombre de las variables
ligadas, aunque con la sustitución de la etapa coinciden letra por letra con las que da el motor de
Verificar. `libres` se compara como conjunto. Verificar no prueba términos mal formados: la entrada
es siempre un término, aunque esté currificado.

**Otras soluciones.** `binario` con `plegar-izquierda` de la sección 5.6, que hace explícito el
acumulado: el valor inicial es el operador pasado a binario, y cada operando se combina con
`crea-aplicacion`.

::: solucion 9-5-05 con-un-plegado
:::

**Referencias.** El motor de las tablas `; comparar: beta` de los capítulos 6 y 9: lee números y
aplicaciones currificadas, reduce en orden normal con la sustitución de la etapa 9.3, y se detiene a
los 1000 pasos o a los 2000 nodos.
