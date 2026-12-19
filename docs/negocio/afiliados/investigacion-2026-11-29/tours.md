# Tours concretos para enlazar desde Tequis (GetYourGuide, Civitatis, Viator, Yumping, tranvía)

> **19 dic 2026:** Civitatis quitó el tour a las Grutas de Tolantongo (en inglés ya no existe; en español, sin fechas). Se quita de `/distancias` y queda el de GetYourGuide, activo a 3,350 MXN. Los otros 21 tours de Civitatis que enlazamos siguen con fechas. Su sitio responde 406 a `curl`: hay que revisarlo en el navegador, y no basta con que la página abra, hay que buscar el letrero "no tenemos fechas previstas".

Investigación del **29 nov 2026**, para las páginas "Paseos de un día desde Tequis" y "Distancias desde Tequis" (plan: [`../../plan-transporte-y-afiliados.md`](../../plan-transporte-y-afiliados.md), sección 3.4). Sigue a [`../investigacion-2026-11/tours.md`](../investigacion-2026-11/tours.md) (28 nov).

**Método.** GetYourGuide y Viator, en Chrome (pestaña propia): se abrió cada ficha y se leyó su itinerario, su precio y su calificación (datos estructurados de la página). Civitatis, con `WebFetch`. Todas las páginas se vieron el 29 nov 2026. No se reservó nada, no hubo registro y no se contactó a nadie.

**Cómo leer las tablas.**
- El precio es "desde", por persona, en MXN, salvo que diga "por grupo".
- La calificación de GetYourGuide (GYG) y Viator va sobre 5. La de Civitatis va sobre 10. Entre paréntesis, el número de opiniones.
- "¿Pasa por Tequis?" sale del **itinerario de la ficha**, no del título.
- Las URL de GYG van sin el prefijo de idioma (`/es-es`) ni parámetros, como en `affiliate_links`.
- Lo que viene de un directorio o un blog va marcado **(terceros)**.

## Lo más importante

- **GetYourGuide no tiene ningún tour que salga de Tequis**, ni ningún vuelo en globo en Tequis o Bernal. Todo lo suyo sale de la ciudad de Querétaro o de la CDMX. La página de Tequis sigue mostrando 14 resultados.
- **`gyg-cdmx-queretaro-vino` (t759932) sí pasa por Tequis**: el itinerario pone 1 hora en Tequisquiapan y después 4 h 20 en Bernal. Pero la lista de "Qué harás" dice "Peña de Bernal **o** el pueblo de Tequisquiapan". Además es privado y solo tiene 3 opiniones. Para la CDMX es mejor **t188307**: 2 h en Tequis, 4.9 (9).
- **Lo que sale de Tequis está en Civitatis** (5 tours más el free tour) **y en Viator** (2 tours de Cadena Enoturística). Civitatis también tiene 2 tours que empiezan en Bernal.
- **Para los destinos lejanos** (Sierra Gorda, Tolantongo, Cadereyta) **Civitatis tiene más** que GYG. No hay tour a El Géiser en ninguna de las dos.

---

## 1. GetYourGuide

### a. Tours que salen de Tequisquiapan o recogen ahí

**No se encontró ninguno.** Esto se revisó:
- Las 30 fichas que enlaza la página https://www.getyourguide.com/tequisquiapan-l176257/ (incluye recomendaciones de otras ciudades).
- Las búsquedas "Tequisquiapan", "Bernal", "Peña de Bernal", "Bernal y Tequisquiapan", "Tequisquiapan UTV", "Ezequiel Montes", "viñedos Queretaro" y "Freixenet".

Ninguna ficha tiene el punto de salida en Tequis.
- El "Tequisquiapan UTV adventure tour" (`t723297`) ya no existe: su URL manda a la página de Tequis.
- La única actividad con base en la zona es **"¿Te gusta la aventura? Visita las Minas de Ópalo el Pilón"**: 200 MXN, 3 h, 5 (1). Se llega por cuenta propia a 2 de Octubre 10, La Trinidad (municipio de Tequis). https://www.getyourguide.com/la-trinidad-queretaro-l217665/te-gusta-la-aventura-visita-las-minas-de-opalo-el-pilon-t827433/
- La mayoría de los tours de vino y queso **recogen en el centro de Querétaro**. Ninguna ficha ofrece recoger en Tequis.

### b. Desde la ciudad de Querétaro, entrando a Tequis

Ordenados por número de opiniones. Todos pasan por Tequis según su itinerario, salvo los marcados.

| Tour (proveedor) | URL | Precio | Duración | Calif. | Sale de | Tiempo en Tequis (itinerario) |
|---|---|---|---|---|---|---|
| Santiago de Querétaro: Ruta del queso y el vino por los Pueblos Mágicos (Somos Tours Querétaro) | https://www.getyourguide.com/queretaro-l1170/queretaro-ruta-del-queso-y-el-vino-con-visita-a-tequis-y-bernal-t569419/ | 1,300 | 10 h | 4.7 (151) | Museo Regional de Querétaro | **Sí, 2 h** (tour guiado + tiempo libre). Antes, cata de vino y queso; después, Freixenet y Bernal |
| Querétaro: tour de queso y vino en un día (Live Quereteando Tours) | https://www.getyourguide.com/tequisquiapan-l176257/queretaro-tour-de-queso-y-vino-en-un-dia-t640458/ | 1,300 | 10 h | 4.8 (76) | Museo Regional de Querétaro | **Sí, 1.5 h**, más Viña Tx (1 h). Después, Freixenet y Bernal |
| Querétaro: excursión de 1 día a haciendas, viñedos y pueblos mágicos (oh! Turismo que Inspira) | https://www.getyourguide.com/estado-de-queretaro-l1169/hacienda-vinedos-y-pueblos-magicos-t393038/ | 2,250 | 10 h | 4.5 (55) | oh! Turismo, Independencia 64C, Centro | **Sí** (visita, tour guiado, tiempo libre; la ficha no da el tiempo). Bernal 1 h, Vinos del Marqués, Hacienda Atongo |
| Querétaro: excursión a Bernal y Tequisquiapan con vino y queso (oh! Turismo que Inspira) | https://www.getyourguide.com/queretaro-l1170/queretaro-viaje-a-bernal-y-tequisquiapan-con-vino-y-queso-t608973/ | 1,800 | 10 h | 4.8 (36) | oh! Turismo, Independencia 64C | **Sí, 1.5 h**. Antes, Bernal (1.5 h), Viñedos Donato y Cava de Quesos Bocanegra |
| Excursión a Amealco, Tequisquiapan y Bernal (oh! Turismo que Inspira) | https://www.getyourguide.com/estado-de-queretaro-l1169/excursion-a-amealco-tequisquiapan-y-bernal-t524015/ | 2,195 | 9 h | 4.6 (9) | Independencia 64C | **Sí** (la descripción dice "pasea por el colorido Tequisquiapan"; no hay itinerario por horas). Incluye taller de muñeca otomí en Amealco |
| Querétaro: ruta del arte, el queso y el vino (Querétaro Lindo) | https://www.getyourguide.com/queretaro-l1170/queretaro-ruta-del-arte-el-queso-y-el-vino-t703345/ | 1,300 | 10 h | 4.5 (6) | Monumento a la Corregidora | **Sí, 1.5 h**, más Viña Tx. Después, Freixenet y Bernal |
| Querétaro: tour de cata de queso y vino (Turismo Conceptos Querétaro) | https://www.getyourguide.com/queretaro-l1170/queretaro-tour-de-cata-de-quesos-y-vino-t657257/ | 1,700 | 10 h | 4.3 (4) | Corregidora esq. 16 de Septiembre, 9:00 | **Sí** (la descripción dice que visita "Tequisquiapan y San Sebastián de Bernal"; sin itinerario por horas) |
| Desde Querétaro: tour guiado de queso y vino por la región (Guías de Turistas en México) | https://www.getyourguide.com/tequisquiapan-l176257/queretaro-tour-guiado-de-queso-y-vino-saliendo-desde-queretaro-t1453081/ | 1,750 | 8 h | 5 (1) | Museo Regional de Querétaro | **Sí**: cata en Tequis (1.5 h) + recorrido (1 h, opcional). Después, Freixenet y Bernal |
| Querétaro: tour de queso y vino (inglés) (Turismo Sin Límites) | https://www.getyourguide.com/queretaro-l1170/queretaro-tour-de-queso-y-vino-ingles-t1110365/ | 2,200 | 10 h | 5 (1) | Recogida en "Centro" | **Sí, 1.5 h**. Viñedo, Freixenet, Bernal |
| Querétaro: Peña de Bernal y bodegas Freixenet (Turismo Sin Límites) | https://www.getyourguide.com/queretaro-l1170/queretaro-pena-de-bernal-y-cavas-freixenet-t1102358/ | 1,099 | 6 h | 4.4 (30) | Jardín de la Corregidora | **No pasa por Tequis**: Freixenet (1.5 h) y Bernal (2 h). Sirve para "Bernal" |
| Querétaro: Ruta del Vino y Peña de Bernal, tour privado (LOGISTIC) | https://www.getyourguide.com/ezequiel-montes-l217097/queretaro-ruta-del-vino-y-pena-de-bernal-tour-privado-t1191957/ | 3,369 | 7.5 h | sin opiniones | La ficha no lo dice | **No se encontró** Tequis en la ficha (Bernal y Freixenet) |

### c. Desde la CDMX, pasando por Tequis

| Tour (proveedor) | URL | Precio | Duración | Calif. | Sale de | ¿Pasa por Tequis? |
|---|---|---|---|---|---|---|
| **Las maravillas de Querétaro: grupos reducidos desde Ciudad de México** (Travis) | https://www.getyourguide.com/ciudad-de-mexico-l194/las-maravillas-de-queretaro-tour-privado-desde-ciudad-de-mexico-t188307/ | 3,774 | 12 h | 4.9 (9) | Hotel Sheraton María Isabel (Reforma) | **Sí, 2 h** (tour guiado, compras). Antes, Peña de Bernal 3 h. Sin viñedo |
| **Ciudad de México: excursión de 1 día a Querétaro con vino y queso** (Curado Tours DMC) | https://www.getyourguide.com/ciudad-de-mexico-l194/queretaro-excursion-de-1-dia-con-vino-y-queso-t759932/ | 3,390 | 14 h | 5.0 (3) | Recogida en las alcaldías Cuauhtémoc, Miguel Hidalgo y Benito Juárez; si no, Plaza Popocatépetl (Condesa) | **Sí, 1 h** según el itinerario: "Tequisquiapan. Visita, degustación de comida (1 hora)". Luego, Bernal 4 h 20 (cerveza, tour, cata de vino). **Ojo:** "Qué harás" dice "Peña de Bernal **o** el pueblo de Tequisquiapan". Es grupo privado y no se admiten menores de 18 |
| Querétaro en Vino y Queso: Descubre Tequisquiapan y su Ruta del Sabor (LOGISTIC) | https://www.getyourguide.com/queretaro-l1170/queretaro-en-vino-y-queso-descubre-tequisquiapan-y-su-ruta-del-sabor-t929559/ | 2,664 | 10 h | 5 (1) | **Ángel de la Independencia, CDMX** (aunque la URL diga Querétaro) | **Sí**: "Transporte cómodo de ida y vuelta a Tequisquiapan", viñedos y queserías. Sin itinerario por horas |
| Querétaro: catas de vino y queso (MyProGuide Latin; privado, inglés o chino) | https://www.getyourguide.com/estado-de-queretaro-l1169/queretaro-cata-de-vinos-y-quesos-ingleschino-privadoen-grupo-t968301/ | 1,447 | 11 h | sin opiniones | Recogida en la CDMX | Tequis 1.5 h, pero cada parada va marcada "Opcional y Tarifa adicional". **No recomendable** |
| Ciudad de México: experiencia de vino y queso en Querétaro (Corazón Histórico) | https://www.getyourguide.com/ciudad-de-mexico-l194/ciudad-de-mexico-experiencia-de-vino-y-queso-en-queretaro-t608676/ | 10,000 | 12 h | sin opiniones | La ficha no lo dice | **No se encontró** Tequis (menciona Bernal) |

### d. Paseos de un día a otros destinos

| Destino | ¿Hay tour desde Querétaro o desde Tequis en GYG? | Productos (URL, precio, duración, calif., salida) |
|---|---|---|
| **Peña de Bernal** | Sí, desde Querétaro. Desde Tequis, no | Casi todos los de la tabla b. Solo Bernal: t1102358 (arriba). Desde Guanajuato: "tour privado a Querétaro y Peña de Bernal", 6,339, 10 h, sin opiniones (https://www.getyourguide.com/estado-de-queretaro-l1169/desde-guanajuato-tour-privado-a-queretaro-y-la-pena-de-bernal-t1001470/) |
| **San Miguel de Allende** | Sí, desde Querétaro | "Desde Querétaro: San Miguel de Allende, Dolores y Atotonilco" (oh! Turismo), 1,650, 9 h, 4.7 (23), Independencia 64C: https://www.getyourguide.com/queretaro-l1170/desde-queretaro-san-miguel-de-allende-dolores-y-atotonilco-t606853/ · Mismo nombre (Live Quereteando), 1,650, 10 h, 5 (3), Museo Regional: https://www.getyourguide.com/queretaro-l1170/queretaro-ruta-de-la-independencia-en-un-dia-t640644/ · "Querétaro: Tour Independencia" (Turismo Sin Límites), 1,300, 10 h, 4.5 (4): https://www.getyourguide.com/queretaro-l1170/queretaro-tour-independencia-t1122670/ · "Querétaro: San Miguel y vino en un día" (Atotonilco, San Miguel, Vinícola Toyan), 2,200, 10 h, 5 (1): https://www.getyourguide.com/queretaro-l1170/queretaro-san-miguel-vinicola-en-un-dia-t638354/ |
| **Sierra Gorda / Jalpan / Xilitla (Las Pozas)** | **No hay tour de un día.** | Solo "Ruta de senderismo de 3 días por El Camino del Pame (Xi úi)" (El Camino Viejo), 5,000, 3 días, sin opiniones, misión de Tancoyol: https://www.getyourguide.com/queretaro-l1170/el-camino-del-pame-xi-ui-t1191872/ . Las Pozas de Xilitla solo sale desde Ciudad Valles, SLP (`t662759`). Las búsquedas "Jalpan", "Jalpan de Serra", "Pinal de Amoles", "Puente de Dios Queretaro" y "Sierra Gorda Queretaro" no dieron nada de la zona |
| **Grutas de Tolantongo** | Sí, desde Querétaro | "Desde Querétaro: Grutas de Tolantongo" (vivanlostours.com), 3,350, 12 h, 4.6 (22): https://www.getyourguide.com/queretaro-l1170/desde-queretaro-grutas-de-tolantongo-t530388/ · "Desde Querétaro: Tour a las Grutas de Tolantongo" (Live Quereteando), 2,900, 12 h, sin opiniones, Museo Regional, 3 h de camino de ida: https://www.getyourguide.com/tolantongo-mexico-l201864/desde-queretaro-tour-a-las-grutas-de-tolantongo-t1223707/ . Hay muchos más desde la CDMX |
| **El Géiser (Tecozautla)** | **No se encontró** (las búsquedas "Geiser Tecozautla" y "Tecozautla" no dieron nada de Hidalgo) | — |
| **Cadereyta** | **No se encontró** en GYG (la búsqueda "Cadereyta" da Cádiz). Está en Civitatis (sección 2) | — |
| **Amealco** | Sí, desde Querétaro | "Amealco: Ruta de las Muñecas Lele" (Travelly Querétaro), 1,800, 9 h, 5 (5), recogida en "Centro" (la ficha no dice de qué ciudad): https://www.getyourguide.com/amealco-l193392/amealco-ruta-de-las-munecas-lele-t1106200/ · Y t524015 (Amealco + Tequis + Bernal), en la tabla b |
| **Guanajuato (capital)** | **No se encontró** tour de un día desde Querétaro a la ciudad de Guanajuato | Lo más cercano: "Querétaro: Valle de la Independencia, tour de vino por Guanajuato" (viñedos y Dolores Hidalgo), 4,900, 10 h, sin opiniones: https://www.getyourguide.com/queretaro-l1170/queretaro-valle-de-la-independencia-tour-de-vino-por-guanajuato-t823430/ |

### e. Vuelo en globo en Tequis o Bernal

**No hay ninguno en GYG hoy.**
- "globo Tequisquiapan" y "globo aerostatico Bernal" no dan ningún globo.
- "vuelo en globo Queretaro" solo da Teotihuacán y otros países.

---

## 2. Civitatis

Afiliación pendiente. Todo se vio el 29 nov 2026. Se confirmaron los 6 de Tequis: la página https://www.civitatis.com/es/tequisquiapan/ dice "6 excursiones y actividades".

### Tequisquiapan (salen de Tequis)

| Actividad | URL | Precio | Duración | Calif. | Punto de encuentro | Itinerario / notas |
|---|---|---|---|---|---|---|
| Paseo en globo por Tequisquiapan | https://www.civitatis.com/es/tequisquiapan/paseo-globo-tequisquiapan/ | 2,799 | 2 h 30 (vuelo de 45–60 min) | 8.4 (5), 119 viajeros | Calle Jazmín 35A | Desayuno, una bebida, certificado. Cancelación gratis hasta 3 días antes |
| Tour de viñedos por Tequisquiapan | https://www.civitatis.com/es/tequisquiapan/tour-vinedos-tequisquiapan/ | 2,886 | 6–7 h | 10 (1), 6 viajeros | Andador comercial de Vista Hermosa | Viñedos Azteca, Vinícola San Patricio, Quesos Bocanegra, tasting room. Incluye comida. Cancelación: 50 % si es con más de 48 h. Solo mayores de 18 |
| Excursión a Bernal y Cadereyta + visita a la bodega Freixenet | https://www.civitatis.com/es/tequisquiapan/excursion-bernal-cadereyta-bodega-freixenet/ | 2,480 | 8 h | 8.0 (1), 8 viajeros | Andador comercial de Vista Hermosa (regresa ahí) | Bernal 90 min, Freixenet 75 min, invernadero de cactáceas en Cadereyta, comida, sala de catas. Cancelación: 50 % si es con más de 48 h |
| Tour de la cerveza y el vino por Tequisquiapan | https://www.civitatis.com/es/tequisquiapan/tour-cerveza-vino-tequisquiapan/ | 2,197 | 5 h | sin valorar | Andador comercial de Vista Hermosa | Viñedo familiar (2 vinos), cervecería (4 cervezas), Tasting Room. Solo mayores de 18 |
| Tour gastronómico nocturno por Tequisquiapan | https://www.civitatis.com/es/tequisquiapan/tour-gastronomico-nocturno/ | 2,332 | 5 h | sin valorar | Andador comercial de Vista Hermosa | Chocolate con vino, cata de 3 cervezas, cena. Solo mayores de 18 |
| Free tour por Tequisquiapan | https://www.civitatis.com/es/tequisquiapan/free-tour-tequisquiapan/ | Gratis (propina). Civitatis paga €1 por asistente | 1 h 30 | sin valorar ("Novedad") | Parroquia de Santa María de la Asunción | Centro Geográfico, Plaza Hidalgo, Jardín del Arte, mercado de artesanías, El Relox. Máximo 6 personas |

### Bernal (empiezan en Bernal)

| Actividad | URL | Precio | Duración | Calif. | Punto de encuentro | Notas |
|---|---|---|---|---|---|---|
| Tour por Bernal | https://www.civitatis.com/es/bernal/tour-bernal/ | 550 | 2 h 15 | 7.3 (6), 79 viajeros | Calle Juan Aldama 5 | Recorrido en vehículo, Gruta de Cuarzo, cata de quesos |
| Tour por Bernal con degustación de vino | https://www.civitatis.com/es/bernal/tour-bernal-degustacion-vino/ | 1,600 | 3 h 30 | 9.3 (6), 96 viajeros | Calle Juan Aldama 5 | Viñedo Los Azteca (rosado), quesería con vino, tiempo en la Peña, cajeta |

### Desde la ciudad de Querétaro

| Actividad | URL | Precio | Duración | Calif. | Sale de | ¿Pasa por Tequis? |
|---|---|---|---|---|---|---|
| Tour del vino y del queso por Querétaro | https://www.civitatis.com/es/santiago-queretaro/tour-vino-queso-queretaro/ | 1,300 | 9 h | 8.9 (50), 743 viajeros | Museo Regional o recogida en hoteles del centro | **Sí**: cata en La Mexicana Olé y 2 h libres en Tequis. Luego Freixenet y Bernal (2 h) |
| Excursión a Amealco, Tequisquiapan y Bernal | https://www.civitatis.com/es/santiago-queretaro/excursion-amealco-tequisquiapan-bernal/ | 2,100 | 8–10 h | 8.8 (12), 110 viajeros | Independencia 64C | **Sí**: visita guiada a la Plaza Hidalgo, templos y artesanías (sin horario) |
| Excursión a la mina El Redentor + visita al viñedo Viña TX | https://www.civitatis.com/es/santiago-queretaro/excursion-mina-redentor-vina-tx/ | 1,500 | 10 h | sin valorar | Museo Regional | **Sí**: Viña TX y 1 h libre en Tequis |
| Tour por la Sierra Gorda | https://www.civitatis.com/es/santiago-queretaro/tour-sierra-gorda/ | 3,200 | 11 h | 10 (9), 136 viajeros | Hoteles del centro o Independencia 64C | No. Mirador Cuatro Palos, Pinal de Amoles, Puente de Dios, cascada de Chuveje. **No va a Jalpan, a Xilitla ni a las misiones** |
| Excursión a las Grutas de Tolantongo | https://www.civitatis.com/es/santiago-queretaro/excursion-grutas-tolantongo/ | 2,231.55 (5 % menos de 2,349) | 14 h | 10 (1), 31 viajeros | Recogida en el hotel | No. Operador: Vivan Los Viajes by Fraveo (según el FAQ, de acuerdo con un resumen de búsqueda) |
| Excursión por los pueblos de la independencia mexicana | https://www.civitatis.com/es/santiago-queretaro/excursion-pueblos-independencia-mexicana/ | 1,650 | 8–10 h | 9.0 (8) | Independencia 64C | No. Dolores Hidalgo, Atotonilco y **San Miguel de Allende** |
| Excursión a San Joaquín, Cadereyta de Montes y Toluquilla | https://www.civitatis.com/es/santiago-queretaro/excursion-san-joaquin-cadereyta-montes-toluquilla/ | 1,799 | 12 h | 10 (1) | Recogida en hoteles del centro | No. Museo minero, Gruta de los Herrera, Toluquilla, **Cadereyta** |
| Tour en quad por San Joaquín + Gruta Los Herrera | https://www.civitatis.com/es/santiago-queretaro/quad-san-joaquin-gruta-herrera/ | 2,500 | 11 h | sin valorar | — | No |

En Civitatis **no se encontró** nada a El Géiser, a la ciudad de Guanajuato ni a Xilitla desde Querétaro.

### Desde la CDMX

| Actividad | URL | Precio | Duración | Calif. | ¿Pasa por Tequis? |
|---|---|---|---|---|---|
| Excursión a Bernal y Tequisquiapan (en inglés: "Bernal & Tequisquiapan day trip") | https://www.civitatis.com/es/ciudad-de-mexico/excursion-bernal-tequisquiapan/ (en inglés: https://www.civitatis.com/en/mexico-city/bernal-tequisquiapan-day-trip) | 2,500 en la página en español; 2,250 en la de inglés (mismo día) | 10 h | 9.5 (16), 148 viajeros | **Sí**: tiempo libre en Tequis para pasear y comprar artesanías; la ficha no dice cuánto. Sale del Sheraton María Isabel a las 7:40 y vuelve hacia las 18:00. Solo conductor en español, sin guía. Comida no incluida |
| Freixenet Winery & Wine Tasting + Cheese tasting in Cava Bocanegra | https://www.civitatis.com/en/mexico-city/day-trip-bernal-wine-tasting/ | 1,750 | 15 h | 9.2 (5), 158 viajeros | **Sí, unas 1.5 h libres**, más Cava Bocanegra y Freixenet. **El itinerario no tiene parada en Bernal** aunque la URL lo diga. Cancelación: 50 % con 24 h. No se encontró la versión en español |

---

## 3. Viator

### ¿Paga por transferencia a México?

Fuente: https://partnerresources.viator.com/?p=209
- "We only payout through bank transfers or via PayPal". No pagan con cheque.
- **Banco:** pago mensual, en la primera semana del mes, por los viajes del mes anterior. Mínimo **$50 USD**; abajo de eso se acumula.
- **PayPal:** semanal, sin mínimo.
- Para el banco piden "bank name, routing/SWIFT/IBAN number, account number, and account holder name", y el país y la moneda en que quieres el pago.
- **No dice qué países acepta. No menciona México ni la CLABE.**

Respuesta: hay transferencia bancaria (con SWIFT), pero **no se encontró confirmación de que funcione con un banco de México**. Solo se sabría en la sección Finance de la cuenta o preguntando a soporte. Comisión: 8 % y 30 días, según la investigación del 28 nov.

### Productos de Tequis o Bernal que no están en GYG

| Producto (operador) | URL | Precio | Duración | Calif. | Sale de |
|---|---|---|---|---|---|
| Ruta del Vino en Tequisquiapan con Transporte (Cadena Enoturística) | https://www.viator.com/es-ES/tours/Tequisquiapan/VIP-route/d51224-249209P4 | 1,912 | 5–7 h | 4.3 (3) | **Tequis**: Carrizal 9A, Centro; también ofrece recoger. Bernal 1.5 h, Viñedos Azteca, Tequis 1 h |
| Ruta arte, queso y vino (Cadena Enoturística) | https://www.viator.com/es-ES/tours/Tequisquiapan/Magical-Nature/d51224-249209P5 | 2,113 | 6–7 h | 5.0 (4) | **Tequis**: Carrizal 4, Centro. Bernal, Freixenet, Viñedos Azteca, Tequis |
| Climb the Historic Via Ferrata at Peña de Bernal (SouthernXposure) | https://www.viator.com/es-ES/tours/Queretaro/Climb-the-historic-Via-Ferrata-when-visiting-Pena-de-Bernal/d26155-235457P3 | 6,439 **por grupo** | 6 h | sin opiniones | **Bernal**: C. Corregidora 47 |
| Escalada de varios largos o de un solo largo en la Peña de Bernal (SouthernXposure) | https://www.viator.com/es-ES/tours/Queretaro/Climbing-Adventure-at-Pena-de-Bernal/d26155-235457P1 | 8,049 **por grupo** | 8 h | 5.0 (1) | **Bernal**: C. Corregidora 67 |
| Tour privado: La Magia de la Navidad en Bernal | https://www.viator.com/es-ES/tours/Queretaro/Magic-Christmas-Tour-in-Bernal/d26155-198517P16 | 12,362 | 3 h | 5.0 (2) | Bernal (Jardín del Arte, Capilla de las Ánimas, templo, Peña) |

- **Globo:** "globo Tequisquiapan" en Viator solo da Teotihuacán. No hay globo en Tequis ni en Bernal.
- Viator tiene además unos 15 tours de queso y vino o de Bernal **desde Querétaro, San Miguel o la CDMX**. No se listan aquí: no salen de Tequis y GYG ya cubre ese tipo de tour.

---

## 4. Yumping (globo)

Fuentes:
- https://www.yumping.com/es-MX/afiliados/escritores-de-viajes
- https://www.yumping.com/afiliados/acuerdo-de-asociacion
- https://www.yumping.com/es-MX/afiliados/contacto

**Comisión real: no se encontró.**
- La página pública solo dice "una comisión de hasta el 10 %".
- El acuerdo (cl. 6.1) dice que la comisión "se acordará por escrito en un acuerdo por separado".

**Cómo paga a México: no se encontró.**
- Cl. 6.3: autofactura el día 5 de cada mes. Abajo de "$50" pueden aplazar el pago, sin decir en qué moneda.
- Cl. 6.4: "Los pagos se transferirán a la cuenta del Socio registrada en Yumping". No dice si es banco o PayPal, ni qué países acepta.
- Impuestos a cargo del afiliado, con inversión del sujeto pasivo (cl. 6.8). Ley alemana (cl. 13.6). Empresa: Yumping Adventure, S.L., Madrid (NIF ESB-65584286).
- La cookie no tiene duración publicada.

No se encontró a Yumping en ninguna red (Awin, Tradedoubler, Webgains, TradeTracker). Solo tiene programa directo.

**Para saber la tasa hay que registrarse** (https://www.yumping.com/es-MX/afiliados/registrate) **o escribirles.** No se hizo: el encargo prohíbe registrarse y contactar.

Dato extra: Yumping vende "Tour to vineyards and tram in Tequisquiapan, 5 hours", de **Cadena Enoturística**, con un recorrido en tranvía en Tequis incluido. La página en inglés lo muestra "desde $1450", sin aclarar la moneda; salidas a las 9:00 y a las 11:00. https://www.yumping.com/en/deals/winery-tours/queretaro/tour-to-vineyards-and-tram-in-tequisquiapan-5-hours--o65013

---

## 5. Tranvía turístico de Tequisquiapan

**Quién lo opera.** La página de Facebook **"Tranvia Tequisquiapan"** (https://www.facebook.com/TRAM43/; el tranvía se llama **Tram 43**).
- Está registrada como "Agencia de turismo", con 366 seguidores y 3 opiniones.
- Dirección: Calle Juárez Oriente, Tequisquiapan. Teléfono y WhatsApp: 414 219 6059.
- La página no dice qué empresa es.

**Horario** (publicación del 31 oct 2026):
- Salida: Jardín del Arte.
- Días: viernes a domingo.
- Salidas: 12:00, 14:00, 16:00 y 18:00.
- Duración: "1 hora y 30 minutos aprox". Es guiado y acepta mascotas.
- Un buscador resumió otro texto de ellos: recorre "la zona este–norte" de Tequis con paradas en una vinícola y una quesería **(terceros, no lo vi en la página)**.

**Precio:** no se encontró. La publicación no lo dice.

**¿Vende en línea?** No.
- La publicación dice "Boletos disponibles en el lugar de salida" y pide reservar por WhatsApp (wa.me/+524142196059).
- No tiene web ni carrito de compra, y no se encontró en GYG, Civitatis ni Viator.
- Solo va dentro de paquetes de Yumping (sección 4).
- Para enlazarlo haría falta un **trato directo** (plan, 3.7).

**Otros datos (terceros, no confirmados):**
- Zonaturística (https://www.zonaturistica.com/que-hacer-en/queretaro/tequisquiapan/tranvia-turistico): "Miércoles a Domingo, cada hora de 11 a 17 hrs". Tarifas "reportadas por usuarios" de 30 MXN adulto y 17 MXN niño. Teléfono 414-273-0295. No dice quién lo opera ni cuándo se actualizó. Puede ser otro tranvía o un dato viejo.
- tequisquiapan.com.mx (https://www.tequisquiapan.com.mx/catalogo.php?id=80) tiene una ficha "Tranvia Turístico" sin horario ni precio, con el teléfono 414 226 3295.

---

## Para cargar en `affiliate_links`

URL sin parámetros de afiliado (el panel los agrega con `AFFILIATE_<PLATAFORMA>`). Las de GYG van sin `/es-es`, como las que ya están en la base.

| Clave | Plataforma | URL | Nota |
|---|---|---|---|
| `gyg-cdmx-queretaro-vino` *(ya existe: actualizar la nota)* | getyourguide | https://www.getyourguide.com/ciudad-de-mexico-l194/queretaro-excursion-de-1-dia-con-vino-y-queso-t759932/ | Desde la CDMX, privado. Según el itinerario, 1 h en Tequis y luego Bernal. 3,390 MXN, 5.0 (3) el 29 nov 2026 |
| `gyg-cdmx-bernal-tequis` | getyourguide | https://www.getyourguide.com/ciudad-de-mexico-l194/las-maravillas-de-queretaro-tour-privado-desde-ciudad-de-mexico-t188307/ | **El mejor desde la CDMX**: Bernal 3 h y Tequis 2 h. 3,774 MXN, 4.9 (9) |
| `gyg-cdmx-tequis-vino-queso` | getyourguide | https://www.getyourguide.com/queretaro-l1170/queretaro-en-vino-y-queso-descubre-tequisquiapan-y-su-ruta-del-sabor-t929559/ | Sale del Ángel de la Independencia y va a Tequis (viñedos y queserías). 2,664 MXN, 5 (1) |
| `gyg-qro-queso-vino-tequis-bernal` | getyourguide | https://www.getyourguide.com/queretaro-l1170/queretaro-ruta-del-queso-y-el-vino-con-visita-a-tequis-y-bernal-t569419/ | **El más vendido**: desde Querétaro, 2 h en Tequis, Freixenet y Bernal. 1,300 MXN, 4.7 (151) |
| `gyg-qro-queso-vino-dia` | getyourguide | https://www.getyourguide.com/tequisquiapan-l176257/queretaro-tour-de-queso-y-vino-en-un-dia-t640458/ | Desde Querétaro: Tequis 1.5 h, Viña Tx, Freixenet, Bernal. 1,300 MXN, 4.8 (76) |
| `gyg-qro-bernal-tequis-vino` | getyourguide | https://www.getyourguide.com/queretaro-l1170/queretaro-viaje-a-bernal-y-tequisquiapan-con-vino-y-queso-t608973/ | Desde Querétaro: Bernal, Donato, Bocanegra, Tequis 1.5 h. 1,800 MXN, 4.8 (36) |
| `gyg-qro-haciendas-vinedos` | getyourguide | https://www.getyourguide.com/estado-de-queretaro-l1169/hacienda-vinedos-y-pueblos-magicos-t393038/ | Desde Querétaro: Bernal, Tequis, Vinos del Marqués, Hacienda Atongo. 2,250 MXN, 4.5 (55) |
| `gyg-qro-amealco-tequis-bernal` | getyourguide | https://www.getyourguide.com/estado-de-queretaro-l1169/excursion-a-amealco-tequisquiapan-y-bernal-t524015/ | Desde Querétaro, tres pueblos mágicos en un día. 2,195 MXN, 4.6 (9) |
| `gyg-qro-bernal-freixenet` | getyourguide | https://www.getyourguide.com/queretaro-l1170/queretaro-pena-de-bernal-y-cavas-freixenet-t1102358/ | Desde Querétaro, **no pasa por Tequis**: solo para la página de Bernal. 1,099 MXN, 4.4 (30) |
| `gyg-qro-san-miguel` | getyourguide | https://www.getyourguide.com/queretaro-l1170/desde-queretaro-san-miguel-de-allende-dolores-y-atotonilco-t606853/ | Desde Querétaro: San Miguel, Dolores y Atotonilco. 1,650 MXN, 4.7 (23) |
| `gyg-qro-tolantongo` | getyourguide | https://www.getyourguide.com/queretaro-l1170/desde-queretaro-grutas-de-tolantongo-t530388/ | Desde Querétaro, 12 h. 3,350 MXN, 4.6 (22) |
| `gyg-qro-amealco-lele` | getyourguide | https://www.getyourguide.com/amealco-l193392/amealco-ruta-de-las-munecas-lele-t1106200/ | Amealco y la comunidad otomí de San Ildefonso, 9 h. 1,800 MXN, 5 (5) |
| `gyg-tequis-minas-opalo` | getyourguide | https://www.getyourguide.com/la-trinidad-queretaro-l217665/te-gusta-la-aventura-visita-las-minas-de-opalo-el-pilon-t827433/ | Mina de ópalo en La Trinidad (Tequis), se llega por cuenta propia. 200 MXN, 5 (1) |
| `civitatis-tequis-vinedos` | civitatis | https://www.civitatis.com/es/tequisquiapan/tour-vinedos-tequisquiapan/ | Sale de Tequis (Vista Hermosa): Azteca, San Patricio, Bocanegra. 2,886 MXN, 10 (1) |
| `civitatis-tequis-bernal-freixenet` | civitatis | https://www.civitatis.com/es/tequisquiapan/excursion-bernal-cadereyta-bodega-freixenet/ | **Bernal desde Tequis**: Bernal, Freixenet, Cadereyta. 2,480 MXN, 8.0 (1) |
| `civitatis-tequis-cerveza-vino` | civitatis | https://www.civitatis.com/es/tequisquiapan/tour-cerveza-vino-tequisquiapan/ | Sale de Tequis: viñedo, cervecería y tasting room. 2,197 MXN, sin opiniones |
| `civitatis-tequis-nocturno` | civitatis | https://www.civitatis.com/es/tequisquiapan/tour-gastronomico-nocturno/ | Sale de Tequis: chocolate, cerveza y cena. 2,332 MXN, sin opiniones |
| `civitatis-tequis-free-tour` | civitatis | https://www.civitatis.com/es/tequisquiapan/free-tour-tequisquiapan/ | Free tour por el centro; paga €1 por asistente |
| `civitatis-bernal-vino` | civitatis | https://www.civitatis.com/es/bernal/tour-bernal-degustacion-vino/ | Empieza en Bernal (Juan Aldama 5): viñedo, quesos y Peña. 1,600 MXN, 9.3 (6) |
| `civitatis-qro-vino-queso` | civitatis | https://www.civitatis.com/es/santiago-queretaro/tour-vino-queso-queretaro/ | Desde Querétaro: 2 h en Tequis, Freixenet y Bernal. 1,300 MXN, 8.9 (50) |
| `civitatis-qro-amealco-tequis-bernal` | civitatis | https://www.civitatis.com/es/santiago-queretaro/excursion-amealco-tequisquiapan-bernal/ | Desde Querétaro, tres pueblos. 2,100 MXN, 8.8 (12) |
| `civitatis-qro-sierra-gorda` | civitatis | https://www.civitatis.com/es/santiago-queretaro/tour-sierra-gorda/ | Desde Querétaro: Pinal de Amoles y Puente de Dios (no va a Jalpan ni a Xilitla). 3,200 MXN, 10 (9) |
| `civitatis-qro-tolantongo` | civitatis | https://www.civitatis.com/es/santiago-queretaro/excursion-grutas-tolantongo/ | Desde Querétaro, recogida en el hotel, 14 h. 2,232 MXN, 10 (1) |
| `civitatis-qro-independencia` | civitatis | https://www.civitatis.com/es/santiago-queretaro/excursion-pueblos-independencia-mexicana/ | Desde Querétaro: San Miguel, Dolores y Atotonilco. 1,650 MXN, 9.0 (8) |
| `civitatis-qro-cadereyta-toluquilla` | civitatis | https://www.civitatis.com/es/santiago-queretaro/excursion-san-joaquin-cadereyta-montes-toluquilla/ | Desde Querétaro: San Joaquín, Toluquilla, Cadereyta. 1,799 MXN, 10 (1) |
| `civitatis-cdmx-bernal-tequis` | civitatis | https://www.civitatis.com/es/ciudad-de-mexico/excursion-bernal-tequisquiapan/ | Desde la CDMX: Bernal y Tequis, 10 h. 2,500 MXN, 9.5 (16) |

Ya están en la base y siguen bien: `gyg-tequis` (la página de Tequis sigue con 14 resultados), `civitatis-tequis` (6 actividades) y `civitatis-globo` (2,799 MXN, 8.4 con 5 opiniones).

**Antes de publicar:**
- Los tours con vino van solo con GYG y Civitatis, nunca con Booking.
- Varios productos tienen 0 o 1 opinión. Según la regla del plan ("No recomendar operadores sin reseñas suficientes"), en la página conviene poner primero los que tienen más opiniones: t569419, t640458, t393038, t608973, t188307, t530388 y t606853 en GYG, y vino y queso, Sierra Gorda, Amealco–Tequis–Bernal y la excursión desde la CDMX en Civitatis.
- Los de Civitatis no generan comisión hasta que aprueben la solicitud.
