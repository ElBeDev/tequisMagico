# Redes sociales: Facebook e Instagram (nov 2026)

El 28 nov 2026 se decidió dar el paso a Facebook e Instagram. El correo solo no basta para llegar a los negocios del registro, y muchos viven en Facebook, no en su correo. Hay dos objetivos:

1. **Tener las redes de Tequis Mágico activas**, con publicaciones constantes, para que la marca se vea viva cuando un negocio revise quién le escribe.
2. **Escribirles por Facebook o Instagram a los negocios** que ya recibieron (o van a recibir) el correo de la [campaña](campana-correos-2026-11.md).

Este archivo dice en qué vamos y cómo se hace cada paso. **Al avanzar, se actualiza la lista de estado.**

## Estado

| Paso | Estado |
|---|---|
| Página de Facebook "Tequis Mágico" | ✅ Hecha |
| Instagram @tequismagicomx profesional y conectado a la página | ✅ Hecho |
| Portafolio comercial `tequismagicomx` con la página y el Instagram | ✅ Hecho |
| App `tequisMagicoPublicador` creada en Meta for Developers y dentro del portafolio | ✅ Hecha |
| Privacidad, términos y correo de contacto en la app | ✅ Puestos |
| Ícono, categoría ("Negocios y páginas"), términos, URL de eliminación de datos y dominio en la app | ✅ 29 nov |
| Publicar la app (pasar de "Sin publicar" a Live) | ⏸ Bloqueado: Meta pide "completar todos los requisitos" (la verificación del negocio, entre otros). Ver abajo si hace falta |
| Usuario del sistema `tequis-bot` con token que no caduca | ✅ 29 nov |
| Facebook: foto de perfil (el Globo), portada, presentación y enlace al Instagram | ✅ 29 nov |
| Instagram: foto, nombre, presentación y enlaces | ✅ 29 nov (foto y presentación desde instagram.com; nombre desde el Centro de cuentas, con la contraseña del dueño; enlaces desde el celular) |
| Restablecer la clave secreta de la app (se pegó en un chat) | ⬜ Falta |
| Activar los mensajes de Instagram en la bandeja de Business Suite | ⬜ Opcional |
| La web enlaza las redes: íconos en el pie de página (`rel="me"`) y `sameAs` de la organización en el JSON-LD de la portada y las guías (`SITE_SOCIAL`/`SITE_ORG` en `web/lib/data.ts`), y la pestaña "Más" de la app de iOS (sale en la siguiente versión) | ✅ 29 nov, desplegado |
| Script `deploy/meta-post.mjs` para publicar en las dos redes | ✅ 29 nov (probado en ensayo; falta la primera publicación real) |
| Primeras 6 a 9 publicaciones | ✅ 7 publicaciones: 4 el 29 nov y 3 el 9 dic (bitácora abajo) |
| Primeros mensajes a negocios | ✅ 30 nov: 9 por Instagram ([bitácora](campana-correos-2026-11.md#mensajes-por-instagram-30-nov-2026)) |

Revisado por dentro el 28 nov 2026: la página, el Instagram y la app ya están en el portafolio y el único administrador de la app es el dueño.

### Lo que se hizo el 29 nov 2026

- **App:** ícono (el Globo, `icono-verde-1024.png`), categoría "Negocios y páginas", términos en `https://tequismagico.com/terminos` y eliminación de datos en `/privacidad`. Al darle **Publicar** sale "No se pudo publicar esta app porque no se completaron todos los requisitos": la app trae 15 casos de uso (anuncios, WhatsApp, Threads, catálogos…) y el portafolio no está verificado. **No hace falta para publicar en lo nuestro:** el token del usuario del sistema funciona con la app sin publicar. Lo único por confirmar es si una publicación hecha con la app sin publicar la ve todo el mundo; se revisa con la primera publicación (abrir el enlace sin sesión). Si no se ve, las opciones son quitar los casos de uso que no usamos y volver a intentar, o verificar el negocio.
- **Usuario del sistema `tequis-bot`** (id `61597264042380`), rol **Employee**, no Admin: con control de la página, el Instagram y la app alcanza, y si el token se filtra no da acceso al resto del portafolio. Activos:
  - Página: Contenido, Actividad de la comunidad, Mensajes y Estadísticas.
  - Instagram: Contenido, Mensajes, Actividad de la comunidad y Estadísticas.
  - App: Desarrollar app.
- **Token** que no caduca, guardado en `~/.config/tequis/meta-token.txt` (copiado con el botón de Meta y `pbpaste`, sin pasar por ningún chat). Permisos: `pages_show_list`, `pages_read_engagement`, `pages_manage_posts`, `pages_manage_engagement`, `pages_manage_metadata`, `pages_messaging`, `read_insights`, `instagram_basic`, `instagram_content_publish`, `instagram_manage_comments`, `instagram_manage_insights`, `instagram_manage_messages` y `business_management`. Para generarlo se aceptaron la política de no discriminación de Meta y sus Platform Terms y Developer Policies (con el sí del dueño).
- **Facebook:** foto de perfil (el Globo), portada de marca ([`../marca/redes/portada-facebook.png`](../marca/redes/portada-facebook.png), 1640 × 624, cabe en el recorte de celular), presentación "Guía independiente de Tequisquiapan, Pueblo Mágico: qué hacer, dónde comer y dónde dormir." y enlace al Instagram. La web y el correo ya estaban.
- **El API no deja editar perfiles:** cambiar foto o presentación de la página da error de permisos aunque el token tenga `pages_manage_metadata`, y el perfil de Instagram no se puede tocar por API. Eso se hace a mano (Business Suite → Editar página de Facebook). Para editar Instagram desde Business Suite, Meta pide "verificar la cuenta" iniciando sesión en Instagram; en el Chrome de la Mac la sesión abierta de Instagram es la cuenta personal del dueño, no @tequismagicomx.

## Datos de la cuenta

Estos identificadores no son secretos; las llaves sí, y **nunca van en el repo**.

| Qué | Valor |
|---|---|
| Portafolio comercial | `tequismagicomx`, id `1149638317914964` |
| Página de Facebook | Tequis Mágico, id `1499316263258539`, [facebook.com/tequismagicomx](https://www.facebook.com/tequismagicomx) (nombre de usuario desde el 29 nov 2026; antes solo `profile.php?id=61597246731587`) |
| Instagram | @tequismagicomx |
| App | `tequisMagicoPublicador`, id `1480899650672781` (tipo Business) |
| Instagram para el API | id `17841480349945279` |
| Usuario del sistema | `tequis-bot`, id `61597264042380` (Employee) |
| Llaves (solo en la Mac) | `~/.config/tequis/meta-app-id.txt`, `meta-app-secret.txt` y `meta-token.txt`, con `chmod 600` |

## Lo que Meta no deja hacer

**Una página no puede escribirle primero a nadie por el API**, ni en Messenger ni en Instagram. Solo se puede contestar a quien escribió antes, y dentro de las 24 horas. Tampoco se automatiza desde el navegador: una página nueva que manda muchos mensajes a desconocidos es lo que Meta marca como spam, y nos pueden bloquear la página.

Por eso:
- **Publicar** sí se hace por API, con el script, y cada publicación sale solo con el sí del dueño.
- **Los mensajes a negocios se mandan a mano.** Claude escribe cada mensaje y el dueño lo manda.

## Pasos que faltan (los hace el dueño)

### 1. Terminar la configuración de la app

En [developers.facebook.com](https://developers.facebook.com) → la app → Configuración de la app → **Básica**:

- **Ícono (1024 × 1024):** [`web/public/logo/icono-verde-1024.png`](../../web/public/logo/icono-verde-1024.png).
- **Categoría:** la más cercana a negocios o páginas.
- **URL de instrucciones para la eliminación de datos:** `https://tequismagico.com/privacidad`. Su sección de Derechos ARCO explica cómo pedir que se borren los datos.
- **Dominios de la app:** `tequismagico.com`.
- **Guardar cambios**, y luego **Publicar**. En modo "Sin publicar", lo que publique la app probablemente solo lo vean quienes tienen un rol en ella. Como la app solo usa nuestra página y nuestro Instagram, no debería pedir revisión de Meta. Si al publicar la pide, se anota aquí qué pantalla salió.

### 2. Usuario del sistema y token (✅ hecho el 29 nov 2026, con rol Employee)

En [business.facebook.com](https://business.facebook.com) → Configuración → Usuarios → **Usuarios del sistema**:

1. **Agregar**: nombre `tequis-bot`, rol **Administrador**.
2. **Asignar activos**, con control total: la página Tequis Mágico, la cuenta de Instagram y la app `tequisMagicoPublicador`.
3. **Generar token**: elegir la app, caducidad **Nunca**, y marcar estos permisos:
   - Página: `pages_show_list`, `pages_read_engagement`, `pages_manage_posts`, `pages_manage_engagement`
   - Instagram: `instagram_basic`, `instagram_content_publish`, `instagram_manage_comments`
   - `business_management`
   - Para contestar a quien nos escriba (opcional): `pages_messaging` e `instagram_manage_messages`
4. Copiar el token y guardarlo en la terminal, **sin pegarlo en ningún chat**:
   ```
   pbpaste > ~/.config/tequis/meta-token.txt && chmod 600 ~/.config/tequis/meta-token.txt
   ```

### 3. Restablecer la clave secreta

La clave secreta se pegó una vez en un chat. En Básica → Clave secreta de la app → **Restablecer**. Meta pide volver a escribir la contraseña de Facebook, así que lo hace el dueño (Claude lo intentó el 29 nov y se detuvo ahí). Ningún script usa la clave secreta: publicar va con el token del usuario del sistema. Luego, con la nueva copiada:
```
pbpaste > ~/.config/tequis/meta-app-secret.txt && chmod 600 ~/.config/tequis/meta-app-secret.txt
```

### 4. Mensajes de Instagram en Business Suite (opcional)

En la portada de Business Suite hay un aviso sobre los mensajes de Instagram, con el botón **Empezar**. Al activarlo, los mensajes directos de Instagram salen en la misma bandeja que los de Facebook, y desde ahí se mandan los mensajes a los negocios. El 29 nov 2026 el botón **Confirmar** se quedaba cargando sin terminar; lo más probable es que antes haya que verificar la cuenta de Instagram en Business Suite (iniciar sesión con @tequismagicomx), lo mismo que pide "Editar perfil de Instagram".

### 5. Perfil de Instagram (✅ hecho el 29 nov 2026)

El API no lo permite y la web de Instagram no deja editar enlaces. En la app, con la cuenta @tequismagicomx → **Editar perfil**:

- **Foto:** el Globo, [`web/public/logo/icono-verde-1024.png`](../../web/public/logo/icono-verde-1024.png) (mandarla al celular por AirDrop).
- **Nombre:** `Tequis Mágico | Tequisquiapan` (29 de 30 caracteres; el nombre sí cuenta para la búsqueda de Instagram).
- **Presentación** (125 de 150 caracteres):
  ```
  Guía independiente de Tequisquiapan, Pueblo Mágico 🎈
  Qué hacer, dónde comer y dónde dormir
  Solo lugares con datos confirmados
  ```
- **Enlaces:** `https://tequismagico.com` con el título "Guía de Tequis", y `https://www.expedia.mx/shop/tequismagico` con el título "Hoteles en Expedia #ad" (la marca #ad la piden los términos de Expedia, 9.2).
- **Categoría:** Guía de turismo (ya está).

## Lo que sigue (lo hace Claude con el token)

1. ✅ IDs sacados y permisos probados (`node deploy/meta-post.mjs --estado`).
2. ✅ `deploy/meta-post.mjs`: publica una foto con texto en la página y en Instagram. Sin `--publicar` solo enseña lo que haría. Para Instagram convierte la foto a JPEG, la sube por `scp` a `/srv/tequis/uploads/redes/` del VPS y la pasa como `https://panel.tequismagico.com/uploads/redes/<archivo>`.
3. Proponer las primeras publicaciones, sacadas de las guías, los lugares confirmados (`content_verified = true`) y los eventos. Cada una se enseña antes y sale solo con el sí del dueño. ✅ Las primeras 4 salieron el 29 nov (bitácora abajo); faltan 2 a 5 más antes de los mensajes a negocios.
4. ✅ Con la app sin publicar, la primera publicación de Facebook salió con privacidad "Público" (`privacy.value = EVERYONE`, `is_published = true`), así que no hace falta publicar la app.

## Bitácora de publicaciones

Los textos y fotos de cada publicación se guardan junto a este archivo en [`redes/`](redes/) con el número de la tabla.

| # | Fecha | Tema | Foto | Facebook | Instagram |
|---|---|---|---|---|---|
| 02 | 29 nov 2026 | Villa Navideña → `/guias/navidad` | Parroquia de noche, Jjos2018, CC BY-SA 4.0 | [post](https://www.facebook.com/122094221427574891/posts/122094221415574891) | [post](https://www.instagram.com/p/DgWENqcoFkr/) |
| 03 | 29 nov 2026 | Fin de semana → `/guias/fin-de-semana` | Plaza y quiosco, AlejandroLinaresGarcia, CC BY-SA 3.0 | [post](https://www.facebook.com/122094221427574891/posts/122094222903574891) | [post](https://www.instagram.com/p/DgWE3S8oIRc/) |
| 04 | 29 nov 2026 | Tequis en un día → `/guias/en-un-dia` | Portales (recortada a 4:5), A01703787 Edith, CC BY-SA 4.0 | [post](https://www.facebook.com/122094221427574891/posts/122094223467574891) | [post](https://www.instagram.com/p/DgWFe-tIDHm/) |
| 01 | 29 nov 2026 | Tienda de Expedia (#ad) → `expedia.mx/shop/tequismagico` | Tarjeta de marca, [`../marca/redes/post-travel-shop.png`](../marca/redes/post-travel-shop.png) | [post](https://www.facebook.com/122094221427574891/posts/122094223965574891) | [post](https://www.instagram.com/p/DgWGHOzDVuo/) |
| 05 | 9 dic 2026, 20:16 | Villa Navideña abre el domingo: encendido, horario, pista de hielo y nevadas → `/guias/navidad` | Parroquia al anochecer (`Tequis.jpg`, recortada a 4:5), Jjos2018, CC BY-SA 4.0 | [post](https://www.facebook.com/122094221427574891/posts/122102489025574891) | [post](https://www.instagram.com/p/DgwD3TQIF6j/) |
| 06 | 9 dic 2026, 21:15 | Hoteles con alberca climatizada (noches de 5.6 °C) → `/lugares/hospedaje/con-alberca-climatizada` | Tequis Hotel Pool (4), Carl Campbell, CC BY 2.0 | [post](https://www.facebook.com/122094221427574891/posts/122102524149574891) | [post](https://www.instagram.com/p/DgwLb-6oIje/) |
| 07 | 9 dic 2026, 21:35 | Tequis sin gastar → `/guias/gratis` | Tequis Plaza I, Carl Campbell, CC BY-SA 2.0 | [post](https://www.facebook.com/122094221427574891/posts/122102532171574891) | [post](https://www.instagram.com/p/DgwM3OUIICt/) |
| 11 | 14 dic 2026, 20:49 | **Primer video:** reel de 23 s, "Así se encendió la Villa Navideña" → `/evento/villa-navidena` | Tomas de los reels del Municipio, con crédito en pantalla y en el texto; sin audio | [reel](https://www.facebook.com/reel/2223075951892824/) | [reel](https://www.instagram.com/reel/Dg8_nLGBEXy/) |
| 08 | 14 dic 2026, 20:50 | Agenda de la Villa, 15 al 20 dic → `/evento/villa-navidena` | Tarjeta de marca [`post-villa-semana-15-20.png`](../marca/redes/post-villa-semana-15-20.png) | [post](https://www.facebook.com/122094221427574891/posts/122108745765574891) | [post](https://www.instagram.com/p/Dg8_vSUGmf4/) |

### 9 dic 2026: Villa Navideña y más movimiento

- Del 29 nov al 9 dic no salió nada. Antes de publicar sobre la Villa se buscaron noticias: el 7 dic el municipio (secretario de Turismo, Iván Reséndiz Guerrero) dio sede, horarios y **pista de hielo gratis**, con las mismas cifras en AlertaQro, Al Minuto y Amanecer. La guía `/guias/navidad` todavía decía que la sede no se anunciaba y que en Tequis no habría pista de hielo. Se corrigió en español e inglés (`web/lib/guides.ts`, `web/lib/i18n/guides-en.ts`, también la guía "gratis"), se actualizó el evento Villa Navideña en la base y en `data-en.ts`, y se desplegó la web **antes** de publicar.
- **Regla que sale de esto:** antes de publicar sobre un evento, buscar noticias de esa semana y comparar con la guía o ficha a la que lleva el enlace. Si la web está desactualizada, se corrige y despliega primero.
- Salieron a las 20:16, 21:15 y 21:35 (la 06 con un `sleep` en segundo plano; la 07 se adelantó a pedido del dueño). El script publica al momento: el API de Instagram no programa publicaciones.
- Fotos de Commons sin usar todavía en redes: `Una_tarde_en_la_Parroquia.JPG` (Christian Espino Cruz, CC BY-SA 4.0) y `TemploSantaMaríaTequis.jpg` (Thelmadatter, CC BY-SA 3.0). Para el viernes conviene una sobre `/este-fin-de-semana`.

### 13 dic 2026: programa oficial de la Villa Navideña

- **Fuente:** la página de Turismo municipal, [Tequisquiapan.travel](https://www.facebook.com/Tequisquiapan.travel) en Facebook (la mandó el dueño). Ahí salieron el programa oficial (8 carteles, 12 dic), la pista de hielo en el Parque La Pila (10 dic), "Alicia y la magia de la Navidad" sobre hielo (13 dic), la exposición "Geometría de invierno" y la Orquesta Comunitaria. Se cotejó con Amanecer y AlertaQro del 12 dic. **Para las siguientes semanas, revisar esa página primero:** es donde el municipio publica antes que nadie.
- **Corrección:** la 05 dijo que la pista abre de lunes a jueves hasta las 22:00; son las 21:00, y está en el Parque La Pila (el carrusel y las nevadas, en la plaza). La 08 lo corrige en el texto. **La 05 de Facebook se editó por API** el 13 dic a las 23:26 ([`redes/05-villa-navidena-fb-corregido.txt`](redes/05-villa-navidena-fb-corregido.txt)), con un enlace a la ficha del evento; la de Instagram sigue con el dato viejo (el API no deja editar el texto).
- Web corregida y desplegada antes de publicar: guía de Navidad con el programa por semana (es/en), guías de noche y en familia, y los eventos Villa Navideña y Año Nuevo en la Plaza (ver [bitácora de la web](../web/bitacora.md)).
- **Imagen:** tarjeta de marca con la agenda de la semana, hecha con [`../marca/redes/gen_tarjeta_agenda.py`](../marca/redes/gen_tarjeta_agenda.py) y un JSON por semana (`agenda-08-villa-15-20.json`). No se usan los carteles del municipio: son suyos.
- **Meta falló al publicar:** desde las 23:05 el API respondía "An unexpected error has occurred" (código 2, `is_transient`) a toda subida de foto: Facebook `/photos` (con archivo, JPEG o `url`) e Instagram `/media`. Editar texto sí funcionaba (así se corrigió la 05). No era la cuenta: cuota de Instagram 0/100, app sin restricciones. Nada quedó publicado a medias. Se dejó un reintento cada 5 minutos que revisa antes si ya salió (para no duplicar), **no publica de 00:00 a 08:30** y se rinde el lunes 14 a las 14:00. Una prueba de texto **sin publicar** (`published=false`, no visible) quedó en el feed por el mismo error; el reintento también la borra.
- El enlace de la 08 y la 09 va a la **ficha del evento** (`/evento/villa-navidena`), no a la guía: Search Console mostró que la Villa se busca por ahí y ahora la ficha trae horarios y programa hora por hora.

### 14 dic 2026: primer reel y fotos de la Villa 2026

- **La 08 no salió el lunes temprano:** el reintento corría dentro de la sesión de Claude y murió al cerrarla. Salió a las 20:50, sin el lunes 14. Lección: un reintento en segundo plano no sobrevive a la sesión; si una publicación queda pendiente, hay que volver a lanzarla a mano. Meta ya acepta fotos y se borró la prueba oculta del día 13.
- **Fuente:** los reels públicos del Municipio ([encendido](https://www.facebook.com/reel/2476259853114957/) y [paseo por la Villa](https://www.facebook.com/reel/1555833959641268/), 14 dic). tequis.travel no tiene fotos de la Villa 2026 (solo el cartel) y el Instagram que enlaza, @tequisquiapantravel, ya no existe.
- **Imágenes del municipio en nuestras redes:** el dueño pidió el 14 dic tomar fotos y videos de ahí y adaptarlos. Van con crédito en pantalla y en el texto, sin quitar el logo de la Villa, y con "somos una guía independiente". **No hay permiso escrito del municipio:** conviene pedirlo (Turismo, 414 265 1999). Si piden bajarlo, se borran la 11 y sus fotos. No se usan tomas con funcionarios ni con niños en primer plano, ni el audio original (puede traer música con derechos).
- **Script:** `deploy/meta-post.mjs` ya publica video vertical: `--video reel.mp4 --portada cuadro.jpg`. En Instagram sale como reel.

### Próximas (borradores listos)

Antes de cada una: revisar Tequisquiapan.travel por cambios al programa y comparar con la guía.

| # | Cuándo | Tema | Tarjeta | Textos |
|---|---|---|---|---|
| 09 | dom 20 dic, tarde | Navidad en la Villa: 21 al 27 dic | [`post-villa-semana-21-27.png`](../marca/redes/post-villa-semana-21-27.png) | `redes/09-villa-navidad-*.txt` |
| 10 | dom 27 dic, tarde | Año Nuevo: 28 dic al 3 ene, el 31 en la plaza | [`post-villa-ano-nuevo.png`](../marca/redes/post-villa-ano-nuevo.png) | `redes/10-villa-ano-nuevo-*.txt` |

## Reglas para publicar

- **Nada sale sin el sí del dueño**, publicación por publicación.
- **Fotos:**
  - Las de Wikimedia Commons, con su crédito y licencia en el texto, como en [`../datos/creditos-imagenes.md`](../datos/creditos-imagenes.md).
  - Las fotos de la web de un negocio no se repostean sin su permiso: usarlas en su ficha es una cosa y en nuestras redes es otra.
  - Las mejores son las nuestras, tomadas en el pueblo.
- **Solo lugares confirmados.** Lo que se presume en las redes cumple la misma regla que la portada de la web.
- **Mismos datos que la web:** nada de calificaciones ni reseñas de la carga inicial, y nada que no tenga fuente.
- El enlace de cada publicación va a la página de la web (ficha, guía o evento), no a la portada.
- **Marca de origen (desde el 17 dic 2026):** `deploy/meta-post.mjs` agrega solo `?utm_source=facebook&utm_medium=social&utm_campaign=<archivo>` a los enlaces de tequismagico.com del texto de Facebook. En Instagram no, porque el enlace del texto no se puede tocar. Por qué: Umami no tenía **ni una** visita de Facebook o Instagram (ni siquiera el `fbclid` que Facebook agrega solo a cada clic), o sea que nadie ha tocado los enlaces de las publicaciones. Ver [`../web/revision-2026-12-17.md`](../web/revision-2026-12-17.md).
- **Enlace de la biografía de Instagram** (lo cambia el dueño en la app, Editar perfil → Enlaces): `https://tequismagico.com/?utm_source=instagram&utm_medium=social&utm_campaign=bio`, para saber cuánta gente llega de ahí.
- **Excepción: la Travel Shop de Expedia** (`expedia.mx/shop/tequismagico`). Expedia la hizo para compartirla en redes y sus términos (9.2) piden marcar la publicación con **#ad** en un lugar visible. Es el único enlace de afiliado que va directo en redes; los demás programas (Discover Cars, CJ) lo prohíben o piden declararlo aparte. Imagen: tarjeta de marca, sin fotos de los hoteles.

## Mensajes a los negocios

Van después de tener entre 6 y 9 publicaciones, para que el negocio vea una página activa.

- **Claude escribe cada mensaje** a partir del diagnóstico del correo (ver [`guia-diagnostico-y-oferta.md`](guia-diagnostico-y-oferta.md)). Es más corto que el correo y menciona algo concreto de su negocio.
- **Facebook no deja que la página le escriba primero a otro negocio** (probado el 30 nov 2026 en el navegador: con el perfil "Tequis Mágico" activo, la página de Quesos La Biquette solo muestra "Seguir", sin botón "Mensaje" ni en el menú "···"). Desde la página solo se contesta a quien escribe. Para escribir primero quedan Instagram (@tequismagicomx) o un perfil personal.
- **Desde el 30 nov 2026 Claude los manda** por Instagram, desde @tequismagicomx en el Chrome del dueño (él inicia la sesión; Claude no escribe contraseñas). Pasos: comprobar el dato ese día en un navegador real → perfil del negocio → "Enviar mensaje" → hacer clic dentro del cuadro y confirmar que tiene el foco (si no, lo que se escribe se toma como atajos de Instagram) → revisar el texto en pantalla → enviar → anotar en la bitácora. Primera tanda: 9 mensajes ([bitácora](campana-correos-2026-11.md#mensajes-por-instagram-30-nov-2026)).
- **No escribir el dominio completo si la página está secuestrada o rota.** Instagram arma una vista previa del enlace con lo que le muestra el servidor a su robot. Con vinotours.mx salió la imagen de un casino, aunque a una persona le aparece el bloqueo de Cloudflare: el mensaje parecía spam y hubo que anularlo. Se escribe "vinotours con terminación .mx".
- **Varios negocios tienen respuesta automática** (Suites Paraíso, Vino Tours): el "Visto" no quiere decir que lo haya leído una persona.
- Antes, el plan era que el dueño los mandara a mano desde la bandeja de Business Suite o desde la app de Instagram. No más de 10 al día, con tiempo entre uno y otro.
- **A quién:** primero a los que ya recibieron el correo y no contestaron, y a los "Sin correo" que tienen Facebook o Instagram (hoy no se les puede escribir de otra forma).
- **Cada mensaje se anota** en la bitácora de [`campana-correos-2026-11.md`](campana-correos-2026-11.md), con el canal (FB o IG). Rigen las mismas reglas que el correo: un solo seguimiento, y quien pida que no le escriban queda como "no contactar" en todos los canales.
