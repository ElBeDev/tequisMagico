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
| Ícono, categoría, URL de eliminación de datos y dominio en la app | ⬜ Falta |
| Publicar la app (pasar de "Sin publicar" a Live) | ⬜ Falta |
| Usuario del sistema `tequis-bot` con token que no caduca | ⬜ Falta |
| Restablecer la clave secreta de la app (se pegó en un chat) | ⬜ Falta |
| Activar los mensajes de Instagram en la bandeja de Business Suite | ⬜ Opcional |
| Script `deploy/meta-post.mjs` para publicar en las dos redes | ⬜ Falta (lo hace Claude con el token) |
| Primeras 6 a 9 publicaciones | ⬜ Falta |
| Primeros mensajes a negocios | ⬜ Falta (después de las publicaciones) |

Revisado por dentro el 28 nov 2026: la página, el Instagram y la app ya están en el portafolio y el único administrador de la app es el dueño.

## Datos de la cuenta

Estos identificadores no son secretos; las llaves sí, y **nunca van en el repo**.

| Qué | Valor |
|---|---|
| Portafolio comercial | `tequismagicomx`, id `1149638317914964` |
| Página de Facebook | Tequis Mágico, id `1499316263258539` |
| Instagram | @tequismagicomx |
| App | `tequisMagicoPublicador`, id `1480899650672781` (tipo Business) |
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

### 2. Usuario del sistema y token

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

La clave secreta se pegó una vez en un chat. En Básica → Clave secreta de la app → **Restablecer**. Luego, con la nueva copiada:
```
pbpaste > ~/.config/tequis/meta-app-secret.txt && chmod 600 ~/.config/tequis/meta-app-secret.txt
```

### 4. Mensajes de Instagram en Business Suite (opcional)

En la portada de Business Suite hay un aviso sobre los mensajes de Instagram, con el botón **Empezar**. Al activarlo, los mensajes directos de Instagram salen en la misma bandeja que los de Facebook, y desde ahí se mandan los mensajes a los negocios.

## Lo que sigue (lo hace Claude con el token)

1. Con el token, sacar los IDs (el de la cuenta de Instagram para el API) y comprobar que cada permiso funciona.
2. Escribir `deploy/meta-post.mjs`: publica una foto con texto en la página y en Instagram. Instagram pide la foto en una URL pública: se usan las de `panel.tequismagico.com/uploads/`.
3. Proponer las primeras publicaciones, sacadas de las guías, los lugares confirmados (`content_verified = true`) y los eventos. Cada una se enseña antes y sale solo con el sí del dueño.

## Reglas para publicar

- **Nada sale sin el sí del dueño**, publicación por publicación.
- **Fotos:**
  - Las de Wikimedia Commons, con su crédito y licencia en el texto, como en [`../datos/creditos-imagenes.md`](../datos/creditos-imagenes.md).
  - Las fotos de la web de un negocio no se repostean sin su permiso: usarlas en su ficha es una cosa y en nuestras redes es otra.
  - Las mejores son las nuestras, tomadas en el pueblo.
- **Solo lugares confirmados.** Lo que se presume en las redes cumple la misma regla que la portada de la web.
- **Mismos datos que la web:** nada de calificaciones ni reseñas de la carga inicial, y nada que no tenga fuente.
- El enlace de cada publicación va a la página de la web (ficha, guía o evento), no a la portada.

## Mensajes a los negocios

Van después de tener entre 6 y 9 publicaciones, para que el negocio vea una página activa.

- **Claude escribe cada mensaje** a partir del diagnóstico del correo (ver [`guia-diagnostico-y-oferta.md`](guia-diagnostico-y-oferta.md)). Es más corto que el correo y menciona algo concreto de su negocio.
- **El dueño lo manda a mano** desde la bandeja de Business Suite o desde la app de Instagram. No más de 10 al día, con tiempo entre uno y otro.
- **A quién:** primero a los que ya recibieron el correo y no contestaron, y a los "Sin correo" que tienen Facebook o Instagram (hoy no se les puede escribir de otra forma).
- **Cada mensaje se anota** en la bitácora de [`campana-correos-2026-11.md`](campana-correos-2026-11.md), con el canal (FB o IG). Rigen las mismas reglas que el correo: un solo seguimiento, y quien pida que no le escriban queda como "no contactar" en todos los canales.
