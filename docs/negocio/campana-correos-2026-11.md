# Campaña de correos a negocios (nov 2026 - ene 2027)

Primer contacto con los 126 negocios de [`prospectos-presencia-digital.md`](prospectos-presencia-digital.md). Los textos están en [`campana-correos-mensajes.md`](campana-correos-mensajes.md) y los precios en [`precios-servicios-2026-11.md`](precios-servicios-2026-11.md). Este archivo es el plan y la bitácora: **al mandar o recibir algo, se anota en la tabla de abajo**.

Armado el 24 nov 2026. Ese día se comprobó el estado de cada dominio y que las fichas enlazadas abren.

**Cambio del 26 nov 2026:** el correo ya no es texto simple ni se manda a mano. Lleva diseño ligero con el diagnóstico ya hecho y lo manda un script, después del sí del dueño para cada tanda. El método completo está en [`campana-correos-metodo.md`](campana-correos-metodo.md). **Al 26 nov no se le ha mandado nada a ningún negocio.**

**Todo es por correo** (decisión del 24 nov 2026): no se manda WhatsApp ni se llama. **Cambio del 28 nov 2026:** también se les escribirá por Facebook e Instagram. Esos mensajes se mandan a mano y se anotan aquí; ver [`redes-sociales-meta.md`](redes-sociales-meta.md). Firma la marca, Tequis Mágico, y se habla en plural ("llevamos", "hacemos").

## Reparto

| Grupo | Negocios | Notas |
|---|---|---|
| Reciben correo | 80 | 53 direcciones estaban en el registro, 12 salieron de su Facebook, 13 del directorio del INEGI, 1 de nuestra base y 1 es deducida |
| Sin correo | 27 | No se les escribe hasta conseguir una dirección |
| Fuera por ahora | 19 | Sin ficha, posible cierre, municipales, cadenas y detalles menores |

## Cómo se manda

- Con `deploy/enviar-correo.py`, uno por uno, desde `hola@tequismagico.com`, y solo después del sí del dueño para esa tanda. Formato y pasos en [`campana-correos-metodo.md`](campana-correos-metodo.md). El dominio ya tiene SPF, DKIM y DMARC.
- En la mañana, de martes a jueves. No más de 15 al día y con unos minutos entre uno y otro: el buzón es nuevo y Hostinger frena los envíos seguidos.
- Antes de cada uno, comprobar lo que dice la columna "Comprobar antes". Si el dato ya no es cierto, ese correo no sale.
- Llega como "Tequis Mágico". Firma: el globo, el nombre y el sitio. Sin nombre de persona ni teléfono.
- Un solo seguimiento, a los cinco días hábiles, respondiendo en el mismo hilo. Si no contestan, ahí queda; se puede volver a escribir en unos meses con un dato nuevo.
- Si un correo rebota, se anota y el negocio pasa a "Sin correo".
- Si alguien pide que no le escriban, se anota "no contactar" y no se le vuelve a escribir.
- Nunca registrar nosotros un dominio que el negocio dejó libre.

## Calendario

**Recorrido.** La prueba del 25 nov no salió: ese día y el 26 se decidió el formato nuevo. La campaña empieza cuando el dueño dé la señal, con una primera tanda de cinco (La Biquette, Posada del Virrey, Los Rosales, Camino a Bremen y Suites Paraíso). Las fechas de abajo son las del plan original y se recorren desde ese día; el orden y los espacios entre olas se mantienen.

| Fecha | Qué se manda | Notas |
|---|---|---|
| mié 25 nov | Prueba: 10 correos, en la mañana |  |
| mar 1 dic | Seguimiento a los de la prueba que no contestaron | Decidir: con 2 respuestas o más se sigue igual; con 0 o 1 se cambia el asunto y el primer renglón antes de la ola 1 |
| mié 2 dic | Ola 1: 8 correos |  |
| mar 8 dic | Ola 2: 13 correos. Seguimiento de la ola 1 | Abrir cada página antes: los datos son del 16 al 19 nov |
| mié 9 y jue 10 dic | Ola 3: 10 correos, 5 por día |  |
| mar 15 y mié 16 dic | Ola 4: 24 correos, 12 por día. Seguimiento de las olas 2 y 3 |  |
| jue 17 dic | Ola 5: primeros 5 correos | Si rebotan 2 o más, parar y revisar las direcciones |
| 21 dic al 6 ene | Pausa. Solo contestar a quien escriba | Temporada alta: nadie va a leer una oferta |
| desde el jue 7 ene | Seguimiento de la ola 4. Resto de la ola 5, de 5 en 5 |  |

## Qué medir

Respuestas entre enviados, por tipo de mensaje (aviso, pregunta, hotel), y rebotes. Los estudios de correo en frío dan entre 3 y 5 % de respuesta, pero son de ventas entre empresas en inglés; aquí no hay dato previo. Por eso la prueba de 10 va primero.

## Precios

- Los de [`precios-servicios-2026-11.md`](precios-servicios-2026-11.md), aprobados el 24 nov 2026.
- Son sin IVA. Si el negocio pide factura, se suma el 16 %.
- Las fotos las toma un fotógrafo que contratamos nosotros por fuera (decisión del 24 nov 2026). El negocio nos paga a nosotros.

## Bitácora

Vacío = sin mandar. Anotar la fecha de envío, la del seguimiento y qué contestaron (o "rebotó").

| Ola | Negocio | Correo | Asunto | Comprobar antes | Enviado | Seguimiento | Respuesta |
|---|---|---|---|---|---|---|---|
| Prueba | La Biquette | quesoslabiquette@gmail.com | labiquette.mx: ya vimos por qué no abre | Hecho el 26 nov: registro de .mx, DNS, Instagram y archive.org | 26 nov 2026, 12:33 (versión con diagnóstico) | 30 nov 2026, 15:29: mensaje por Instagram desde @tequismagicomx. Cuenta como su seguimiento: ya no se les manda el correo del 3 dic |  |
| Prueba | Posada del Virrey | hotelposadadelvirrey.15@gmail.com | Su Facebook manda a la página vieja | Hecho el 26 nov. Su página buena es posadadelvirrey.com.mx y funciona; lo que falla es el enlace de su Facebook y el correo de su dominio | 26 nov 2026, 12:49 (diagnóstico corregido) | Toca el jue 3 dic |  |
| Prueba | Los Rosales Viñedos | losrosalestx@gmail.com | vinedoslosrosales.com.mx abre otra página | Hecho el 26 nov. No tienen otra página; el dominio muestra lotería y queretaro.travel lo sigue enlazando. No se sabe quién tiene el dominio: el correo lo pregunta | 26 nov 2026, 12:57 (versión con diagnóstico) | 30 nov: el mensaje por Instagram no llegó (su cuenta no acepta solicitudes). Toca el correo del jue 3 dic |  |
| Prueba | La Fromelier | lafromelier@gmail.com | lafromelier.com no existe | Hecho el 26 nov. No tienen página; su Facebook enlaza lafromelier.com, que nunca se registró. Dos teléfonos entre Google y Facebook | 26 nov 2026, 14:19 (diagnóstico, con captura de su ficha y muestrario) | 30 nov 2026, 15:32: mensaje por Instagram desde @tequismagicomx. Cuenta como su seguimiento: ya no se les manda el correo del 3 dic |  |
| Prueba | Bungalows Tequisquiapan | bungalowstequisquiapan@gmail.com | bungalowstequisquiapan.com no abre | El dominio no existía el 24 nov. Ver que su Facebook lo siga enlazando | No se manda |  | Conocido del dueño; ya trabaja con ellos por fuera de la campaña (26 nov) |
| Prueba | Camino a Bremen | caminoabremendelicatessen@gmail.com | El botón "Web Site" de su Linktree | Hecho el 26 nov. No tienen página; el botón "Web Site" de su Linktree va a un negocio.site que da 404 | 26 nov 2026, 13:35 (diagnóstico, con muestrario del portafolio) | 30 nov 2026, 15:31: mensaje por Instagram desde @tequismagicomx. Cuenta como su seguimiento: ya no se les manda el correo del 3 dic |  |
| Prueba | Idearte Café | ideartecafe@gmail.com | Idearte Café sale dos veces en Google Maps | Hecho el 26 nov. Dos fichas en Google Maps con el mismo teléfono, una en su dirección anterior; el enlace de su Instagram (Mercado Shops) no existe | 26 nov 2026, 14:37 (diagnóstico y muestrario) | 30 nov 2026, 15:33: mensaje por Instagram desde @tequismagicomx. Cuenta como su seguimiento: ya no se les manda el correo del 3 dic |  |
| Prueba | Casa Suelem | casasuelemtequisquiapan@gmail.com | La carta de vinos de su Linktree no abre | Hecho el 26 nov. El botón "Carta de Vinos" de su Linktree va a un flipbook que no existe; Google manda al Linktree | 26 nov 2026, 14:42 (diagnóstico con evidencia marcada y muestrario) | No se le manda: el 30 nov su Linktree ya no tenía la carta rota (ahora enlaza tres flipbooks que sí abren). Puede que hayan leído el correo |  |
| Prueba | K-18 Grill | k18grill@gmail.com | El horario de K-18 Grill no coincide | Hecho el 26 nov. Viernes y sábado: IG y Google 10 p.m., FB 11 p.m. (recortes de IG y FB en el Chrome del dueño); sin página | 26 nov 2026, 15:02 (diagnóstico con evidencia marcada de sus redes y muestrario) | 30 nov 2026, 15:33: mensaje por Instagram desde @tequismagicomx. Cuenta como su seguimiento: ya no se les manda el correo del 3 dic | 30 nov, 16:03 por Instagram: viernes y sábado cierran a las 10 p.m. Se les ofreció la página (ver la tabla de Instagram) |
| Prueba | Suites Paraíso | suitesparaisotx@gmail.com | suitesparaisotx.com.mx se quedó a medias | Hecho el 26 nov. Tienen dominio con la página a medias; en Google sale primero un tercero y el botón de su ficha lleva a Facebook | 26 nov 2026, 14:11 (diagnóstico con evidencia marcada y muestrario) | 30 nov 2026, 15:32: mensaje por Instagram desde @tequismagicomx. Cuenta como su seguimiento: ya no se les manda el correo del 3 dic | 30 nov: solo su respuesta automática de reservaciones en Instagram (manda a WhatsApp 414 122 1802) |
| Ola 1 | La Quercia Ristorante | laquercia73@gmail.com | laquerciatequis.com se venció | Hecho el 26 nov. Su página de 2024 se venció; dos FB, uno enlaza el dominio vencido y otro uno ajeno | 26 nov 2026, 15:11 (diagnóstico con evidencia marcada y muestrario) | Toca el jue 3 dic |  |
| Ola 1 | Hotel Casa Jasave | hotelcasajasave@hotmail.com | Su ficha de Google manda a una página que no es suya | Hecho el 26 nov. El sitio web de su ficha de Google es un dominio ajeno que lleva a un directorio de afiliados; ficha sin reclamar; FB enlaza un dominio que no existe | 26 nov 2026, 15:22 (diagnóstico con evidencia marcada y muestrario) | Toca el jue 3 dic |  |
| Ola 1 | Hotel Villa Florencia | villaflorencia_tx@hotmail.com | Quien busca su hotel en Google llega a otra página | Hecho el 26 nov. Primer resultado de Google es una página en inglés de origen dudoso; segunda ficha "Gran Hotel Firenze" con sitio .top de afiliados; FB enlaza su dominio vencido. Correo del DENUE 2010: puede rebotar | 26 nov 2026, 15:31 (diagnóstico con evidencia marcada y muestrario) | Toca el jue 3 dic |  |
| Ola 1 | Hotel Jardín del Edén | hoteljardindeledentequis@gmail.com | Sus dos Facebook mandan a una página que ya no existe | Hecho el 26 nov. Dos FB enlazan su dominio vencido; el primer resultado de Google es ohotel.mx | 26 nov 2026, 15:41 (diagnóstico con evidencia marcada y muestrario) | Toca el jue 3 dic |  |
| Ola 1 | Hotel Villas Tequisquiapan | villasdetequisquiapan@gmail.com | El sitio web de su ficha de Google está a la venta | Hecho el 26 nov. El sitio de su ficha de Google es un dominio en venta en GoDaddy; FB enlaza un dominio que no existe; dos teléfonos | 26 nov 2026, 15:54 (diagnóstico con evidencia marcada y muestrario) | Toca el jue 3 dic |  |
| Ola 1 | Hotel El Pedregal | hotelpedregaltx@gmail.com | página del Hotel El Pedregal |  | | | |
| Ola 1 | Villas Amalur | amaluvillas@gmail.com | nombre de las villas | amaluvillas.com.mx y villasamalur.com no existían el 24 nov. Sus Facebook no publican desde 2020 | | | |
| Ola 1 | Posada San Javier | tequisquiapanposadasanjavier@gmail.com | teléfono de Posada San Javier | Dominio inexistente el 24 nov | | | |
| Ola 2 | Termas del Rey | gerencia@termasdelrey.com | botón de llamar de su página | dato del 16-19 nov: abrir la página y comprobarlo antes de mandar | | | |
| Ola 2 | TX Ecotours | reservaciones@txecotours.com | cómo sale TX Ecotours en Google | dato del 16-19 nov: abrir la página y comprobarlo antes de mandar | | | |
| Ola 2 | Viajes y Enoturismo | reservaciones@viajesyenoturismo.com.mx | botones de WhatsApp de su página | dato del 16-19 nov: abrir la página y comprobarlo antes de mandar | | | |
| Ola 2 | La Palapa Sensorial | lapalapasensorial@gmail.com | teléfono de La Palapa | dato del 16-19 nov: abrir la página y comprobarlo antes de mandar | | | |
| Ola 2 | El Atorón | elatoron@live.com.mx | su página sale como no segura | El 24 nov https fallaba y http sí abría | | | |
| Ola 2 | Rincón Mexicano | contacto@rinconmexicano.com.mx | datos en rinconmexicano.com.mx | dato del 16-19 nov: abrir la página y comprobarlo antes de mandar | | | |
| Ola 2 | Hotel La Rinconada | franciscovaldes@larinconada.com.mx | página de La Rinconada | El 24 nov seguía la página de GoDaddy | | | |
| Ola 2 | Hotel Sol y Fiesta | reservaciones@solyfiestavillas.com | un texto en solyfiestavillas.com | dato del 16-19 nov: abrir la página y comprobarlo antes de mandar | | | |
| Ola 2 | Hecho en Babu | hechoenbabu@gmail.com | cómo sale Hecho en Babu en Google | dato del 16-19 nov: abrir la página y comprobarlo antes de mandar | | | |
| Ola 2 | Vinícola Tequisquiapan | Delicecatembe@gmail.com | horario de la vinícola | dato del 16-19 nov: abrir la página y comprobarlo antes de mandar | | | |
| Ola 2 | Temazcal Tonatiu Iquzayampa | temazcal@live.com.mx | su ubicación en tequis.travel | dato del 16-19 nov: abrir la página y comprobarlo antes de mandar | | | |
| Ola 2 | Hotel Real de TX | hotelrealtx@hotmail.com | textos de relleno en su página | dato del 16-19 nov: abrir la página y comprobarlo antes de mandar. Correo tomado de su Facebook el 24 nov | | | |
| Ola 2 | Piadina Beer & Kitchen | lapiadinakitchen@gmail.com | menú de Piadina | El dominio no existía el 24 nov. Abrir el Wix y comprobar los dos menús | | | |
| Ola 3 | Cabañas Quinta Rancho Viejo | hotelquintaranchoviejo@gmail.com | dirección de Quinta Rancho Viejo |  | | | |
| Ola 3 | Hotel Asunción | hotel.asuncion.tx1@gmail.com | su nombre en tequis.travel |  | | | |
| Ola 3 | Posada de Don Juan | posadadonjuan57@gmail.com | teléfono de la Posada de Don Juan | Sus redes no publican desde 2022 | | | |
| Ola 3 | Cabañas Gil | cabanasgiltx@gmail.com | ¿siguen rentando las cabañas? |  | | | |
| Ola 3 | Hotel Elohim | hotelelohim@gmail.com | ¿sigue abierto el Hotel Elohim? |  | | | |
| Ola 3 | Hotel El Mirador | elmiradortx@gmail.com | página del Hotel El Mirador |  | | | |
| Ola 3 | Hotel Boutique Casa Grande | contactohotelcasagrande@gmail.com | página de Casa Grande |  | | | |
| Ola 3 | Posada San Francisco | hotelposadasanfrancisco@yahoo.com | teléfono de Posada San Francisco |  | | | |
| Ola 3 | La Casa Roja | ximeenna96@hotmail.com | WhatsApp de La Casa Roja | Correo tomado de su Facebook el 24 nov; tiene nombre de persona | | | |
| Ola 3 | Quinta Cobos TX | quintacobos@hotmail.com | recámaras de Quinta Cobos | Correo tomado de su Facebook el 24 nov | | | |
| Ola 4 | Vinícola Terra Salvador | terrasalvadortx@outlook.es | horario de Terra Salvador |  | | | |
| Ola 4 | Viña Magal | vinamagal@gmail.com | visita a Viña Magal |  | | | |
| Ola 4 | Quesos Quiroz (y La Carreta) | quesosquirozmx@gmail.com | horario de Quesos Quiroz |  | | | |
| Ola 4 | Yoot Masajes y Bienestar | yootmybtequis@gmail.com | dirección de Yoot |  | | | |
| Ola 4 | Temazcal Tres Marías | temazcaltresmarias@gmail.com | su botón en Google |  | | | |
| Ola 4 | La Ranchería | larancheria_tx@hotmail.com | horario de La Ranchería |  | | | |
| Ola 4 | Helados Rollato | heladoenrollotequis@gmail.com | teléfono de Rollato |  | | | |
| Ola 4 | Cafetería Laysu | laysu13@hotmail.com | su teléfono en tequis.travel |  | | | |
| Ola 4 | La Crepe | lacrepetx@gmail.com | horario de La Crepe |  | | | |
| Ola 4 | Alita Mía | alitamiatx@gmail.com | ubicación de Alita Mía |  | | | |
| Ola 4 | Pozolería Kauil | pozoleriakauil@gmail.com | ¿sigue abierta la pozolería? |  | | | |
| Ola 4 | Madre Selva Pizza | madreselvapizza@gmail.com | horario de Madre Selva |  | | | |
| Ola 4 | Caterin Pizzería Ristorante | caterinristorante@gmail.com | horario de Caterin |  | | | |
| Ola 4 | Jäpi | grupokarola@gmail.com | horario de Jäpi |  | | | |
| Ola 4 | Vika Gastrobar | vikaresttx@gmail.com | horario de Vika | Ver que tequis.travel siga enlazando a Río 33 | | | |
| Ola 4 | Chiltepín | micheladasymariscoselchiltepin@gmail.com | horario de Chiltepín | Correo tomado de su Facebook el 21 nov | | | |
| Ola 4 | Delicias del Mar | jairo341@hotmail.com | dirección de Delicias del Mar | Correo tomado de su Facebook el 24 nov; tiene nombre de persona | | | |
| Ola 4 | Mágico Tequis | casarosana1956@gmail.com | teléfono de Mágico Tequis | Correo tomado de su Facebook el 24 nov; lleva otro nombre (casarosana) | | | |
| Ola 4 | Cuatro Barrios Bistró Kitchen | cuatrobarrios.bk@gmail.com | horario de Cuatro Barrios | Correo de nuestra base, no del registro | | | |
| Ola 4 | Artesanías La Línea | artesaniaslaliena@gmail.com | dirección del taller |  | | | |
| Ola 4 | Taller Artesanal Querencia Media Luna | querenciamedialuna@gmail.com | precios de las canastas | Correo tomado de su Facebook el 24 nov | | | |
| Ola 4 | Casa Gayatri | casagayatritx@gmail.com | horario de Casa Gayatri | casagayatri.com sin registrar el 24 nov | | | |
| Ola 4 | Estación 31 | estaciontx@gmail.com | horario de Estación 31 | Correo tomado de su Facebook el 24 nov | | | |
| Ola 4 | Birria Los Compadres | gregory.uribe@hotmail.com | sucursales de Los Compadres | Correo tomado de su Facebook el 24 nov; tiene nombre de persona | | | |
| Ola 5 | Chalets Media Luna | rincondemedialuna@gmail.com | chaletsmedialuna.com no abre | Dominio inexistente el 24 nov. Correo del INEGI (2019); puede rebotar | | | |
| Ola 5 | Cilantro y Perejil | cilantroperejil97@gmail.com | cilantroyperejil.com.mx no abre | El 24 nov salía el error de Wix. Correo del INEGI (2010); puede rebotar | | | |
| Ola 5 | Hotel del Parque | hoteldelparquetequis@gmail.com | página del Hotel del Parque | Abrir su página y comprobarlo. Correo del INEGI (2010); puede rebotar | | | |
| Ola 5 | Chocolate Molinillo | go_pau@hotmail.com | horario de Chocolate Molinillo | Correo del INEGI (2010), con nombre de persona; puede rebotar | | | |
| Ola 5 | Casa Rafaela | palacios-herreria@outlook.com | ¿sigue abierta Casa Rafaela? | Correo del INEGI (2024); lleva el nombre de otro negocio | | | |
| Ola 5 | El Rincón de Tequis | nievescarlossaldana38@gmail.com | horario de El Rincón de Tequis | Correo del INEGI (2019), con nombre de persona | | | |
| Ola 5 | Il Sapore Italiano | facturacion.ilsapere@gmail.com | su dirección en Google | Comprobar la página antes. Correo de facturación, del INEGI (2014) | | | |
| Ola 5 | Hotel Casa Frida | casafridahotelboutique@gmail.com | ¿sigue abierto Casa Frida? | Correo del INEGI; el teléfono coincide con el nuestro | | | |
| Ola 5 | Hotel Neptuno | geramarcam54@gmail.com | página del Hotel Neptuno | Correo del INEGI (2010), con nombre de persona; puede rebotar | | | |
| Ola 5 | Hotel Bugambilias Rooms | betdehesa@hotmail.com | página de Bugambilias Rooms | Buscarlo en Google y comprobar. Correo del INEGI (2020), con nombre de persona | | | |
| Ola 5 | Hotel Sauces | saucesinn@outlook.com | página del Hotel Sauces | Correo del INEGI (2019) | | | |
| Ola 5 | Hotel Los Mezquites | ludisa01@prodigy.net.mx | ¿sigue abierto Los Mezquites? | Correo del INEGI (2010); puede rebotar | | | |
| Ola 5 | Queserías La Mexicana Olé | itzayanahc@gmail.com | teléfono de La Mexicana Olé | Correo de su Facebook (24 nov), con nombre de persona; esa página no publica desde 2022 | | | |
| Ola 5 | La Gallera | contacto@lagallera.com.mx | el correo de su página | Dirección deducida, no publicada. El 24 nov su página no abrió: comprobar antes | | | |
| Ola 5 | La Puerta | bet8a@yahoo.com | ¿sigue abierta La Puerta? | Correo del INEGI (2014); puede rebotar | | | |

## Mensajes por Instagram (30 nov 2026)

Facebook no deja que la página le escriba primero a otro negocio (ver [`redes-sociales-meta.md`](redes-sociales-meta.md#mensajes-a-los-negocios)), así que salieron por Instagram, desde @tequismagicomx en el Chrome del dueño, después de volver a comprobar cada dato ese mismo día. A los que solo tienen Facebook (Posada del Virrey, La Quercia, Casa Jasave, Villa Florencia, Jardín del Edén, Villas Tequisquiapan, Casa Geranios, Balneario La Vega) no se les pudo escribir: los seis que recibieron correo siguen con su seguimiento por correo el 3 dic.

| Hora | Negocio | Cuenta | Mensaje (lo principal) | Respuesta |
|---|---|---|---|---|
| 15:29 | La Biquette | @quesoslabiquette | labiquette.mx (la de su Instagram) no abre; el dominio sigue vigente hasta abr 2027 |  |
| 15:30 | Los Rosales Viñedos (**no llegó**) | @vinedoslosrosalestx | Su dominio ahora abre una página de apuestas ("Toto Macau"). Se escribió sin el dominio completo para que Instagram no armara la vista previa |  |
| 15:31 | Camino a Bremen | @caminoabremen | El botón "Web Site" del Linktree de su Instagram va a negocio.site, que Google cerró (da 404) | Respuesta automática: viernes y sábado de 2 a 10 p.m., domingo de 1 a 8 p.m., teléfono fijo 414 273 4113 (comparar con la ficha) |
| 15:32 | Suites Paraíso | @suitesparaisotequis | suitesparaisotx.com.mx sigue con el aviso de "en construcción" | Respuesta automática de reservaciones |
| 15:32 | La Fromelier | @lafromeliertx | El sitio web de su Facebook es lafromelier.com, que no existe |  |
| 15:33 | Idearte Café | @ideartecafe | Dos fichas en Google Maps ("Casa Tostadora" en Av. Juárez e "Idearte Café Casa Tostadora" en Madero), mismo teléfono. Se pregunta cuál es la buena |  |
| 15:33 | K-18 Grill | @k18grill | Viernes y sábado: Instagram dice cierre a las 10 p.m. y Facebook a las 11 p.m. | **16:03, contestó una persona:** "Viernes y sábado cerramos 10 pm" (la guía ya tenía 22:00). A las 16:06 les dijimos dónde se corrige en Facebook, y les ofrecimos la página: k18grill.com libre, muestra hospedajevillacampestre.com, completa $8,500 o $749 al mes, sencilla desde $4,500 o $399, con la pregunta "¿Les interesa que les contemos más?". Esperando |
| 15:35 | Vino Tours | @vino_tours | vinotours.mx (la de su Facebook) sale bloqueada por Cloudflare, y al compartirla por Instagram aparece la imagen de un casino. El primer envío (15:34) llevaba el dominio escrito y la vista previa del casino; se anuló y se mandó otra vez sin el dominio | Respuesta automática con su catálogo |
| 15:37 | Tres Cuartos Cocina de Brasa | @trescuartos_cocinadebrasa | Su Instagram dice "Menú, clic en enlace" y trescuartosrestaurante.com abre en blanco, solo con "© 2035 Nombre del sitio con Wix.com" |  |

**Los Rosales no lo recibió:** su cuenta no acepta solicitudes de mensaje de quien no sigue ("Esta cuenta no puede recibir tu mensaje"). Sigue con el correo del 3 dic como seguimiento.

**No se les escribió:**
- **Finca VAI:** quesosvai.com ya muestra su página otra vez.
- **Casa Suelem:** ya arregló su Linktree.
- **Hotel San Carlos:** sancarlostx.com ya no está registrado y en nuestra base su sitio es una liga de Best Western; hay que aclarar cuál usan antes de decirles algo.
- **Regalo del Alma:** no tiene redes propias.

## Sin correo

No se les escribe. Si aparece una dirección (en su Instagram, en su página, o porque ellos escriben), se les arma su mensaje con lo anotado aquí.

| Negocio | Por qué no hay correo | Lo que se les diría |
|---|---|---|
| Finca VAI / Quesos VAI | El de su Facebook está en su dominio caído | Les avisamos por si no lo han visto: quesosvai.com ya no muestra su página, sale una de GoDaddy. Y el correo direccion@quesosvai.com tampoco recibe. |
| Vino Tours | El suyo está en un dominio sin servidor de correo | Les avisamos por si no lo han visto: vinotours.mx sale bloqueada, con un letrero en inglés de "you have been blocked", y es la que tienen en su Facebook. |
| Hotel San Carlos | El del INEGI está en un dominio que ya no recibe | Les avisamos por si no lo han visto: al abrir su página sale el aviso de cierre por la pandemia, de mayo de 2020. Quien entra piensa que el hotel está cerrado. |
| Tres Cuartos Cocina de Brasa (3/4) | No está en el registro, en su Facebook ni en el INEGI | Les avisamos por si no lo han visto: el enlace de "Menú" de su Instagram lleva a trescuartosrestaurante.com y esa página está vacía, todavía dice "Nombre del sitio". |
| Casa Geranios | El de su Facebook es de una agencia de viajes | Les avisamos por si no lo han visto: casageranios.com ya no abre y su Facebook todavía manda ahí. |
| Balneario La Vega | El de su página no recibe | Les avisamos de un detalle en su página: el WhatsApp sale como 123 456-7890 y las secciones de Galería, Habitaciones y Campamento no abren. |
| Hotel Boutique Regalo del Alma | El del INEGI está en un dominio que ya no recibe | ¿Tienen página web propia? La que sale en Google, hotelregalodelalma.com-website.com, es de un revendedor de reservas. |
| Xantico Spa | No está en el registro, en su Facebook ni en el INEGI |  |
| Bucaneros Mariscos | No está en el registro, en su Facebook ni en el INEGI |  |
| Quekas TX | No está en el registro, en su Facebook ni en el INEGI |  |
| Mi Cabaña | No está en el registro, en su Facebook ni en el INEGI |  |
| La Antigua | No está en el registro, en su Facebook ni en el INEGI |  |
| Santo Tomate | No está en el registro, en su Facebook ni en el INEGI |  |
| Dudi Coffee House | No está en el registro, en su Facebook ni en el INEGI |  |
| El Carbonero | No está en el registro, en su Facebook ni en el INEGI |  |
| Lula's Pizza, Pasta & Salad | No está en el registro, en su Facebook ni en el INEGI |  |
| Sabor a Mí | No está en el registro, en su Facebook ni en el INEGI |  |
| La Taberna Alemana (Seckbach Haus) | No está en el registro, en su Facebook ni en el INEGI |  |
| Terraza Wings (antes Wings Bar) | No está en el registro, en su Facebook ni en el INEGI |  |
| Gorditas Las Crucitas | No está en el registro, en su Facebook ni en el INEGI |  |
| Bacha & Co | No está en el registro, en su Facebook ni en el INEGI |  |
| Restaurante Gourmet La Doña | No está en el registro, en su Facebook ni en el INEGI |  |
| Quilombo Grill | No está en el registro, en su Facebook ni en el INEGI |  |
| Asadero Ajúa | No está en el registro, en su Facebook ni en el INEGI |  |
| Pizzas Don Rigo (matriz y sucursal) | No está en el registro, en su Facebook ni en el INEGI |  |
| Posada Siete Soles | No está en el registro, en su Facebook ni en el INEGI |  |
| Hotel El Arrullo | No está en el registro, en su Facebook ni en el INEGI |  |

## Fuera por ahora

| Negocio | Por qué | Qué hacer |
|---|---|---|
| Museo del Queso y el Vino | Es de Quesos VAI | Va con Finca VAI |
| El Cortijo (Hotel La Querencia) | Restaurante de un hotel que ya tiene página | Fuera |
| La Charamusca (Tequis Centro y Pedregal) | Cadena de Querétaro; decide su oficina | Fuera |
| Casa del Artesano | Es del municipio | Fuera; va con la plática con Turismo |
| Parque Acuático El Oasis | Detalle menor: su Instagram enlaza a un .com.mx sin registrar | Aviso de cortesía al final, sin oferta |
| Espacio Sense Spa (La Casona Hotel & Spa) | Detalle menor: precios del spa de 2018 | Aviso de cortesía al final, sin oferta |
| MD Turismo y Experiencias | Detalle menor: su tienda marca todo en $0.00 | Aviso de cortesía al final, sin oferta |
| Norte B | Detalle menor: dos teléfonos distintos | Aviso de cortesía al final, sin oferta |
| Hotel Boutique M&F (Crown) | Ya no está en el sitio; posible cierre | Confirmar que sigue abierto antes de escribirle |
| Hotel Villa 12 | Ya no está en el sitio; posible cierre | Confirmar que sigue abierto antes de escribirle |
| Casa Pahpaqui | Ya no está en el sitio; posible cierre | Confirmar que sigue abierto antes de escribirle |
| Hotel La Baronesa | Dado de baja el 19 nov por no tener nada en línea | El mensaje sería otro (no hay ficha que enseñar) |
| Artesanías Peques | Sin nada en línea y fuera del sitio | Sin correo y sin nada en línea |
| Taller Artesanal Clarita | Sin nada en línea y fuera del sitio | Sin correo y sin nada en línea |
| Taller Artesanal Margarita | Sin nada en línea y fuera del sitio | Sin correo y sin nada en línea |
| Taller Nuevo Diseño | Sin nada en línea y fuera del sitio | Sin correo y sin nada en línea |
| Tienda de Artesanías Otomíes | Sin teléfono y fuera del sitio | Sin correo y sin nada en línea |
| Parador Artesanal Luis Donaldo Colosio | Sin contacto; es municipal | Fuera; va con la plática con Turismo |
| Museo ¡México me encanta! | Sin revisar a fondo y fuera del sitio | Revisarlo antes |
