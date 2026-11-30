# Plan de monetización: hospedaje

Armado el 28 nov 2026 a partir de un plan externo, adaptado a lo que ya existe. Alcance: los **58 lugares de "Dónde dormir"** (39 hoteles, 10 boutique, 8 cabañas y 1 glamping). Lo que se construya se reutiliza después en restaurantes y experiencias.

## La idea

**Primero ganar con el tráfico, sin depender de que los negocios contesten.** Tequisquiapan lleva años sin actualizarse en línea:
- pocos negocios tienen buena presencia;
- muchos correos del registro están muertos;
- de los 14 correos del 26 nov, ninguno contestó.

Ir a ofrecerles algo uno por uno deja de ser el plan principal. El orden ahora es:

1. **Cada ficha de hotel lleva a reservar.** Cuando el hotel está en una plataforma con programa de afiliados, el clic deja comisión sin hablar con nadie.
2. **Todo clic se mide.** Esos datos son lo único que se le puede enseñar a un negocio para venderle algo.
3. **Los negocios llegan solos.** Con redes activas ([`redes-sociales-meta.md`](redes-sociales-meta.md)), seguidores y movimiento, al negocio que nos encuentre o nos escriba se le ofrece lo que ya tenemos: página, redes y fotos ([`precios-servicios-2026-11.md`](precios-servicios-2026-11.md)), y más adelante el destacado con números en mano.

La campaña de correos ([`campana-correos-2026-11.md`](campana-correos-2026-11.md)) no se borra, pero queda de segunda.

**Ya hay quien hace esto aquí.** Un operador registra dominios `.top` con el nombre de hoteles de Tequis y los pone como sitio web en sus fichas de Google, rumbo a un directorio con enlaces de afiliado ([`guia-diagnostico-y-oferta.md`](guia-diagnostico-y-oferta.md)). El modelo da dinero, pero nosotros lo hacemos a la vista:
- nunca nos hacemos pasar por la web oficial de nadie;
- el botón dice "Ver precios en Booking", no "Sitio oficial".

## Decisiones

| Fecha | Decisión |
|---|---|
| 28 nov 2026 | **El botón principal es la plataforma con afiliados** (Booking, Expedia y las demás), cuando el hotel está en una. No se gana nada contra el hotel: quien quiera un precio mejor le escribe directo, y el contacto directo siempre está a la vista como segunda opción |
| 28 nov 2026 | **No solo Booking:** también Airbnb, Vrbo y las otras donde estén los alojamientos. Varias cabañas y casas solo están en Airbnb |
| 28 nov 2026 | Ganar con el tráfico y los negocios que lleguen solos va antes que la venta en frío por correo |

## Lo que ya existe y no se vuelve a hacer

- **Contacto:** teléfono en los 58, WhatsApp en 26, web propia en 26, Facebook en 52 e Instagram en 27.
- **Botones de la ficha:** WhatsApp, Llamar, Sitio web, Cómo llegar y redes. Hoy salen directo, sin medir.
- **Páginas por tipo y por necesidad:** boutique, cabañas, con alberca, con alberca climatizada, con jacuzzi, con spa, pet friendly, familiares, románticos, con desayuno y en el centro. Son las "guías que venden" del plan original: solo les falta el botón de reservar.
- **Guía de Navidad** (`/guias/navidad`). Le falta su bloque de dónde dormir.
- **Lo demás:**
  - Panel, Postgres, SMTP para avisos y el mismo API para la web y la app.
  - Las fichas en inglés son las mismas, así que basta un `lang` en cada clic.
  - Aviso de "no oficial".

**Lo que no existe:** ninguna medición. No hay analítica, `views_count` siempre está en 0 y el sitio no sabe cuántas veces se abrió una ficha ni a qué botón le picaron.

## Con qué tráfico contamos

En los 28 días al 24 nov 2026, Google mandó **91 clics**, unos 3 al día para todo el sitio ([`../web/plan-seo-2026-11.md`](../web/plan-seo-2026-11.md)). Con eso, los afiliados dejan casi nada al principio: unos pocos clics a plataformas al mes y menos de una reserva. Por eso:

- La medición se monta **antes de la temporada de diciembre**, aunque el dinero tarde.
- Los números por hotel van a ser chicos durante meses. El reporte para venderle a un hotel sirve cuando el tráfico crezca: SEO y redes.
- Lo barato va primero. Todo lo que pide mucho trabajo y depende de volumen (formulario de leads, PDF, cálculo de acuerdos) se deja para cuando haya tráfico.

## Plataformas

**Antes de integrar cualquiera, confirma condiciones en su página. Nunca escribas porcentajes en el código.** El contrato y el estado de registro de cada una están en [`afiliados/`](afiliados/README.md).

| Plataforma | Programa | Notas |
|---|---|---|
| **Booking.com** | Al parecer por CJ: su formulario de registro menciona que Booking revisa los perfiles (28 nov 2026). También se habla de Awin y de su programa directo | La referencia es 4 % de la estancia completada. Puede pedir un mínimo de tráfico para aceptarte. Es la que más hoteles de Tequis va a tener |
| **Expedia, Hotels.com y Vrbo** | Travel Creator Program de Expedia Group, con pagos por Partnerize | Hasta 4 % en el primer nivel, y 7 días entre el clic y la reserva. **Vrbo cubre casas y cabañas de renta, el equivalente de Airbnb con afiliados.** No es TAAP, que es para agencias de viajes registradas |
| **Agoda** | Programa propio (es de Booking Holdings) | De 4 a 7 %, por niveles, según guías de terceros |
| **Trip.com** | Programa propio | Fuerte con turistas de Asia; para Tequis, de segunda |
| **Despegar** | Aparece en FlexOffers; sin comisión publicada | Es muy usado en México. Vale la pena averiguar |
| **Airbnb** | **Sin programa abierto**: cerró en 2021 y hoy solo invita a algunos socios | El enlace va igual, rastreado y sin comisión. Cuenta como dato y como clic |
| **Travelpayouts** | Agregador: varios programas con un solo registro | Revisar qué marcas trae hoy antes de usarlo en lugar de los registros sueltos |

## Qué botón sale

En cada ficha de hospedaje, el sistema elige el botón principal en este orden:

```
1. ¿Hay un acuerdo con el hotel (cta_override)?   → el canal acordado
2. ¿Está en una plataforma con afiliado?          → "Ver precios en <plataforma>"
                                                     (si hay varias, la de más comisión esperada)
3. ¿Está en una plataforma sin afiliado (Airbnb)? → "Ver en Airbnb"
4. ¿Tiene WhatsApp?                               → "Escribir por WhatsApp"
5. ¿Tiene web propia?                             → "Sitio web"
6. Si no                                          → "Llamar"
```

- **Botones secundarios:** el contacto directo (WhatsApp o Llamar) siempre se ve, aunque el principal sea una plataforma. Si hay más plataformas, salen en un renglón: "También en: Airbnb · Expedia".
- **Mensaje de WhatsApp:** ya va escrito, con un código del hotel: `Hola, vi su hotel en Tequis Mágico y quisiera información para [fechas]. (Ref: TM-H023)`. El código le demuestra al hotel que el cliente llegó por nosotros, y es la base para cobrarle después.
- **Aviso de afiliado**, solo en las fichas que tienen un enlace de afiliado: *"Algunos enlaces son de afiliado: si reservas, podemos recibir una comisión sin costo extra para ti."* Lleva su versión en inglés.
- **Diseño:** con las reglas de siempre (botones redondos, sin sombra). En celular, el bloque de reservar queda fijo abajo en la ficha de hospedaje, en la web y en la app.

## Medición

### Clics: `tequismagico.com/go/`

Todo botón que saca al visitante del sitio, **en todas las categorías y no solo en hoteles**, pasa por:

```
https://tequismagico.com/go/<place_id>/<canal>?src=<página>&lang=es
```

- **Dónde vive:** Caddy manda `/go/*` del dominio público al **panel**, porque `web/` no lee la base a propósito. Así la web y la app usan la misma URL.
- **Qué hace el panel:**
  1. Guarda el clic.
  2. Arma el destino. Para las plataformas, se guarda la URL normal del hotel y el panel le agrega nuestro identificador de afiliado al redirigir. Si cambia el identificador, no se toca ninguna ficha.
  3. Responde con un 302.
- **Canales:** `booking`, `expedia`, `vrbo`, `agoda`, `tripcom`, `airbnb`, `whatsapp`, `phone`, `website`, `maps`, `facebook` e `instagram`.
- **`src`:** de dónde salió el clic. Por ejemplo `ficha`, `tipo:con-alberca`, `guia:navidad`, `mapa`, `app:ficha` o `fb` cuando viene de una publicación.
- `robots.ts` pone `Disallow: /go/`. Los enlaces de afiliado llevan `rel="sponsored nofollow"`; los demás, como hoy.
- **Nunca `rel="noreferrer"` en un enlace de afiliado.** CJ vigila la URL de origen de cada clic, y si llega vacía lo reporta ([`afiliados/booking.md`](afiliados/booking.md)). El 302 de `/go/` conserva el referrer de la página.

### Vistas de ficha

Sin vistas no hay tasa de clics. Las páginas son estáticas, así que el servidor no las ve. Un aviso pequeño desde el navegador (`navigator.sendBeacon` a `/go/v/<place_id>`) se guarda en la misma base. Se descartó una herramienta de analítica aparte: el VPS tiene 1 CPU y esto basta.

### Privacidad

El aviso dice que no usamos cookies de seguimiento, y así se queda:
- **Ni cookie ni identificador de sesión.**
- **No se guarda la IP.** Solo ficha, canal, página, idioma, plataforma (web o app) y fecha.
- **Se descartan los bots conocidos** por su User-Agent.

### Lo que guarda la base

```
place_booking_links          -- una fila por plataforma donde está el lugar
  place_id, platform, url, has_affiliate, checked_at, notes

click_events                 -- un renglón por clic o vista
  place_id, kind (click|view), channel, source, lang, platform, created_at

places (columnas nuevas)
  ref_code        -- "TM-H023", para WhatsApp
  cta_override    -- canal forzado por acuerdo
  -- fase 2: featured_until, featured_placements, deal_type, deal_rate, deal_amount, deal_start, deal_end
```

Las plataformas van en una tabla aparte y no en columnas de `places`, porque irán apareciendo más. Teléfono, WhatsApp y web ya están en `places`: no se duplican.

## Revisión de plataformas (la hace Claude)

Por cada uno de los 58 alojamientos:
1. Buscar si está en Booking, Expedia/Hotels.com, Vrbo, Agoda, Trip.com, Despegar y Airbnb. Comprobar que la dirección o el teléfono coincidan, porque hay homónimos.
2. Anotar la URL de su página en cada plataforma.

El resultado es la tabla `docs/datos/hospedaje-plataformas-2026-11.md` (hotel → plataformas → botón que le toca), que valida el dueño antes de cargarla. Encaja con la revisión de hoteles en curso ([`../datos/hoteles-revision-2026-11.md`](../datos/hoteles-revision-2026-11.md)).

**Sale de regalo un dato:** el hotel que está en Booking pero no tiene web propia paga 15 a 18 % de comisión por cada reserva. Ese hotel es un buen cliente de página.

## Que los negocios lleguen solos

Esta es la parte que reemplaza la venta en frío:

- **"¿Es tu negocio?"** al pie de cada ficha, en todas las categorías. Abre un correo a `hola@` con el nombre del lugar ya puesto, o un formulario corto. Se mide en `/go/` con canal `owner`.
- **Página para negocios** (`/para-negocios`, en inglés `/en/for-businesses`): qué hacemos (página, redes, fotos, Google al día), ejemplos y cómo escribirnos. Falta decidir si los precios salen ahí, aunque sea "desde".
- **Redes:** al publicar sobre un hotel, se etiqueta su página de Facebook o Instagram. Así se entera de que existimos sin que le mandemos mensaje en frío. Los enlaces de las publicaciones llevan `src=fb` o `src=ig`.
- **El reporte como gancho:** cuando un hotel escriba, se le enseña lo que ya se midió de su ficha (vistas, clics a su WhatsApp, a Booking). Ahí se le ofrece el destacado o la comisión por cliente.

## Fases

### Fase 1 — antes de la temporada de diciembre

Avance, pruebas y pasos de despliegue: [`fase1-monetizacion-avance.md`](fase1-monetizacion-avance.md).

- [ ] Tablas `click_events` y `place_booking_links`, más `ref_code` y `cta_override` en `places` (SQL en `database/`)
- [ ] `/go/` en el panel, más la regla de Caddy en `tequismagico.com` y `Disallow` en `robots.ts`
- [ ] Todos los botones de salida de la web pasan por `/go/`, en todas las categorías
- [ ] Vistas de ficha con `sendBeacon`
- [ ] Bloque de reservar en las fichas de hospedaje, con la regla de qué botón sale, secundarios y aviso de afiliado (ES y EN)
- [ ] WhatsApp con el mensaje ya escrito y el `Ref`
- [ ] Revisión de plataformas de los 58 → tabla para validar → carga
- [ ] Bloque "Dónde dormir" en la guía de Navidad, con alojamientos confirmados
- [ ] Panel: editar las plataformas de cada lugar, y una vista de clics por lugar, canal y semana que reemplace la de analítica en 0
- [ ] "¿Es tu negocio?" en las fichas

**Criterio:** toda ficha de hospedaje tiene botón principal, y cada clic queda registrado con ficha, canal, página e idioma.

**Tarea del dueño, en paralelo:**
- Registrarse en Booking (afiliados), el Travel Creator Program de Expedia Group, Agoda y Trip.com, y revisar Travelpayouts y Despegar.
- Pasar los identificadores de afiliado. Van al `.env` del panel en el VPS, no al repo.

### Hecho fuera de fase (29 nov 2026)

- **"Dónde dormir cerca"** (`web/components/StayNearby.tsx`): alojamientos confirmados con plataforma, del más cercano al más lejano, en las páginas de eventos (Villa Navideña, Festival del Globo…) y en las fichas que no son de hospedaje. **Nunca** en eventos o fichas de vino, cerveza o bares (`isAlcoholRelated`).
- **"Se reservan en línea"** al pie de `/lugares/hospedaje` y de cada página por tipo de hospedaje, con preguntas frecuentes armadas con los datos del listado y el año en el `<title>` (las búsquedas de "hoteles con alberca / pet friendly / centro" estaban en la posición 9–13 con 0 clics).
- **"Visítalo con un tour"** en las fichas que salen en el itinerario de un tour en línea (globo, Freixenet, Viñedos Azteca, San Patricio, Bocanegra, La Mexicana Olé): `web/lib/placeTours.ts`.

- **Más hoteles con botón** (29 nov 2026): 27 fichas de plataforma comprobadas en Chrome (nombre y dirección) para 9 alojamientos que no tenían ninguna (`database/databaseseed_plataformas_2026-11-29.sql`, cargado). Ahora **39 de 58** alojamientos tienen botón de plataforma. Casi todas son de Expedia, Hotels.com, Agoda y Trip.com, que todavía no tienen afiliado: se miden y empiezan a pagar al aprobarse esos programas. Detalle: [`../datos/hospedaje-plataformas-2026-11.md`](../datos/hospedaje-plataformas-2026-11.md).
- **Pendiente del dueño:** las altas propuestas (Maridelfi, Gran Misiones, La Herencia, Casa Martha y El Patio, este último por confirmar que no es hotel de paso) y las reactivaciones de Villa 12 y Casa Pahpaqui (activos en Booking en nov 2026, pero sin web ni redes propias: la regla del 19 nov los dio de baja). Ver [`../datos/hospedaje-altas-propuestas-2026-11-29.md`](../datos/hospedaje-altas-propuestas-2026-11-29.md). Posibles cierres: Chalets Media Luna, Regalo del Alma, Casa Frida y El Pedregal.

### Fase 2 — diciembre a febrero

- [x] La app también pasa por `/go/` (29 nov 2026): bloque "Reserva tu estancia" en la ficha de hospedaje con `src=app:ficha&p=app`. Con `p=app` y afiliado, el panel responde con una página mínima que redirige con JavaScript, para que el clic llegue con origen (CJ). Sale en la primera versión del App Store
- [x] Página `/para-negocios` (`/en/for-businesses`) en español e inglés (29 nov 2026), enlazada desde el pie y desde "¿Es tu negocio?" de cada ficha. **Sin precios**: se mandan por correo (decisión del dueño pendiente)
- [x] (29 nov 2026) Selector de fechas que alimente el enlace de la plataforma y el mensaje de WhatsApp: `?ci=&co=&ad=` en `/go/`, `withStay` en `web-admin/lib/go.ts`; las fechas se recuerdan en el navegador. **Sube de prioridad:** Booking solo paga si se reserva en la misma sesión ([`afiliados/booking.md`](afiliados/booking.md)), y con fechas es más fácil que reserven en ese momento
- [x] Reporte por lugar y mes en el panel (`/admin/clics/<id>`, 29 nov 2026): vistas, clics por canal y página de origen, contra el promedio de su categoría; se imprime o se guarda como PDF
- [x] Destacados de pago que vencen solos (29 nov 2026): columna `places.sponsored_until` (`database/databasemigration_patrocinio_2026-11-29.sql`), campo "Patrocinado hasta" en el panel; en la web van primero en su categoría, sus páginas por tipo y "Se reservan en línea", con la etiqueta "Patrocinado". Solo con `content_verified`
- [ ] Importar a mano los reportes de las plataformas y cruzarlos por `src`
- [ ] Guía "Best hotels in Tequisquiapan" en inglés

### Fase 3 — rumbo al Festival del Queso y el Vino (mayo y junio)

- [ ] Formulario "Solicitar disponibilidad" con estados del lead (`nuevo → enviado al hotel → confirmado → hospedado | perdido`) y aviso al hotel por correo. Solo si ya hay tráfico que lo justifique
- [ ] `deal_*`: lo que debe cada hotel con acuerdo (leads o estancias × tarifa)
- [ ] Espacios de patrocinio en las guías de temporada, siempre con la etiqueta "Patrocinado"
- [ ] Guía "Dónde dormir para el Festival", lista en abril
- [ ] Resumen para el dueño: ingresos por plataforma, clics por canal, los hoteles y las páginas que más mueven

## Productos de pago (cuando haya números)

Se suman a los de [`precios-servicios-2026-11.md`](precios-servicios-2026-11.md). Los precios son sugeridos y falta validarlos:

| Producto | Qué incluye | Precio sugerido |
|---|---|---|
| Destacado de temporada | Primeros lugares en "Dónde dormir" y en la guía de la temporada (Navidad, Festival, Semana Santa) | $1,000 a $2,500 por temporada |
| Destacado anual | Lo mismo, todo el año | Menos que la suma de las temporadas |
| Comisión por cliente | WhatsApp con `Ref` (y el formulario, cuando exista); se cobra por cliente confirmado | 8 a 15 % o una cuota fija por cliente |

## Reglas

- **Destacado editorial contra pagado.** El destacado de hoy (`is_featured` + `content_verified`) es editorial. El pagado lleva la etiqueta **"Patrocinado"**, también pide `content_verified = true`, y nunca se presenta como recomendación nuestra.
- **Nada de las plataformas se copia:** ni fotos, ni precios, ni reseñas, salvo con sus widgets o APIs oficiales. Siguen valiendo las reglas de fotos de siempre.
- **Seguimos siendo "no oficiales"**, y nunca nos presentamos como el sitio de un hotel.
- **Solo se cargan las plataformas comprobadas.** Un enlace a la ficha equivocada en Booking es peor que no tener enlace.
- **Fiscal:** las comisiones vienen del extranjero y se declaran. Revísalo con un contador antes del primer pago.

## Métricas

- Vistas de ficha y clics por canal: la tasa de clics por ficha y por página de origen.
- Clics a WhatsApp con `Ref`, por hotel (el argumento para venderle).
- Reservas e ingresos de afiliado por mes, por plataforma y por página de origen.
- Negocios que escriben solos ("¿Es tu negocio?", `/para-negocios`, redes).
- Ingresos por temporada (diciembre, Festival, puentes).
- Alojamientos con botón que deja comisión, contra los que solo dan datos.

## Para después

- **Casas y cabañas que no tenemos.** Muchas rentas de Tequis solo existen en Airbnb o Vrbo y no están en la base. Una sección de rentas podría salir de los widgets oficiales de Vrbo o Booking, sin copiar fotos ni precios. Se evalúa cuando haya afiliados aprobados.
- Lo mismo para restaurantes (reservas por OpenTable u otros, si hay) y experiencias (tours en plataformas con afiliados).

## Fuentes de las plataformas (consultadas el 28 nov 2026)

- Booking: [Awin](https://www.awin.com/us/advertisers/partner/booking.com), [Travelpayouts](https://www.travelpayouts.com/en/offers/bookingcom-affiliate-program)
- Expedia Group: [Travel Creator Program](https://creator.expediagroup.com/), [comisiones](https://help.creator.expediagroup.com/hc/en-us/articles/15187327581591-What-commission-will-I-earn)
- Expedia TAAP México (para agencias): [ARQ](https://www.arqfinance.com/en-MX/blog/work-and-travel/que-es-expedia-taap)
- Airbnb: [ayuda de Airbnb](https://www.airbnb.com/help/article/4236), [PriceLabs](https://hello.pricelabs.co/airbnb-affiliate-program/)
- Despegar: [FlexOffers](https://www.flexoffers.com/affiliate-programs/despegar-us-hoteles-affiliate-program)
- Agoda: [Creator Hero](https://www.creator-hero.com/es/blog/agoda-affiliate-program-in-depth-review-pros-and-cons)
