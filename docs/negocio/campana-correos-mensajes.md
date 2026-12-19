# Mensajes de la campaña de correos

Texto de cada correo, por ola. El plan y la bitácora están en [`campana-correos-2026-11.md`](campana-correos-2026-11.md). Todo es por correo y firma la marca.

**Desde el 26 nov 2026 el formato es el de `### La Biquette (diagnóstico)`**: diseño ligero con el diagnóstico ya hecho, como explica [`campana-correos-metodo.md`](campana-correos-metodo.md). Los demás mensajes siguen en texto simple y hay que rehacerlos con ese método antes de mandarlos. `### La Biquette (plantilla)` es una prueba de diseño que no se usa en el primer contacto.

## Bloque fijo: nuestro trabajo

Es lo mismo en todos los correos que ofrecen página, así que se escribe una sola vez aquí y cada mensaje lo llama con `[muestra]` en un párrafo propio. Lleva la captura de Villa Campestre con sus calificaciones y, **aparte**, el muestrario del portafolio: un recuadro oscuro con tres proyectos (captura, nombre y tipo) y un botón. Va separado a propósito: dentro del recuadro de Villa Campestre parecía parte de ese texto, y como franja con un enlace se veía pobre. Los tres proyectos salen de elbedev.cloud y sus capturas se toman al mandar.

**El día que se mande, volver a medir Villa Campestre y cambiar aquí la cifra y la fecha.** Las calificaciones del portafolio (elbedev.cloud) no se citan: el 26 nov sacó 62 de rendimiento en celular y el dueño lo está optimizando.

```muestra
También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com

[captura: https://hospedajevillacampestre.com | ]
[medidas: Prueba PageSpeed de Google en celular, 26 de noviembre de 2026.]
98 Rendimiento
100 Accesibilidad
100 Buenas prácticas
100 SEO

[portafolio: https://elbedev.cloud | Más de lo que hacemos | Sitios reales, funcionando. Ábranlos y pruébenlos. | Ver todos los proyectos]
https://caribbeancorner.mx | Caribbean Corner | Tours y reservas
https://welli.mx | Welli | Comida por membresía
https://arriagayabogados.com | Arriaga & Abogados | Despacho legal
```

## Prueba (mié 25 nov)

Diez correos mezclados: cinco avisos de página caída, cuatro preguntas a negocios sin página y un hotel.

### La Biquette

- Para: quesoslabiquette@gmail.com
- Asunto: labiquette.mx no abre
- Página caída: labiquette.mx
- Comprobar antes: labiquette.mx no abría el 24 nov

```
Buen día:

Les avisamos por si no lo han visto. Su página labiquette.mx no abre desde el 10 de noviembre y el Instagram todavía manda ahí. El correo de isabel@ es de ese mismo dominio, a lo mejor tampoco les están llegando mensajes.

Nos dimos cuenta porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale La Biquette: tequismagico.com/lugar/la-biquette

También hacemos páginas web. ¿Quieren que revisemos qué pasó con la suya? A veces nada más se venció el dominio.

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### La Biquette (diagnóstico)

Versión con el diagnóstico ya hecho y pruebas (26 nov 2026). Datos: registro de .mx (dominio vigente hasta el 18 abr 2027, registrador NEUBOX), DNS (los servidores de nombres rechazan la consulta), archive.org (última copia del 14 ago 2025) y PageSpeed de hospedajevillacampestre.com medido el 26 nov (celular: 98, 100, 100, 100). Antes de mandar otro día, volver a medir y cambiar la fecha.

- Para: quesoslabiquette@gmail.com
- Asunto: labiquette.mx: ya vimos por qué no abre
- Página caída: labiquette.mx
- Comprobar antes: que el Instagram siga enlazando labiquette.mx y que el registro de .mx siga dando la misma fecha

```
Buen día:

Su página labiquette.mx no abre desde el 10 de noviembre. Nos pusimos a revisar por qué, y tiene arreglo.

[diagnóstico: labiquette.mx]
+ El dominio sigue a su nombre y está vigente hasta el 18 de abril de 2027.
- Los servidores a los que apunta ya no responden. Por eso no abre.
- El correo isabel@labiquette.mx depende de esos servidores, así que tampoco recibe.
- Su Instagram todavía manda a esa página.

Sus textos tampoco se perdieron: archive.org guarda una copia del 14 de agosto de 2025.

Somos Tequis Mágico, la guía de Tequisquiapan en internet. La Biquette ya sale ahí, gratis: tequismagico.com/lugar/la-biquette

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com

[captura: https://hospedajevillacampestre.com | ]
[medidas: Prueba PageSpeed de Google en celular, 26 de noviembre de 2026.]
98 Rendimiento
100 Accesibilidad
100 Buenas prácticas
100 SEO

Volver a conectar la suya cuesta $600, un solo pago, si su hospedaje anterior se puede reactivar. Si hay que hacerla de nuevo, $4,500 o $399 al mes, con dominio y cambios incluidos.

Para decirles cuál de las dos, solo necesitamos saber una cosa: ¿todavía tienen acceso a la cuenta de NEUBOX, donde está registrado el dominio?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### La Biquette (plantilla)

Mismo diagnóstico que la versión anterior, en plantilla completa (`--plantilla`): marca arriba, titular, opciones de precio en dos cuadros y botón para contestar. Es una prueba de diseño; no está decidido usarla.

- Para: quesoslabiquette@gmail.com
- Asunto: labiquette.mx: ya vimos por qué no abre
- Titular: labiquette.mx no abre. | Ya vimos por qué.
- Avance: El dominio sigue a su nombre. Lo que falló son los servidores, y tiene arreglo.
- Botón: Contestar este correo
- Página caída: labiquette.mx
- Comprobar antes: que el Instagram siga enlazando labiquette.mx y que el registro de .mx siga dando la misma fecha

```
Buen día:

Su página lleva caída desde el 10 de noviembre. Nos pusimos a revisar por qué, y tiene arreglo.

[diagnóstico: labiquette.mx]
+ El dominio sigue a su nombre y está vigente hasta el 18 de abril de 2027.
- Los servidores a los que apunta ya no responden. Por eso no abre.
- El correo isabel@labiquette.mx depende de esos servidores, así que tampoco recibe.
- Su Instagram todavía manda a esa página.

Sus textos tampoco se perdieron: archive.org guarda una copia del 14 de agosto de 2025.

Somos Tequis Mágico, la guía de Tequisquiapan en internet. La Biquette ya sale ahí, gratis: tequismagico.com/lugar/la-biquette

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com

[captura: https://hospedajevillacampestre.com | ]
[medidas: Prueba PageSpeed de Google en celular, 26 de noviembre de 2026.]
98 Rendimiento
100 Accesibilidad
100 Buenas prácticas
100 SEO

Arreglar la suya puede salir de dos maneras:

[opciones: ]
$600 | Volver a conectarla | Un solo pago, si su hospedaje anterior se puede reactivar.
$4,500 | Hacerla de nuevo | O $399 al mes. Con dominio y cambios incluidos.

Para decirles cuál de las dos, solo necesitamos saber una cosa: ¿todavía tienen acceso a la cuenta de NEUBOX, donde está registrado el dominio?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Posada del Virrey (diagnóstico)

**Corregido el 26 nov 2026.** El primer diagnóstico partía de que `posadadelvirrey.mx` era su página y estaba caída. No: su página actual es `posadadelvirrey.com.mx` (creada en jul 2025, mismos teléfonos, enlaza su Facebook) y funciona bien. Lo que sí está mal:

- Su Facebook enlaza `http://www.posadadelvirrey.mx/`, la dirección anterior (Google Sites), que redirige al inicio de sesión de Google. Ese dominio sigue a su nombre hasta el 8 dic 2027.
- `posadadelvirrey.com.mx` no tiene registro MX, y su página da `contacto@posadadelvirrey.com.mx` como correo.
- PageSpeed de su página en celular, 26 nov (dos corridas iguales): 93, 97, 96, 100. No hay página que venderles.

Antes de mandar: poner su página buena en nuestra ficha (hoy no tiene sitio web), porque el correo dice que ya está.

- Para: hotelposadadelvirrey.15@gmail.com
- Asunto: Su Facebook manda a la página vieja
- Redirige a: https://www.posadadelvirrey.mx | accounts.google.com
- Comprobar antes: que su Facebook siga enlazando posadadelvirrey.mx, que posadadelvirrey.com.mx siga sin registro MX y que nuestra ficha ya tenga su página

```
Buen día:

Su página nueva, posadadelvirrey.com.mx, quedó muy bien. Les escribimos por dos detalles que encontramos alrededor de ella y que les pueden estar costando reservas.

[diagnóstico: Posada del Virrey en internet]
+ posadadelvirrey.com.mx abre bien y rápido: 93 de 100 en la prueba de Google en celular.
- Su Facebook todavía manda a la dirección anterior, posadadelvirrey.mx.
- Esa dirección ya no abre: pide iniciar sesión en Google.
- contacto@posadadelvirrey.com.mx, el correo que da su página, no tiene configurada la recepción. Lo más probable es que lo que les escriben ahí no les llegue.

Lo del Facebook lo arreglan ustedes en un minuto: en la información de su página, cambien el sitio web por posadadelvirrey.com.mx. Lo del correo lo pueden probar mandándose un mensaje a esa dirección desde otro correo.

Somos Tequis Mágico, la guía de Tequisquiapan en internet. La Posada ya sale ahí, gratis, y ya le pusimos su página buena: tequismagico.com/lugar/posada-del-virrey

También hacemos páginas y arreglos. Dejar funcionando ese correo y hacer que la dirección anterior mande a la nueva cuesta $600, un solo pago.

¿Les está llegando algo a contacto@posadadelvirrey.com.mx?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Posada del Virrey

**No mandar este texto:** parte de que su página está caída, y no lo está (ver el diagnóstico corregido arriba).

- Para: hotelposadadelvirrey.15@gmail.com
- Asunto: posadadelvirrey.mx no abre
- Comprobar antes: posadadelvirrey.mx no abría el 24 nov

```
Buen día:

Les avisamos por si no lo han visto. posadadelvirrey.mx no está abriendo y es la que tienen puesta en su Facebook. Quien quiera reservar directo con ustedes se topa con un error.

Lo vimos porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale la Posada: tequismagico.com/lugar/posada-del-virrey

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. ¿Quieren que revisemos si la suya tiene arreglo?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Los Rosales Viñedos (diagnóstico)

Diagnóstico del 26 nov 2026. No tienen otra página: ni su Facebook (31 mil seguidores) ni su Instagram (4,924) enlazan ninguna, y las variantes del dominio no son un sitio suyo (`vinedoslosrosales.com` está en venta en GoDaddy desde 2022; `vinedoslosrosales.mx` se registró el 28 jul 2026 y solo muestra la página por omisión del hospedaje, sin saberse de quién es).

Historia de `vinedoslosrosales.com.mx` según archive.org y el registro de .mx: su página de 2021 a mayo de 2022; el registro actual es del 29 ago 2022; "Buy this domain" en 2023 y hasta junio de 2024; de oct 2024 a dic 2025 otra vez una página de "Viñedos Los Rosales", con texto distinto al de 2021; sin copias en 2026; hoy, lotería en indonesio (título "WAKTOGEL"). Vigente hasta el 29 ago 2027, actualizado el 29 ago 2026. **No se sabe quién lo tiene**: puede ser de ellos y estar intervenido, o de un tercero. Por eso el correo lo pregunta y no promete precio de arreglo.

La ficha de Los Rosales en queretaro.travel (Turismo del estado) enlaza ese dominio como su sitio.

- Para: losrosalestx@gmail.com
- Asunto: vinedoslosrosales.com.mx abre otra página
- Contiene: https://vinedoslosrosales.com.mx/ | WAKTOGEL
- Comprobar antes: que queretaro.travel/fichas/los-rosales-tx/ siga enlazando el dominio y que su Facebook e Instagram sigan sin enlazar página

```
Buen día:

La página de turismo del estado, queretaro.travel, pone vinedoslosrosales.com.mx como el sitio de Los Rosales. Hoy esa dirección no abre su página: abre una de lotería en indonesio.

[diagnóstico: vinedoslosrosales.com.mx]
- Hoy muestra una página de lotería en otro idioma.
- Hasta diciembre de 2025 todavía mostraba la página del viñedo. El cambio fue este año.
- queretaro.travel la sigue enlazando en su ficha de Los Rosales.
+ El dominio está vigente hasta el 29 de agosto de 2027: se renovó este agosto.
+ Su Facebook y su Instagram no mandan ahí.

Lo que no se ve desde fuera es quién lo tiene. Si lo siguen pagando ustedes, les intervinieron la página y tiene arreglo. Si ya no es suyo, lo que toca es una dirección nueva y pedirle a Turismo que cambie el enlace.

Somos Tequis Mágico, la guía de Tequisquiapan en internet. Los Rosales ya salen ahí, gratis: tequismagico.com/lugar/los-rosales-vinedos

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com

[captura: https://hospedajevillacampestre.com | ]
[medidas: Prueba PageSpeed de Google en celular, 26 de noviembre de 2026.]
98 Rendimiento
100 Accesibilidad
100 Buenas prácticas
100 SEO

Averiguar cuál de los dos casos es no les cuesta nada. Una página nueva para el viñedo, con sus recorridos, vendimias y eventos, va desde $4,500 o $399 al mes.

¿Ese dominio lo siguen pagando ustedes?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Los Rosales Viñedos

**No mandar este texto:** dice que "alguien más se quedó con el dominio", y eso no está comprobado (ver el diagnóstico de arriba).

- Para: losrosalestx@gmail.com
- Asunto: vinedoslosrosales.com.mx
- Comprobar antes: El 24 nov el dominio mostraba un sitio de lotería en indonesio

```
Buen día:

Les avisamos por si no lo han visto. Quien entra a vinedoslosrosales.com.mx ya no llega con ustedes, ahora sale una página de lotería en otro idioma. Alguien más se quedó con el dominio.

Nos dimos cuenta porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya salen Los Rosales: tequismagico.com/lugar/los-rosales-vinedos

También hacemos páginas web. ¿Quieren que revisemos si se puede recuperar?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### La Fromelier (diagnóstico)

Diagnóstico del 26 nov 2026, siguiendo [`guia-diagnostico-y-oferta.md`](guia-diagnostico-y-oferta.md). No tienen página: `lafromelier.com`, `.com.mx` y `.mx` no están registrados (whois) y archive.org solo tiene dos errores 404 de `lafromelier.com` (2021 y 2025), así que nunca hubo sitio ahí. `fromelier.com` (sin "la") es un dominio en venta de un tercero. Su Facebook (1.1 mil seguidores, 100 % de 6 opiniones) pone `lafromelier.com` en "Enlaces"; su Instagram (@lafromeliertx, 208 seguidores) no enlaza nada. Ficha de Google: 4.6 con 244 opiniones, sin botón de sitio web, teléfono 414 688 1466; su Facebook da 427 212 0326. Nuestra ficha: 55 apariciones en Google en 28 días, posición media 2.8; para "la fromelier", 22 apariciones en la posición 2.5 (Search Console, 28 oct al 25 nov).

**Va sin recortes marcados**: lo que falla está en Facebook y en Google, y ninguno se deja capturar limpio (Facebook tapa la página con su aviso de inicio de sesión). En su lugar lleva la captura de su ficha en la guía. Se guardó para después: las fotos (el registro del 16 nov anotó que casi todo lo que publican son carteles; no se volvió a revisar).

- Para: lafromelier@gmail.com
- Asunto: lafromelier.com no existe
- Página caída: lafromelier.com
- Comprobar antes: que su Facebook siga poniendo lafromelier.com en "Enlaces" y que Google siga dando el teléfono 414 688 1466

```
Buen día:

En su Facebook, el enlace de su página es lafromelier.com. Esa dirección no existe: nunca se registró, y quien le pica llega a un error.

[diagnóstico: La Fromelier en internet]
+ En Google tienen 4.6 de calificación con 244 opiniones.
- Su Facebook da lafromelier.com como su página, y ese dominio nunca se ha registrado.
- No tienen página propia. Quien los busca en Google llega a su Instagram, a directorios o a nuestra guía.
- Google da un teléfono (414 688 1466) y su Facebook otro (427 212 0326).
+ lafromelier.com y lafromelier.com.mx siguen libres.

Registrar el dominio lo pueden hacer ustedes, a su nombre, en diez minutos y por unos $200 al año. Lo que hacemos nosotros es la página.

Somos Tequis Mágico, la guía de Tequisquiapan en internet. Ya salen ahí, gratis, y al buscar "la fromelier" en Google esa ficha es el segundo o tercer resultado: tequismagico.com/lugar/la-fromelier

[captura: https://tequismagico.com/lugar/la-fromelier | Así salen hoy en la guía.]

[muestra]

Una página con sus quesos, el menú y el horario, en lafromelier.com, va desde $4,500 o $399 al mes.

Y una pregunta para la guía, les interese o no la página: ¿cuál de los dos teléfonos es el bueno?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### La Fromelier

Texto anterior, en formato simple. El que se manda es el de arriba.

- Para: lafromelier@gmail.com
- Asunto: lafromelier.com no existe
- Comprobar antes: lafromelier.com sin registrar el 24 nov. Ver que su Facebook lo siga enlazando

```
Buen día:

Les avisamos por si no lo han visto. Su Facebook manda a lafromelier.com y esa página no existe. El dominio está libre, lo puede registrar cualquiera.

Nos dimos cuenta porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale La Fromelier: tequismagico.com/lugar/la-fromelier

También hacemos páginas web. ¿Quieren que les digamos cómo registrarlo a su nombre? Es mejor que lo tengan ustedes.

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Bungalows Tequisquiapan (diagnóstico)

**No se manda** (26 nov 2026): son conocidos del dueño y ya trabaja con ellos por fuera de la campaña. El diagnóstico queda como referencia.

Diagnóstico del 26 nov 2026, siguiendo [`guia-diagnostico-y-oferta.md`](guia-diagnostico-y-oferta.md). No tienen página: `bungalowstequisquiapan.com`, `.com.mx` y `.mx` no están registrados, ni las variantes con "tequis", "tx" u "hotel" (whois). Su Facebook (2.9 mil seguidores, 96 % de 27 opiniones) pone `bungalowstequisquiapan.com` en "Enlaces"; no tienen Instagram. archive.org guarda en 2015 una página "Bungalows en Tequisquiapan" con reservaciones en esa dirección, sin teléfono ni correo que confirmen que era suya: no se menciona. Al buscar "Bungalows Tequisquiapan" en Google, el primero es su Facebook y después salen TripAdvisor, anuncios de Airbnb y Booking de otros lugares y nuestra ficha. Su ficha de Google: 4.4 con 86 opiniones, sin botón de sitio web y sin tarifa ("ponte en contacto con esta propiedad"). En Google Maps hay otra ficha a 38 m, "Bungalos Alcatraz", en Calle Alcatraz 5, La Ermita, marcada "Cerrado temporalmente", 4.6 con 9 opiniones, teléfono 414 280 2996: no se sabe si es suya, y el correo lo pregunta. El correo salió de su Facebook el 19 nov; el 26 nov su página ya no lo muestra en "Información".

Va sin recortes marcados: todo lo que falla está en Facebook y en Google. Se guardó para después: las fotos (el 19 nov, casi todo lo que publican eran collages o imágenes marcadas "Contenido de IA").

- Para: bungalowstequisquiapan@gmail.com
- Asunto: bungalowstequisquiapan.com no existe
- Página caída: bungalowstequisquiapan.com
- Comprobar antes: que su Facebook siga poniendo bungalowstequisquiapan.com en "Enlaces" y que "Bungalos Alcatraz" siga en Google Maps como cerrada temporalmente

```
Buen día:

En su Facebook, el enlace de su página es bungalowstequisquiapan.com. Esa dirección no existe, y el dominio está libre: lo puede registrar cualquiera.

[diagnóstico: Bungalows Tequisquiapan en internet]
+ En Google tienen 4.4 de calificación con 86 opiniones, y en Facebook 96 % de recomendación.
- Su Facebook da bungalowstequisquiapan.com como su página, y ese dominio no está registrado.
- Su ficha de Google no tiene botón de sitio web ni tarifas: dice "ponte en contacto con esta propiedad".
- En Google Maps, en su misma calle, hay otra ficha llamada "Bungalos Alcatraz", marcada como cerrada temporalmente y con otro teléfono.
+ bungalowstequisquiapan.com y bungalowstequisquiapan.com.mx siguen libres.

Su nombre es justo lo que escribe en Google quien busca dónde quedarse. Hoy, junto a su Facebook, salen anuncios de Airbnb y Booking de otros lugares. Con una página en ese dominio, esa búsqueda llega a ustedes.

Registrar el dominio lo pueden hacer ustedes, a su nombre, por unos $200 al año. Lo que hacemos nosotros es la página.

Somos Tequis Mágico, la guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/bungalows-tequisquiapan

[muestra]

Una página con sus bungalows, fotos y un botón para escribirles, en bungalowstequisquiapan.com, va desde $4,500 o $399 al mes.

¿La ficha "Bungalos Alcatraz" de Google Maps es de ustedes?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Bungalows Tequisquiapan

Texto anterior, en formato simple. El que se manda es el de arriba.

- Para: bungalowstequisquiapan@gmail.com
- Asunto: bungalowstequisquiapan.com no abre
- Comprobar antes: El dominio no existía el 24 nov. Ver que su Facebook lo siga enlazando

```
Buen día:

Les avisamos por si no lo han visto. Su Facebook manda a bungalowstequisquiapan.com y esa página no abre.

Lo vimos porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya salen los Bungalows: tequismagico.com/lugar/bungalows-tequisquiapan

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. ¿Les interesaría una con sus bungalows y tarifas?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Camino a Bremen (diagnóstico)

Diagnóstico del 26 nov 2026. No tienen página: su Instagram (37 mil seguidores) enlaza `linktr.ee/caminoabremen` y su Facebook (5.8 mil, 98 % de 543 opiniones) no enlaza ninguna. El Linktree tiene cuatro botones (Reseña en Google, TripAdvisor, Google Maps y "Web Site"); el último va a `camino-a-bremen.negocio.site`, que da error 404: eran las páginas gratis de Google Business, que Google cerró en 2024. `caminoabremen.com`, `.com.mx` y `.mx` no están registrados (whois, 26 nov). Nuestra ficha no tiene horario.

- Para: caminoabremendelicatessen@gmail.com
- Asunto: El botón "Web Site" de su Linktree
- Contiene: https://linktr.ee/caminoabremen | camino-a-bremen.negocio.site
- Comprobar antes: que camino-a-bremen.negocio.site siga dando error 404 y que caminoabremen.com siga sin registrar

```
Buen día:

En su Instagram, el enlace lleva a un Linktree, y ahí el botón "Web Site" da error. Con 37 mil seguidores, es mucha gente topándose con eso.

[diagnóstico: Camino a Bremen en internet]
+ 37 mil seguidores en Instagram y 98 % de recomendación en Facebook, con 543 opiniones.
- El botón "Web Site" manda a camino-a-bremen.negocio.site, que ya no existe. Eran las páginas gratis de Google, y Google las cerró en 2024.
- Los otros tres botones llevan a Google y a TripAdvisor. Ninguno a un lugar suyo con el menú y los precios.
+ caminoabremen.com y caminoabremen.com.mx siguen libres.

Lo del botón se quita en un minuto desde Linktree. Lo otro es lo que hacemos nosotros.

Somos Tequis Mágico, la guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/camino-a-bremen

[muestra]

Una página con su menú, precios y horario va desde $4,500 o $399 al mes, con el dominio a su nombre.

Y una pregunta para la guía, les interese o no la página: ¿cuál es su horario de ahorita? No queremos poner uno que ya no sea.

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Camino a Bremen

Texto anterior, en formato simple. El que se manda es el de arriba.

- Para: caminoabremendelicatessen@gmail.com
- Asunto: horario de Camino a Bremen

```
Buen día:

¿Nos pueden decir su horario de ahorita? El último completo que encontramos es de 2023 y no queremos poner uno que ya no sea.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/camino-a-bremen

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Vimos que ustedes solo tienen el Linktree. Si un día quieren una con su menú y precios, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Idearte Café (diagnóstico)

Diagnóstico del 26 nov 2026, siguiendo [`guia-diagnostico-y-oferta.md`](guia-diagnostico-y-oferta.md). No tienen página: `ideartecafe.com`, `.com.mx` y `.mx` (y `cafeidearte.*`) no están registrados; `idearte.mx` es de otro negocio (un catálogo sin relación con café ni con Tequis). Su Instagram (@ideartecafe, 1,692 seguidores) enlaza `ideartecafe.mercadoshops.com.mx`, que no existe (no resuelve). Su Facebook ("IdeArte Café Tx", 599 seguidores, 1 opinión) los clasifica como "Club social", da la dirección solo como "Colegio Militar" y el teléfono 56 2521 8569; no enlaza página. En Google Maps salen **dos fichas con el mismo teléfono (414 187 9360)**: "Idearte Café Casa Tostadora", en Francisco I. Madero 7a (la de hoy, 4.9 con 24 opiniones), y "Casa Tostadora", en Av. Juárez esq. Guillermo Prieto (la dirección anterior, 4.6 con 51 opiniones), que sigue marcada como abierta. Al buscarlos en Google salen su Instagram, su Facebook y directorios de café. No se afirma nada sobre el cierre de Mercado Shops: no se encontró fuente.

Va sin recortes marcados: lo que falla está en Instagram, Facebook y Google. Se guardó para después: el WhatsApp 414 112 2560 del registro (no se volvió a ver hoy) y la presentación de Facebook cortada.

- Para: ideartecafe@gmail.com
- Asunto: Idearte Café sale dos veces en Google Maps
- Página caída: ideartecafe.mercadoshops.com.mx
- Comprobar antes: que "Casa Tostadora" siga en Google Maps en Juárez y Guillermo Prieto con el teléfono 414 187 9360, y que su Instagram siga enlazando la tienda de Mercado Shops

```
Buen día:

En Google Maps salen dos veces. Una ficha es la de Francisco I. Madero 7a; la otra, "Casa Tostadora", sigue en su dirección anterior, en Juárez y Guillermo Prieto, y aparece como abierta.

[diagnóstico: Idearte Café en internet]
+ En Google tienen 4.9 de calificación en la ficha de Madero, y 4.6 con 51 opiniones en la anterior.
- La ficha "Casa Tostadora" sigue en Juárez y Guillermo Prieto, con su mismo teléfono. Quien la sigue llega a la esquina equivocada.
- El enlace de su Instagram, ideartecafe.mercadoshops.com.mx, ya no existe.
- En Facebook salen como "Club social", y la dirección dice solo "Colegio Militar".
- Google da un teléfono (414 187 9360) y Facebook otro (56 2521 8569).
+ ideartecafe.com y ideartecafe.com.mx siguen libres.

Lo de Instagram y Facebook lo cambian ustedes en un minuto. Lo de Google es más latoso: hay que pedirle que junte las dos fichas o que marque la vieja como cambio de dirección, sin perder las 51 opiniones.

Somos Tequis Mágico, la guía de Tequisquiapan en internet. Ya salen ahí, gratis, con su dirección de hoy: tequismagico.com/lugar/idearte-cafe

[muestra]

Dejar Google, Facebook e Instagram con una sola dirección y un solo teléfono cuesta $800, un solo pago. Una página con su café, el menú y el horario va desde $4,500 o $399 al mes; si quieren volver a vender su café en grano en línea, desde $14,000 o $1,190 al mes.

¿Siguen vendiendo café en grano por internet?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Idearte Café

Texto anterior, en formato simple. El que se manda es el de arriba.

- Para: ideartecafe@gmail.com
- Asunto: teléfono de Idearte Café
- Comprobar antes: ideartecafe.mercadoshops.com.mx no existía el 24 nov

```
Buen día:

¿Cuál es su teléfono bueno? Encontramos tres (56 2521 8569, 414 187 9360 y 414 112 2560) y no queremos poner uno equivocado.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/idearte-cafe

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Vimos que la tienda de Mercado Shops ya no abre. Si un día quieren vender su café en una página propia, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Casa Suelem (diagnóstico)

Diagnóstico del 26 nov 2026, siguiendo [`guia-diagnostico-y-oferta.md`](guia-diagnostico-y-oferta.md). No tienen página: `casasuelem.com`, `.com.mx` y `.mx` no están registrados (`suelem.com` está en venta, de otro). Su Instagram (1,085 seguidores) enlaza `linktr.ee/casasuelem`, con cuatro botones: "Nuestro Menú", "Carta de Vinos" y "Sunday Brunch" (los tres en Heyzine, un visor de PDF) y una liga para opinar en Google. **"Carta de Vinos" va a `heyzine.com/flip-book/0aecab893e.html`, que dice "Flipbook problem: The flipbook you are trying to access doesn't exist"**; menú y brunch sí abren. Su ficha de Google: 4.9 con 543 opiniones, $300-800 por persona, y el botón "Sitio web" lleva al Linktree. Marco Beteta los tiene en su guía (mbmarcobeteta.com/lugares/casa-suelem). Facebook: 363 seguidores, sin enlace a página. Hay un segundo Linktree, `@casasuelemtequisquiapan`, con su menú y "Degustación del día" en PDF, que no enlaza su Instagram: se guardó para después.

- Para: casasuelemtequisquiapan@gmail.com
- Asunto: La carta de vinos de su Linktree no abre
- Contiene: https://linktr.ee/casasuelem | 0aecab893e
- Comprobar antes: que el botón "Carta de Vinos" siga yendo a ese flipbook y que su ficha de Google siga mandando al Linktree

```
Buen día:

En su Linktree, el botón "Carta de Vinos" lleva a una página que dice que el archivo no existe. Para un restaurante con 4.9 en Google, es justo lo que no debería ver un cliente antes de reservar.

[diagnóstico: Casa Suelem en internet]
+ En Google tienen 4.9 de calificación con 543 opiniones, y Marco Beteta los tiene en su guía.
captura: https://linktr.ee/casasuelem
- [marca: Carta de Vinos] En su Linktree, el que enlaza su Instagram, está el botón "Carta de Vinos".
captura: https://heyzine.com/flip-book/0aecab893e.html
- [marca: doesn't exist] Ese botón lleva a Heyzine, que dice, en inglés, que el archivo no existe.
- El menú y el brunch sí abren, pero en Heyzine, un visor de PDF de otra empresa.
- El botón "Sitio web" de su ficha de Google lleva al Linktree.
+ casasuelem.com y casasuelem.com.mx siguen libres.

Lo de la carta lo arreglan ustedes: hay que volver a subirla a Heyzine y cambiar el enlace del botón. Lo de fondo es que un restaurante de su nivel tenga su menú, su carta y sus reservas en una página suya.

Somos Tequis Mágico, la guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/casa-suelem

[muestra]

Una página con su menú, carta de vinos, brunch, reservas y versión en inglés, en casasuelem.com, cuesta $8,500 o $749 al mes. Una más sencilla, desde $4,500 o $399.

¿Les interesa tener el menú y las reservas en una página suya?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Casa Suelem

Texto anterior, en formato simple. El que se manda es el de arriba.

- Para: casasuelemtequisquiapan@gmail.com
- Asunto: menú de Casa Suelem

```
Buen día:

Vimos su menú en Heyzine y las fotos, están muy bien. Lo único es que para llegar hay que pasar por Instagram y luego por el Linktree, y en Google no sale una página suya.

Lo vimos porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale Casa Suelem: tequismagico.com/lugar/casa-suelem

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. ¿Les interesaría tener el menú y las reservas en una sola página?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### K-18 Grill (diagnóstico)

Diagnóstico del 26 nov 2026, siguiendo [`guia-diagnostico-y-oferta.md`](guia-diagnostico-y-oferta.md). No tienen página: `k18grill.com`, `.com.mx` y `.mx` (y variantes con "tequis" o "restaurante") no están registrados; `k18.com.mx` es de otro. Instagram (@k18grill, "Kilómetro 18 Grill Restaurante", 17.1 mil seguidores) no enlaza nada y da el horario "D-J 1pm-9pm, V y S 1pm-10pm". Facebook ("K - 18 Grill Restaurante", 4.6 mil, 74 % de 24 opiniones) dice "V y S 1pm-11pm". Google Maps: viernes y sábado de 1 a 10 p.m., 4.1 con 423 opiniones, $400-700 por persona, sin botón de sitio web. Nuestra ficha tiene 22:00 viernes y sábado. Al buscarlos salen su Instagram, TripAdvisor, queretaro.travel y tequis.travel.

Los recortes de Instagram y Facebook se tomaron el 26 nov en el Chrome del dueño, con su sesión iniciada (sin sesión, las dos redes tapan la página), y están en `deploy/.evidencia/k-18-grill/`. Se recortaron para que no salga nada de su cuenta (como los seguidores en común). No se vuelven a comprobar solos: antes de mandar, abrir las dos y ver que sigan igual. Se guardó para después: las imágenes hechas con IA (anotadas el 18 nov, no se volvieron a revisar) y que el nombre sale distinto en cada red.

- Para: k18grill@gmail.com
- Asunto: El horario de K-18 Grill no coincide
- Comprobar antes: que Facebook siga diciendo 11 pm viernes y sábado, e Instagram y Google 10 pm

```
Buen día:

El viernes y el sábado, su Instagram y Google dicen que cierran a las 10 de la noche, y su Facebook dice que a las 11. Alguien va a llegar a las 10:15 y encontrar cerrado, o se va a ir a otro lado pensando que ya cerraron.

[diagnóstico: K-18 Grill en internet]
+ 17 mil seguidores en Instagram y 423 opiniones en Google.
- [imagen: deploy/.evidencia/k-18-grill/instagram-horario.jpg] En su Instagram, viernes y sábado cierran a las 10 p.m. Google dice lo mismo.
- [imagen: deploy/.evidencia/k-18-grill/facebook-horario.jpg] En su Facebook, viernes y sábado cierran a las 11 p.m.
- No tienen página propia, y su Instagram no enlaza ninguna.
- Su ficha de Google no tiene botón de sitio web, así que ahí no hay menú suyo ni forma de reservar.
+ k18grill.com y k18grill.com.mx siguen libres.

El horario se corrige en un minuto donde esté mal. Lo de fondo es que una parrilla con 17 mil seguidores tenga un lugar suyo con el menú, el horario bueno y las reservas.

Somos Tequis Mágico, la guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/k-18-grill

[muestra]

Una página con su menú, horario, reservas y versión en inglés, en k18grill.com, cuesta $8,500 o $749 al mes. Una más sencilla, desde $4,500 o $399.

Y para la guía, les interese o no la página: ¿a qué hora cierran el viernes y el sábado, a las 10 o a las 11?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### K-18 Grill

Texto anterior, en formato simple. El que se manda es el de arriba.

- Para: k18grill@gmail.com
- Asunto: horario de K-18 Grill
- Comprobar antes: Ver que los dos horarios sigan sin coincidir

```
Buen día:

¿Cuál horario es el bueno, el de Instagram o el de Facebook? No coinciden y no queremos poner el equivocado.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/k-18-grill

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Vimos que no tienen una propia. Si un día quieren una con su menú y reservas, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Suites Paraíso (diagnóstico)

Diagnóstico del 26 nov 2026, **corregido el mismo día**: el primer borrador decía que la página "solo dice que está en construcción" y que "con https no abre". El dueño avisó que sí abre, y tenía razón: se había revisado solo el texto del HTML, sin abrirla en un navegador. Lección: **abrir la página en Chrome y recorrer su menú antes de describirla.**

Lo que hay, visto en Chrome: `suitesparaisotx.com.mx` es suyo (dirección Privada de Camelinas 12, teléfono 414 273 1035), registrado el 22 feb 2018 con Telmex y vigente hasta el 22 feb 2027. La portada abre con su logo y una buena foto del hotel de noche; el recuadro "Acerca de nosotros" dice "Estamos en contruccion de la pagina", con derechos de 2018 (archive.org la tiene igual desde mayo de 2022). El menú tiene cuatro secciones: "Servicios" (`/servicios.html`) trae las instrucciones de la plantilla ("Haga clic para editar este bloque de texto"), "Habitaciones" (`/galer-a.html`) trae fotos en gris y siete veces "Your caption here", y "Promociones" (`/mi-nueva-p-gina.html`) está vacía. El título de todas es el nombre de una persona (no se cita en el correo). Abre solo con `http`; Chrome intenta `https`, falla y cae a `http` marcándola "No es seguro". Da el correo `suiteparaisotx@gmail.com`, sin la "s" del de su Facebook. Ni su Facebook (5.9 mil) ni su Instagram (1,512) la enlazan. PageSpeed celular, 26 nov: 60, 97, 78, 85.

Aparte, sin poner en el correo: `suitesparaiso.com.mx` (sin "tx") lo registró otra persona el 29 jun 2026 y redirige a tiendas ajenas.

En Google (visto en Chrome el 26 nov): al buscar "Suites Paraíso Tequisquiapan", el primer resultado es `suitesparaisotequis.com-hotel.com` ("Hotel WebSite"), de terceros, antes que su Facebook; su dominio no sale en la primera página. Su ficha de Google tiene 4.4 con 723 opiniones, el botón "Sitio web" lleva a `m.facebook.com` y no muestra tarifa. Google no deja capturar sus resultados con la herramienta de marcas, así que esos renglones van sin recorte. Lo que se guardó para cuando contesten: tres teléfonos distintos, el correo con una letra de menos, las banderas del logo sin versión en inglés y el dominio parecido que registró otra persona.

- Para: suitesparaisotx@gmail.com
- Asunto: suitesparaisotx.com.mx se quedó a medias
- Contiene: http://suitesparaisotx.com.mx/ | contruccion
- Comprobar antes: buscar "Suites Paraíso Tequisquiapan" en Google y ver que el primer resultado siga siendo com-hotel.com y que el botón "Sitio web" de su ficha siga llevando a Facebook; que su Facebook e Instagram sigan sin enlazar la página

```
Buen día:

Su página, suitesparaisotx.com.mx, abre y tiene una buena foto del hotel. Pero se quedó a medias, y mientras tanto quien los busca en Google llega primero a una página que no es suya.

[diagnóstico: suitesparaisotx.com.mx]
+ El dominio es suyo y está vigente hasta el 22 de febrero de 2027.
captura: http://suitesparaisotx.com.mx/
- [marca: Estamos en contruccion] En la portada, bajo "Acerca de nosotros", dice que la página está en construcción. Al pie, los derechos son de 2018.
captura: http://suitesparaisotx.com.mx/galer-a.html
- [marca: Your caption here] "Habitaciones" tiene las fotos en gris y siete veces "Your caption here".
- "Servicios" trae las instrucciones de la plantilla y "Promociones" está vacía.
- [título sin: Paraíso] En la pestaña del navegador sale el nombre de una persona, no el del hotel. Es el título de la página, el que toma Google.
- No tiene candado: el navegador la marca como "No es seguro".

[diagnóstico: Suites Paraíso en Google]
+ Tienen 4.4 de calificación con 723 opiniones. Es mucho, y no se aprovecha.
- Al buscar "Suites Paraíso Tequisquiapan", el primer resultado es una página de terceros que se presenta como "Hotel WebSite". Su dominio no aparece.
- El botón "Sitio web" de su ficha de Google lleva a Facebook.

Lo bueno es que el dominio ya lo tienen. Con una página terminada ahí, y puesta en su ficha de Google, quien los busca por nombre les reserva directo y no por un intermediario.

Somos Tequis Mágico, la guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/suites-paraiso

[muestra]

Una página para el hotel, en su mismo dominio, va desde $4,500 o $399 al mes. Con sus 21 suites, tarifas, reserva directa y versión en inglés, $8,500 o $749 al mes.

¿Les interesa que la terminemos?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Suites Paraíso

**No mandar este texto:** pregunta si tienen página, y sí tienen (ver el diagnóstico de arriba).

- Para: suitesparaisotx@gmail.com
- Asunto: página de Suites Paraíso
- Comprobar antes: Búsqueda del 24 nov: solo portales

```
Buen día:

¿Tienen página web propia? La buscamos para poner el enlace y lo que sale son portales de reservas, como Kayak y Priceline.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/suites-paraiso

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Si no tienen, ¿les interesaría una con sus habitaciones y tarifas, para que les reserven directo?

Gracias,
Tequis Mágico
hola@tequismagico.com
```

## Ola 1 (mié 2 dic)

Los que perdieron su página o su dominio.

### La Quercia Ristorante (diagnóstico)

Diagnóstico del 26 nov 2026, siguiendo [`guia-diagnostico-y-oferta.md`](guia-diagnostico-y-oferta.md). **Tenían página y se les venció**: archive.org guarda `laquerciatequis.com` en mayo y diciembre de 2024 ("Cocina italiana en Tequisquiapan, original desde el 2004", con su teléfono 414 273 6211 y Niños Héroes 4; su título era "Título de tu sitio", el de la plantilla). Hoy `laquerciatequis.com`, `.com.mx` y `.mx` no están registrados. Tienen **dos páginas de Facebook**: "Laquerciaoficial" (`/LaQuerciaTequis`, 247 seguidores, activa: publicó el 23 nov 2026), que pone `laquerciatequis.com` en "Enlaces"; y "La Quercia" (`/p/La-Quercia-100054284599575`, 271 seguidores, 88 % de 6 opiniones, sin publicar desde el 27 ene 2024), que pone `laquercia.com`, un dominio registrado desde 1997 por otra persona y que hoy no responde. Instagram @laquercia_tequis (542 seguidores; el registro decía "sin Instagram") no enlaza nada. Google: 4.4 con 725 opiniones, $200-500, sin botón de sitio web; Marco Beteta los tiene en su guía. `laquercia.com.mx` (el que el registro daba como "sitio de apuestas") es de otra persona desde 2022 y hoy redirige a un sitio ajeno: no se menciona. `laquerciaristorante.com` es de un restaurante en Italia.

Los recortes de Facebook se tomaron en el Chrome del dueño y están en `deploy/.evidencia/la-quercia/`; se dejó fuera el correo personal que da la página vieja. El de archive.org lo toma el script.

- Para: laquercia73@gmail.com
- Asunto: laquerciatequis.com se venció
- Página caída: laquerciatequis.com
- Comprobar antes: abrir las dos páginas de Facebook y ver que sigan enlazando laquerciatequis.com y laquercia.com; que laquerciatequis.com siga sin registrar

```
Buen día:

Su Facebook todavía manda a laquerciatequis.com, su página de antes. El dominio se venció y hoy no está registrado: quien le pica llega a un error, y cualquiera lo puede comprar.

[diagnóstico: La Quercia en internet]
+ En Google tienen 4.4 de calificación con 725 opiniones, y Marco Beteta los tiene en su guía.
- [imagen: deploy/.evidencia/la-quercia/facebook-laquerciaoficial.jpg] Su Facebook "Laquerciaoficial" pone laquerciatequis.com como su página.
captura: https://web.archive.org/web/20241229012150if_/https://www.laquerciatequis.com/
- [marca: Cocina italiana en Tequisquiapan] Hasta diciembre de 2024 esa dirección era su página: archive.org guarda la copia. Hoy no existe.
- [imagen: deploy/.evidencia/la-quercia/facebook-la-quercia.jpg] Tienen otra página de Facebook, "La Quercia", sin publicar desde enero de 2024, que manda a laquercia.com. Ese dominio es de otra persona desde 1997 y no abre.
- Su ficha de Google no tiene botón de sitio web, y su Instagram no enlaza nada.
+ laquerciatequis.com y laquerciatequis.com.mx siguen libres.

Conviene registrar laquerciatequis.com ya, a su nombre, antes que alguien más: cuesta unos $200 al año. Y la página de Facebook que ya no usan, cerrarla, para que nadie llegue por ahí.

Somos Tequis Mágico, la guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/la-quercia-ristorante

[muestra]

Una página nueva en laquerciatequis.com, con su menú, su horario y un botón para pedir a domicilio, va desde $4,500 o $399 al mes. Con reservas en línea y versión en inglés, $8,500 o $749.

¿Les interesa recuperar laquerciatequis.com con una página nueva?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### La Quercia Ristorante

**No mandar este texto:** dice que laquercia.com.mx "lleva a un sitio que no es de ustedes" como si fuera suyo, y no lo fue. El que se manda es el de arriba.

- Para: laquercia73@gmail.com
- Asunto: laquerciatequis.com no existe
- Comprobar antes: laquerciatequis.com sin registrar y laquercia.com.mx redirigía a otro sitio el 24 nov

```
Buen día:

Les avisamos por si no lo han visto. Su Facebook manda a laquerciatequis.com y esa página no existe, el dominio está libre. Y laquercia.com.mx ahora lleva a un sitio que no es de ustedes.

Nos dimos cuenta porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale La Quercia: tequismagico.com/lugar/la-quercia-ristorante

También hacemos páginas web. ¿Quieren que les digamos cómo registrar el suyo? Es mejor que lo tengan ustedes.

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Hotel Casa Jasave (diagnóstico)

Diagnóstico del 26 nov 2026, siguiendo [`guia-diagnostico-y-oferta.md`](guia-diagnostico-y-oferta.md). El hotel opera: Google 4.2 con 299 opiniones y Booking ofrece habitaciones. **El botón "Sitio web" de su ficha de Google lleva a `hotelcasajasave.top`**, registrado el 27 feb 2025 en Porkbun por alguien en Carolina del Norte (datos ocultos), que redirige a `hotel-casa-jasave.hotelmazuntetierraviva.com`, un directorio de hoteles con enlaces de afiliado y el aviso "Esta no es la web oficial de ningún hotel". La ficha de Google dice "Reclamar esta empresa" (no la ha reclamado nadie) y da el teléfono 414 273 4032; su Facebook (962 seguidores, 82 % de 6 opiniones, última publicación el 13 feb 2016) da 414 108 4034 y `hotelcasajasave@hotmail.com`, y enlaza `casajasavehotel.net`, que no está registrado (archive.org solo tiene páginas casi vacías de 2015-2016). `casajasave.com`, `.com.mx` y `hotelcasajasave.com` están libres. El DENUE da un tercer teléfono (414 275 6230): no se menciona.

Recortes de Google Maps y Facebook tomados en el Chrome del dueño (`deploy/.evidencia/casa-jasave/`); el del directorio lo toma el script.

- Para: hotelcasajasave@hotmail.com
- Asunto: Su ficha de Google manda a una página que no es suya
- Contiene: https://hotelcasajasave.top/ | Esta no es la web oficial
- Comprobar antes: abrir su ficha en Google Maps y ver que el sitio web siga siendo hotelcasajasave.top y que siga diciendo "Reclamar esta empresa"; que su Facebook siga enlazando casajasavehotel.net

```
Buen día:

En Google Maps, el botón "Sitio web" del hotel lleva a hotelcasajasave.top. Esa página no es de ustedes: es un directorio de reservas que lo dice al pie. Quien reserva ahí lo hace con un intermediario.

[diagnóstico: Casa Jasave en internet]
+ En Google tienen 4.2 de calificación con 299 opiniones.
- [imagen: deploy/.evidencia/casa-jasave/google-sitio-web.jpg] Su ficha de Google da como sitio web hotelcasajasave.top, un dominio que registró alguien en Estados Unidos en febrero de 2025. También los ubica en "Piso 0 · Mercado Guadalupano Municipal", y dice "Reclamar esta empresa": nadie la ha reclamado.
captura: https://hotelcasajasave.top/
- [marca: Esta no es la web oficial] Esa dirección lleva a un directorio de hoteles que avisa: "Esta no es la web oficial de ningún hotel".
- [imagen: deploy/.evidencia/casa-jasave/facebook-enlace.jpg] Su Facebook, sin publicar desde 2016, manda a casajasavehotel.net, que ya no existe.
- Google da el teléfono 414 273 4032 y su Facebook el 414 108 4034.
+ casajasave.com y casajasave.com.mx siguen libres.

Reclamar la ficha de Google es gratis y lo pueden hacer ustedes; así cambian el sitio web y el teléfono. Si prefieren, lo hacemos nosotros por $800, junto con dejar su Facebook al día.

Somos Tequis Mágico, la guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/hotel-casa-jasave

[muestra]

Una página para el hotel, con sus 11 habitaciones, fotos y reserva directa, va desde $4,500 o $399 al mes. Con tarifas, reservas en línea y versión en inglés, $8,500 o $749.

¿Sabían que el botón de su ficha de Google lleva a otra página?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Hotel Casa Jasave

Texto anterior, en formato simple. El que se manda es el de arriba.

- Para: hotelcasajasave@hotmail.com
- Asunto: casajasavehotel.net no abre
- Comprobar antes: Dominio inexistente el 24 nov. Su Facebook no publica desde 2016: si no contestan, llamar al 414 108 4034

```
Buen día:

Les avisamos por si no lo han visto. Su Facebook manda a casajasavehotel.net y esa página ya no existe.

Lo vimos porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale Casa Jasave: tequismagico.com/lugar/hotel-casa-jasave

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. ¿Les interesaría una nueva, con sus habitaciones y que se vea que están a un paso de la plaza?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Hotel Villa Florencia (diagnóstico)

Diagnóstico del 26 nov 2026, siguiendo [`guia-diagnostico-y-oferta.md`](guia-diagnostico-y-oferta.md). Opera: Google 4.2 con 1,021 opiniones; Facebook "Hotel Villa Florencia" 4.6 mil seguidores, 86 % de 722 opiniones, **sin publicar desde el 26 jun 2018**, enlaza `villaflorencia.com.mx` (su página de 2011 a 2020 según archive.org; hoy no está registrado). **Al buscar "Hotel Villa Florencia Tequisquiapan", el primer resultado es `hotelvillaflorenciatequisquiapan.com`**: en inglés, registrado el 18 sep 2026 en Dynadot con datos ocultos, reserva por `reserve.hotelratedirect.com` (dominio creado el 2 sep 2026); usa su teléfono y dirección, pero ni su Facebook ni nada suyo lo enlaza. No se puede afirmar de quién es: el correo lo pregunta. **En Google Maps hay una segunda ficha en Nautha 6, "Gran Hotel Firenze"** (3.9 con 331 opiniones, mismo teléfono 414 273 3029, "Se encuentra en: Hotel Villa Florencia", sin reclamar), cuyo sitio web es `granhotelfirenze.top` (Porkbun, Carolina del Norte, mar 2025), que redirige al mismo directorio de afiliados que Casa Jasave ("Esta no es la web oficial de ningún hotel"). Su Instagram @villaflorencia_tx (2,127 seguidores) se llama ahora "Gran Hotel Firenze" y anuncia eventos; Booking y TripAdvisor también lo tienen como Gran Hotel Firenze. **No está claro con qué nombre opera hoy**: no se le pregunta en este correo para no juntar dos preguntas; queda para cuando contesten. `hotelvillaflorencia.com.mx` es de otro hotel, en Veracruz. El correo `villaflorencia_tx@hotmail.com` sale del DENUE (2010) y del directorio de Turismo: puede rebotar.

Recortes de Google y Facebook tomados en el Chrome del dueño (`deploy/.evidencia/villa-florencia/`), sin los comentarios ni el "comentar como" de su cuenta; el del directorio lo toma el script.

- Para: villaflorencia_tx@hotmail.com
- Asunto: Quien busca su hotel en Google llega a otra página
- Contiene: https://granhotelfirenze.top/ | Esta no es la web oficial
- Comprobar antes: buscar "Hotel Villa Florencia Tequisquiapan" y ver que el primer resultado siga siendo hotelvillaflorenciatequisquiapan.com; abrir la ficha "Gran Hotel Firenze" en Maps y ver que su sitio siga siendo granhotelfirenze.top; que su Facebook siga enlazando villaflorencia.com.mx

```
Buen día:

Quien busca "Hotel Villa Florencia" en Google llega primero a una página que su Facebook no enlaza. Y en su misma dirección hay una segunda ficha de Google que manda a un directorio de reservas.

[diagnóstico: Villa Florencia en internet]
+ En Google tienen 4.2 de calificación con más de mil opiniones, y en Facebook 86 % de recomendación con 722.
- [imagen: deploy/.evidencia/villa-florencia/google-busqueda.jpg] El primer resultado es hotelvillaflorenciatequisquiapan.com: una página en inglés, creada en septiembre de 2026, que reserva por medio de otra empresa.
- [imagen: deploy/.evidencia/villa-florencia/google-gran-hotel-firenze.jpg] En Google Maps hay otra ficha, "Gran Hotel Firenze", con su dirección y su teléfono, que nadie ha reclamado. Su sitio web es granhotelfirenze.top.
captura: https://granhotelfirenze.top/
- [marca: Esta no es la web oficial] Esa dirección lleva a un directorio de hoteles que avisa: "Esta no es la web oficial de ningún hotel".
- [imagen: deploy/.evidencia/villa-florencia/facebook-enlace.jpg] Su Facebook, sin publicar desde 2018, manda a villaflorencia.com.mx, su página de antes, que ya no existe.
+ villaflorencia.com.mx sigue libre: lo pueden recuperar.

Reclamar la ficha de Google y quitarle ese sitio web es gratis y lo pueden hacer ustedes. Si prefieren, lo hacemos nosotros por $800, junto con dejar su Facebook al día.

Somos Tequis Mágico, la guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/hotel-villa-florencia

[muestra]

Una página propia en villaflorencia.com.mx, con habitaciones, tarifas, reserva directa, bodas y eventos, y versión en inglés, cuesta $8,500 o $749 al mes. Una más sencilla, desde $4,500 o $399.

¿La página hotelvillaflorenciatequisquiapan.com la hicieron ustedes?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Hotel Villa Florencia

Texto anterior, en formato simple. El que se manda es el de arriba.

- Para: villaflorencia_tx@hotmail.com
- Asunto: página de Villa Florencia
- Comprobar antes: Las dos páginas seguían igual el 24 nov. Su Facebook no publica desde 2018: si no contestan, llamar al 414 273 3029

```
Buen día:

¿Esta página es de ustedes? hotelvillaflorenciatequisquiapan.com. La encontramos buscando la oficial, porque villaflorencia.com.mx ya no abre, y ahí las reservas pasan por un tercero.

Preguntamos porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet y no queremos enlazar una que no sea la suya. Ya salen ahí: tequismagico.com/lugar/hotel-villa-florencia

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Si no es de ustedes, ¿les interesaría tener la oficial?

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Hotel Jardín del Edén (diagnóstico)

Diagnóstico del 26 nov 2026, siguiendo [`guia-diagnostico-y-oferta.md`](guia-diagnostico-y-oferta.md). Google: "Hotel Jardin Del Eden Tequisquiapan", 4.3 con 644 opiniones, teléfono 414 273 0013, sin botón de sitio web y sin tarifa ("Ponte en contacto…"). **Tienen dos Facebook y los dos enlazan `jardindeledentx.com`, que no está registrado** (archive.org lo tiene casi vacío en 2024-2025 y en julio de 2025 ya en una lista de dominios vencidos): "Hotel Jardín del Edén" (`profile.php?id=61550617333096`, 64 seguidores, activa, da 414 114 8318 y `hoteljardindeledentequis@gmail.com`) y "El Jardin del Eden" (`/ElJardinDelEdenTequis`, 524 seguidores, 88 % de 14 opiniones, **sin publicar desde el 26 abr 2016**, da 414 273 0013 y `jardindeledentequis@hotmail.com`, con la dirección escrita "Adolfo Lopez Maretos"). Instagram @hoteljardindeledentequis (92 seguidores; el registro decía "sin Instagram") no enlaza nada. Al buscar "Hotel Jardín del Edén Tequisquiapan", el primer resultado es `el-jardin-del-eden-tequisquiapan.ohotel.mx` (un comparador de reservas), luego TripAdvisor y el Facebook viejo. El directorio de afiliados `hotelmazuntetierraviva.com` tiene página suya, pero su ficha de Google no la enlaza: no se menciona. `jardindeleden.com.mx` es de otra persona (dic 2024).

Recortes de Facebook y Google tomados en el Chrome del dueño (`deploy/.evidencia/jardin-del-eden/`).

- Para: hoteljardindeledentequis@gmail.com
- Asunto: Sus dos Facebook mandan a una página que ya no existe
- Página caída: jardindeledentx.com
- Comprobar antes: que los dos Facebook sigan enlazando jardindeledentx.com y que el primer resultado de Google siga siendo ohotel.mx

```
Buen día:

Sus dos páginas de Facebook mandan a jardindeledentx.com, y esa dirección ya no existe: el dominio se venció. Y quien los busca en Google llega primero a un comparador de reservas.

[diagnóstico: Jardín del Edén en internet]
+ En Google tienen 4.3 de calificación con 644 opiniones.
- [imagen: deploy/.evidencia/jardin-del-eden/facebook-nueva.jpg] Su Facebook "Hotel Jardín del Edén", el que usan hoy, da jardindeledentx.com como su página.
- [imagen: deploy/.evidencia/jardin-del-eden/facebook-vieja.jpg] Su otra página, "El Jardin del Eden", tiene más seguidores pero no publica desde 2016, y también manda a esa dirección.
- [imagen: deploy/.evidencia/jardin-del-eden/google-busqueda.jpg] Al buscar "Hotel Jardín del Edén Tequisquiapan", el primer resultado es una página de ohotel.mx, que vende sus noches. Después sale TripAdvisor y luego su Facebook viejo.
- Su ficha de Google no tiene botón de sitio web ni tarifas.
+ jardindeledentx.com sigue libre: lo pueden recuperar.

La página de Facebook que ya no usan conviene cerrarla o unirla con la nueva, para que la gente no llegue a la de 2016.

Somos Tequis Mágico, la guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/hotel-jardin-del-eden

[muestra]

Una página para el hotel y el restaurante, con habitaciones, menú y reserva directa, va desde $4,500 o $399 al mes. Con tarifas, reservas en línea y versión en inglés, $8,500 o $749. Dejar Google y los dos Facebook en orden, $800.

¿Les interesa recuperar jardindeledentx.com con una página nueva?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Hotel Jardín del Edén

Texto anterior, en formato simple. El que se manda es el de arriba.

- Para: hoteljardindeledentequis@gmail.com
- Asunto: jardindeledentx.com no abre
- Comprobar antes: Dominio inexistente el 24 nov

```
Buen día:

Les avisamos por si no lo han visto. Su Facebook manda a jardindeledentx.com y esa página ya no abre, parece que se venció el dominio.

Lo vimos porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale el Jardín del Edén: tequismagico.com/lugar/hotel-jardin-del-eden

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. ¿Quieren que revisemos si se puede recuperar?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Hotel Villas Tequisquiapan (diagnóstico)

Diagnóstico del 26 nov 2026, siguiendo [`guia-diagnostico-y-oferta.md`](guia-diagnostico-y-oferta.md). Opera: Google 4.3 con 268 opiniones, Booking a $2,032. **El botón "Sitio web" de su ficha de Google lleva a `hotelvillastequisquiapan.com`**, registrado el 17 jun 2025 en GoDaddy con los servidores de Afternic (el mercado de dominios en venta): al abrirlo, GoDaddy dice "Este dominio está registrado, pero igual podría estar disponible. Obtener este dominio". No se sabe de quién es: el correo lo pregunta. La ficha de Google da el teléfono 414 122 7052; su Facebook (1.5 mil seguidores, 3 opiniones, última publicación el 13 jun 2026) da 414 273 1796 y `villasdetequisquiapan@gmail.com`, y enlaza `villastequisquiapan.com.mx`, que no está registrado (archive.org no tiene copias). Instagram @villas_tequisquiapan (55 seguidores) no enlaza nada. Al buscarlos, los primeros resultados son Booking, su Facebook y ohotel.mx. `villastequisquiapan.com`, `.com.mx`, `villasdetequisquiapan.com` y `.com.mx` están libres.

Recortes de Google Maps, GoDaddy y Facebook tomados en el Chrome del dueño (`deploy/.evidencia/villas-tequisquiapan/`).

- Para: villasdetequisquiapan@gmail.com
- Asunto: El sitio web de su ficha de Google está a la venta
- Página caída: villastequisquiapan.com.mx
- Contiene: http://hotelvillastequisquiapan.com/ | /lander
- Comprobar antes: abrir su ficha en Google Maps y ver que el sitio web siga siendo hotelvillastequisquiapan.com; que su Facebook siga enlazando villastequisquiapan.com.mx

```
Buen día:

En Google Maps, el botón "Sitio web" del hotel lleva a hotelvillastequisquiapan.com. Esa dirección no tiene página: está puesta a la venta en GoDaddy. Y su Facebook manda a otra que ya no existe.

[diagnóstico: Villas Tequisquiapan en internet]
+ En Google tienen 4.3 de calificación con 268 opiniones.
- [imagen: deploy/.evidencia/villas-tequisquiapan/google-sitio-web.jpg] Su ficha de Google da como sitio web hotelvillastequisquiapan.com, y como teléfono el 414 122 7052.
- [imagen: deploy/.evidencia/villas-tequisquiapan/godaddy-venta.jpg] Esa dirección lleva a una página de GoDaddy que la ofrece: "Este dominio está registrado, pero igual podría estar disponible".
- [imagen: deploy/.evidencia/villas-tequisquiapan/facebook-enlace.jpg] Su Facebook manda a villastequisquiapan.com.mx, que no existe, y da otro teléfono, el 414 273 1796.
+ villastequisquiapan.com y villastequisquiapan.com.mx siguen libres.

Quien busca el hotel en Google y le pica a "Sitio web" llega a una oferta de dominio, no a sus habitaciones. Eso se cambia desde su ficha de Google, gratis.

Somos Tequis Mágico, la guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/hotel-villas-tequisquiapan

[muestra]

Una página para el hotel, con sus villas, la alberca, fotos y reserva directa, va desde $4,500 o $399 al mes. Con tarifas, reservas en línea y versión en inglés, $8,500 o $749. Dejar Google y Facebook con la misma página y el mismo teléfono, $800.

¿hotelvillastequisquiapan.com es de ustedes?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Hotel Villas Tequisquiapan

Texto anterior, en formato simple. El que se manda es el de arriba.

- Para: villasdetequisquiapan@gmail.com
- Asunto: villastequisquiapan.com.mx no abre
- Comprobar antes: Dominio inexistente el 24 nov

```
Buen día:

Les avisamos por si no lo han visto. Su Facebook manda a villastequisquiapan.com.mx y esa página ya no abre, parece que se venció el dominio.

Lo vimos porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya salen Villas Tequisquiapan: tequismagico.com/lugar/hotel-villas-tequisquiapan

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. ¿Quieren que revisemos si se puede recuperar?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Hotel El Pedregal

- Para: hotelpedregaltx@gmail.com
- Asunto: página del Hotel El Pedregal

```
Buen día:

¿Tienen página web propia? La que tenían en Google (negocio.site) ya no existe, porque Google cerró ese servicio, y no encontramos otra.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/hotel-el-pedregal

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Si no tienen, ¿les interesaría una con sus habitaciones y tarifas, para que les reserven directo?

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Villas Amalur

- Para: amaluvillas@gmail.com
- Asunto: nombre de las villas
- Comprobar antes: amaluvillas.com.mx y villasamalur.com no existían el 24 nov. Sus Facebook no publican desde 2020

```
Buen día:

¿Cómo se escribe bien el nombre, Amalu o Amalur? Lo encontramos de las dos formas y no queremos ponerlo mal. De paso les avisamos que amaluvillas.com.mx ya no abre.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/villas-amalur

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Si quieren recuperar la página, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Posada San Javier

- Para: tequisquiapanposadasanjavier@gmail.com
- Asunto: teléfono de Posada San Javier
- Comprobar antes: Dominio inexistente el 24 nov

```
Buen día:

¿Cuál es su teléfono bueno? Tenemos el 442 239 7597 y el 442 230 3413, y en un directorio viene otro de la Ciudad de México.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/posada-san-javier

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Vimos que tequisquiapanposadasanjavier.com ya no abre. Si quieren recuperarla, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

## Ola 2 (mar 8 dic)

Los que tienen página con algo roto o a medias.

### Termas del Rey

- Para: gerencia@termasdelrey.com
- Asunto: botón de llamar de su página
- Comprobar antes: dato del 16-19 nov: abrir la página y comprobarlo antes de mandar

```
Buen día:

Les avisamos de un detalle en su página. El botón de llamar marca con lada 442 y su teléfono es 441 277 1525, así que puede que esas llamadas no les estén llegando.

Nos dimos cuenta porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale Termas del Rey: tequismagico.com/lugar/termas-del-rey

También hacemos páginas web. Anotamos otras dos cosas de la página, unos textos de plantilla y el horario. ¿Quieren que se las pasemos?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### TX Ecotours

- Para: reservaciones@txecotours.com
- Asunto: cómo sale TX Ecotours en Google
- Comprobar antes: dato del 16-19 nov: abrir la página y comprobarlo antes de mandar

```
Buen día:

Les avisamos de un detalle. En Google su página sale con el título "4000058216gc" y no con TX Ecotours.

Nos dimos cuenta porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale TX Ecotours: tequismagico.com/lugar/tx-ecotours

También hacemos páginas web. Eso se arregla rápido. Anotamos otras cosas, como teléfonos distintos según la página. ¿Quieren que se las pasemos?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Viajes y Enoturismo

- Para: reservaciones@viajesyenoturismo.com.mx
- Asunto: botones de WhatsApp de su página
- Comprobar antes: dato del 16-19 nov: abrir la página y comprobarlo antes de mandar

```
Buen día:

Les avisamos de un detalle en su página. Varios botones de WhatsApp no abren el chat porque al número le falta la clave del país.

Nos dimos cuenta porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale Viajes y Enoturismo: tequismagico.com/lugar/viajes-y-enoturismo

También hacemos páginas web. También vimos que los precios dicen 2025. ¿Quieren que les pasemos lo que anotamos?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### La Palapa Sensorial

- Para: lapalapasensorial@gmail.com
- Asunto: teléfono de La Palapa
- Comprobar antes: dato del 16-19 nov: abrir la página y comprobarlo antes de mandar

```
Buen día:

¿Cuál es su teléfono bueno? Encontramos dos, el 427 189 6771 y el 442 374 5407, uno en su página y otro en Facebook.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/la-palapa-sensorial

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. También vimos que su Facebook manda a la página de otro restaurante. Si quieren les decimos dónde.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### El Atorón

- Para: elatoron@live.com.mx
- Asunto: su página sale como no segura
- Comprobar antes: El 24 nov https fallaba y http sí abría

```
Buen día:

Les avisamos de un detalle. Su página abre con el aviso de "no seguro" porque le falta el candado (https), y hay navegadores que no la dejan abrir.

Nos dimos cuenta porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale El Atorón: tequismagico.com/lugar/el-atoron

También hacemos páginas web. Eso se arregla rápido. ¿Quieren que lo revisemos?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Rincón Mexicano

- Para: contacto@rinconmexicano.com.mx
- Asunto: datos en rinconmexicano.com.mx
- Comprobar antes: dato del 16-19 nov: abrir la página y comprobarlo antes de mandar

```
Buen día:

Les avisamos de un detalle. En rinconmexicano.com.mx no viene su dirección, su teléfono ni el horario, así que quien entra no tiene cómo llegar ni llamar.

Nos dimos cuenta porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale Rincón Mexicano: tequismagico.com/lugar/rincon-mexicano

También hacemos páginas web. ¿Quieren que les ayudemos a ponerlos?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Hotel La Rinconada

- Para: franciscovaldes@larinconada.com.mx
- Asunto: página de La Rinconada
- Comprobar antes: El 24 nov seguía la página de GoDaddy

```
Buen día:

Entramos a larinconada.com.mx para poner el enlace y sale el aviso de "próximo lanzamiento". ¿Ya la están haciendo?

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/hotel-la-rinconada

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Si todavía no, ¿les interesaría que la hiciéramos nosotros?

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Hotel Sol y Fiesta

- Para: reservaciones@solyfiestavillas.com
- Asunto: un texto en solyfiestavillas.com
- Comprobar antes: dato del 16-19 nov: abrir la página y comprobarlo antes de mandar

```
Buen día:

Les avisamos de un detalle en su página. Quedó un texto de la plantilla que no es de ustedes, uno que habla de Napa Valley con precio de 160 dólares.

Lo vimos porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale Sol y Fiesta: tequismagico.com/lugar/hotel-sol-y-fiesta

También hacemos páginas web. También vimos que la página anterior sigue en línea con otro teléfono. ¿Quieren que les pasemos lo que anotamos?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Hecho en Babu

- Para: hechoenbabu@gmail.com
- Asunto: cómo sale Hecho en Babu en Google
- Comprobar antes: dato del 16-19 nov: abrir la página y comprobarlo antes de mandar

```
Buen día:

Les avisamos de un detalle. En Google su página sale con el título "Berlin", que es el nombre de la plantilla, y no con Hecho en Babu.

Nos dimos cuenta porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale Hecho en Babu: tequismagico.com/lugar/hecho-en-babu

También hacemos páginas web. También vimos que solo está en inglés y francés. ¿Quieren que les pasemos lo que anotamos?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Vinícola Tequisquiapan

- Para: Delicecatembe@gmail.com
- Asunto: horario de la vinícola
- Comprobar antes: dato del 16-19 nov: abrir la página y comprobarlo antes de mandar

```
Buen día:

¿Cuál horario es el bueno, el de su página o el de Facebook? No coinciden y no queremos poner el equivocado.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/vinicola-tequisquiapan

También hacemos páginas web, por si un día quieren actualizar la suya. Vimos que los precios de las catas no vienen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Temazcal Tonatiu Iquzayampa

- Para: temazcal@live.com.mx
- Asunto: su ubicación en tequis.travel
- Comprobar antes: dato del 16-19 nov: abrir la página y comprobarlo antes de mandar

```
Buen día:

Les avisamos por si no lo han visto. En el directorio de Turismo (tequis.travel) el pin de su mapa cae en otro lugar.

Nos dimos cuenta porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale el temazcal: tequismagico.com/lugar/temazcal-tonatiu-iquzayampa

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Vimos que la suya está en Google Sites y los precios van como imagen, así Google no los lee. Si un día quieren una con su propio dominio, nos dicen.

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Hotel Real de TX

- Para: hotelrealtx@hotmail.com
- Asunto: textos de relleno en su página
- Comprobar antes: dato del 16-19 nov: abrir la página y comprobarlo antes de mandar. Correo tomado de su Facebook el 24 nov

```
Buen día:

Les avisamos de un detalle en su página. Hay secciones con texto de relleno ("Lorem ipsum") y un teléfono que sale como 0000000000.

Lo vimos porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale el Real de TX: tequismagico.com/lugar/hotel-real-de-tx

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. ¿Quieren que revisemos qué más le falta?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Piadina Beer & Kitchen

- Para: lapiadinakitchen@gmail.com
- Asunto: menú de Piadina
- Comprobar antes: El dominio no existía el 24 nov. Abrir el Wix y comprobar los dos menús

```
Buen día:

¿Cuál menú es el vigente? En su página de Wix vienen dos, "Menú" y "Menús (Nuevo)".

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/piadina-beer-kitchen

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Vimos que piadinabeerykitchen.com.mx no abre. ¿Quieren que revisemos si se puede recuperar, para que la página salga con su nombre?

Gracias,
Tequis Mágico
hola@tequismagico.com
```

## Ola 3 (mié 9 y jue 10 dic)

Hospedaje sin página propia.

### Cabañas Quinta Rancho Viejo

- Para: hotelquintaranchoviejo@gmail.com
- Asunto: dirección de Quinta Rancho Viejo

```
Buen día:

¿Nos pueden pasar su dirección? No viene en su Facebook ni en Instagram. De paso les avisamos que el directorio de Turismo trae su teléfono anterior.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/cabanas-quinta-rancho-viejo

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Si un día quieren una con sus cabañas y el jardín de eventos, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Hotel Asunción

- Para: hotel.asuncion.tx1@gmail.com
- Asunto: su nombre en tequis.travel

```
Buen día:

Les avisamos por si no lo han visto. En el directorio de Turismo (tequis.travel) aparecen con otro nombre, "Hacienda del Carmen".

Lo vimos porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale el Hotel Asunción: tequismagico.com/lugar/hotel-asuncion

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Vimos que no tienen página propia. ¿Les interesaría una con sus habitaciones y tarifas, para que les reserven directo?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Posada de Don Juan

- Para: posadadonjuan57@gmail.com
- Asunto: teléfono de la Posada de Don Juan
- Comprobar antes: Sus redes no publican desde 2022

```
Buen día:

¿Su teléfono sigue siendo el 414 219 6125? En el directorio de Turismo viene otro y no queremos poner uno equivocado.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/posada-de-don-juan

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Si un día quieren una sencilla con sus habitaciones y tarifas, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Cabañas Gil

- Para: cabanasgiltx@gmail.com
- Asunto: ¿siguen rentando las cabañas?

```
Buen día:

¿Siguen rentando las cabañas? Su Facebook no tiene publicaciones desde diciembre de 2023 y queremos estar seguros antes de dejarlas en la guía.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/cabanas-gil

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Sus fotos están muy bien. Si un día quieren una con las cabañas y sus tarifas, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Hotel Elohim

- Para: hotelelohim@gmail.com
- Asunto: ¿sigue abierto el Hotel Elohim?

```
Buen día:

¿Siguen abiertos? Su Facebook no tiene publicaciones desde 2022 y queremos estar seguros antes de dejarlos en la guía.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/hotel-elohim

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Si un día quieren una con sus habitaciones y tarifas, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Hotel El Mirador

- Para: elmiradortx@gmail.com
- Asunto: página del Hotel El Mirador

```
Buen día:

¿Tienen página web propia? La buscamos para poner el enlace y no encontramos ninguna.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/hotel-el-mirador

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Si no tienen, ¿les interesaría una con sus habitaciones y tarifas, para que les reserven directo?

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Hotel Boutique Casa Grande

- Para: contactohotelcasagrande@gmail.com
- Asunto: página de Casa Grande

```
Buen día:

¿Tienen página web propia? La buscamos para poner el enlace y no encontramos ninguna.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/hotel-boutique-casa-grande

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Si no tienen, ¿les interesaría una con sus habitaciones y tarifas, para que les reserven directo?

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Posada San Francisco

- Para: hotelposadasanfrancisco@yahoo.com
- Asunto: teléfono de Posada San Francisco

```
Buen día:

¿Su teléfono sigue siendo el 414 273 0231? Su Facebook no tiene nada desde 2013 y queremos confirmar antes de dejarlo en la guía.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/posada-san-francisco

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Si un día quieren una con sus habitaciones y tarifas, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### La Casa Roja

- Para: ximeenna96@hotmail.com
- Asunto: WhatsApp de La Casa Roja
- Comprobar antes: Correo tomado de su Facebook el 24 nov; tiene nombre de persona

```
Buen día:

¿Cuál WhatsApp es el bueno, el 442 186 5514 o el 442 168 8893? Encontramos los dos y no queremos poner el equivocado.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/la-casa-roja

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Si un día quieren una donde estén juntos el hospedaje y el restaurante, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Quinta Cobos TX

- Para: quintacobos@hotmail.com
- Asunto: recámaras de Quinta Cobos
- Comprobar antes: Correo tomado de su Facebook el 24 nov

```
Buen día:

¿Cuántas recámaras tiene la quinta, cinco o seis? Vimos los dos números en sus anuncios y no queremos poner el equivocado.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/quinta-cobos-tx

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Si un día quieren una con fotos, tarifas y calendario, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

## Ola 4 (mar 15 y mié 16 dic)

Comida, viñedos, spas y talleres sin página. Doce cada día.

### Vinícola Terra Salvador

- Para: terrasalvadortx@outlook.es
- Asunto: horario de Terra Salvador

```
Buen día:

¿Nos pueden decir su horario de visitas? El que viene en Facebook parece de hace varios años.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/vinicola-terra-salvador

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Si un día quieren una con fotos del viñedo, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Viña Magal

- Para: vinamagal@gmail.com
- Asunto: visita a Viña Magal

```
Buen día:

¿Cuánto cuesta la visita al viñedo y en qué horario es? No lo encontramos publicado.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/vina-magal

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Si un día quieren una con precios y reservas, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Quesos Quiroz (y La Carreta)

- Para: quesosquirozmx@gmail.com
- Asunto: horario de Quesos Quiroz

```
Buen día:

¿Nos pueden decir el horario de sus tiendas? El que viene en Facebook parece de hace varios años.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/quesos-quiroz

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Vimos que con las cuatro tiendas y La Carreta no tienen una propia. Si un día les interesa, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Yoot Masajes y Bienestar

- Para: yootmybtequis@gmail.com
- Asunto: dirección de Yoot

```
Buen día:

¿Cuál es su dirección buena? Encontramos tres distintas, una en sus redes, otra en Turismo y otra en el directorio del INEGI.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/yoot-masajes-y-bienestar

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Si un día quieren una con sus servicios y precios, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Temazcal Tres Marías

- Para: temazcaltresmarias@gmail.com
- Asunto: su botón en Google

```
Buen día:

Les avisamos por si no lo han visto. En Google, el botón de "Sitio web" de su negocio manda a una página de Facebook que no se usa desde 2015, no a la actual.

Nos dimos cuenta porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale el temazcal: tequismagico.com/lugar/temazcal-tres-marias

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Eso se cambia gratis desde Google. ¿Quieren que les digamos cómo?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### La Ranchería

- Para: larancheria_tx@hotmail.com
- Asunto: horario de La Ranchería

```
Buen día:

¿Nos pueden decir su horario? No lo encontramos en su Facebook.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/la-rancheria

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Sus fotos están muy bien. Si un día quieren una con el menú y los precios, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Helados Rollato

- Para: heladoenrollotequis@gmail.com
- Asunto: teléfono de Rollato

```
Buen día:

¿Cuál es su teléfono o WhatsApp para pedidos? No viene en su Facebook ni en Instagram.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/helados-rollato

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Si un día quieren una sencilla con el menú y los precios, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Cafetería Laysu

- Para: laysu13@hotmail.com
- Asunto: su teléfono en tequis.travel

```
Buen día:

Les avisamos por si no lo han visto. En el directorio de Turismo (tequis.travel) aparecen con teléfonos de otro negocio.

Nos dimos cuenta porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale Laysu: tequismagico.com/lugar/cafeteria-laysu

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Si un día quieren una con el catálogo de pasteles para pedidos, nos dicen.

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### La Crepe

- Para: lacrepetx@gmail.com
- Asunto: horario de La Crepe

```
Buen día:

¿Nos pueden decir el horario de sus dos sucursales? No lo encontramos publicado.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/la-crepe

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Si un día quieren una con el menú y dónde está cada sucursal, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Alita Mía

- Para: alitamiatx@gmail.com
- Asunto: ubicación de Alita Mía

```
Buen día:

¿Nos pueden mandar la ubicación de sus dos sucursales? Su calle no sale en el mapa y queremos poner bien el punto.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/alita-mia

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Si un día quieren una con el menú y pedidos, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Pozolería Kauil

- Para: pozoleriakauil@gmail.com
- Asunto: ¿sigue abierta la pozolería?

```
Buen día:

¿Siguen abiertos y con qué horario? Su Facebook no tiene publicaciones desde marzo y queremos estar seguros antes de dejarlos en la guía.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/pozoleria-kauil

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Si un día quieren una con su menú de pozoles, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Madre Selva Pizza

- Para: madreselvapizza@gmail.com
- Asunto: horario de Madre Selva

```
Buen día:

¿Su horario de Facebook sigue vigente? Parece de hace un par de años y no queremos poner uno que ya no sea.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/madre-selva-pizza

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Vimos que el menú solo está en una historia de Instagram. Si un día quieren una con el menú y pedidos, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Caterin Pizzería Ristorante

- Para: caterinristorante@gmail.com
- Asunto: horario de Caterin

```
Buen día:

¿Cuál horario es el bueno, el de Facebook o el de Instagram? No coinciden. De paso les avisamos que el teléfono que trae el directorio de Turismo no es el suyo.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/caterin-pizzeria-ristorante

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Si un día quieren una con el menú, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Jäpi

- Para: grupokarola@gmail.com
- Asunto: horario de Jäpi

```
Buen día:

¿Cuál horario es el bueno, el de Facebook o el de Instagram? Traen horas un poco distintas.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/japi

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Vimos que el menú de Instagram es de hace tiempo. Si un día quieren una con el actual, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Vika Gastrobar

- Para: vikaresttx@gmail.com
- Asunto: horario de Vika
- Comprobar antes: Ver que tequis.travel siga enlazando a Río 33

```
Buen día:

¿Nos pueden decir su horario? No lo encontramos publicado. De paso les avisamos que su ficha en tequis.travel manda a las redes de otro restaurante.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/vika-gastrobar

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Si un día quieren una con el menú y las reservas, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Chiltepín

- Para: micheladasymariscoselchiltepin@gmail.com
- Asunto: horario de Chiltepín
- Comprobar antes: Correo tomado de su Facebook el 21 nov

```
Buen día:

Pusimos que abren de jueves a domingo de 1 a 8. ¿Sigue igual?

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/chiltepin

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. No encontramos su menú con precios. Si un día quieren una donde se vea, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Delicias del Mar

- Para: jairo341@hotmail.com
- Asunto: dirección de Delicias del Mar
- Comprobar antes: Correo tomado de su Facebook el 24 nov; tiene nombre de persona

```
Buen día:

¿Nos pueden pasar su dirección? En su Facebook solo viene un enlace al mapa.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/delicias-del-mar

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Si un día quieren una con el menú escrito y pedidos por WhatsApp, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Mágico Tequis

- Para: casarosana1956@gmail.com
- Asunto: teléfono de Mágico Tequis
- Comprobar antes: Correo tomado de su Facebook el 24 nov; lleva otro nombre (casarosana)

```
Buen día:

¿Su teléfono es el 477 670 2080? En los directorios viene otro y no queremos poner uno equivocado.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/magico-tequis

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Vimos que el menú solo está en historias de Instagram. Si un día quieren una con el menú completo, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Cuatro Barrios Bistró Kitchen

- Para: cuatrobarrios.bk@gmail.com
- Asunto: horario de Cuatro Barrios
- Comprobar antes: Correo de nuestra base, no del registro

```
Buen día:

¿Nos pueden decir su horario? No lo encontramos publicado.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/cuatro-barrios-bistro-kitchen

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Si un día quieren una con el menú y el brunch, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Artesanías La Línea

- Para: artesaniaslaliena@gmail.com
- Asunto: dirección del taller

```
Buen día:

¿Nos pueden pasar la dirección del taller? No viene en su Facebook.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/artesanias-la-linea

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Si un día quieren una con el catálogo de sus piezas, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Taller Artesanal Querencia Media Luna

- Para: querenciamedialuna@gmail.com
- Asunto: precios de las canastas
- Comprobar antes: Correo tomado de su Facebook el 24 nov

```
Buen día:

Vimos que mandan sus canastas a todo el país. ¿Tienen lista de precios? No la encontramos.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/taller-artesanal-querencia-media-luna

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Si un día quieren una tienda en línea, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Casa Gayatri

- Para: casagayatritx@gmail.com
- Asunto: horario de Casa Gayatri
- Comprobar antes: casagayatri.com sin registrar el 24 nov

```
Buen día:

¿Tienen horario fijo o es con cita? No lo encontramos.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/casa-gayatri

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Vimos que el calendario y los precios los van poniendo en publicaciones. Si un día quieren tenerlos en una página, nos dicen. El dominio casagayatri.com está libre.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Estación 31

- Para: estaciontx@gmail.com
- Asunto: horario de Estación 31
- Comprobar antes: Correo tomado de su Facebook el 24 nov

```
Buen día:

¿Qué horario tiene la sucursal de Tequis? Solo encontramos el de Bernal.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/estacion-31

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Vimos que la que tenían en Google (negocio.site) ya no existe. Si quieren una con las dos sucursales, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Birria Los Compadres

- Para: gregory.uribe@hotmail.com
- Asunto: sucursales de Los Compadres
- Comprobar antes: Correo tomado de su Facebook el 24 nov; tiene nombre de persona

```
Buen día:

¿Dónde está cada sucursal? En su perfil dice Bordo Blanco y en una publicación de noviembre, Fernando de Tapia esquina 2 de Abril.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/birria-los-compadres

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Si un día quieren una con las sucursales, el menú y pedidos a domicilio, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

## Ola 5 (jue 17 dic y desde el mar 12 ene)

Correos sacados del directorio del INEGI o deducidos, sin confirmar. De cinco en cinco, por si rebotan.

### Chalets Media Luna

- Para: rincondemedialuna@gmail.com
- Asunto: chaletsmedialuna.com no abre
- Comprobar antes: Dominio inexistente el 24 nov. Correo del INEGI (2019); puede rebotar

```
Buen día:

Les avisamos por si no lo han visto. chaletsmedialuna.com no abre, y el correo hola@chaletsmedialuna.com es de ese mismo dominio, así que tampoco debe estar recibiendo. Por eso escribimos a este.

Lo vimos porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya salen Chalets Media Luna: tequismagico.com/lugar/chalets-media-luna

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. ¿Quieren que revisemos si la suya tiene arreglo?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Cilantro y Perejil

- Para: cilantroperejil97@gmail.com
- Asunto: cilantroyperejil.com.mx no abre
- Comprobar antes: El 24 nov salía el error de Wix. Correo del INEGI (2010); puede rebotar

```
Buen día:

Les avisamos por si no lo han visto. cilantroyperejil.com.mx sale con un error de Wix, como si el dominio no estuviera conectado. Y varios directorios todavía traen su dirección anterior.

Nos dimos cuenta porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale Cilantro y Perejil: tequismagico.com/lugar/cilantro-y-perejil

También hacemos páginas web. ¿Quieren que revisemos qué pasó con la suya?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Hotel del Parque

- Para: hoteldelparquetequis@gmail.com
- Asunto: página del Hotel del Parque
- Comprobar antes: Abrir su página y comprobarlo. Correo del INEGI (2010); puede rebotar

```
Buen día:

Entramos a su página para poner el enlace y dice "sitio en construcción". ¿Ya la están haciendo?

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/hotel-del-parque

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Si todavía no, ¿les interesaría que la hiciéramos nosotros?

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Chocolate Molinillo

- Para: go_pau@hotmail.com
- Asunto: horario de Chocolate Molinillo
- Comprobar antes: Correo del INEGI (2010), con nombre de persona; puede rebotar

```
Buen día:

¿Nos pueden decir su horario? No lo encontramos publicado.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/chocolate-molinillo

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Si un día quieren una con el menú y el catálogo de la tienda, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Casa Rafaela

- Para: palacios-herreria@outlook.com
- Asunto: ¿sigue abierta Casa Rafaela?
- Comprobar antes: Correo del INEGI (2024); lleva el nombre de otro negocio

```
Buen día:

¿Siguen abiertos? Sus redes no tienen publicaciones desde septiembre de 2025 y queremos estar seguros antes de dejarlos en la guía.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/casa-rafaela

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Si un día quieren una con el menú y la música en vivo, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### El Rincón de Tequis

- Para: nievescarlossaldana38@gmail.com
- Asunto: horario de El Rincón de Tequis
- Comprobar antes: Correo del INEGI (2019), con nombre de persona

```
Buen día:

¿A qué hora cierran? No viene en su Facebook.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/el-rincon-de-tequis

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Si un día quieren una con el menú y el horario completo, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Il Sapore Italiano

- Para: facturacion.ilsapere@gmail.com
- Asunto: su dirección en Google
- Comprobar antes: Comprobar la página antes. Correo de facturación, del INEGI (2014)

```
Buen día:

Les avisamos de un detalle. La página suya que sale en Google trae la dirección anterior, la de Av. Juárez.

Nos dimos cuenta porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale Il Sapore Italiano: tequismagico.com/lugar/il-sapore-italiano

También hacemos páginas web. ¿Les interesaría una nueva con el menú y la dirección de ahora?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Hotel Casa Frida

- Para: casafridahotelboutique@gmail.com
- Asunto: ¿sigue abierto Casa Frida?
- Comprobar antes: Correo del INEGI; el teléfono coincide con el nuestro

```
Buen día:

¿Siguen abiertos? Su Facebook no tiene publicaciones desde marzo de 2023 y queremos estar seguros antes de dejarlos en la guía.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/hotel-casa-frida

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Si un día quieren una con fotos de cada habitación, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Hotel Neptuno

- Para: geramarcam54@gmail.com
- Asunto: página del Hotel Neptuno
- Comprobar antes: Correo del INEGI (2010), con nombre de persona; puede rebotar

```
Buen día:

¿Tienen página web propia? La buscamos para poner el enlace y no encontramos ninguna.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/hotel-neptuno

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Si no tienen, ¿les interesaría una con sus habitaciones y tarifas, para que les reserven directo?

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Hotel Bugambilias Rooms

- Para: betdehesa@hotmail.com
- Asunto: página de Bugambilias Rooms
- Comprobar antes: Buscarlo en Google y comprobar. Correo del INEGI (2020), con nombre de persona

```
Buen día:

¿Tienen página web propia? La buscamos para poner el enlace y lo que sale es un portal de reservas que dice no ser oficial.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/hotel-bugambilias-rooms

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Si no tienen, ¿les interesaría una con sus habitaciones y tarifas, para que les reserven directo?

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Hotel Sauces

- Para: saucesinn@outlook.com
- Asunto: página del Hotel Sauces
- Comprobar antes: Correo del INEGI (2019)

```
Buen día:

¿Tienen página web propia? La buscamos para poner el enlace y no encontramos ninguna.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/hotel-sauces

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Si no tienen, ¿les interesaría una con sus habitaciones y tarifas, para que les reserven directo?

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Hotel Los Mezquites

- Para: ludisa01@prodigy.net.mx
- Asunto: ¿sigue abierto Los Mezquites?
- Comprobar antes: Correo del INEGI (2010); puede rebotar

```
Buen día:

¿Siguen abiertos? Su Facebook no tiene publicaciones desde septiembre de 2023 y queremos estar seguros antes de dejarlos en la guía.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/hotel-los-mezquites

Hacemos páginas para hospedajes de aquí. La última fue la de Villa Campestre: hospedajevillacampestre.com. Si un día quieren una con sus habitaciones y tarifas, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### Queserías La Mexicana Olé

- Para: itzayanahc@gmail.com
- Asunto: teléfono de La Mexicana Olé
- Comprobar antes: Correo de su Facebook (24 nov), con nombre de persona; esa página no publica desde 2022

```
Buen día:

¿Cuál es su teléfono bueno? Encontramos tres: 414 104 2823, 414 273 5850 y 414 279 9567.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/queserias-la-mexicana-ole

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Vimos que lamexicanaole.com dice "en construcción". Si quieren terminarla, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

### La Gallera

- Para: contacto@lagallera.com.mx
- Asunto: el correo de su página
- Comprobar antes: Dirección deducida, no publicada. El 24 nov su página no abrió: comprobar antes

```
Buen día:

Les avisamos de un detalle en su página. El correo sale escrito como contacto@www.lagallera.com.mx y así no llega. Suponemos que el bueno es este.

Nos dimos cuenta porque llevamos Tequis Mágico, una guía de Tequisquiapan en internet, donde ya sale La Gallera: tequismagico.com/lugar/la-gallera

También hacemos páginas web. ¿Quieren que lo revisemos?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### La Puerta

- Para: bet8a@yahoo.com
- Asunto: ¿sigue abierta La Puerta?
- Comprobar antes: Correo del INEGI (2014); puede rebotar

```
Buen día:

¿Siguen abiertos y con qué horario? No encontramos nada suyo en internet, solo las opiniones de TripAdvisor.

Es para Tequis Mágico, una guía de Tequisquiapan en internet. Ya salen ahí, gratis: tequismagico.com/lugar/la-puerta

También hacemos páginas web. La última fue la de Hospedaje Villa Campestre, aquí en Tequis: hospedajevillacampestre.com. Si un día quieren tener su menú y su horario en internet, nos dicen.

Gracias,
Tequis Mágico
hola@tequismagico.com
```

## Seguimiento (a los cinco días hábiles, en el mismo hilo)

```
Buen día:

Nada más para saber si les llegó nuestro correo de la semana pasada. [Una frase con el dato de hoy: "Hoy volvimos a entrar a labiquette.mx y sigue sin abrir", o "Seguimos con la duda del horario".]

Si ya lo están viendo, perfecto.

Saludos,
Tequis Mágico
hola@tequismagico.com
```

## Respuestas cuando pregunten cuánto cuesta

Precios de [`precios-servicios-2026-11.md`](precios-servicios-2026-11.md), aprobados el 24 nov 2026 y sin IVA. Si cambian ahí, se cambian aquí.

### Si preguntan por un arreglo

```
Buen día:

Gracias por contestar. Ya lo revisamos: [qué pasó, en una frase].

Arreglarlo cuesta $600, un solo pago, y queda en [uno o dos días]. Si prefieren una página nueva, la sencilla cuesta $4,500 en un pago o $399 al mes, con su dominio incluido.

Si necesitan factura, se suma el IVA.

¿Cómo les acomoda?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Si un restaurante o una tienda pregunta por la página

```
Buen día:

Gracias por el dato, ya quedó en la guía.

De la página hay dos tamaños. La sencilla lleva fotos, menú, horario, mapa y botón para llamar o escribirles, con su dominio. Cuesta $4,500 en un pago o $399 al mes sin pago inicial. La completa lleva además el menú con precios, reservas y versión en inglés: $8,500 en un pago o $749 al mes. Los cambios de precios y de horario van incluidos.

Si necesitan factura, se suma el IVA.

¿Cuál les interesa?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Si un hospedaje pregunta por la página

```
Buen día:

Gracias por contestar.

De la página hay dos tamaños. La sencilla lleva fotos, habitaciones, ubicación y botón para llamar o escribirles, con su dominio. Cuesta $4,500 en un pago o $399 al mes sin pago inicial. La completa lleva además cada habitación con sus tarifas, solicitud de reserva que les llega directo y versión en inglés: $8,500 en un pago o $749 al mes. Los cambios de tarifas van incluidos.

Si necesitan factura, se suma el IVA.

¿Cuál les interesa?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Si preguntan por las fotos

```
Buen día:

La sesión de fotos cuesta $2,200: dos horas en el lugar y 25 fotos ya editadas, que pueden usar donde quieran. Si la hacen junto con la página, queda en $1,500.

Si necesitan factura, se suma el IVA.

¿Qué día les acomoda?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

## Enlace a su ficha (en cualquier respuesta)

Desde el 26 nov 2026 ([`plan-seo-2026-11.md`](../web/plan-seo-2026-11.md), propuesta 6.3): a todo negocio que conteste, contrate o no, se le ofrece un enlace a su ficha. Cada enlace desde la página, el Linktree o el Instagram de un negocio de Tequis le dice a Google que la guía es de aquí, y es lo que más ayuda para salir en "qué hacer en tequisquiapan", "hoteles en tequisquiapan" y "restaurantes en tequisquiapan", donde hoy estamos en la posición 23 a 61. Va al final de la respuesta, como un favor, nunca como condición.

```
Y algo que les puede servir: si quieren, pongan en su página, en su Linktree o en la bio de Instagram un enlace a su ficha en la guía. Ahí la gente ve sus fotos, su horario, su teléfono y cómo llegar:

tequismagico.com/lugar/<slug>

Si les sirve, el botón puede decir "Encuéntranos en Tequis Mágico".
```

Para quien tenga página web, el código del enlace:

```
<a href="https://tequismagico.com/lugar/<slug>">Encuéntranos en Tequis Mágico</a>
```

Anotar en la bitácora quién lo puso y dónde (columna "Respuesta"), para medir cuántos enlaces se consiguen.

## Enlaces desde otros sitios (19 dic 2026)

Para conseguir enlaces a la guía (G1 de [`plan-crecimiento-2026-12.md`](../web/plan-crecimiento-2026-12.md)). Sustituye al correo a medios del 8 dic, que nunca salió. Contactos tomados de la página de cada uno. **Sin mandar hasta el sí del dueño.** Los medios y Turismo no llevan oferta de páginas; los negocios tampoco: solo se les pide revisar su ficha y el enlace.

### Enlace: Diario de Querétaro

- Para: tuopinion@diariodequeretaro.com.mx
- Asunto: Qué hay cada día en la Villa Navideña de Tequisquiapan

```
Buen día:

Si van a publicar algo de Tequisquiapan en estos días, les puede servir nuestra guía. Trae lo que hay en la Villa Navideña cada día hasta el 6 de enero y la noche del 31 en la plaza, con horarios y sedes del programa oficial del municipio:

tequismagico.com/guias/navidad

Pueden usar los datos en sus notas. Solo les pedimos citar a Tequis Mágico con el enlace. Si les falta algún dato, contesten este correo y lo buscamos.

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Enlace: Rotativo de Querétaro

- Para: editor@rotativo.com.mx
- Asunto: Qué hay cada día en la Villa Navideña de Tequisquiapan

```
Buen día:

Si van a publicar algo de Tequisquiapan en estos días, les puede servir nuestra guía. Trae lo que hay en la Villa Navideña cada día hasta el 6 de enero y la noche del 31 en la plaza, con horarios y sedes del programa oficial del municipio:

tequismagico.com/guias/navidad

Pueden usar los datos en sus notas. Solo les pedimos citar a Tequis Mágico con el enlace. Si les falta algún dato, contesten este correo y lo buscamos.

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Enlace: Al Diálogo

- Para: editores@aldialogo.mx
- Asunto: Qué hay cada día en la Villa Navideña de Tequisquiapan

```
Buen día:

Si van a publicar algo de Tequisquiapan en estos días, les puede servir nuestra guía. Trae lo que hay en la Villa Navideña cada día hasta el 6 de enero y la noche del 31 en la plaza, con horarios y sedes del programa oficial del municipio:

tequismagico.com/guias/navidad

Pueden usar los datos en sus notas. Solo les pedimos citar a Tequis Mágico con el enlace. Si les falta algún dato, contesten este correo y lo buscamos.

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Enlace: Al Minuto

- Para: amnoticiasqro@gmail.com
- Asunto: Qué hay cada día en la Villa Navideña de Tequisquiapan

```
Buen día:

Si van a publicar algo de Tequisquiapan en estos días, les puede servir nuestra guía. Trae lo que hay en la Villa Navideña cada día hasta el 6 de enero y la noche del 31 en la plaza, con horarios y sedes del programa oficial del municipio:

tequismagico.com/guias/navidad

Pueden usar los datos en sus notas. Solo les pedimos citar a Tequis Mágico con el enlace. Si les falta algún dato, contesten este correo y lo buscamos.

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Enlace: Tiempo Libre Querétaro

- Para: tiempolibreqro@gmail.com
- Asunto: Qué hacer en Tequisquiapan este fin de semana

```
Buen día:

Llevamos Tequis Mágico, una guía de Tequisquiapan. Tenemos una página que cada semana junta los eventos del pueblo, el clima y los lugares que abren sábado y domingo:

tequismagico.com/este-fin-de-semana

Y para estas fechas, lo que hay cada día en la Villa Navideña hasta el 6 de enero:

tequismagico.com/guias/navidad

Pueden usar los datos en su agenda. Solo les pedimos citar a Tequis Mágico con el enlace.

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Enlace: Turismo de Tequisquiapan

- Para: turismo@tequisquiapan.gob.mx
- Asunto: Un enlace en tequis.travel a la guía Tequis Mágico

```
Buen día:

Llevamos Tequis Mágico, una guía independiente de Tequisquiapan, en español y en inglés: tequismagico.com

Publicamos el programa de la Villa Navideña día por día y los citamos a ustedes como fuente: tequismagico.com/evento/villa-navidena

¿Podrían poner un enlace a la guía en tequis.travel? Al visitante le sirve para ver qué hay cerca y qué está abierto.

Si algún dato del pueblo está mal o cambia el programa, contesten este correo y lo corregimos.

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Enlace: Turismo de Querétaro

- Para: conocequeretaro@gmail.com
- Asunto: Guía de Tequisquiapan en español y en inglés

```
Buen día:

Llevamos Tequis Mágico, una guía independiente de Tequisquiapan, en español y en inglés. Trae hospedaje, restaurantes, eventos y cómo llegar:

tequismagico.com
tequismagico.com/en

¿Podrían agregar el enlace en lo que publican de Tequisquiapan en queretaro.travel? Si eso lo ve otra persona, ¿nos dicen a quién escribirle?

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Enlace: Hotel Maridelfi

- Para: reservaciones@hotelmaridelfi.mx
- Asunto: Hotel Maridelfi en la guía Tequis Mágico

```
Buen día:

Hotel Maridelfi ya sale en Tequis Mágico, una guía de Tequisquiapan en internet. Es gratis y esta es su página:

tequismagico.com/lugar/hotel-maridelfi

¿Nos ayudan a revisarla? Si algún dato está mal o prefieren otra foto, contesten este correo y lo cambiamos.

Y si les gusta cómo quedó, ¿pueden poner el enlace en su página web? Puede decir “Encuéntranos en Tequis Mágico”. A sus huéspedes les sirve para ver qué hacer en el pueblo.

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Enlace: Hotel Villa Antigua

- Para: reservaciones@villa-antigua.com.mx
- Asunto: Hotel Villa Antigua en la guía Tequis Mágico

```
Buen día:

Hotel Villa Antigua ya sale en Tequis Mágico, una guía de Tequisquiapan en internet. Es gratis y esta es su página:

tequismagico.com/lugar/hotel-villa-antigua

¿Nos ayudan a revisarla? Si algún dato está mal o prefieren otra foto, contesten este correo y lo cambiamos.

Y si les gusta cómo quedó, ¿pueden poner el enlace en su página web? Puede decir “Encuéntranos en Tequis Mágico”. A sus huéspedes les sirve para ver qué hacer en el pueblo.

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Enlace: Villa Bugambilia

- Para: villabugambiliatx@gmail.com
- Asunto: Villa Bugambilia en la guía Tequis Mágico

```
Buen día:

Villa Bugambilia ya sale en Tequis Mágico, una guía de Tequisquiapan en internet. Es gratis y esta es su página:

tequismagico.com/lugar/villa-bugambilia

¿Nos ayudan a revisarla? Si algún dato está mal o prefieren otra foto, contesten este correo y lo cambiamos.

Y si les gusta cómo quedó, ¿pueden poner el enlace en su página web? Puede decir “Encuéntranos en Tequis Mágico”. A sus huéspedes les sirve para ver qué hacer en el pueblo.

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Enlace: El Maravillas

- Para: contacto@elmaravillas.com.mx
- Asunto: El Maravillas en la guía Tequis Mágico

```
Buen día:

El Maravillas ya sale en Tequis Mágico, una guía de Tequisquiapan en internet. Es gratis y esta es su página:

tequismagico.com/lugar/el-maravillas

¿Nos ayudan a revisarla? Si algún dato está mal o prefieren otra foto, contesten este correo y lo cambiamos.

Y si les gusta cómo quedó, ¿pueden poner el enlace en su página web? Puede decir “Encuéntranos en Tequis Mágico”.

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Enlace: Rincón Austriaco

- Para: contacto@rinconaustriaco.com.mx
- Asunto: Rincón Austriaco en la guía Tequis Mágico

```
Buen día:

Rincón Austriaco ya sale en Tequis Mágico, una guía de Tequisquiapan en internet. Es gratis y esta es su página:

tequismagico.com/lugar/rincon-austriaco

¿Nos ayudan a revisarla? Si algún dato está mal o prefieren otra foto, contesten este correo y lo cambiamos.

Y si les gusta cómo quedó, ¿pueden poner el enlace en su página web? Puede decir “Encuéntranos en Tequis Mágico”.

Saludos,
Tequis Mágico
hola@tequismagico.com
```

### Enlace: Xayu

- Para: xayurestaurante@gmail.com
- Asunto: Xayu en la guía Tequis Mágico

```
Buen día:

Xayu ya sale en Tequis Mágico, una guía de Tequisquiapan en internet. Es gratis y esta es su página:

tequismagico.com/lugar/xayu

¿Nos ayudan a revisarla? Si algún dato está mal o prefieren otra foto, contesten este correo y lo cambiamos.

Y si les gusta cómo quedó, ¿pueden poner el enlace en su página web? Puede decir “Encuéntranos en Tequis Mágico”.

Saludos,
Tequis Mágico
hola@tequismagico.com
```
