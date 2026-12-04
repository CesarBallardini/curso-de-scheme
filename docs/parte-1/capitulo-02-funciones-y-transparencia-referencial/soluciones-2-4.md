---
search: false
---

# Soluciones de la sección 2.4

Soluciones de los ejercicios de la sección «[2.4 Interfaces manifiestas](./seccion-2-4.md)» del
[capítulo 2](./index.md): el ★ del texto y los dos de su [práctica](./practica-2-4.md).

## Ejercicio 2-4-01 — Funciones misteriosas {#ejercicio-2-4-01}

**Ejemplos primero.** Una función que no se conoce se entiende mirando qué hace con datos concretos.
La primera fila de cada una es justamente eso: `(misterio-1 (cons 'mate 3))` vale `mate`, y
`(misterio-2 (cons 'mate 3))` vale 3. Con eso, los nombres de las dos primeras salen solos: una da
la primera componente del par, y la otra, la segunda.

**Cómo se lee una firma en el código.** Para escribir la firma de una función que no se conoce se
siguen cuatro pasos, siempre en el mismo orden:

1. **Contar los argumentos.** Son los parámetros del `lambda` de afuera: uno, o varios entre
   paréntesis.
2. **Mirar qué se hace con cada argumento.** Si se le aplica `car` o `cdr`, es un par. Si está en
   la primera posición de una combinación, como la `f` de `(f y x)`, es un procedimiento, y la
   combinación dice cuántos argumentos recibe.
3. **Mirar qué devuelve el cuerpo.** Si el cuerpo es un `lambda`, el resultado es un procedimiento,
   y su firma se arma con los mismos pasos.
4. **Poner las letras.** Cada tipo que nada obliga a coincidir con otro lleva una letra nueva, en el
   orden en que aparece, leyendo la firma de izquierda a derecha. Cuando el código obliga a que dos
   lugares tengan el mismo tipo, llevan la misma letra.

**misterio-3**, paso a paso. Hay un argumento, `x`. Con `x` no se hace nada: no se suma ni se le
aplica `car`, así que puede ser de cualquier tipo, `a`. El cuerpo es un `lambda` de un argumento,
`y`, con el que tampoco se hace nada: otro tipo cualquiera, `b`, que no tiene por qué ser el de `x`.
Ese `lambda` devuelve `x`, de tipo `a`. La firma es `a -> (b -> a)`, y como dato,
`'(a -> (b -> a))`. Por eso `(misterio-3 7)` es un procedimiento, y `((misterio-3 7) 'sol)` vale 7:
el `'sol` no se usa nunca.

**misterio-4**, paso a paso. Un argumento, `f`. En el cuerpo, `f` se aplica a dos argumentos,
`(f y x)`, así que es un procedimiento de dos argumentos. El cuerpo es un `lambda` que recibe `x` e
`y` y devuelve lo que devuelva `f`. Las letras: `f` recibe primero algo de tipo `a` y después algo
de tipo `b`, y devuelve un `c`. Como `f` recibe `y` en primer lugar, `y` es de tipo `a`, y `x`, de
tipo `b`. El `lambda` recibe `x` primero: su firma es `b a -> c`. En total:

```text
; firma: (a b -> c) -> (b a -> c)
'(((a b) -> c) -> ((b a) -> c))
```

La fila `((misterio-4 -) 2 10)` lo confirma: el procedimiento que sale recibe 2 y 10, y llama a
`(- 10 2)`, que vale 8.

**Un intento que falla.** En `misterio-5`, la composición, es fácil dar vuelta el orden y escribir
la firma como si primero se aplicara `f` y después `g`:

```text
'(((a -> b) (b -> c)) -> (a -> c))      ; equivocada
```

Esa firma dice que lo que devuelve `f` es lo que recibe `g`. El código dice otra cosa: en
`(f (g x))`, `x` entra en `g`, y lo que devuelve `g` entra en `f`. Las dos llamadas siguientes
muestran que el orden importa:

```scheme
(define misterio-5
  (lambda (f g) (lambda (x) (f (g x)))))

(list ((misterio-5 car cdr) '(sol luna mar))
      ((misterio-5 cdr car) '((sol luna) mar)))
```

La lista vale `(luna (luna))`: con `car` y `cdr`, primero se aplica el `cdr`; con `cdr` y `car`,
primero el `car`. La firma correcta parte de `f`, que va de `a` en `b`; `g` tiene que devolver lo
que recibe `f`, así que va de un tipo nuevo, `c`, en `a`; y la composición recibe lo que recibe `g`
y devuelve lo que devuelve `f`: `'(((a -> b) (c -> a)) -> (c -> b))`.

**misterio-6** recibe un procedimiento de dos argumentos y devuelve uno que los recibe **de a uno**:
`(((misterio-6 -) 10) 3)` aplica primero a 10, que da un procedimiento, y después a 3. Esa manera
de dar los argumentos se llama **currificación**, por el lógico Haskell Curry; la sección 1.5 la
anticipó en el recuadro de Haskell, y el capítulo 5 la estudia.

::: solucion 2-4-01
:::

**Ambigüedades.** `misterio-1` es `car` y `misterio-2` es `cdr`: aplicadas a cualquier par, dan lo
mismo. Pero un par de Scheme sirve también para armar listas, y `(misterio-2 '(1 2 3))` vale
`(2 3)`: el «segundo» de un par que es una lista es el resto de la lista. La firma
`'((par-de a b) -> b)` lo admite, porque `b` puede ser `(lista-de numero)`.

**Lo que Verificar no ve.**

- **Nombres.** Se eligen en un menú, que fija el vocabulario: hay ocho nombres para seis funciones,
  y dos de ellos, `identidad` y `aplicacion`, no corresponden a ninguna. El menú corrige la
  elección, pero no la razón: elegir `componer` para `misterio-5` porque recibe dos funciones,
  sin mirar en qué orden las aplica, da la respuesta correcta por un motivo incompleto. Fuera del
  menú, otros nombres describen lo mismo: `primera-componente` para `misterio-1`, `funcion-constante`
  para `misterio-3`, `volteada` para `misterio-4`, `compuesta` o `composicion` para `misterio-5`, y
  en inglés, los de Haskell: `fst`, `snd`, `const`, `flip`, `compose` y `curry`.
- **Firmas.** Las filas `escribir` comparan valores, así que aceptan solo la firma del archivo,
  letra por letra. `'((par-de b a) -> b)` dice lo mismo que `'((par-de a b) -> a)`, con las letras
  cambiadas: es la misma firma, pero no la que pide la regla de las letras en orden de aparición.
  Un paréntesis de más también se marca como distinto: `'((a) -> ((b) -> a))` dice lo mismo que
  `'(a -> (b -> a))`, pero un argumento solo va sin paréntesis.

### Otras soluciones

**Con nombre.** Una vez que se sabe qué hace cada una, se pueden definir con su nombre. Los
procedimientos quedan iguales; lo único que cambia es que ahora se leen:

```scheme
(define (primero par) (car par))
(define (segundo par) (cdr par))
(define (constante x) (lambda (y) x))
(define (intercambiada f) (lambda (x y) (f y x)))
(define (componer f g) (lambda (x) (f (g x))))
(define (currificada f) (lambda (x) (lambda (y) (f x y))))

(list (primero (cons 'mate 3))
      (segundo (cons 'mate 3))
      ((constante 7) 'sol)
      ((intercambiada -) 2 10)
      ((componer car cdr) '(sol luna mar))
      (((currificada -) 10) 3)
      ((intercambiada (intercambiada -)) 2 10))
```

La lista vale `(mate 3 7 8 luna 7 -8)`. La última llamada intercambia dos veces: el procedimiento
vuelve a recibir los argumentos en su orden, y vale `(- 2 10)`. `(define primero car)` también
funciona, y es más corto: liga el nombre `primero` al mismo procedimiento que `car`.

::: haskell Las seis, en Haskell
Las seis son funciones del Prelude de Haskell, y `ghci` da sus tipos:

```haskell
fst   :: (a, b) -> a
snd   :: (a, b) -> b
const :: a -> b -> a
flip  :: (a -> b -> c) -> b -> a -> c
(.)   :: (b -> c) -> (a -> b) -> a -> c
curry :: ((a, b) -> c) -> a -> b -> c
```

Hay dos diferencias con las firmas del ejercicio. La primera son las letras: Haskell no las pone en
orden de aparición, y en la composición, `(.)`, la primera letra es `b`. Es la misma firma que la
del ejercicio, con otros nombres para las variables. La segunda es `curry`: en Haskell, todas las
funciones reciben sus argumentos de a uno, así que la función de dos argumentos que recibe `curry`
es una que recibe un **par**, `(a, b)`. En Scheme, la función de dos argumentos es la que se
escribe `(lambda (x y) …)`, y `currificada` empieza desde ella.
:::

## Ejercicio 2-4-02 — Dominio y codominio {#ejercicio-2-4-02}

**Las firmas.** Para cada descripción hay dos preguntas: qué tipo de dato entra (si son varios, en
qué orden) y qué tipo de dato sale. El nombre de la función no importa, y su código tampoco: la
firma se puede escribir antes de saber cómo se calcula. El **dominio** de una función son los
valores que puede recibir, y el **codominio**, los que puede devolver: la firma los nombra por su
tipo.

::: solucion 2-4-02
:::

**`inicial`, primero con un intento que falla.** La primera letra de `"Rosario"` es la R. Una manera
de sacarla es `substring` (sección 1.3), que da el pedazo de cadena entre dos posiciones:

```scheme
(define (inicial nombre)
  (substring nombre 0 1))

(list (inicial "Rosario") (char? (inicial "Rosario")))
```

La lista vale `("R" #f)`: el resultado es la cadena `"R"`, de un carácter, y no el carácter `#\R`.
La firma dice `cadena -> caracter`, y esta versión es `cadena -> cadena`. La prueba «la inicial es
un caracter, no una cadena» falla, y con razón: quien use `inicial` y la compare con `char=?`
obtendría un error. `string-ref` (sección 1.3) da el carácter de una posición, y con la posición 0,
el primero: `(string-ref "Rosario" 0)` vale `#\R`.

**`entre?`, con los bordes.** La versión más directa compara con `<`:

```scheme
(define (entre? x menor mayor)
  (and (< menor x) (< x mayor)))

(list (entre? 5 1 10) (entre? 1 1 10) (entre? 10 1 10))
```

La lista vale `(#t #f #f)`: con `<`, los bordes quedan afuera. El enunciado dice «los dos
incluidos», así que la comparación es `<=`, y `(entre? 1 1 10)` y `(entre? 10 1 10)` valen `#t`.

**Ambigüedades.** «Entre» puede incluir los bordes o no, y por eso el enunciado lo dice. Si `menor`
es mayor que `mayor`, como en `(entre? 5 10 1)`, la solución responde `#f` para cualquier `x`: ningún
número es a la vez mayor o igual que 10 y menor o igual que 1. Y `inicial` no tiene respuesta para
la cadena vacía: `(inicial "")` da el error «valor fuera de rango: 0», porque no hay posición 0. La
firma no lo dice: dice que entra una cadena, y `""` es una cadena. Esa condición, «el nombre no es
vacío», es una **precondición**, y la sección 2.8 enseña a escribirla en el contrato.

**Lo que Verificar no ve.** Las firmas del bloque son comentarios: Verificar no las lee, y una
función con otra firma pasa las pruebas si da los mismos valores. En la tabla, Verificar compara
cada firma letra por letra: `'(numero numero numero -> booleano)`, sin los paréntesis de los
argumentos, es otro dato, y no la cuenta como correcta.

### Otras soluciones

**Una sola comparación.** En R5RS, `<=` recibe dos o más argumentos y responde si están en orden:
`(<= 1 5 10)` vale `#t` y `(<= 1 11 10)`, `#f`. Con tres, es justo la pregunta de `entre?`, y se
lee como la matemática, $1 \le x \le 10$:

::: solucion 2-4-02 con-una-comparacion Una sola comparación
:::

## Ejercicio 2-4-03 — Más funciones misteriosas {#ejercicio-2-4-03}

**El método.** Es el mismo de 2-4-01: contar los argumentos, mirar qué se hace con cada uno, mirar
qué devuelve el cuerpo y poner las letras. En estas funciones el paso 2 tiene más trabajo, porque
varios argumentos se usan juntos y eso obliga a que sus tipos coincidan.

**enigma-3.** Los cuatro argumentos son `p`, `f`, `g` y `x`. `p`, `f` y `g` se aplican a `x`: los
tres son procedimientos de un argumento, y los tres reciben el tipo de `x`, que es el primero que
aparece en ellos, `a`. `p` está en la condición del `if`, así que devuelve un booleano. `f` y `g`
están en las dos ramas, y cualquiera de las dos puede dar el resultado: tienen que devolver el
mismo tipo, `b`. La firma es `(a -> booleano) (a -> b) (a -> b) a -> b`. La fila de `enigma-3`
lleva los impares al par siguiente y deja los pares como están: es el «transformar según una
condición» de la guía de la UTN.

**enigma-4 y su error.** `enigma-4` recorre la lista hasta el primer elemento que cumple `p`. Si
ninguno cumple, la recursión llega a `'()` y pide su `car`: la fila de `'(4 0 8)` vale `error`. La
firma, `(a -> booleano) (lista-de a) -> a`, no lo dice: promete un `a` para cualquier lista, y no
siempre lo hay.

**enigma-7, paso a paso.** Tres argumentos: `p`, `f` y `m`. A `p` y a `m` se les aplica `car` y
`cdr`: son pares. `f` se aplica dos veces a dos argumentos: primero a las dos componentes de
adelante, `(car p)` y `(car m)`, y después a las dos de atrás. Como es la misma `f`, su primer
argumento tiene un solo tipo, `a`, y las dos componentes de `p` son de ese tipo: `p` es
`(par-de a a)`. Lo mismo con el segundo argumento, `b`, y las componentes de `m`. `f` devuelve un
`c`, y el resultado es un par de dos valores de `f`: `(par-de c c)`. Con `*`, `(cons 2 3)` y
`(cons 10 100)`, el resultado es `(20 . 300)`.

**El desafío, enigma-8.** Antes de buscar la firma conviene saber qué hace, y eso se calcula
reemplazando cada nombre por su definición, como en la sección 2.3. `punto` es la composición con
los argumentos de a uno: `(((punto f) g) x)` vale `(f (g x))`.

```text
(punto punto)
  = (lambda (g) (lambda (x) (punto (g x))))            ; f es punto
((punto punto) punto)
  = (lambda (x) (punto (punto x)))                     ; g es punto
(enigma-8 f)
  = (punto (punto f))
  = (lambda (g) (lambda (x) ((punto f) (g x))))        ; el f de punto es (punto f)
(((enigma-8 f) g) x)
  = ((punto f) (g x))
  = (lambda (y) (f ((g x) y)))                         ; el g de punto es (g x)
```

Entonces `enigma-8` recibe `f`, `g`, `x` e `y`, de a uno, y vale `(f ((g x) y))`: `g` recibe dos
argumentos de a uno, y `f` recibe su resultado. Se puede comprobar con un ejemplo:

```scheme
(define punto
  (lambda (f) (lambda (g) (lambda (x) (f (g x))))))
(define enigma-8 ((punto punto) punto))
(define (por-diez n) (* n 10))
(define (sumador n) (lambda (x) (+ n x)))

(list ((((enigma-8 por-diez) sumador) 3) 4)
      (por-diez ((sumador 3) 4)))
```

La lista vale `(70 70)`: las dos expresiones dan lo mismo. `sumador` es el de la sección 1.7, una
función de dos argumentos dados de a uno. Ahora la firma: `f` va de `a` en `b`; `g` recibe un `c`,
devuelve un procedimiento que recibe un `d`, y lo que sale de ese procedimiento entra en `f`, así
que es un `a`: `g` es `(c -> (d -> a))`. Después vienen `x`, de tipo `c`, e `y`, de tipo `d`, y el
resultado es el de `f`, `b`. Con los argumentos de a uno:

```text
; firma: (a -> b) -> ((c -> (d -> a)) -> (c -> (d -> b)))
```

::: solucion 2-4-03
:::

**Ambigüedades.** En `enigma-2`, `p` es un predicado, pero Scheme acepta como condición cualquier
valor: todo lo que no es `#f` cuenta como verdadero. Una `p` que devuelve números también
funcionaría, y la firma `(a -> booleano)` describe el uso que se espera, no todo lo que el
intérprete admite. `enigma-5` quita primero los que cumplen `q` y después los que cumplen `p`; el
resultado es el mismo en el otro orden, porque un elemento queda solo si no cumple ninguno de los
dos.

**Lo que Verificar no ve.** Como en 2-4-01, los nombres se eligen en un menú de nueve, con tres que
no corresponden a ninguna de las seis: `sin-los-que-cumplen`, que ya tiene su propia función,
`componer`, que recibe dos funciones y no tres, y `todos-cumplen?`, que confunde `or` con `and`.
Fuera del menú, otros nombres describen lo mismo: `aplicada` para `enigma-1`, `cumple-alguno?` para
`enigma-2`, `segun-condicion` para `enigma-3`, `composicion-de-tres` para `enigma-6`. En las firmas,
cualquier otro nombre para las letras es la misma firma, pero no la que pide la regla.

### Otras soluciones

**Sin el error de enigma-4.** Una versión que no falla cuando ninguno cumple tiene que devolver
algo en ese caso, por ejemplo `#f`:

```scheme
(define (primero-que-cumple p l)
  (cond ((null? l) #f)
        ((p (car l)) (car l))
        (else (primero-que-cumple p (cdr l)))))

(list (primero-que-cumple negative? '(4 0 -3 8 -1))
      (primero-que-cumple negative? '(4 0 8))
      (primero-que-cumple not '(#t #f #t)))
```

La lista vale `(-3 #f #f)`, y muestra el problema de esta versión: el `#f` del medio dice que
ninguno cumple, y el del final, que el primero que cumple es `#f`. Con `#f` como respuesta para
«ninguno», las dos cosas no se distinguen, y la firma ya no es `-> a`: el resultado es un `a` o un
booleano. La sección 2.8 vuelve sobre cómo escribir en el contrato los casos que no tienen
respuesta.

::: haskell Las firmas con condiciones
Algunas funciones de las guías de la UTN no se pueden escribir en Scheme con una firma del curso,
porque en Haskell su tipo lleva una **restricción de clase**: una condición sobre una variable de
tipo, escrita antes de `=>`. `ghci` da estos tipos:

```haskell
f1 a1 a2 a3 = a1 a3 == a2 a3
f1 :: Eq a => (t -> a) -> (t -> a) -> t -> Bool

f2 x y f = f x > f y
f2 :: Ord a => t -> t -> (t -> a) -> Bool

f3 x = "¡" ++ show x ++ "!"
f3 :: Show a => a -> [Char]

f4 f g = sum . map f . filter g
f4 :: Num c => (a -> c) -> (a -> Bool) -> [a] -> c

f5 a1 a2 a3 = a1 (a3 + 1) == a2 (a3 + 1)
f5 :: (Eq a, Num t) => (t -> a) -> (t -> a) -> t -> Bool
```

`Eq a` dice que los valores de tipo `a` se pueden comparar con `==`; `Ord a`, que se pueden ordenar
con `<` y `>`; `Num t`, que se pueden sumar; `Show a`, que se pueden escribir como texto. En las
firmas del curso no hay restricciones: donde Haskell dice `Num t => t`, el curso escribe `numero`,
y `equal?` de Scheme compara valores de cualquier tipo.

El desafío también está en el Prelude: `(.)(.)(.)` es la composición aplicada a sí misma, y su tipo
es `(b -> c) -> (a1 -> a2 -> b) -> a1 -> a2 -> c`, el de `enigma-8` con otras letras.
:::
