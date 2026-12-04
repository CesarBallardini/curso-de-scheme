# Capítulo de prueba

::: ejemplo 1-1-bien
:::

::: ejercicio 1-1-01
Escribir `doble`.
:::

```scheme
(define (bien x) (* x x))
```

::: contraejemplo
```scheme
(define contador 0)
(set! contador (+ contador 1))
```
:::

```scheme sin-ejecutar
(define (mal x) (display x))
```

```haskell
doble :: Int -> Int
```
