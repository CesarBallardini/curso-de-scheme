---
prev:
  text: "9.4 Redex y un paso en cada orden"
  link: /parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-4
next:
  text: "9.6 El grafo de reducción"
  link: /parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-6
---

# 9.5 La forma normal con un tope

La reducción mecánica que describe MacLennan tiene tres piezas: buscar un redex, reducirlo y
**repetir**. La etapa 9.4 escribió las dos primeras, que juntas son un paso. Esta escribe la
tercera: repetir el paso hasta la forma normal, y anotar los términos por los que pasa. Es el inciso
c del ejercicio 2 de los parciales entero, la reducción paso a paso con la estrategia indicada, que
el ejercicio 6-5-02 hizo a mano.

Repetir tiene un problema que un paso no tenía: puede no terminar nunca. El paso de $\Omega$ es
$\Omega$, y hay términos que crecen en cada paso. La salida adapta una idea de David Turner, de su
artículo sobre la programación funcional total: un algoritmo del que se conoce una cota de pasos se
vuelve una recursión que siempre termina, con un contador que empieza en la cota y baja en cada
llamada. Para la reducción no hay tal cota, así que aquí el tope es arbitrario, y la función con
tope ya no calcula lo mismo que la función sin él: cuando el tope no alcanza, responde que no
llegó.

::: actividad Antes de empezar
Con lápiz y papel:

1. Reducir $(\lambda x.(x\,x)\;\;(\lambda y.y\;a))$ hasta su forma normal en orden normal, y contar
   los pasos. Después, en orden aplicativo. ¿Cuál hace menos?
2. ¿Qué pasa con $\Omega = (\lambda x.(x\,x)\;\;\lambda x.(x\,x))$ si se repite el paso hasta que
   no quede ningún redex?
3. Reducir $(\lambda x.a\;\;\Omega)$ en cada orden. ¿Cuál llega?
4. Si una función que repite el paso no termina con $\Omega$, ¿se podría escribir antes otra que
   diga si un término tiene forma normal, para no llamar a la primera en vano?

La respuesta a la pregunta 4 es negativa, y la sección dice por qué.
:::

## Repetir el paso

Con `paso-normal` de la etapa 9.4, que da el término siguiente o `#f` si no hay paso, la forma
normal se escribe casi como se dice: si hay paso, la forma normal del término que sigue; si no, el
término mismo.

```scheme sin-ejecutar
(define (forma-normal-sin-tope t)
  (let ((siguiente (paso-normal t)))
    (if siguiente
        (forma-normal-sin-tope siguiente)
        t)))
```

Con $(\lambda x.(x\,x)\;\;(\lambda y.y\;a))$ da `(a a)` en tres pasos. Con $\Omega$ no termina:
`siguiente` es otra vez $\Omega$, y la función se llama a sí misma con el mismo argumento, para
siempre. Por eso el bloque no es ejecutable.

La función no es **estructural**: su llamada recursiva no recibe una parte del argumento, como la
cola de una lista o el cuerpo de una λ, sino el término que sale del paso, que puede ser igual de
grande, o más. Las recursiones de los capítulos 3 y 4 terminan porque el argumento se achica en
cada llamada; esta no tiene ninguna medida que baje. Es una recursión **general**, como la que
calcula el largo de la sucesión de Collatz: desde un natural, se repite un paso (la mitad si es par,
el triple más uno si es impar) hasta llegar a 1, y no se conoce una demostración de que se llegue
siempre. Es el ejercicio 6-3-09, que no hace falta haber resuelto.

Y no hay manera de arreglarlo preguntando antes. Ningún programa puede decidir, para cualquier
término, si tiene forma normal: es uno de los primeros problemas que se demostraron indecidibles,
en la década de 1930, por Alonzo Church, el creador del cálculo lambda. Aquí se dice sin
demostración. Lo único que se puede hacer es reducir y ver si se llega.

## Un contador que asegura el final

La idea que se toma de Turner es ponerle un límite al trabajo. La función recibe un **tope**, la
cantidad de pasos que se permite dar. Cada llamada recursiva recibe el tope menos uno, y cuando el
tope llega a cero y todavía queda un paso, la función deja de reducir y responde el símbolo
`sin-forma-normal`. Ahora la recursión sí es estructural, sobre el contador: un natural que baja de
a uno, como en el capítulo 2, llega a cero en a lo sumo `tope` llamadas, sea cual sea el término.

Los casos, en orden:

- si no hay paso, el término ya es la forma normal, aunque el tope sea cero;
- si hay paso y el tope es cero, no se llegó a tiempo: `sin-forma-normal`;
- si no, la forma normal del término siguiente, con un paso menos.

Así, el tope cuenta exactamente los pasos permitidos. $(\lambda x.(x\,x)\;\;(\lambda y.y\;a))$
necesita tres en orden normal: con tope 3 llega, y con tope 2 no.

$$
\begin{aligned}
(\lambda x.(x\,x)\;\;(\lambda y.y\;a))
&\to_\beta ((\lambda y.y\;a)\;\;(\lambda y.y\;a)) && \text{paso 1} \\
&\to_\beta (a\;\;(\lambda y.y\;a)) && \text{paso 2} \\
&\to_\beta (a\,a) && \text{paso 3: forma normal}
\end{aligned}
$$

El símbolo `sin-forma-normal` es la respuesta del programa, no un teorema sobre el término: dice que
no se llegó dentro del tope. Puede pasar por tres razones distintas, y el programa no las distingue:
el término tiene forma normal pero necesita más pasos; no llega en este orden pero sí en otro, como
$(\lambda x.a\;\;\Omega)$ en orden aplicativo; o no tiene forma normal en ningún orden, como
$\Omega$. Un tope más alto separa el primer caso de los otros dos, nunca del todo.

::: ejemplo 9-5-tope-de-pasos Un tope que asegura el final
<small>Fuente: TFP-ej-cota-de-pasos, de *Total Functional Programming*, de David Turner: con una
cota conocida, un contador vuelve estructural cualquier recursión.</small>
:::

- **El bloque** trae todas las etapas anteriores: la interfaz de los términos, los conjuntos, las
  libres, la sustitución y los dos pasos de la etapa 9.4.
- **`forma-normal-en-orden-normal`.** Los tres casos de arriba, con un `let` que guarda el paso para
  no calcularlo dos veces: `siguiente` es `#f` o un término, y el `cond` pregunta primero por `#f`.
- **El borde.** Con tope 3, el término de la actividad llega a `(a a)`; con tope 2 da
  `sin-forma-normal`. Una forma normal, como $\lambda f.\lambda x.(f\,x)$, llega aun con tope 0,
  porque el primer caso no mira el tope.
- **El término del ejercicio 6-5-02.** Su primer paso renombra: `paso-normal` da
  `((λ x1 (x1 x)) (λ u (u u)))`, con el nombre que elige Verificar, y la forma normal es `(x x)`.
- **$\Omega$.** `(equal? (paso-normal omega) omega)` es `#t`: cada paso deja el mismo término. Con
  tope 10 o 1000, el contador se acaba, y la respuesta es `sin-forma-normal`. La versión sin tope
  se habría quedado ahí para siempre.
- **$(\lambda x.a\;\;\Omega)$ en orden normal** da `a` en un paso: el redex de afuera descarta el
  argumento sin reducirlo. El término se arma con `(list '(λ x a) omega)`, para no escribir
  $\Omega$ de nuevo.
- **`forma-normal-en-orden-aplicativo`** es la misma función con `paso-aplicativo`. El término de la
  actividad llega en dos pasos, porque el argumento se reduce antes de copiarlo. Con
  $(\lambda x.a\;\;\Omega)$, en cambio, el primer paso reduce $\Omega$, que da $\Omega$: el término
  queda igual, y el tope se acaba sin llegar nunca a la función constante.

Para variar el ejemplo, probar los dos órdenes con $(\lambda x.(x\,(x\,x))\;\;(\lambda y.y\;z))$,
que copia el argumento tres veces, y buscar el tope más chico con que llega cada uno.

Las dos funciones del ejemplo son iguales salvo por el paso que llaman. Es la situación de la sección
5.2: cuando dos funciones difieren en una función que usan, esa función se vuelve un argumento. La
etapa recibe la estrategia, `paso-normal` o `paso-aplicativo`, como cualquier otro valor.

## La reducción entera

El inciso c del ejercicio 2 no pide solo la forma normal, sino cada término por el que pasa la
reducción, uno por renglón. Con el mismo contador, la función que los junta devuelve la **lista** de
los términos, desde el primero hasta la forma normal. Para el término del ejercicio 6-5-02 es esta,
que tiene la misma forma que la solución hecha a mano, salvo el nombre nuevo, que ahí era $w$ y aquí
es el de Verificar:

$$
\begin{aligned}
((\lambda f.\lambda x.(x\,f)\;\;x)\;\;\lambda u.(u\,u))
&\to_\beta (\lambda x_1.(x_1\,x)\;\;\lambda u.(u\,u)) \\
&\to_\beta (\lambda u.(u\,u)\;\;x) \\
&\to_\beta (x\,x)
\end{aligned}
$$

En Scheme, la lista de cuatro términos
`((((λ f (λ x (x f))) x) (λ u (u u))) ((λ x1 (x1 x)) (λ u (u u))) ((λ u (u u)) x) (x x))`. Su largo
es la cantidad de pasos más uno, así que nunca pasa del tope más uno. Si el contador se acaba antes,
la respuesta es el mismo símbolo, `sin-forma-normal`, y no una lista cortada: el último de la lista
es siempre una forma normal.

## La etapa

::: ejercicio 9-5-01 La forma normal con un tope
★ **(2)** El bloque trae las etapas 9.1 a 9.4: la interfaz de los términos, los conjuntos de la
sección 3.8, `libre-en?` y `libres`, `cifra?`, `nombre-nuevo` y `sustituido`, y las funciones de
los ejercicios 9-4-01 y 9-4-02, `paso-normal` y `paso-aplicativo` entre ellas. Una **estrategia**
es una función como esas dos: recibe un término y da el término siguiente, o `#f` si no hay paso.
Escribir, con la estrategia `paso` como argumento:

- `forma-normal`, que recibe un término, una estrategia y un tope, y devuelve el término al que se
  llega repitiendo el paso hasta que da `#f`, si se llega dando a lo sumo `tope` pasos; si no, el
  símbolo `sin-forma-normal`;
- `reduccion`, con los mismos argumentos, que devuelve la lista de los términos de la reducción,
  desde el término dado hasta su forma normal, si se llega en a lo sumo `tope` pasos; si no, el
  símbolo `sin-forma-normal`.

```scheme sin-ejecutar
(forma-normal '((λ x (x x)) ((λ y y) a)) paso-normal 3)       ; ⇒ (a a)
(forma-normal '((λ x (x x)) ((λ y y) a)) paso-normal 2)       ; ⇒ sin-forma-normal
(forma-normal '((λ x (x x)) ((λ y y) a)) paso-aplicativo 2)   ; ⇒ (a a)
(reduccion '((λ x (x x)) ((λ y y) a)) paso-aplicativo 10)
; ⇒ (((λ x (x x)) ((λ y y) a)) ((λ x (x x)) a) (a a))
(reduccion '((λ x (x x)) (λ x (x x))) paso-normal 20)        ; ⇒ sin-forma-normal
```

Verificar compara las formas normales de cada término de las tres colecciones del capítulo, en los
dos órdenes, con las de la referencia, salvo el nombre de las variables ligadas; prueba el borde
del tope, $\Omega$, $(\lambda x.a\;\;\Omega)$ y Y en orden aplicativo; y comprueba cada reducción por
sus propiedades: empieza en el término, cada término sale del anterior por un paso de la
estrategia, el último no tiene paso, y no tiene más de `tope` más un términos.

<small>Fuentes: ML-11.2, que pide pasar a Scheme el reductor del capítulo 11 de MacLennan, hecho con
contextos de ligaduras; aquí se programa, con sustitución, la reducción que la sección 11.2 de ese
capítulo describe; FRSF-guia1-ej6, el ejercicio 6 de la Guía 1 de la cátedra, reducir a forma normal
paso a paso, que es el inciso c del ejercicio 2 de sus parciales.</small>
:::

[Solución del ejercicio 9-5-01](./soluciones-9-5.md#ejercicio-9-5-01)

## Numerales de Church como datos de prueba

La sección 6.6 calculó con numerales y booleanos reduciendo a mano, y la 6.7 llevó el factorial de 1
hasta su valor con abreviaturas y pasos agrupados. El reductor puede hacer esas cuentas solo, y son
buenos datos de prueba: se sabe de antemano qué tienen que dar. El ejemplo escribe los términos con
nombre como datos, en minúscula, porque R5RS no distingue mayúsculas en los símbolos:
$\mathsf{SUMA}$ es `suma`, $\mathsf{Y}$ es `y`.

::: ejemplo 9-5-numerales Numerales de Church como datos de prueba
<small>Ejemplo propio del curso, con los términos de las secciones 6.6 y 6.7 y el predecesor de la
cátedra del ejercicio 6-6-12.</small>
:::

- **Las funciones** son las del ejemplo anterior, y `pasos-en-orden-normal`, que cuenta los pasos
  con el mismo contador: cada llamada suma uno a los que faltan, salvo que falten
  `sin-forma-normal`.
- **$((\mathsf{SUMA}\;\mathsf{DOS})\;\mathsf{TRES})$** llega a $\mathsf{CINCO}$ en seis pasos, y en
  orden aplicativo también. La forma normal se compara con `cinco` usando `equal?`: no hubo que
  renombrar nada, porque los numerales no tienen variables libres. El producto da $\mathsf{SEIS}$.
- **Los términos se arman con los constructores.** `es-cero` es
  $\lambda n.((n\;\lambda z.\mathsf{FALSO})\;\mathsf{VERDADERO})$, con `falso` y `verdadero`
  puestos adentro como términos. Aplicado al cero da el verdadero, y aplicado al dos, el falso.
- **El funcional del factorial** es el $F$ de la sección 6.7, con los numerales en lugar de los
  números y las codificaciones en lugar de la aritmética:
  $F = \lambda f.\lambda n.(((\mathsf{ES\text{-}CERO?}\;n)\;\mathsf{UNO})\;\;((\mathsf{PRODUCTO}\;n)\;(f\,(\mathsf{PREDECESOR}\;n))))$.
  El booleano elige entre sus dos argumentos, así que no hace falta ningún $\mathsf{SI}$.
- **$((\mathsf{Y}\;F)\;\mathsf{TRES})$** llega a $\mathsf{SEIS}$ en orden normal. Son 646 pasos, con
  términos de hasta 1430 nodos en el camino; el factorial de dos tarda 127. En cada vuelta de la
  recursión, $(A\,A)$ se convierte en $(F\,(A\,A))$ solo cuando el orden normal llega a él, como en
  la sección 6.7, y en el caso base la rama recursiva se descarta sin reducirse. El bloque tarda un
  par de segundos en ejecutarse.
- **En orden aplicativo** no llega: el primer redex sin otro adentro está en el cuerpo de Y, y
  reducirlo deja otra autoaplicación en el mismo lugar. Con tope 100, `sin-forma-normal`.

Para variar el ejemplo, calcular $((\mathsf{PRODUCTO}\;\mathsf{TRES})\;\mathsf{DOS})$ y comparar sus
pasos con los de $((\mathsf{PRODUCTO}\;\mathsf{DOS})\;\mathsf{TRES})$, o el factorial de cero.

La forma normal del factorial se reconoció comparándola con `seis`. Leer el número que representa un
numeral, contando las veces que aparece $f$, es la versión sobre términos de `como-natural` de la
sección 6.6, que solo servía para numerales hechos con `lambda` de Scheme: es un ejercicio de la
práctica.

## Los mismos resultados que Verificar

Las tablas `; comparar: beta` del capítulo 6 corrigen con un motor que reduce en orden normal, con la
sustitución de la etapa 9.3 y el paso de la 9.4. Por eso `forma-normal` con `paso-normal` da, letra
por letra, las formas normales que esas tablas esperan, con los mismos nombres nuevos. El motor
tiene dos topes: **1000 pasos y 2000 nodos**, y responde que no hay forma normal si se pasa de
cualquiera de los dos. El factorial de tres entra: 646 pasos y 1430 nodos. El de cuatro necesita
3873 pasos, y no entraría.

El motor lee además dos cosas que el reductor de las etapas no lee: los números, como constantes que
no se reducen, y las aplicaciones de más de dos términos, como la $(+\;x\;5)$ de $\lambda
x.(+\;x\;5)$, que asocian a la izquierda: se lee $((+\;x)\;5)$. La práctica 9-5-05 amplía el
reductor hasta que da exactamente lo mismo que Verificar.

::: haskell
**El tope en Haskell.** La firma de un paso que puede no existir usa `Maybe`, que es el `(o-falso
termino)` de las firmas del curso: `Nothing` hace de `#f`, y `Just t` envuelve el término siguiente.

```haskell
pasoNormal :: Termino -> Maybe Termino

formaNormal :: (Termino -> Maybe Termino) -> Int -> Termino -> Maybe Termino
formaNormal paso tope t =
  case paso t of
    Nothing -> Just t
    Just siguiente
      | tope == 0 -> Nothing
      | otherwise -> formaNormal paso (tope - 1) siguiente
```

Aquí `Nothing` hace de `sin-forma-normal`, y el tipo obliga a quien llama a mirar los dos casos. En
Haskell, que es perezoso, la reducción entera también se puede escribir como una lista que se arma
mientras haya paso y se corta después: `unfoldr`, de `Data.List`, agrega un término por cada `Just`
y termina en el primer `Nothing`, y `take (tope + 1)` toma los primeros términos. Si el término no
tiene forma normal, la lista no tiene fin, y `take` no la recorre entera.
:::

## Lo que viene

La práctica predice cuántos pasos da cada orden en una tabla, donde `sin-forma-normal` se escribe
tal cual, como el símbolo que es; resuelve el ejercicio 2 de los parciales entero, desde el texto
del término; lee los numerales y los booleanos de una forma normal, y calcula con ellos la suma, el
producto y la potencia; y amplía el reductor a lo que lee Verificar: constantes, aplicaciones
currificadas y el tope de nodos.

La sección 9.6 no elige una estrategia: sigue **todos** los redex de cada término, y arma el grafo
de reducción de un término chico, con un tope de nodos como el de esta etapa.

Ejercicios de esta sección: [Práctica 9.5](./practica-9-5.md).
