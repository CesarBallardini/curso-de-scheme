---
prev:
  text: "9.6 El grafo de reducción"
  link: /parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-6
next:
  text: "9.8 Un evaluador por sustitución con primitivas"
  link: /parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-8
---

# 9.7 Términos sin nombres

La sustitución de la etapa 9.3 tiene seis reglas, y casi todo su trabajo está en las dos últimas:
mirar si el parámetro de una λ está libre en lo que entra, y si lo está, elegir un nombre nuevo y
renombrar antes de seguir. El problema son los nombres. Dos términos que solo difieren en los
nombres de sus variables ligadas son el mismo término, pero el programa los escribe distinto, y
cada vez que una sustitución mete un término debajo de una λ tiene que cuidar que ningún nombre
quede capturado.

El [ejercicio 6-4-20](../capitulo-06-evaluacion-diferida-y-calculo-lambda/practica-6-4.md#ejercicio-6-4-20)
escribió los términos sin los nombres de sus variables ligadas, con los **índices de De Bruijn**, y
el [6-4-21](../capitulo-06-evaluacion-diferida-y-calculo-lambda/practica-6-4.md#ejercicio-6-4-21)
mostró que dos términos α-equivalentes tienen la misma escritura sin nombres. Esta etapa reduce
sobre esa escritura. Ya no hay nombres que elegir ni capturas que evitar; a cambio, un índice
depende de cuántas λ lo rodean, y cuando un término entra debajo de una λ, o sale de una, hay que
correr sus índices. Esa operación se llama **desplazamiento**, y la regla β sin nombres la usa dos
veces. Es la representación que eligen muchas implementaciones del cálculo lambda, y la que presenta
Benjamin Pierce en el capítulo 6 de *Types and Programming Languages*.

::: info Ampliación optativa
Esta etapa es optativa: unos **20 minutos** de lectura, fuera de las horas de la semana, y sin
ejercicios ★. Supone la etapa 9.5 y los ejercicios
[6-4-20](../capitulo-06-evaluacion-diferida-y-calculo-lambda/practica-6-4.md#ejercicio-6-4-20) y
[6-4-21](../capitulo-06-evaluacion-diferida-y-calculo-lambda/practica-6-4.md#ejercicio-6-4-21). Su
práctica también es optativa; si hay tiempo, los ejercicios **9-7-01** y **9-7-02**, unos
cincuenta y cinco minutos entre los dos, son la línea principal de la etapa.
:::

::: actividad Antes de empezar
Con lápiz y papel:

1. Escribir $\lambda x.\lambda y.(x\,(y\,z))$ con índices, como en el ejercicio 6-4-20.
2. En $\lambda x.\lambda y.(x\,y)$, ¿qué índice tiene la $x$? Si se mira solo el cuerpo de la λx,
   $\lambda y.(x\,y)$, ¿a qué λ apunta ese índice?
3. Reducir, con nombres, $\lambda z.(\lambda x.\lambda y.(x\,(y\,z))\;\;z)$. ¿Hace falta renombrar?
4. Escribir con índices el término de la pregunta 3 y su resultado. ¿Qué índices cambiaron, y
   cuánto?
:::

## Dos escrituras de un término

La escritura es la del ejercicio 6-4-20, sin cambios: una abstracción `(λ x M)` pierde su parámetro
y queda `(λ M')`, y cada aparición ligada pasa a ser un **índice**, un natural que cuenta las λ que
hay entre ella y la λ que la liga, desde 0. Las variables libres quedan con su nombre, así que en un
término sin nombres un número es siempre una ligada y un símbolo, siempre una libre.

| Con nombres | Sin nombres |
|---|---|
| $\lambda x.x$ | `(λ 0)` |
| $\lambda x.\lambda y.(x\,y)$ | `(λ (λ (1 0)))` |
| $\lambda x.\lambda y.(x\,(y\,z))$ | `(λ (λ (1 (0 z))))` |
| $(\lambda x.\lambda y.((x\,y)\,z)\;\;\lambda w.(w\,y))$ | `((λ (λ ((1 0) z))) (λ (0 y)))` |

El índice de una aparición es la posición de su nombre en la lista `ligadas` de
`en-indices-con-ligadas`, la de las λ de alrededor de la más cercana a la más lejana: la misma
lista que arma `apariciones` en la etapa 9.2 para saber qué λ liga cada aparición.

Pierce numera también las libres, con un **contexto de nombres** fijado de antemano: una secuencia
de nombres libres que da a cada uno su número. Pierce la escribe con el 0 en el último nombre, el
de la derecha; como lista de Scheme va con el 0 en el primero, el 1 en el segundo, y así. Aquí no
hace falta, porque las libres
quedan con su nombre. Pero la lista `ligadas` hace ese papel cuando se la llama con nombres que no
son de ninguna λ del término: `(en-indices-con-ligadas '(λ y (x y)) '(x))` da `(λ (1 0))`, como si
hubiera una λx afuera.

Eso pasa con los **trozos** de un término. En `(λ (λ (1 (0 z))))`, el cuerpo de la primera λ es
`(λ (1 (0 z)))`, y ahí el 1 no es de ninguna λ del trozo: apunta a una que quedó afuera. En un
trozo, un índice que está debajo de $n$ λ del trozo y vale $n$ o más es un **índice libre**. Un
término entero que sale de `en-indices-de-bruijn` no tiene ninguno; sus trozos, sí.

::: ejemplo 9-7-de-bruijn Índices en lugar de nombres
<small>Fuentes: TAPL-6-de-bruijn, TAPL-6.3-beta. Un término de la colección de la cátedra y términos
propios del curso.</small>
:::

- **El bloque** trae la interfaz de los términos del ejercicio 6-4-06, `en-indices-de-bruijn` del
  6-4-20 y `alfa-equivalentes?` del 6-4-21, y agrega una interfaz para los términos sin nombres:
  `indice?`, `abstraccion-sin-nombres?`, `cuerpo-sin-nombres` y `crea-abstraccion-sin-nombres`.
  Una aplicación sin nombres tiene la misma forma que con nombres, así que se mira con
  `aplicacion?`, `operador-de`, `operando-de` y `crea-aplicacion`, y una libre, con `variable?`.
  `abstraccion?` no confunde las dos escrituras: pide tres elementos, y `(λ M)` tiene dos.
- **De nombres a índices**, el término de la cátedra da `((λ (λ ((1 0) z))) (λ (0 y)))`. Con otros
  nombres ligados, $(\lambda u.\lambda v.((u\,v)\,z)\;\;\lambda q.(q\,y))$, da la misma lista: la
  α-equivalencia es la igualdad, `equal?`.
- **La vuelta** tiene que elegir un nombre para cada λ, y el bloque prueba tres elecciones para
  `(λ (λ (0 (1 z))))`. Con $x_1$ y $x_2$, los índices vuelven a ser los mismos. Con $x$ en las dos
  λ, la de adentro tapa a la de afuera y el 1 se vuelve 0. Con $z$ en la λ de adentro, la λ captura
  a la $z$ libre, y la libre se vuelve 0.
- **El trozo** `(λ (0 (1 z)))` tiene un índice libre, el 1. Con nombres es
  $\lambda x_2.(x_2\,(x_1\,z))$ con $x_1$ libre, y `en-indices-con-ligadas` con la lista `(x1)` le
  da su número.
- **`desplazado`** recibe un corrimiento `d`, un corte `c` y un término, y suma `d` a cada índice
  libre. Su recursión es la de `en-indices-de-bruijn`, un caso por clase de término, y el corte
  hace de cuenta de las λ atravesadas: un índice menor que el corte es de una de ellas y queda; uno
  mayor o igual apunta afuera y se corre. Al entrar en una λ, el corte crece en uno. Las libres con
  nombre no cambian.
- **Subir uno** es poner una λ más entre el trozo y las suyas. Con nombres, es poner un nombre más
  al frente de la lista: `(en-indices-con-ligadas '(λ x2 (x2 (x1 z))) '(otra x1))` da lo mismo que
  `(desplazado 1 0 '(λ (0 (1 z))))`, `(λ (0 (2 z)))`.
- **El paso β** del final se explica abajo, en «La regla β sin nombres».

Para probar una variante: desplazar `(cuerpo-sin-nombres sin-nombres)` en 3, y en −1. Bajado, el 1
se vuelve 0 y queda ligado por la λ del trozo: por eso la regla β, más abajo, sube antes lo que
va a bajar.

## La vuelta: un nombre por λ

Volver a los nombres es elegir uno para cada λ, y los índices dicen qué nombre va en cada
aparición: el índice $k$ es el nombre de la λ que está $k$ más afuera. El nombre de una λ no puede
ser cualquiera. Dos reglas lo restringen, y el ejemplo muestra qué pasa si se rompe cada una:

1. **Distinto de los de las λ de alrededor.** Si se repite, la λ de adentro tapa a la de afuera, y
   las apariciones de la de afuera quedan ligadas por la de adentro.
2. **Distinto de las libres del término.** Si no, la λ captura a la libre.

Dos λ que no se rodean, como las de $(\lambda x.x\;\;\lambda x.x)$, pueden tener el mismo nombre. El
ejercicio 9-7-01 escribe `con-nombres`, la vuelta, con el `nombre-nuevo` de la etapa 9.3. Ir y
volver da un término α-equivalente al primero, y volver e ir da exactamente la escritura sin nombres
de la que se partió.

## Desplazar

El desplazamiento $\uparrow^d_c$ corre en $d$ los índices libres de un término, contando como
ligados los menores que el corte $c$:

$$
\uparrow^d_c(k) = \begin{cases} k & \text{si } k < c \\ k + d & \text{si } k \ge c \end{cases}
\qquad
\uparrow^d_c(x) = x
\qquad
\uparrow^d_c(\lambda.M) = \lambda.\uparrow^d_{c+1}(M)
\qquad
\uparrow^d_c(M\;N) = (\uparrow^d_c(M)\;\;\uparrow^d_c(N))
$$

El corte empieza en 0 cuando se desplaza un término entero: entonces todos sus índices libres se
corren. La llamada `(desplazado 1 0 '(λ (0 (1 z))))`, paso a paso:

| Llamada | Qué pasa |
|---|---|
| `(desplazado 1 0 '(λ (0 (1 z))))` | una λ: el cuerpo, con corte 1 |
| `(desplazado 1 1 '(0 (1 z)))` | una aplicación: sus dos partes, con el mismo corte |
| `(desplazado 1 1 0)` | 0 es menor que el corte: es de la λ, y queda 0 |
| `(desplazado 1 1 '(1 z))` | otra aplicación |
| `(desplazado 1 1 1)` | 1 no es menor que el corte: apunta afuera, y pasa a 2 |
| `(desplazado 1 1 'z)` | una libre con nombre: queda `z` |

El resultado es `(λ (0 (2 z)))`. Con $d$ negativo los índices bajan: `(desplazado -1 0 '(λ (0 (2 z))))`
deshace el paso y vuelve a `(λ (0 (1 z)))`.

## Sustituir sin nombres

La sustitución $[s/j]\,t$ pone $s$ en lugar del índice $j$ en $t$. Son cuatro reglas, una por clase
de término:

$$
[s/j]\,k = \begin{cases} s & \text{si } k = j \\ k & \text{si no} \end{cases}
\qquad
[s/j]\,x = x
\qquad
[s/j]\,(M\;N) = ([s/j]\,M\;\;[s/j]\,N)
\qquad
[s/j]\,\lambda.M = \lambda.[\,\uparrow^1_0 s\,/\,j+1\,]\,M
$$

La última es la única con trabajo. Debajo de la λ, el índice que se buscaba se escribe con uno más,
porque hay una λ más en el medio; y lo que entra tiene que subir uno por la misma razón, para que
sus índices libres sigan apuntando a las mismas λ de afuera. Comparada con las seis reglas de la
cátedra, faltan la 4 y la 6: una λ sin nombres no puede ligar al índice que se busca, porque su
propia variable es siempre el 0 y el que se busca, debajo de ella, vale por lo menos 1; y no hay
nombres que capturar, porque las λ de $t$ y los índices libres de $s$ cuentan cosas distintas, que
el desplazamiento mantiene separadas.

El ejercicio 9-7-02 escribe `desplazado` y `sustituido-sin-nombres`, y compara la sustitución sin
nombres con `sustituido` de la etapa 9.3: con un contexto de nombres para las libres, las dos dan la
misma lista.

## La regla β sin nombres

En el redex $(\lambda.M\;\;N)$, el cuerpo $M$ está debajo de la λ del redex y el argumento $N$ está
afuera. La regla β tiene tres pasos:

$$
(\lambda.M\;\;N) \to_\beta \;\uparrow^{-1}_0\!\big(\,[\,\uparrow^1_0 N\,/\,0\,]\,M\,\big)
$$

1. **Subir el argumento uno**, porque va a quedar debajo de la λ del redex, adentro de $M$.
2. **Sustituirlo en lugar del 0**, que en $M$ es la variable de la λ del redex.
3. **Bajar el resultado uno**, porque la λ del redex desaparece: los índices de $M$ que apuntaban
   más afuera que ella tienen ahora una λ menos en el medio.

El ejemplo reduce así el redex de $\lambda z.(\lambda x.\lambda y.(x\,(y\,z))\;\;z)$, que está debajo
de la λz. Sin nombres, el término es `(λ ((λ (λ (1 (0 2)))) 0))`, y el redex,
`((λ (λ (1 (0 2)))) 0)`: su argumento, el 0, es un índice libre del redex, la $z$.

| Paso | Término | Qué pasa |
|---|---|---|
| el cuerpo | `(λ (1 (0 2)))` | el 1 es la $x$ del redex, el 0 la $y$, el 2 la $z$ |
| 1. subir el argumento | `1` | la $z$, vista desde adentro de la λ del redex |
| 2. sustituir | `(λ (2 (0 2)))` | debajo de la λy se busca el 1, y entra el argumento subido otra vez: 2 |
| 3. bajar | `(λ (1 (0 1)))` | los dos 2 apuntan a la λz, que ahora está una λ más cerca |

Con la λz de vuelta, el resultado es `(λ (λ (1 (0 1))))`, que es $\lambda z.\lambda y.(z\,(y\,z))$:
el mismo término que da reducir con nombres, sin haber renombrado nada.

Los dos desplazamientos hacen falta. Sin subir el argumento, lo que entra es el 0, y debajo de la λy
se convierte en 1: el resultado es `(λ (λ (0 (0 1))))`, que es $\lambda z.\lambda y.(y\,(y\,z))$, y
la $z$ que entraba quedó capturada por la λy. Es la captura de la etapa 9.3, ahora con números.
Sin bajar el resultado, queda `(λ (λ (2 (0 2))))`, y el 2, debajo de dos λ, apunta a una tercera
que no existe.

Con la regla β sin nombres, el resto del reductor es el de las etapas 9.4 y 9.5: el paso en orden
normal busca el redex en el mismo lugar, y la forma normal repite el paso con un tope. El ejercicio
9-7-03 lo escribe, y comprueba que da la forma normal de la etapa 9.5 pasada a índices, en las tres
colecciones del capítulo. Como los dos reductores reducen el mismo redex en cada paso, dan también la
misma cantidad de pasos.

::: haskell
**Los índices como un tipo.** Con un tipo de datos, las tres clases de término sin nombres son tres
constructores, y el desplazamiento es una ecuación por constructor, con guardas para el corte:

```haskell
data SinNombres = Indice Int | Libre String
                | Abs SinNombres | Apl SinNombres SinNombres

desplazado :: Int -> Int -> SinNombres -> SinNombres
desplazado d c (Indice k)
  | k < c     = Indice k
  | otherwise = Indice (k + d)
desplazado _ _ (Libre x) = Libre x
desplazado d c (Abs m)   = Abs (desplazado d (c + 1) m)
desplazado d c (Apl m n) = Apl (desplazado d c m) (desplazado d c n)
```

`Indice` y `Libre` distinguen lo que en Scheme distinguen `number?` y `symbol?`. Asistentes de
demostración como Coq y Lean guardan así las variables ligadas, para no tener que renombrar.
:::

## Lo que viene

La práctica escribe las piezas de la etapa. El ejercicio 9-7-01 escribe la vuelta a los nombres y
pasa a índices, en una tabla, numerales, la suma y el combinador Y. El 9-7-02 escribe el
desplazamiento y la sustitución, los calcula a mano en tablas y compara la sustitución con la de la
etapa 9.3. El 9-7-03 arma el reductor sin nombres, lo compara con el de la etapa 9.5 y pregunta si
la bajada de la regla β puede dejar un índice negativo.

La etapa 9.8, también optativa, cambia el lenguaje en lugar de la escritura: agrega números,
operaciones y un condicional, y evalúa por valor.

Ejercicios de esta sección: [Práctica 9.7](./practica-9-7.md).
