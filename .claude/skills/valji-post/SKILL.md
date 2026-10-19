---
name: valji-post
description: Genera un paquete completo para un post nuevo de Instagram de Valji (@valjicr) orientado a ventas, con el creative ya renderizado en HTML sobre fotos cinematográficas de Unsplash, caption, 6 hashtags, promo o rifa si aplica y logística. Por defecto sigue la receta del post útil y compartible ("El test de la balanza", 2026-10-19). Usar cuando el usuario escriba /valji-post o pida una propuesta de post, carrusel, contenido o publicación para el Instagram de Valji, incluso si dice "que sea útil", "que se vuelva viral" o "con fotos de Unsplash".
---

## Propósito y requisitos

Esta skill genera un paquete de contenido completo para un post de Instagram de @valjicr, orientado a ventas. El resultado cubre todo lo necesario para publicar: concepto, láminas finales renderizadas, caption, mecánica de promo o rifa si aplica, y logística de publicación.

**Requisito previo obligatorio:** debe existir el archivo `valji-marketing/MARCA.md`. Si no existe, avisá al usuario con este mensaje: "El documento maestro de marca `valji-marketing/MARCA.md` no existe. Necesitás crearlo primero para que la rutina pueda funcionar." y detené la ejecución.

---

## La vara: el post del 2026-10-19

Danny calificó el carrusel **"El test de la balanza"** como el mejor post hecho hasta ahora y pidió usarlo de modelo. Antes de diseñar, abrí:

- `valji-marketing/posts/2026-10-19-test-de-la-balanza.md` (el paquete)
- `valji-marketing/posts/2026-10-19-test-de-la-balanza/final/vista-previa-carrusel.jpg` (cómo se ve)
- `valji-marketing/posts/2026-10-19-test-de-la-balanza/src/` (el código: copiar `base.css` y `render.sh`)

La receta está escrita en `referencias/post-util-viral.md`. En corto: **un test casero que le da al seguidor su propio número**, convertido en un plan concreto, con STEPPS de *Contagious* puntuado, fotos de Unsplash de cine a sangre, una composición distinta por lámina, producto real con sombra dura, datos con fuente y un CTA consultivo ("mandanos tu número") atado a una fecha real.

Si el post de turno es de otro pilar (producto directo, promo), mantené el mismo estándar de creative y de rigor aunque cambie el arco.

---

## Flujo de trabajo

1. **Cargar el cerebro.** Leer `valji-marketing/MARCA.md` completo. Si no existe, avisar y detenerse. Para datos de producto (precio, sabores, agotados, marcas activas) la fuente viva es `app.js`: `MARCA.md` puede listar marcas ya archivadas.
2. **Revisar el historial.** Listar `valji-marketing/posts/` y leer los 3 a 5 posts más recientes para conocer temas, productos y pilares ya usados. Revisar `valji-marketing/PENDIENTES.md`.
3. **Intentar leer Instagram.** Buscar en la web actividad reciente de @valjicr e intentar un fetch de `instagram.com/valjicr`. Si el resultado es pobre o vacío, usar el snapshot de la sección 8 de `MARCA.md` + el historial y la memoria del proyecto. Solo si no hay forma de saber qué se publicó, hacer UNA pregunta corta: "¿Qué publicaste en los últimos días?". Nunca inventar datos ni detener la rutina por esto.
4. **Decidir el post.** Elegir tema + objetivo de venta + formato rotando entre los 4 pilares (ver más abajo). Por defecto aplicar la receta de `referencias/post-util-viral.md` y cargar la skill `contagious` para puntuar STEPPS.
5. **Producir el creative.** Por defecto en HTML: fotos de Unsplash cinematográficas (cómo buscarlas y bajarlas está en la receta), sistema de `base.css` del post modelo, render con `bash src/render.sh` y revisión de la vista de conjunto antes de seguir. Corregir todo lo que se vea como plantilla de IA (ver reglas de calidad).
6. **Escribir el paquete** (ver "El paquete de salida"), aplicando las guías de `referencias/`.
7. **Guardar, mandar y avisar.** Paquete en `valji-marketing/posts/AAAA-MM-DD-<tema>.md`, código en `.../AAAA-MM-DD-<tema>/src/`, finales en `.../final/`. Agregar los pasos de publicación a `valji-marketing/PENDIENTES.md`. Mandarle a Danny la vista de conjunto y los PNG finales, y avisarle que está listo con el caption para pegar.

---

## Pilares de contenido

La rutina rota entre cuatro pilares, revisando el historial de `valji-marketing/posts/` para no repetir el mismo pilar en posts consecutivos. Cada pilar tiene un objetivo de venta distinto:

1. **Producto directo:** presentar un producto del catálogo de frente, con sus características, diferenciadores y precio. El foco es la compra inmediata. Funciona mejor con un único producto protagonista conectado con el perfil del atleta que más lo necesita.

2. **Educación / valor:** enseñar algo concreto y verificable sobre nutrición deportiva, sobre el cuerpo del atleta o sobre cómo usar un producto. Es el pilar del post modelo y el que más alcance le da a una cuenta de ~2.100 seguidores: lo que se guarda y se comparte. Cada post educativo termina con un camino de compra.

3. **Prueba social:** testimonios reales, atletas ticos que usan los productos, resultados en competencias del calendario costarricense. Incluir los sellos de confianza relevantes (Cologne List®, NSF, Informed Sport, trayectoria desde 1997).

4. **Promo / rifa / urgencia:** descuento con código, rifa de engagement, bundle o campaña ligada a una fecha del calendario deportivo. Uno de cada tres o cuatro posts como mucho; las promos pierden fuerza si se lanzan seguido. Confirmar en `app.js` si los códigos están activos.

**Regla de no-repetición:** si en los últimos 3 posts aparece el mismo pilar, producto o ángulo, elegir otro. **Excepción:** si `valji-marketing/posts/` está vacío (primera corrida), empezar por "producto directo" sin restricción.

Todo post de cualquier pilar lleva CTA. El pilar educativo no es excusa para omitir el llamado a la acción.

---

## El paquete de salida

Llenar esta plantilla completa en cada corrida. No dejar secciones vacías ni con placeholders genéricos. Cada campo es una decisión accionable.

```
# Post Valji · [tema] · [fecha]

> Estado (listo para subir / qué falta), dónde están los finales y cómo se re-renderiza.

## A. Encabezado
- Tema, formato, pilar (y por qué rota respecto a los últimos 3), producto, ancla real, ruta de venta

## B. Concepto
[El ángulo, por qué vende ahora, y la tabla STEPPS con puntaje y la palanca a subir.]

## C. Creative
[Tabla lámina por lámina: foto, qué dice. Tabla de fotos con autor y licencia. Retoques hechos. Datos que sostienen el texto, con fuente y cuentas.]

## D. Caption
[Hook + cuerpo + CTA + exactamente 6 hashtags, siguiendo referencias/captions-y-hashtags.md]
Primer comentario (fijarlo): [...]

## E. Promo / rifa
[Mecánica completa si aplica, siguiendo referencias/promos-y-rifas.md. Si no aplica, "Sin promo en este post" y por qué.]

## F. Logística
- Día y hora para publicar, historias (con stickers y enlaces), repost de la comunidad, enlace con UTM, interacción, respuesta modelo de WhatsApp y quién contesta el fin de semana

## G. Gancho de venta medible
[Acción de conversión objetivo, meta y señales a los 7 días.]

## H. Alternativas consideradas
[1-2 ángulos descartados y por qué.]
```

Si el post se hace con ChatGPT en vez de HTML (escena fotográfica sin texto ni producto, o pedido explícito de Danny), la sección C lleva el prompt siguiendo `referencias/prompt-imagen.md`, con una foto de referencia real del repositorio, y se avisa que generar y descargar la imagen es paso manual.

---

## Reglas de calidad

Antes de entregar, verificar todas. Si alguna falla, corregir antes.

- **Todo en español**, en voseo costarricense, sin rayas ni guiones como separador, 0 a 2 emojis. Consultar las listas SÍ y NO de `MARCA.md` §5.
- **Exactamente 6 hashtags:** #Valji y #ValjiCR fijos + 4 que rotan sin repetir el set del post anterior.
- **Creative sin tics de IA:** nada de fondo crema, raya antes del rótulo, rótulos en mayúsculas muy espaciadas, índices 01/02/03, filetes divisorios, pastillas con borde fino, productos flotando sobre color plano con sombra difusa, ni la misma retícula repetida en todas las láminas.
- **Fotos revisadas a tamaño completo:** nada off-brand en pantallas, ropa o fondos (el reloj del post modelo decía "Fat Burning" y se retocó). Licencia Unsplash verificada y autor anotado.
- **Cada número tiene fuente o cuenta verificable**, y el consejo incluye su límite o riesgo. Sin promesas médicas.
- **Fechas exactas en el texto** ("el 22 de noviembre"), no relativas, para que no se venzan según el día de publicación.
- **Datos de producto desde `app.js`:** precio, sabor, cafeína, agotados, marcas activas.
- **Ruta de venta concreta:** WhatsApp (wa.me/50686724000), valjicr.com o las dos.
- **Un paquete principal, no varios.** Las alternativas van en la sección H.

---

## Casos borde

**No hay foto de Unsplash que sirva para una lámina.** Probar otras búsquedas en inglés (la luz y el encuadre importan más que el tema exacto: "dramatic light", "night", "close up"). Si igual no aparece, usar una lámina de solo tipografía sobre una textura fotográfica (asfalto, gotas, tela) antes que un color plano.

**Un producto no tiene foto de buena calidad en el repositorio.** Usar la que hay en `assets/img/productos/`, recortada con `getbbox()`, y anotar en la sección C: "La foto disponible en `[ruta]` tiene calidad limitada; conviene fotografiar el empaque físico."

**La información de `MARCA.md` parece desactualizada** (precios, marcas archivadas, fechas que ya pasaron). Mandan `app.js` para producto y la memoria del proyecto para resultados. Agregar al final del paquete: "Algunos datos de `MARCA.md` podrían necesitar actualización: revisá [campo] antes de publicar."

**`valji-marketing/posts/` está vacío.** Primera corrida: empezar por "producto directo" sin restricción de no-repetir.

**Instagram bloquea el acceso automático.** Es lo normal. Usar la sección 8 de `MARCA.md`, el historial de `posts/` y la memoria del proyecto. Preguntar solo si de verdad no hay contexto.

---

## Referencias

Leer el archivo correspondiente antes de escribir cada parte:

- **Concepto y creative (B y C):** `.claude/skills/valji-post/referencias/post-util-viral.md`. Elegir el ángulo con los filtros, seguir el arco de 7 láminas + historia, puntuar STEPPS, buscar y procesar las fotos de Unsplash, y aplicar el checklist de rigor.
- **Caption (D):** `.claude/skills/valji-post/referencias/captions-y-hashtags.md`. Estructura hook, desarrollo, CTA y hashtags; tipos de hook; CTA según objetivo; banco de hashtags.
- **Promo / rifa (E):** `.claude/skills/valji-post/referencias/promos-y-rifas.md`. Tipo, mecánica campo por campo y código válido según `app.js` y `MARCA.md` §9. Si no hay promo, explicar por qué.
- **Solo si el creative va por ChatGPT:** `.claude/skills/valji-post/referencias/prompt-imagen.md`. Anatomía del prompt, técnicas de realismo y checklist.
