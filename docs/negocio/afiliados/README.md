# Afiliados

Programas y redes de afiliados para el plan de [`../plan-monetizacion-hoteles.md`](../plan-monetizacion-hoteles.md). Hay un archivo por red o programa: qué dice su contrato, qué nos obliga a cambiar y si conviene. **Al registrarse, aceptar o recibir algo, se actualiza la tabla.**

Los identificadores y contraseñas de afiliado **nunca van en el repo**: van en el `.env` del panel en el VPS (`/etc/tequis/`).

## Estado

| Red o programa | Para qué nos sirve | Contrato revisado | Decisión | Registro |
|---|---|---|---|---|
| [CJ](cj.md) | Booking y otros anunciantes de viajes (por confirmar cuáles aceptan México) | 28 nov 2026 | Aceptado | ✅ 28 nov 2026: cuenta activa, W-8BEN y pago (BBVA, MXN, mínimo 50 USD) enviados. Propiedad "Tequis Mágico – Tequisquiapan travel guide" (id 101945333). Perfil: [`perfil-afiliado.md`](perfil-afiliado.md) |
| [Booking.com](booking.md) (por CJ: "Portal de socios con tecnología de CJ") | El principal para hoteles | Por CJ | **Aceptado** (1 dic 2026) | ✅ Programa **Booking.com LATAM** (id 7864342) aprobado y **plantilla puesta** (`AFFILIATE_BOOKING`, AID 17293137 "Evergreen", 1 dic): ya pagan las fichas de hospedaje con Booking y el taxi de `/traslados`. Inventario de fichas: [booking-inventario.md](booking-inventario.md) |
| [Expedia Group, Travel Creator Program](expedia.md) (Expedia, Hotels.com, Vrbo) | Hoteles y casas de renta | 29 nov 2026 | Aceptado | ✅ Cuenta activa y **plantillas puestas** (`AFFILIATE_EXPEDIA`, `AFFILIATE_HOTELSCOM`, 29 nov): ya pagan en las fichas con Expedia o Hoteles.com. Banco puesto por el dueño (29 nov). Plan de trabajo: [expedia.md](expedia.md) |
| Agoda | Hoteles | ⬜ | | ⬜ |
| Trip.com | Hoteles | ⬜ | | ⬜ |
| Travelpayouts | Varias marcas con un solo registro | 29 nov 2026 | **Descartado por ahora**: sin PayPal solo paga a una cuenta en USD/EUR con mínimo de 400 ([investigación](investigacion-2026-11-29/redes-y-extras.md)) | — |
| Despegar | Muy usado en México | 28 nov 2026 | Descartado: no tiene programa para sitios de contenido | — |
| Busbud | Autobús CDMX y Querétaro → Tequis | 29 nov 2026 | El botón de registro de su página lleva a CJ con `cid=5247616`: **buscarlo en CJ por número**, no por nombre (un directorio lo da como cerrado). Si no está, no abrir otra red solo por Busbud ([investigación](investigacion-2026-11-29/autos-y-autobuses.md)) | ⬜ |
| [Civitatis](civitatis.md) | Globo y tours de Tequis | 29 nov 2026 | **Aceptado** (correo de bienvenida, 2 dic 2026): 8 %; bono de +2 % si se venden 1,000 € en los primeros 30 días (no es realista para nosotros); **12 % en traslados hasta el 31 ene 2027** | ✅ Cuenta activa (aid 117003) y **plantilla puesta** (`AFFILIATE_CIVITATIS="+aid=117003&cmp={sid}"`, 2 dic): ya pagan los 24 enlaces (globo, tours, guías, fichas de viñedos). ⬜ Falta que el dueño ponga la forma de pago y los datos de facturación. Traslados revisados (2 dic): no llegan a Tequis (AIQ solo a Querétaro ciudad, AICM/AIFA solo dentro de la CDMX). Plan: [civitatis.md](civitatis.md) |
| Discover Cars (por CJ, id 5341335) | Renta de autos (cubre México) | 29 nov 2026 | Solicitado: 54 % de lo que gana DiscoverCars por renta más 23 % del seguro, cookie de 120 días, pago 60 días después de entregar el auto. Términos: sin anuncios en buscadores, sin redes sociales, sin cupones, sin subafiliados | ⏳ Solicitud pendiente (revisión manual) |
| Suntransfers (por CJ, id 4727627) | Traslado desde el aeropuerto de la CDMX | 29 nov 2026 | **Aceptado** (correo de bienvenida, 1 dic 2026): 4 % por viaje cumplido, cookie de 30 días. Términos: no pujar por su marca, su dominio ni variantes en buscadores. Contacto: affiliates@suntransfers.com | ✅ Aprobado y **plantilla puesta** (`AFFILIATE_SUNTRANSFERS`, AID 17183471, enlace de texto con enlace profundo, 1 dic): el botón de `/traslados` ya sale por CJ. ⬜ Preguntarles si una reserva que sale de "Request a quote" (la ruta AICM → Tequis hoy solo se cotiza) paga comisión |
| [GetYourGuide](getyourguide.md) | Tours desde Querétaro y la CDMX que pasan por Tequis y Bernal | 29 nov 2026 | Aceptado | ✅ Cuenta activa (ID MWFKQ4L, 8 %) y **plantilla puesta en el panel** (29 nov): ya paga en `/tours`, las guías y `/distancias`. Falta guardar el banco: el dueño le escribió a soporte por la CLABE (29 nov); soporte contestó el 1 dic pidiendo revisar el país del banco o mandar captura del error ([detalle](getyourguide.md#pendiente-no-deja-guardar-la-clabe)) |

| Impact (red) | Airalo (eSIM, 10 %) para la parte en inglés | 29 nov 2026 | Opcional: paga en pesos a la CLABE desde 10 USD. Abrirlo solo para Airalo ([investigación](investigacion-2026-11-29/redes-y-extras.md)) | ⬜ |
| World Nomads, Vrbo, Heymondo (por CJ) | Seguro de viaje (paga por cotización) y casas de renta en Tequis | 29 nov 2026 | Por solicitar en la misma cuenta de CJ | ⬜ |
| Viator (directo) | 2 tours de Tequis que no están en GYG | 29 nov 2026 | Paga por banco (mínimo 50 USD), sin confirmar CLABE. Baja prioridad | ⬜ |

**Otras fuentes de ingreso** (tours, transporte, productos, boletos, anuncios): [`oportunidades-2026-11.md`](oportunidades-2026-11.md).

## Dónde darse de alta (enlaces comprobados el 29 nov 2026)

En orden de prioridad. Al aprobarse, se pasa el identificador o la plantilla de enlace para ponerla en `/etc/tequis/panel.env` (nunca en el repo).

| # | Programa | Dónde | Para qué | Nota |
|---|---|---|---|---|
| 1 | ✅ **Expedia Group, Travel Creator Program** (alta y banco hechos el 29 nov) | https://creator.expediagroup.com/ | Expedia, Hotels.com y **Vrbo** en las fichas de hospedaje | Ver [expedia.md](expedia.md) |
| 2 | **Agoda Partners** | https://partners.agoda.com/ | Hoteles | |
| 3 | **Trip.com Affiliate** | https://www.trip.com/partners/ | Hoteles | |
| 4 | **CJ: Busbud, World Nomads, Heymondo** | https://members.cj.com/ (Anunciantes → buscar) | Autobús CDMX y Querétaro → Tequis; seguro de viaje | Busbud: buscar por número **5247616**. Mismo pago en pesos |
| 5 | **Airalo** (por Impact) | https://partners.airalo.com/ | eSIM para la parte en inglés | Impact paga en pesos a la CLABE desde 10 USD |
| 6 | Viator (opcional) | https://partnerresources.viator.com/ | 2 tours de Tequis que no están en GetYourGuide | Paga por banco desde 50 USD |
| 7 | Yumping (opcional) | https://www.yumping.com/es-MX/afiliados/escritores-de-viajes | La mayoría de los vuelos en globo de la zona | Preguntar la comisión real y cómo paga a México antes de enlazar |

Ya solicitados, esperando respuesta: Discover Cars (por CJ). Civitatis aceptó el 2 dic 2026.

## Reglas que salen de los contratos (valen para todas)

- **Enlaces de afiliado solo en nuestro sitio y en la app.** En Facebook, Instagram y los correos se enlaza a nuestra ficha. Las redes piden declarar aparte cualquier otro medio, y prohíben el correo no solicitado.
- **El aviso de privacidad menciona los enlaces de afiliado** antes de publicar el primero: qué cookies pone la red al salir del sitio, cuánto duran, qué datos guarda y dónde se pueden borrar. El texto propuesto está en [`cj.md`](cj.md#lo-que-cambia-en-nuestro-sitio-antes-del-primer-enlace-de-cj). Cada red nueva se agrega a esa sección.
- **Nada de copiar** fotos, precios, reseñas ni banners de las plataformas.
- **Entrar a cada plataforma al menos una vez al mes:** varias cobran o desactivan las cuentas sin movimiento.
- **Los enlaces de afiliado van solo en páginas de hospedaje** (fichas y guías de hospedaje), nunca en páginas de viñedos, bares o la ruta del vino: Booking prohíbe anunciarse junto a contenido de alcohol.
- **Las comisiones se pueden revertir** (cancelaciones, reservas duplicadas). Un ingreso no es seguro hasta que pasa la estancia y vence el plazo de reversos.
