# Campaña de correos: cómo se hace y se manda cada correo

Decidido el 26 nov 2026, después de probar tres versiones en un buzón real. Cambia dos cosas del plan del 24 nov: el correo ya no es texto simple y ya no se manda a mano.

- Plan, reparto y bitácora: [`campana-correos-2026-11.md`](campana-correos-2026-11.md)
- Texto de cada correo: [`campana-correos-mensajes.md`](campana-correos-mensajes.md)
- Precios: [`precios-servicios-2026-11.md`](precios-servicios-2026-11.md)
- Cómo revisar un negocio y qué ofrecerle: [`guia-diagnostico-y-oferta.md`](guia-diagnostico-y-oferta.md)
- Script de envío: [`deploy/enviar-correo.py`](../../deploy/enviar-correo.py)

## Estado al 26 nov 2026

- **Primera lista terminada: nueve correos enviados** el 26 nov (La Biquette, Posada del Virrey, Los Rosales Viñedos, Camino a Bremen, Suites Paraíso, La Fromelier, Idearte Café, Casa Suelem y K-18 Grill). Bungalows Tequisquiapan no se mandó: son conocidos del dueño. Ola 1 en curso: La Quercia, Hotel Casa Jasave, Hotel Villa Florencia, Hotel Jardín del Edén y Hotel Villas Tequisquiapan (enviados el 26 nov). **El avance al día y dónde seguir está en [`campana-correos-avance.md`](campana-correos-avance.md).** Bungalows Tequisquiapan no se manda: son conocidos del dueño y ya trabaja con ellos. Camino a Bremen fue el primero con el muestrario del portafolio y Suites Paraíso el primero con evidencia marcada; ese es el formato que se queda. Lo demás fueron pruebas al correo personal del dueño.
- Se manda **de uno en uno**: cada correo se enseña, el dueño lo revisa y da el sí.
- El formato está decidido (abajo) y hay un correo terminado con él: La Biquette.
- **No se manda a negocios hasta que el dueño lo diga.** Cada tanda se enseña primero y se confirma.

## En qué quedamos

| Tema | Decisión |
|---|---|
| Formato | Correo con diseño ligero y **el diagnóstico ya hecho**. No texto simple, no plantilla de boletín |
| Remitente | Llega como "Tequis Mágico", no como la dirección sola |
| Firma | La marca, en plural, con el globo. Sin nombre de persona ni teléfono |
| Canal | Solo correo (decisión del 24 nov) |
| Quién manda | El script, uno por uno, después del sí del dueño para esa tanda |
| Precios | Van en el primer correo, de frente |

## Las tres versiones que se probaron

| Versión | Qué era | Qué pasó |
|---|---|---|
| Texto simple | 65 palabras, sin diseño. Ofrecía "¿quieren que revisemos?" | Descartada: al dueño le pareció pobre para alguien que vende páginas web |
| **Ligera con diagnóstico** | Una columna, sin encabezado ni botones. Recuadro con lo que ya se revisó, captura de un trabajo nuestro con sus calificaciones, precio y una pregunta | **Elegida.** Llegó a la bandeja principal de Gmail en las dos pruebas |
| Plantilla completa | Marca arriba, titular grande, recuadro oscuro, precios en dos cuadros, botón y pie | Guardada (`--plantilla`). No se usa en el primer contacto; puede servir para la propuesta cuando contesten |

Por qué no la plantilla en el primer contacto: lo publicado apunta a que entre más parece boletín, menos contestan (una recopilación da 4.1 % con texto, 3.0 % con HTML sencillo y 1.8 % con plantilla), y Gmail manda a Promociones lo que parece publicidad. Son cifras de empresas que venden herramientas de correo, no pruebas firmes. La versión ligera es el punto medio.

## Qué lleva el correo

En este orden:

1. **El hallazgo**, en una frase: qué está mal y desde cuándo.
2. **Recuadro del diagnóstico**: el dominio como título, la hora de la revisión, y de tres a seis renglones. Cada renglón es un hecho que el negocio puede comprobar. Los que se ven en su página llevan número y, debajo, **el recorte de la página con ese punto marcado** (ver "La evidencia marcada").
3. **Lo que no se perdió**, si aplica (copia en archive.org, dominio todavía a su nombre).
4. **Quiénes somos**: la guía, y el enlace a su ficha.
5. **Prueba de nuestro trabajo**: captura de hospedajevillacampestre.com con sus calificaciones de PageSpeed del día.
5. **El portafolio, como extra y aparte**: un muestrario oscuro con tres proyectos (captura, nombre y tipo) y el botón "Ver todos los proyectos", que lleva a elbedev.cloud. Va separado del recuadro anterior para que se distinga sin leer (decisión del 26 nov). Es el único botón del correo.
6. **El precio**, sin rodeos. Si depende de algo que no se puede saber desde fuera, se dice de qué depende.
7. **Una sola pregunta**, fácil de contestar y que haga falta de verdad para seguir.
8. **Firma** con el globo, el nombre y el sitio.

Va también una versión en texto simple dentro del mismo correo, con los mismos datos. Ayuda con los filtros y es lo que ven los programas que no muestran HTML.

Lo que **no** lleva: encabezado con logo, botones, columnas, pie con redes, imágenes de adorno, ni línea de "si no quieren recibir correos".

## Cómo se hace el diagnóstico

La idea de fondo: **la revisión gratis se hace antes de escribir**, y el correo ya trae el resultado. Eso es lo que lo distingue de un correo de ventas.

**Primero, confirmar cuál es su página de hoy.** Que el enlace de su Facebook no abra no significa que no tengan página: puede ser una dirección vieja. Antes de diagnosticar, buscar el nombre del negocio, probar las variantes del dominio (`.com.mx`, `.com`, `.mx`) y ver qué enlazan su Instagram y su Facebook. Pasó con Posada del Virrey el 26 nov: se le armó un diagnóstico de "página caída" sobre `posadadelvirrey.mx` cuando su página buena era `posadadelvirrey.com.mx`. Lo detectó el dueño antes de mandar. El mismo día, Suites Paraíso resultó tener dominio propio (`suitesparaisotx.com.mx`, con una página "en construcción" desde 2018) aunque el registro decía "no tiene": para encontrarlo hubo que probar el nombre con las siglas que usan en su correo y en sus redes.

**Segundo, abrirla en un navegador y recorrer su menú.** Leer solo el HTML engaña: en Suites Paraíso el texto decía "en construcción" y `https` fallaba, así que el primer borrador afirmó que la página "solo dice que está en construcción" y que "no abre". En Chrome sí abre (cae a `http`), tiene foto, logo y cuatro secciones; lo que pasa es que las secciones traen el texto de ejemplo de la plantilla. Otra vez lo detectó el dueño.

Para una página caída:

| Qué se revisa | Cómo | Qué dice |
|---|---|---|
| Registro del dominio | `whois dominio` | Si sigue a su nombre, hasta cuándo está vigente y con qué registrador |
| Servidores de nombres | `https://dns.google/resolve?name=dominio&type=A` (también `NS` y `MX`). `dig` no funciona en esta Mac | Si no existe, si los servidores rechazan la consulta o si apunta a otro lado |
| Correo del dominio | La consulta `MX` de arriba | Si sus direcciones `@dominio` reciben |
| Copia anterior | `https://archive.org/wayback/available?url=dominio` | Fecha de la última copia; sirve para decir que el contenido se puede recuperar |
| Quién la enlaza | Su Instagram y Facebook, a mano | Si sus redes siguen mandando a la página caída |
| Desde cuándo | El [registro de prospectos](prospectos-presencia-digital.md) | La fecha en que la vimos caer |

Reglas:

- Solo entra lo que se comprobó **ese día**. El script vuelve a entrar al dominio antes de mandar: si ya abre, no manda.
- **No se dibujan capturas.** Chrome no puede fotografiar un dominio que no existe (devuelve una imagen en negro), así que ese error va como renglón de texto con la hora. Lo que sí se puede abrir se enseña marcado.
- No se mete la captura de una página ajena con contenido de apuestas (caso Los Rosales): dispara filtros.
- El registrador se puede nombrar: es un dato público del registro.
- Nunca registrar nosotros un dominio que el negocio dejó libre.
- No prometer un precio que dependa de algo que no sabemos. En La Biquette, los $600 valen "si su hospedaje anterior se puede reactivar".

Para un negocio **sin página** no hay nada que diagnosticar: el correo lleva su ficha, la muestra de nuestro trabajo, el precio y la pregunta.

### El caso que sirve de modelo: La Biquette

| Hecho | Fuente | Comprobado |
|---|---|---|
| `labiquette.mx` no abre desde el 10 nov 2026 | Registro de prospectos | 26 nov |
| El dominio está activo y vigente hasta el 18 abr 2027, con NEUBOX | Registro de .mx | 26 nov |
| Sus servidores de nombres rechazan la consulta | DNS de Google | 26 nov |
| `isabel@labiquette.mx` no puede recibir (sin registro `MX`) | DNS de Google | 26 nov |
| Su Instagram todavía enlaza `www.labiquette.mx` | Su perfil | 26 nov |
| Hay copia de la página del 14 ago 2025 | archive.org | 26 nov |

El primer borrador decía "a veces nada más se venció el dominio". Era falso para ellos: el dominio está pagado y lo que falló son los servidores. Por eso se revisa antes de escribir.

## La evidencia marcada

Decisión del dueño, 26 nov 2026: **cada cosa que el correo dice que está mal en una página se enseña**, con un recorte de esa página y el punto encerrado en ocre con su número. El renglón del diagnóstico lleva el mismo número. Así el negocio ve que la página se analizó de verdad, encuentra el problema sin buscarlo y queda claro qué es lo que se le ofrece arreglar.

Cómo se hace:

1. Abrir la página en Chrome, recorrer su menú y anotar, de cada problema, **el texto tal cual aparece** (con sus erratas: "contruccion") y en qué página está.
2. En el mensaje, dentro del diagnóstico, poner `captura: <dirección de esa página>` y, en cada renglón, `[marca: texto tal cual]` antes de la frase.
3. Al mandar, `deploy/captura-marcada.mjs` abre la página, busca cada texto, lo marca y recorta. **Si un texto ya no está, el correo no sale.**

Reglas:

- La marca se pone sobre lo que **se ve** en la página. Lo que no se ve (el título de la pestaña, el candado, la vigencia del dominio) va como renglón sin recorte, diciendo dónde mirarlo. Para el título hay `[título sin: Nombre]`, que comprueba que el título no traiga el nombre del negocio.
- Cada renglón dice **dónde** está el problema ("en la portada, bajo Acerca de nosotros", "al pie"). El 26 nov el dueño no encontró dos cosas que sí estaban, porque el renglón no decía dónde.
- No se marca nada que no esté en la página, ni se retoca la captura. El recuadro y el número son lo único que se le agrega.
- Si la página abre con aviso de cookies, la herramienta lo **rechaza** antes de capturar, como haría cualquier visitante (pasó con Linktree).
- **Instagram y Facebook se capturan en el Chrome del dueño**, que tiene la sesión iniciada (decisión del 26 nov). Sin sesión, las dos tapan la página. Se abre el perfil con la extensión de Chrome, se marca el texto con el mismo recuadro ocre y número, y se recorta la zona con `zoom` guardando a disco. El archivo va a `deploy/.evidencia/<negocio>/` (fuera de git) y el renglón lo llama con `[imagen: ruta]`. Dos cuidados: **recortar para que no salga nada de la cuenta del dueño** (su foto, sus mensajes, "le sigue fulano", seguidores en común) y mover el cursor fuera antes de capturar. Estos recortes no se vuelven a comprobar solos: antes de mandar, abrir el perfil y ver que siga igual.
- De dos a cuatro marcas por correo. Más que eso lo vuelve largo y pesado.
- No se cita en el texto el nombre de personas que aparezca en la página, aunque salga en un recorte.
- Sirve igual para un Linktree, un Facebook público o cualquier página que abra sin iniciar sesión. Lo que pide sesión (Instagram) no se puede capturar así.

Modelo: `### Suites Paraíso (diagnóstico)` en [`campana-correos-mensajes.md`](campana-correos-mensajes.md), con tres marcas en dos páginas.

## La muestra de nuestro trabajo

hospedajevillacampestre.com, medida con la API de PageSpeed de Google (la misma clave de `deploy/psi-report.mjs`):

| Fecha | Dispositivo | Rendimiento | Accesibilidad | Buenas prácticas | SEO |
|---|---|---|---|---|---|
| 26 nov 2026 | Celular | 98 | 100 | 100 | 100 |
| 26 nov 2026 | Escritorio | 100 | 100 | 100 | 100 |

El rendimiento varía entre corridas. **El día que se mande, se vuelve a medir** y se cambian la cifra y la fecha en el mensaje.

## Cómo se escribe un mensaje

En [`campana-correos-mensajes.md`](campana-correos-mensajes.md), cada correo tiene sus datos y su texto. El modelo es `### La Biquette (diagnóstico)`. Además de `Para` y `Asunto`:

- `- Página caída: dominio` hace que el script revise el dominio al mandar y ponga la hora en el recuadro.
- En el texto, cada bloque va en su propio párrafo:

```
[diagnóstico: labiquette.mx]
+ Lo que está bien.
- Lo que está mal.

[captura: https://hospedajevillacampestre.com | ]
[medidas: Prueba PageSpeed de Google en celular, 26 de noviembre de 2026.]
98 Rendimiento
100 Accesibilidad
```

Los 80 mensajes que ya estaban escritos siguen en el formato de texto simple. **Hay que rehacerlos con este método conforme les toque**, empezando por los de página caída.

## La plantilla

Todo correo nuevo sale de este esqueleto. Lo que va entre corchetes angulares se escribe para cada negocio; lo demás es fijo.

```
Buen día:

<El hallazgo en una o dos frases: qué está mal y por qué les importa.>

[diagnóstico: <dominio, o "Nombre en internet">]
+ <Un hecho a su favor: seguidores, opiniones, dominio vigente.>
captura: <dirección de la página donde se ve el problema>
- [marca: <texto tal cual aparece>] <Dónde está y qué dice.>
- [marca: <otro texto>] <Dónde está y qué dice.>
- <Lo que falla y no se ve en la página, diciendo dónde mirarlo.>
+ <Lo que todavía tiene remedio.>

<Lo que pueden arreglar ellos mismos sin pagar, si lo hay.>

Somos Tequis Mágico, la guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/<slug>

[muestra]

<El precio de lo que sí necesitan, con "desde" si depende del tamaño.>

<Una sola pregunta, fácil de contestar.>

Saludos,
Tequis Mágico
hola@tequismagico.com
```

`[muestra]` es el bloque fijo de "nuestro trabajo", escrito una sola vez al principio de [`campana-correos-mensajes.md`](campana-correos-mensajes.md): la captura de Villa Campestre, sus cuatro calificaciones y, como **extra** en un recuadro aparte, el muestrario del portafolio (elbedev.cloud) con tres proyectos y un botón, para que vean más trabajos y el alcance de lo que se puede hacer. No se pone cuando al negocio no se le ofrece página (caso Posada del Virrey).

Del portafolio no se citan calificaciones: el 26 nov sacó 62 de rendimiento en celular en PageSpeed, y el dueño lo está optimizando.

## Cómo se manda

```
python3 deploy/enviar-correo.py "La Biquette (diagnóstico)" --ver          # lo arma y deja una vista en .html
python3 deploy/enviar-correo.py "La Biquette (diagnóstico)" --a correo     # prueba a otra dirección
python3 deploy/enviar-correo.py "La Biquette (diagnóstico)" --enviar       # al negocio
```

El orden de cada tanda:

1. Hacer el diagnóstico y escribir el mensaje.
2. Enseñárselo al dueño con la vista previa en el navegador (`--ver`). **No se le mandan pruebas a su correo** (decisión del 26 nov: ya comprobó que llegan a la bandeja principal y no quiere llenarla).
3. Esperar su sí. Vale para esa tanda, no para las siguientes.
4. Mandar a los negocios, uno por uno, y confirmar en "Enviados" que cada uno salió una sola vez.
5. Anotar fecha en la bitácora del [plan](campana-correos-2026-11.md).

Cosas que ya aprendimos:

- **La contraseña del buzón** vive en `~/.config/tequis/smtp.env`, fuera del repo, y la escribió el dueño. El asistente no usa ni guarda contraseñas escritas en el chat.
- **Hostinger frena los envíos seguidos.** Tras cuatro correos en 25 minutos a la misma dirección cortó la conexión, y minutos después volvió a aceptar. Entre un correo y otro, dejar pasar unos minutos, y si corta, no reintentar en cadena.
- **Un envío por comando.** El 26 nov una prueba salió dos veces porque el mismo comando traía el envío repetido.
- El script guarda copia en "Enviados", para que el seguimiento salga en el mismo hilo.
- Siguen valiendo las reglas del plan: en la mañana, de martes a jueves, no más de 15 al día, un solo seguimiento a los cinco días hábiles.

## Lo que sigue

1. **La Biquette: enviado el 26 nov a las 12:33.** Seguimiento el 3 dic si no contestan.
1. **Posada del Virrey: enviado el 26 nov a las 12:49**, con el diagnóstico corregido (su página sí funciona; lo que falla es el enlace de su Facebook y el correo de su dominio). Antes se puso su página buena en la ficha (`database/databasefix_posada_del_virrey_web_2026-11-26.sql`). Seguimiento el 3 dic.
2. **Los Rosales: enviado el 26 nov a las 12:57.** El dominio muestra una página de lotería y queretaro.travel lo sigue enlazando; no se sabe quién lo tiene, y el correo lo pregunta. Seguimiento el 3 dic.
3. **Camino a Bremen: enviado el 26 nov a las 13:35.** Seguimiento el 3 dic.
3. **Suites Paraíso: enviado el 26 nov a las 14:11.** Seguimiento el 3 dic.
4. Enseñar los cuatro al dueño y esperar su señal para mandar los cinco.
5. Después de esa primera tanda: ver cuántos contestan y rehacer los demás mensajes con este método.

Pendiente aparte: pedirle precio a un fotógrafo antes de vender la primera sesión de fotos.

## De dónde salió el criterio

Casi todo viene de empresas que venden herramientas de correo; sirve de pista, no de prueba.

- Un hallazgo concreto y comprobable funciona mejor que una auditoría adjunta: [Smartlead](https://www.smartlead.ai/email-templates/seo-agencies-cold-email).
- Revisar el sitio antes de escribir fue lo que más subió las respuestas a quien mandó 800 correos: [Indie Hackers](https://www.indiehackers.com/post/800-cold-emails-later-heres-what-actually-moves-the-needle-and-what-s-a-complete-waste-of-time-1e67d7e295).
- Texto contra HTML y plantilla en respuestas: [Puzzle Inbox](https://puzzleinbox.com/blog/cold-email-html-vs-plain-text), [FirstSales](https://firstsales.io/blog/plain-text-vs-html-cold-email/).
- El HTML no daña la entrega si está bien hecho y lleva versión de texto: [HubSpot](https://blog.hubspot.com/marketing/plain-text-vs-html-emails-data).
- Qué manda un correo a Promociones: [Suped](https://www.suped.com/learn/email-deliverability/how-does-gmail-decide-which-emails-go-to-the-promotions-tab), [Woodpecker](https://woodpecker.co/blog/how-to-avoid-gmail-promotions-tab/).
