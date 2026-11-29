# Cómo revisar un negocio y qué ofrecerle

Guía de trabajo, escrita el 26 nov 2026 con lo aprendido al revisar los primeros cinco negocios de la campaña. Sirve para cualquier negocio nuevo: qué mirar, en qué orden, cómo convertir lo que se encuentra en una oferta y qué va en el correo.

La idea que lo sostiene: **la revisión gratis se hace antes de escribir**. El correo no pregunta "¿quieren que revisemos?"; llega con el resultado, con pruebas, y con el precio de arreglarlo.

Documentos hermanos:

- [`campana-correos-metodo.md`](campana-correos-metodo.md): formato del correo, la plantilla, la evidencia marcada y cómo se manda.
- [`campana-correos-mensajes.md`](campana-correos-mensajes.md): el texto de cada correo, con las notas de cada diagnóstico.
- [`precios-servicios-2026-11.md`](precios-servicios-2026-11.md): la lista de precios.
- [`prospectos-presencia-digital.md`](prospectos-presencia-digital.md): el registro de negocios.

## 1. La revisión, en orden

El orden importa: los dos primeros pasos evitan los errores más caros.

| # | Qué se revisa | Cómo | Qué puede salir |
|---|---|---|---|
| 1 | **Cuál es su página hoy** | Buscar el nombre en Google. Probar el dominio con sus variantes (`.com.mx`, `.com`, `.mx`) y con las siglas que usan en su correo y en sus redes ("tx", "tequis"). Ver qué enlazan su Facebook, su Instagram y su Linktree | Que tengan una página que no conocíamos, o que el enlace de sus redes sea una dirección vieja |
| 2 | **La página, abierta en Chrome** | Abrirla en un navegador de verdad, bajar hasta el pie y entrar a **cada sección del menú**. Leer solo el HTML engaña | Secciones vacías o con el texto de ejemplo de la plantilla, avisos de "en construcción", fotos en gris, formularios rotos |
| 3 | **El dominio** | `whois dominio` para titular, registrador y vigencia. `https://dns.google/resolve?name=dominio&type=A` (también `NS` y `MX`) para ver si responde y si recibe correo. Probar con `https` y con `http` | Dominio vigente con servidores caídos, dominio que ya es de otro, correo del dominio que no recibe, sin candado |
| 4 | **Cómo salen en Google** | Buscar "Nombre Tequisquiapan" y ver el primer resultado. Abrir su ficha de Google: calificación, número de opiniones, botón "Sitio web", teléfono y, en hoteles, si muestra tarifa | Un intermediario arriba de ellos, el botón de sitio web apuntando a Facebook, muchas opiniones sin aprovechar |
| 5 | **Sus redes** | Seguidores, opiniones, última publicación, qué página enlazan, qué teléfono y correo dan | Redes fuertes sin página, enlaces rotos, datos que no coinciden |
| 6 | **Quién más los enlaza** | Su ficha en queretaro.travel y en tequis.travel, y cada botón de su Linktree | Turismo mandando a una dirección muerta o ajena, botones que dan error |
| 7 | **La historia** | `https://archive.org/wayback/available?url=dominio` y las copias por año | Desde cuándo está así, cómo era antes, si el contenido se puede recuperar |
| 8 | **Que los datos coincidan** | Comparar teléfono, correo, dirección y horario entre su página, sus redes, Google y nuestra ficha | Tres teléfonos distintos, un correo con una letra de menos |
| 9 | **Lo que no hay** | Menú o tarifas con precios, reserva directa, versión en inglés, fotos propias | La oferta de fondo: lo que una página suya resolvería |
| 10 | **Dominios parecidos** | Probar el nombre sin las siglas y con otras terminaciones | Que alguien más haya registrado un nombre casi igual |

**Patrón visto en noviembre de 2026: fichas de Google con sitio web ajeno.** En varios hoteles de Tequis, el botón "Sitio web" de su ficha de Google (o de una segunda ficha en su dirección) lleva a un dominio `.top` con el nombre del hotel (`hotelcasajasave.top`, `granhotelfirenze.top`), registrado en Porkbun por alguien en Carolina del Norte, que redirige a `<hotel>.hotelmazuntetierraviva.com`, un directorio con enlaces de afiliado que al pie dice "Esta no es la web oficial de ningún hotel". Ese directorio también tiene páginas de El Jardín del Edén, Posada San Javier, Casa Blanca, Casa de Piedra, La Herencia y Manantial 41. Otra variante: un sitio en inglés con el nombre del hotel que reserva por `reserve.hotelratedirect.com` (Villa Florencia), o un `<nombre>.com-hotel.com` que sale primero en la búsqueda (Suites Paraíso). En cada hotel se revisa el botón "Sitio web" de su ficha **y** si hay otra ficha en su dirección.


Para cada cosa que se vaya a decir, anotar **el texto tal cual aparece** (con sus erratas) y **en qué página y en qué parte** está. Eso es lo que después se marca en el recorte.

## 2. Los casos que ya salieron

| Caso | Negocio | Qué pasaba | Qué se le dijo |
|---|---|---|---|
| Página caída con dominio vigente | La Biquette | El dominio estaba pagado hasta 2027; lo caído eran los servidores. El correo del dominio tampoco recibía | Que tiene arreglo, cuánto cuesta reconectarla y cuánto hacerla de nuevo |
| Página buena, enlaces viejos | Posada del Virrey | Su página nueva funciona bien; su Facebook mandaba a la dirección anterior y el correo de su página no recibía | Cómo arreglar el enlace ellos mismos, y $600 por dejar el correo y la redirección. No se les ofreció página |
| Dominio que muestra otra cosa | Los Rosales | El dominio abre una página de lotería y Turismo del estado lo sigue enlazando. No se sabe si sigue siendo suyo | Los dos casos posibles, sin afirmar ninguno, y la pregunta de si lo siguen pagando |
| Sin página, con un enlace roto | Camino a Bremen | 37 mil seguidores y un Linktree cuyo botón "Web Site" va a una página que Google cerró | Que el botón se quita en un minuto y que lo demás es una página suya |
| Página a medias e intermediario en Google | Suites Paraíso | Dominio propio pagado desde 2018 con la página sin terminar; en Google sale primero un tercero | Las pruebas marcadas, y la página completa para que les reserven directo |

Casi nunca es "no tienen página" a secas. De los cinco, tres tenían un dominio o una página que el registro no conocía.

## 3. De lo que se encuentra a lo que se ofrece

| Lo que se encuentra | Lo que se ofrece | Precio |
|---|---|---|
| Un enlace mal puesto, un botón roto, un dato equivocado en sus redes | Se les dice cómo arreglarlo ellos, gratis | Nada |
| Dominio sin conectar, sin candado, correo del dominio que no recibe, dirección vieja sin redirigir | Arreglo | $600 |
| Ficha de Google con el botón a Facebook, teléfonos u horario que no coinciden | Google y Facebook al día | $800 |
| Sin página, o con una que no sirve, y lo que necesitan es que los encuentren con menú, horario y contacto | Página sencilla | $4,500 o $399 al mes |
| Hotel o restaurante que pierde reservas con intermediarios, sin tarifas ni menú con precios, o que atiende extranjeros sin nada en inglés | Página completa | $8,500 o $749 al mes |
| Quieren cobrar anticipos, boletos o vender producto | Con venta en línea | Desde $14,000 o $1,190 al mes |
| Fotos de celular, con texto encima o generadas | Sesión de fotos | $2,200, o $1,500 con una página |

Los precios vigentes son los de [`precios-servicios-2026-11.md`](precios-servicios-2026-11.md); si cambian allá, esta tabla se actualiza.

Criterios:

- **No se vende lo que no necesitan.** Si su página ya es buena, no se les ofrece otra (Posada del Virrey).
- **Lo que pueden arreglar solos, se les dice cómo.** Regalar esa solución demuestra que sabemos y da pie a vender lo grande.
- **El precio va de frente**, y si depende de algo que no se ve desde fuera, se dice de qué depende.
- **Un solo argumento de venta por correo.** En un hotel suele ser la reserva directa; en un restaurante, que el menú y el horario estén en un lugar suyo.

## 4. Qué va en el primer correo y qué se guarda

Va lo más fuerte y lo que ellos puedan comprobar en diez segundos: abrir su propia página, buscarse en Google.

- **Dos recuadros como máximo**: su página y cómo salen en Google.
- **De dos a cuatro recortes marcados.**
- **Un renglón a su favor en cada recuadro**: el dominio que ya tienen, sus opiniones, sus seguidores.

Se guarda para cuando contesten: teléfonos que no coinciden, erratas en un correo, falta de inglés, dominios parecidos, calificaciones de velocidad de su página. Sirven para la propuesta; juntos en el primer correo lo vuelven una auditoría y entierran lo principal.

**Siempre, contraten o no: el enlace a su ficha.** Cuando un negocio contesta, se le ofrece poner en su página, Linktree o Instagram un enlace a su ficha en la guía ("Encuéntranos en Tequis Mágico"). Les sirve a ellos y es lo que más le ayuda al sitio a salir en las búsquedas grandes. El texto está al final de [`campana-correos-mensajes.md`](campana-correos-mensajes.md).

## 5. Cómo se presenta

El detalle está en [`campana-correos-metodo.md`](campana-correos-metodo.md). En corto:

1. El hallazgo en una o dos frases.
2. El recuadro del diagnóstico, con palomitas, taches y **los recortes de su página con cada problema encerrado en ocre y numerado**.
3. Lo que tiene remedio.
4. Quiénes somos y su ficha en la guía.
5. Nuestro trabajo: Villa Campestre con sus calificaciones y, aparte, el muestrario del portafolio.
6. El precio.
7. Una sola pregunta.

Cada renglón dice **dónde** está lo que señala: "en la portada, bajo Acerca de nosotros", "al pie", "en la pestaña del navegador".

## 6. Reglas

- **Solo se afirma lo comprobado ese día.** Lo probable se dice como probable y se les da cómo comprobarlo.
- **Lo que no se sabe, se pregunta.** Si no se ve quién tiene un dominio, el correo lo pregunta.
- No se dibujan ni se retocan capturas. Al recorte solo se le agrega el recuadro y el número.
- No se cita el nombre de personas que aparezca en su página.
- No se mete la captura de páginas ajenas con apuestas o contenido que dispare filtros.
- Si una página bloquea las visitas automáticas, no se fuerza: se dice lo que se ve desde un navegador normal.
- Nunca registrar nosotros un dominio que el negocio dejó libre, aunque se le avise que está libre.
- Los datos del registrador y la vigencia de un dominio son públicos y se pueden nombrar.
- Antes de mandar, cada dato se vuelve a comprobar. El script se niega a mandar si un texto marcado ya no está.

## 7. Errores que ya cometimos

| Qué pasó | Por qué | Qué se hace ahora |
|---|---|---|
| A Posada del Virrey se le armó un correo de "página caída" y su página funcionaba | Se revisó el dominio que enlaza su Facebook, que era el viejo | Paso 1: confirmar cuál es su página hoy |
| De Suites Paraíso se dijo "no tiene página", y luego "solo dice en construcción" y "no abre" | No se probó el dominio con sus siglas, y después se leyó el HTML sin abrir la página | Pasos 1 y 2: variantes del nombre, y abrirla en Chrome recorriendo el menú |
| Del dominio de Los Rosales se dijo que "lo secuestraron" | Se dio por hecho sin ver la historia del dominio | Paso 7, y preguntar lo que no se puede saber |
| A La Biquette se le iba a decir "a veces nada más se venció el dominio" | No se había mirado el registro: estaba vigente | Paso 3 antes de escribir |
| El dueño no encontró en la página dos cosas que sí estaban | Los renglones no decían dónde mirar | Cada renglón dice dónde, y lleva su recorte marcado |
| Una prueba salió dos veces | El comando traía el envío repetido | Un envío por comando, y confirmar en "Enviados" |

Las cuatro primeras las detectó el dueño o la revisión de uno en uno, antes de que el correo saliera. Por eso **se manda de uno en uno y el dueño ve cada correo antes**.

## 8. Al terminar cada negocio

1. Escribir el mensaje en [`campana-correos-mensajes.md`](campana-correos-mensajes.md), con una nota arriba que diga qué se comprobó, con qué fuente y qué se guardó para después.
2. Corregir el [registro de prospectos](prospectos-presencia-digital.md) si decía algo distinto.
3. Si se descubrió su página buena, ponerla en nuestra ficha con un `database/databasefix_*.sql` (con respaldo previo) antes de mandar.
4. Enseñar el correo al dueño y mandarle la prueba.
5. Con su sí, mandar, confirmar en "Enviados" y anotar en la bitácora de [`campana-correos-2026-11.md`](campana-correos-2026-11.md).

## 9. Herramientas

| Para qué | Con qué |
|---|---|
| Titular y vigencia de un dominio | `whois dominio` |
| Si un dominio responde y recibe correo | `https://dns.google/resolve?name=dominio&type=A` (o `NS`, `MX`). `dig` no funciona en esta Mac |
| Copias anteriores | `https://archive.org/wayback/available?url=dominio` |
| Ver la página y su menú | Chrome, a mano o con la extensión |
| Recortes con el problema marcado | `node deploy/captura-marcada.mjs` (lo llama solo el script de envío) para páginas que abren sin sesión; para Instagram y Facebook, el Chrome del dueño con la extensión (ver el método) |
| Calificaciones de una página | La API de PageSpeed, con la clave de `deploy/psi-report.mjs` |
| Armar, probar y mandar el correo | `python3 deploy/enviar-correo.py "Negocio (diagnóstico)" --ver`, `--a correo`, `--enviar` |
