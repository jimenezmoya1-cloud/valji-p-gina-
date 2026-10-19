# Post útil y compartible: la receta del "test de la balanza"

Es la receta por defecto para @valjicr desde el 2026-10-19, cuando Danny calificó el carrusel "El test de la balanza" como el mejor post hecho hasta ahora. Ejemplo completo:

- Paquete: `valji-marketing/posts/2026-10-19-test-de-la-balanza.md`
- Código: `valji-marketing/posts/2026-10-19-test-de-la-balanza/src/` (`base.css`, `s1.html` a `s7.html`, `h1.html`, `render.sh`)
- Finales: `.../final/` y la vista de conjunto `final/vista-previa-carrusel.jpg`

Cuando el pedido diga "útil", "que se comparta", "viral", "educativo", o no diga nada, partí de acá. Para promos puras sigue mandando `promos-y-rifas.md`.

---

## 1. Elegir el ángulo: un número propio, no un consejo

La pregunta que decide el tema: **¿qué dato sobre sí mismo puede sacar el seguidor con este post?** Un consejo ("hidratate", "comé antes de correr") no se guarda. Un test que le entrega su número sí, porque ese número es suyo, lo quiere comparar y lo va a comentar.

Filtros, en orden:

1. **Se hace en casa, gratis o casi, en menos de una hora**, con algo que ya tiene (balanza, reloj, cronómetro, una libreta).
2. **El resultado es un número personal** que después se convierte en una decisión concreta (cuánto tomar, cuántos geles, a qué ritmo).
3. **El catálogo es la solución natural** del problema que destapa el número, sin forzarlo.
4. **No repite** tema ni producto de los últimos 3 posts (revisar `valji-marketing/posts/`).
5. **Tiene ancla en una fecha real** del calendario (`MARCA.md` §9), sin necesidad de promo.

Ideas que pasan los filtros (guardadas para próximas corridas):

- Tasa de sudor con la balanza (hecha el 2026-10-19).
- Cuántos gramos de carbohidrato por hora estás comiendo de verdad en un fondo (contar lo que llevás contra el objetivo de 60 g/h).
- Tu ritmo de carrera convertido en el kilómetro exacto de cada gel, según tu tiempo meta.
- El test de tolerancia del estómago: qué anotar en tres fondos para saber qué gel te cae bien.
- Cuánto sodio perdés: la gorra, la camiseta y la piel como señales, y qué hacer con cada una.

## 2. El arco del carrusel (7 láminas + historia)

| Lámina | Función | En el post modelo |
|---|---|---|
| 1 | **Hook que contradice algo que el atleta ya tiene o cree.** Frase corta, dos líneas, la segunda en naranja | "Tu reloj mide todo. Menos lo que sudás." |
| 2 | **Por qué importa**, con un solo número gigante | "2 %. Ese es tu margen." |
| 3 | **El test**, en tres pasos con palabras (Antes, Durante, Después), nunca 01/02/03 | Pesarse, correr 60 min, pesarse |
| 4 | **La cuenta con ejemplo**, el resultado gigante. Es la lámina para pantallazo: decir "Guardá esta lámina" | "1,2 L" por hora |
| 5 | **El número convertido en plan**: mínimo, máximo y la regla en una frase | "Tomá más que tu mínimo y nunca más de lo que sudás" |
| 6 | **La señal que todos reconocen + el producto** como solución, con sello de confianza | "¿Te queda sal blanca en la gorra?" + 5 Electrolytes y Hydro |
| 7 | **CTA consultivo** atado a la fecha real | "Mandanos tu número." + WhatsApp grande |
| Historia | Pregunta con quiz o pregunta abierta, centro libre para el sticker | "¿Cuánto sudás por hora?" |

El CTA nunca es "comprá". Es **"mandanos tu número"**: el que escribe llega con intención alta y con el dato que necesita la asesoría para armarle el pedido.

## 3. STEPPS, puntuado en el paquete

Leer la skill `contagious` y puntuar las seis palancas (0, 1 o 2) en una tabla dentro de la sección B. El post modelo sacó 9 de 12 (8 de 10). Las que tienen que estar en 2 sí o sí:

- **Valor práctico:** test + fórmula + plan, pensados para pantallazo.
- **Trigger:** atado a algo diario (la balanza, el reloj, el café de antes del fondo).
- **Moneda social:** el número propio que el atleta repite para verse informado.

La palanca que casi siempre queda en 1 es **Public**: resolverla en logística con el comentario fijado que pide el número y el repost en historias de los números de la comunidad el lunes siguiente.

## 4. Creative: HTML con fotos de Unsplash cinematográficas

Por defecto en HTML (ver `feedback_creative-html-vs-chatgpt` en memoria). ChatGPT solo para escenas sin texto ni producto, y avisando que la descarga es manual.

**Fotos (Unsplash, licencia libre):**

- Buscar desde el navegador de Claude: el endpoint `napi` pide autorización, así que hay que abrir `unsplash.com/s/photos/<búsqueda>?license=free` y, con `javascript_tool`, hacer `fetch` del HTML de búsqueda, parsearlo con `DOMParser` y leer cada `figure`. Descartar las de `plus.unsplash.com`.
- Bajar con `curl` de `https://images.unsplash.com/<photo-id>?w=2400&q=85&fm=jpg` a `src/assets/`.
- Armar una hoja de contactos con PIL para elegir (ojo: macOS no distingue mayúsculas en nombres de archivo).
- Elegir fotos **de cine**: luz dura o de noche, contraluz, alto contraste, detalle de piel o de objeto, sin caras reconocibles. Una foto distinta por lámina.
- Revisar cada foto a tamaño completo antes de usarla: textos en pantallas, logos o palabras off-brand. En el post modelo el reloj decía "Fat Burning" y se borró con PIL.
- Anotar autor y licencia de cada una (`og:title` de la página de la foto) en la tabla de fotos del paquete.

**Sistema visual (copiar `base.css` del post modelo):**

- Foto a sangre con gradación: `contrast(1.08)`, viñeta radial, grano 8 % en `overlay`, degradado negro solo donde vive el texto.
- Outfit 800 con tracking negativo para titulares, Inter 500 para el cuerpo. Blanco, naranja #F4A845 para la segunda línea o el dato clave, negro cálido #1A0F02 cuando el texto va sobre una foto clara.
- **Una composición distinta por lámina** y al menos una donde la tipografía juega con la foto (el "2 %" negro sobre el sol naranja).
- Producto real del catálogo recortado (`getbbox()` de PIL) con **sombra dura sin desenfoque** (`.prod`), nunca flotando sobre color plano.
- Prohibido: fondo crema, raya antes del rótulo, rótulos en mayúsculas muy espaciadas, 01/02/03, filetes divisorios, pastillas con borde fino.
- Render: `bash src/render.sh` (Chrome headless a 2x, 2160 × 2700 y 2160 × 3840 para la historia). Después armar `final/vista-previa-carrusel.jpg` y revisarla antes de entregar.

## 5. Rigor antes de entregar

- Cada número del post tiene fuente (en el modelo, ACSM 2007) o sale de una cuenta que se puede rehacer. Escribir la cuenta en la sección C del paquete.
- Incluir el límite o el riesgo del consejo (en el modelo: "si pesás más que al salir, tomaste de más"). Da credibilidad.
- Datos de producto solo de `app.js` (es la fuente viva: precios, sabores, agotados). Avisar lo que puede sorprender al cliente (el 5 Electrolytes de limón trae cafeína).
- Las fechas en el texto, exactas ("el 22 de noviembre"), no relativas ("faltan cinco semanas"), para que no se venzan según el día de publicación.
- Copy en voseo, sin rayas ni guiones, 0 a 2 emojis, exactamente 6 hashtags.

## 6. Logística que acompaña

- Publicar dos o tres días antes del fin de semana en que se hace el test (miércoles 18:00 a 19:00), no el lunes después de una carrera grande.
- Historia con quiz el sábado temprano, antes de los fondos.
- Primer comentario fijado que pide el número y da el ejemplo.
- Repost de los números de la comunidad el lunes siguiente.
- Respuesta modelo de WhatsApp para quien atiende, con precios de `app.js` y aclarando IVA y envío gratis.
- Dejar acordado quién contesta el fin de semana.
