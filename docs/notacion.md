# Notación del curso

Esta página reúne las notaciones que usa el curso para valores, estructuras de datos y términos del
cálculo lambda. Cada capítulo las presenta cuando las necesita; aquí quedan juntas para consultarlas.

## Valores

El valor de una expresión se escribe con una flecha doble: `E ⇒ v` se lee «la expresión `E` vale
`v`». Es lo que muestra el botón **Ejecutar** debajo de cada bloque, una línea por forma.

```scheme sin-ejecutar
(+ 1 2)          ; ⇒ 3
(list 1 2 3)     ; ⇒ (1 2 3)
```

## Cajas y punteros

Un par se dibuja como una caja partida en dos mitades: la izquierda guarda el `car` y la derecha el
`cdr`. Un dato simple, como un número o un símbolo, se escribe dentro de su mitad; un par se señala con
una flecha que sale del centro de la mitad, marcado con un punto. La lista vacía, `'()`, también se
señala desde el centro de su mitad, que queda vacía: un trazo corto baja hasta el símbolo ⏚, como la
conexión a tierra de un circuito. Ahí termina la cadena.

El par `(1 . 2)` es una sola caja con un dato en cada mitad:

```dot cajas
digraph {
  par [label="<car> 1|<cdr> 2"]
}
```

La lista `(1 2 3)` es una cadena de tres pares: el `cdr` de cada uno señala el siguiente, y el del
último señala la lista vacía.

```dot cajas
digraph {
  { rank=same; p1 p2 p3 }
  p1 [label="<car> 1|<cdr> "]
  p2 [label="<car> 2|<cdr> "]
  p3 [label="<car> 3|<cdr> ⏚"]
  p1:cdr:c -> p2
  p2:cdr:c -> p3
}
```

En la lista `((1 2) 3)` el primer elemento es otra lista: el `car` del primer par la señala con una
flecha hacia abajo.

```dot cajas
digraph {
  { rank=same; a1 a2 }
  { rank=same; b1 b2 }
  a1 [label="<car> |<cdr> "]
  a2 [label="<car> 3|<cdr> ⏚"]
  b1 [label="<car> 1|<cdr> "]
  b2 [label="<car> 2|<cdr> ⏚"]
  a1:cdr:c -> a2
  a1:car:c -> b1
  b1:cdr:c -> b2
}
```

La lista vacía puede estar también en un `car`: la lista `(() 1)` tiene dos elementos, y el primero es
la lista vacía.

```dot cajas
digraph {
  { rank=same; p1 p2 }
  p1 [label="<car> ⏚|<cdr> "]
  p2 [label="<car> 1|<cdr> ⏚"]
  p1:cdr:c -> p2
}
```

Un procedimiento que recorre una lista avanza por los `cdr` hasta encontrar ⏚. Por ejemplo, el largo de
una lista:

```mermaid
flowchart TD
  P{"¿la lista es ⏚?"}
  P -->|sí| V["el largo es 0"]
  P -->|no| R["1 + el largo del cdr"]
  R --> P
```

## Cómputos que no terminan

Un cómputo que no termina no tiene valor. Se escribe $E \Rightarrow \bot$: el símbolo $\bot$ (se lee
«fondo») indica que la evaluación de $E$ sigue para siempre. Nunca se confunde con ⏚, que es un valor:
la lista vacía.

## Cálculo lambda

Los términos del cálculo lambda se escriben como en el programa de la materia:

- una abstracción, $\lambda x.M$: la función de parámetro $x$ y cuerpo $M$;
- una aplicación, siempre entre paréntesis: $(M\ N)$ aplica $M$ a $N$;
- una sustitución, $[N/x]M$: el término $M$ con $N$ en lugar de cada aparición libre de $x$.

Un paso de reducción beta reemplaza una aplicación de una abstracción por el cuerpo con el argumento
sustituido:

$$
((\lambda x.M)\ N) \to_\beta [N/x]M
$$

Un grafo de reducción muestra todos los caminos de un término a sus reducidos. El término
$((\lambda x.x)\ ((\lambda y.y)\ z))$ tiene dos reducciones posibles, según cuál aplicación se reduzca
primero, y las dos llegan a la misma forma normal, $z$:

```mermaid
flowchart LR
  A["$$((\lambda x.x)\ ((\lambda y.y)\ z))$$"]
  B["$$((\lambda y.y)\ z)$$"]
  C["$$((\lambda x.x)\ z)$$"]
  D["$$z$$"]
  A -->|"$$\to_\beta$$"| B
  A -->|"$$\to_\beta$$"| C
  B -->|"$$\to_\beta$$"| D
  C -->|"$$\to_\beta$$"| D
```

En Scheme, el curso representa los mismos términos como listas: `(λ x M)` es una abstracción y
`(M N)` una aplicación. El código Scheme, en cambio, escribe siempre `lambda`.
