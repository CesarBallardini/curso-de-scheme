# Curso de Scheme

Este curso presenta la programación funcional con Scheme. Está pensado para estudiantes de segundo
año que se encuentran por primera vez con el paradigma funcional, y acompaña la unidad funcional de
**Paradigmas de Programación** de la Universidad Tecnológica Nacional, en particular el programa de
la Facultad Regional Santa Fe (FRSF).

## A quién se dirige

Se supone que quien lee ya programó en un lenguaje imperativo: conoce variables, condicionales,
ciclos y funciones. No se supone ningún contacto previo con Scheme ni con otro lenguaje funcional.
Las ideas del curso valen también para Haskell, ML o Miranda, los lenguajes que usan otras
facultades regionales; por eso algunos capítulos incluyen recuadros con la misma idea escrita en
Haskell o en ML.

## Organización

| Parte | Tema | Estado |
|---|---|---|
| [I](./parte-1/) | Programación funcional pura: transparencia referencial, recursión, orden superior, datos como listas, evaluación diferida, cálculo lambda e inducción | En preparación |
| II | Basada en *Simply Scheme* | Pendiente |
| III | Basada en *Structure and Interpretation of Computer Programs* | Pendiente |
| IV | Scheme avanzado: estilo de paso de continuaciones (CPS) y colectores; `call/cc`, con salidas tempranas, generadores, corrutinas y motores; búsqueda con vuelta atrás y no determinismo con `amb` (acertijos lógicos, las ocho reinas); un resolvedor SAT y el algoritmo de Wang para la lógica proposicional; un Prolog pequeño con unificación; las máquinas abstractas CK y CEK, con excepciones; trampolines | Pendiente |

La Parte I ocupa **seis semanas**, un capítulo por semana, con una dedicación estimada de 10 a 12
horas semanales. Usa solo Scheme R5RS y nada con efectos laterales: ningún programa imprime,
lee archivos ni modifica variables. Cada resultado se muestra como el valor que escribe el
intérprete, con la notación `E ⇒ v`: la expresión `E` vale `v`.

## Cómo se usan los bloques de código

Cada ejemplo y cada ejercicio es un bloque editable que se ejecuta en el propio navegador, sin
instalar nada. Scheme se descarga la primera vez que se pulsa un botón y luego queda en la memoria
de la página.

- **Ejecutar** evalúa cada forma del bloque y muestra su valor con `⇒`. Un error se informa en
  castellano y detiene la ejecución en esa forma. El atajo de teclado es Ctrl+Intro.
- **Verificar** aparece solo en los ejercicios: ejecuta el código del bloque y después un conjunto
  de pruebas ocultas, e informa cada una con ✔ o ✘, el valor obtenido y el esperado.
- **Detener** interrumpe una ejecución que no termina, por ejemplo una recursión sin caso base.
  Además, toda ejecución se detiene sola a los cinco segundos.
- **Restaurar** devuelve el bloque a su código original.

En el editor, Ctrl+\ (Cmd+\ en Mac) escribe la letra λ, como en DrRacket: el capítulo 6 la usa
para escribir como datos los términos del cálculo lambda. En un bloque cuyo código ya tiene λ hay
además un botón λ junto a Ejecutar, y la tecla \ escribe λ, salvo en un carácter, en una cadena y
en un comentario, donde queda como barra: así λ se escribe con cualquier teclado.

Cada bloque es independiente: lo que se define en uno no existe en los demás. Se puede probar con
el bloque siguiente, que define un nombre y lo usa.

```scheme
(define saludo "¡Hola, mundo!")
saludo
(string-length saludo)
```

## Requisitos del navegador

Los bloques necesitan un navegador actual con WebAssembly GC: Chrome o Edge 119 o posterior,
Firefox 121 o posterior, o Safari 26 o posterior.
