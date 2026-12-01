# Booking.com (programa LATAM, por CJ)

Programa **Booking.com LATAM** (id 7864342) de Booking.com B.V., en CJ desde el 13 may 2026. Se pidió entrar el 28 nov 2026 y la solicitud está **pendiente**. Términos leídos ese día en CJ ("Booking.com LATAM Connected Trip Default Term August 2026"). El contrato de la red está en [`cj.md`](cj.md).

## Datos del programa

| Qué | Valor |
|---|---|
| Países que cubre | Latinoamérica, México incluido. **México es su primer país en conversiones** (32 % el mes anterior), seguido de Estados Unidos (24 %) |
| Moneda | USD |
| Comisión de hospedaje | **4 %** (ver abajo sobre qué). Autos de pago inmediato 6 %, autos de pago en sitio 3.8 %, atracciones 4 %, taxis del aeropuerto 4 %, vuelos 2 USD por pedido |
| EPC de la red | 9.46 USD en 3 meses y 5.66 USD en 7 días. Es lo que gana en promedio un afiliado **por cada 100 clics** |
| Plazo para reservar | **1 día, en la misma sesión** del navegador |
| Cuándo paga | Solo por **reservas que se cumplieron** (la persona se hospedó). Las canceladas y las fraudulentas no cuentan |

## Lo que más cambia el plan: solo en la misma sesión

> "only 'in-session' transactions are commissionable, as we do not use cookie tracking currently"

Si la persona pica nuestro botón, ve el hotel en Booking, lo piensa y reserva mañana desde la app de Booking o desde otra pestaña, **no hay comisión**. Por eso:

1. **El enlace lleva directo a la página del hotel en Booking**, nunca a la portada ni a una búsqueda. Así cae justo donde puede reservar.
2. **El selector de fechas sube de prioridad** (estaba en la fase 2 del plan). Si el enlace ya lleva fechas y personas, la persona ve precio y disponibilidad al instante y es más probable que reserve en ese momento.
3. **En la app de iPhone**, el enlace se abre en Safari o en `SFSafariViewController`. Si Booking manda a la persona a su propia app, la sesión se pierde. Hay que probarlo cuando la app lleve enlaces.
4. **Del lado bueno:** Booking no pone cookies de rastreo para esto. La cookie de CJ sí existe (ver [`cj.md`](cj.md)), y el aviso de privacidad la sigue mencionando.

**Cuentas realistas:** con un EPC de 9.46 USD por 100 clics, 30 clics al mes a Booking dejarían unos 3 USD. El pago mínimo es de 50 USD. Al principio, Booking es más medición que ingreso, como ya decía el plan.

## Sobre qué se calcula el 4 %

**Sobre el precio de la reserva.** Así lo dice el Welcome Pack (capítulo 3, "Default Global Commission Structure"): "a €350 booking will get you a €14 commission". Los términos hablan de una "Transaction Fee", pero el ejemplo del pack no deja duda.

| Producto | Comisión |
|---|---|
| Hospedaje, atracciones, taxis del aeropuerto | 4 % por estancia o servicio cumplido |
| Autos | 6 % de pago inmediato; 3.8 % de pago en sitio (este solo para usuarios de EE. UU., Canadá y Puerto Rico) |
| Vuelos | 2 por pedido (2 USD en este programa) |

**Cuentas para Tequis:** una noche de $2,000 MXN deja unos $80 MXN; un fin de semana de dos noches, unos $160. El EPC de la red (9.46 USD por 100 clics) sigue siendo la mejor guía de lo que deja el tráfico.

## Cómo y cuándo paga (Welcome Pack, capítulo 4)

- **Solo por estancias cumplidas.** Las canceladas quedan "Locked" con comisión 0.
- **Estados:** `New` (hasta validarse) → `Locked` (comisión confirmada) → `Closed` (pagada). Validan el **día 4 de cada mes**, a más tardar 65 días después del check-out.
- **Calendario de ejemplo:** check-out en enero → Booking manda lo validado del 4 al 10 de marzo → CJ paga **hacia el 16 de marzo**. Hay una segunda vuelta el 28 de marzo para lo que se haya quedado atrás. **De la estancia al dinero pasan unos dos meses y medio.**
- **Lo que más frena los pagos** es que falten los datos fiscales o bancarios. En nuestro caso ya están: W-8BEN y BBVA ([`cj.md`](cj.md)).
- En el portal: "Comisiones disponibles para el pago" es lo que ya se puede cobrar; "Comisiones pendientes", lo que va en `New`, `Extended` o `Locked`.

## Enlaces (Welcome Pack, capítulo 6)

- **Todos los enlaces de Booking se pueden hacer como enlace profundo**, a cualquier página: hotel, destino o campaña. El pack recomienda justo eso, mandar al visitante a la página del hotel.
- Se arman en el portal (`booking.cj.com` → "Crear un enlace profundo", o en el "Centro de contenido"): anunciante + URL de destino + propiedad (PID 101945333) + **SID** opcional. **Solo funciona después de la aprobación.**
- El botón da enlaces de **cuatro servidores de rastreo distintos**. Son dominios de CJ como `anrdoezrs.net`. Hay que dejar pasar cualquiera de ellos, porque los cuatro son válidos.
- El pack también ofrece banners y widgets de búsqueda. No los usamos: pesan en la página, y las reglas de diseño del sitio no admiten banners.
- **No hay API de Booking** ("Demand API") por CJ: solo la tienen socios estratégicos. Precios y disponibilidad no se pueden mostrar en nuestro sitio; solo enlazar.

## Lo que revisa Booking (Welcome Pack, capítulo 2)

- **Un equipo de calidad de CJ revisa a cada afiliado** al pedir entrar y vigila los programas.
- **Vigilan la URL de origen de cada clic.** Si llega **vacía**, el clic se puede reportar al equipo de calidad. Esto toca a `/go/` y a la app:
  - **En el sitio:** los enlaces de afiliado **no llevan `rel="noreferrer"`** (`rel="sponsored nofollow noopener"` sí). La política de referrer de Next (`strict-origin-when-cross-origin`) manda `https://tequismagico.com/`, que basta. El 302 de `/go/` conserva el referrer de la página original.
  - **En la app:** un enlace que se abre en Safari desde la app llega **sin referrer**. Antes de poner enlaces de Booking en la app hay que resolverlo, por ejemplo abriendo `/go/` en una página intermedia de la web. Va con lo de declarar la app ([`cj.md`](cj.md)).
- **No aceptan:** extensiones o barras, compra de medios o publicidad programática, cuentas solo de redes sociales, buscadores o sitios que solo son un widget, cashback o cupones (según la región), fabricantes de equipos (OEM), recompensas en cripto, ni integraciones técnicas sin transparencia.
- **Un solo programa basta para todo el mundo.** Se pide el de la región de la mayoría del público. **LATAM es el correcto** para nosotros, y con él se promueve Booking en cualquier país, también para turistas de EE. UU.
- **La cuenta directa de socios de Booking no sirve aquí.** Todo es por `booking.cj.com`.

## Contactos

- Programa LATAM: `booking_br.latam@cj.com` (de la descripción del programa en CJ).
- Soporte del programa global: `cj_booking@cj.com` (Welcome Pack). Hay que tener a mano el **CID** de la cuenta de CJ.

## Lo que prohíben (y cómo quedamos)

| Regla | Nosotros |
|---|---|
| Comprar anuncios en buscadores con "Booking" o sus variantes, o con nombres de hoteles sin permiso del hotel. Nada de llevar un anuncio directo a Booking | No compramos anuncios. Si algún día se hace, nunca con esas palabras |
| Dominios o nombres de app parecidos a "Booking" | No aplica |
| **Iframes** o similares | Solo enlaces normales. Nada de meter Booking dentro de nuestra página |
| Anunciarse en buscadores o comparadores con el producto de afiliado | No aplica |
| Sitios de adultos, drogas, **alcohol**, política, religión, odio o contenido de usuarios sin moderar | Ojo: tenemos viñedos y bares. El enlace de Booking va **solo en fichas de hospedaje y en guías de hospedaje**, nunca en páginas de viñedos, bares o la ruta del vino |
| Cupones o códigos de descuento de Booking | No damos cupones |
| Cashback o incentivos, sin aprobación | No aplica |
| Barras de herramientas, extensiones | No aplica |
| Subafiliados | No aplica |
| **Solo redes sociales, sin sitio web** | Tenemos sitio. Las redes no llevan enlaces de afiliado |
| Tarifas especiales (corporativas, Booking Basic, Early Payment Benefit) | No pagan comisión por ellas. No hay nada que hacer de nuestro lado |
| Al salir del programa | Quitar de inmediato todos los enlaces y materiales de Booking. Con `/go/` es un solo cambio en el panel |

Si se rompe una regla, Booking puede pedir que nos cierren la cuenta, marcarnos como fraudulentos y rechazar todas las reservas.

## Inventario

Qué alojamientos están ligados a Booking, cuáles no y por qué, los servicios (taxi, autos, atracciones) y cómo repetir la revisión: [`booking-inventario.md`](booking-inventario.md).

## Pendiente

- [x] Que aprueben la solicitud: **aprobado el 1 dic 2026** (correo de bienvenida de CJ Booking.com LATAM). Comisión desde 4 % en hospedaje, 3.8 % en renta de autos, 4 % en atracciones y desde 2 USD en vuelos.
- [x] Plantilla puesta (1 dic 2026): `AFFILIATE_BOOKING` en `/etc/tequis/panel.env` con el **"Evergreen Link for Booking.com LATAM" (AID 17293137)**, que no tiene fecha de vencimiento y admite enlace profundo. No usar los AID de banners: vencen (Black Friday, Late Escape, 2030). Probado: la ficha de Hotel La Querencia y el taxi de `/traslados` salen por CJ y llegan a la página correcta de Booking. Respaldo del archivo anterior en `/etc/tequis/panel.env.bak-2026-12-01`.
- [x] Leer el Welcome Pack (28 nov 2026, en `booking.cj.com`; el enlace de Box de la descripción del programa está muerto).
- [x] Confirmar sobre qué se calcula el 4 %: sobre el precio de la reserva.
- [ ] Al aprobarse: revisar también "Anunciantes → Ofertas pendientes" en CJ, por si llega como oferta que hay que aceptar.
- [x] Antes de enlazar desde la app: resolver lo del referrer vacío. Resuelto: con `p=app` y afiliado, `/go/` responde con una página que redirige con JavaScript (`web-admin/app/go/[id]/[channel]/route.ts`).
