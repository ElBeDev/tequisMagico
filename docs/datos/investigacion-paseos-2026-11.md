# Investigación: destinos de paseo desde Tequisquiapan

Consultado el 29 de noviembre de 2026. Es la base de la página "Distancias desde Tequisquiapan" (punto 2 de la propuesta en [`../web/busquedas-transporte-2026-11.md`](../web/busquedas-transporte-2026-11.md), grupo 5 de búsquedas).

Marcas:
- **[FRÁGIL]**: precio, horario o estado que cambia. Redactar con fecha ("en 2026 costaba…").
- **(terceros)**: blog, agregador (Rome2Rio, Busbud, CheckMyBus) o directorio. Sirve de pista, no de prueba.
- **[CONFLICTO]**: las fuentes no coinciden.

**Aquí no hay distancias ni tiempos.** Se calculan aparte con OSRM a partir de las coordenadas. Las coordenadas están también en [`destinos-coords-2026-11.json`](destinos-coords-2026-11.json) (mismo `key` que esta tabla).

---

## Avisos antes de redactar

1. **El Géiser (Tecozautla) está cerrado.** Cerró a fines de septiembre o principios de octubre de 2026, sin fecha de reapertura. El 1 de noviembre seguía cerrado. Ver la nota del destino. No lo pongas como paseo recomendado sin avisar.
2. **Hay muy pocas rutas de autobús directas desde Tequis.** Confirmadas: Querétaro (Flecha Azul, Flecha Amarilla, ETN), San Juan del Río (QroVan, ETN), Ezequiel Montes (QroVan), CDMX (ETN) y Guadalajara (ETN). Para todo lo demás se cambia de autobús en San Juan del Río, Querétaro o Ezequiel Montes. Los horarios de las líneas de segunda clase no se publican; casi todo lo que hay son agregadores (terceros).
3. **Primera Plus (grupo Flecha Amarilla) lista Tequisquiapan, Cadereyta, Ezequiel Montes, Pinal de Amoles, Jalpan de Serra y Xilitla entre sus destinos** ([primeraplus.com.mx/destinos](https://www.primeraplus.com.mx/es-MX/destinos)). Eso no prueba que haya una corrida directa desde Tequis a esos pueblos: el buscador de rutas pide sesión.
4. **Coordenadas:** todas salen de OpenStreetMap (Nominatim), salvo la terminal de Tequis (mapa de Primera Plus). La mayoría es la plaza principal o la iglesia principal. Donde OSM solo tenía el punto del pueblo, se usó ese punto, y la tabla lo dice. El origen para calcular sigue siendo la Plaza Miguel Hidalgo, como en la guía `alrededores`.

---

## Tabla

"Transporte público desde Tequis": **Directo** = hay ruta confirmada sin transbordo; **Transbordo** = se llega cambiando de autobús (dónde, entre paréntesis); **No se encontró** = no hay fuente.

| key | Destino | Estado | lat | lng | Punto (fuente: OSM) | Transporte público desde Tequis |
|---|---|---|---|---|---|---|
| `tequisquiapan` | Tequisquiapan (referencia) | Qro. | 20.5234 | -99.8916 | Parroquia de Santa María de la Asunción, [node 4190907630](https://www.openstreetmap.org/node/4190907630) | — |
| `tequisquiapan-terminal` | Central de autobuses de Tequis | Qro. | 20.5196 | -99.8948 | Mapa de [Primera Plus](https://www.primeraplus.com.mx/es-MX/destinos/tequisquiapan) | — |
| `bernal` | Peña de Bernal | Qro. | 20.7410 | -99.9410 | Templo de San Sebastián, [node 8336528617](https://www.openstreetmap.org/node/8336528617) | Transbordo (Ezequiel Montes) |
| `ezequiel-montes` | Ezequiel Montes | Qro. | 20.6661 | -99.8981 | Jardín Adolfo López Mateos, [way 550952465](https://www.openstreetmap.org/way/550952465) | Directo (QroVan) |
| `la-redonda` | Viñedos La Redonda | Qro. | 20.6366 | -99.9019 | Polígono del viñedo, [way 298693387](https://www.openstreetmap.org/way/298693387) | No se encontró |
| `freixenet` | Finca Sala Vivé by Freixenet | Qro. | 20.6973 | -99.8776 | [node 4332403990](https://www.openstreetmap.org/node/4332403990) | No se encontró |
| `san-juan-del-rio` | San Juan del Río | Qro. | 20.3888 | -99.9964 | Plaza Independencia, [way 1549162460](https://www.openstreetmap.org/way/1549162460) | Directo (QroVan, ETN) |
| `cadereyta` | Cadereyta de Montes | Qro. | 20.6948 | -99.8150 | Jardín Principal, [way 550951858](https://www.openstreetmap.org/way/550951858) | Probable directo (terceros) |
| `quinta-schmoll` | Quinta Fernando Schmoll | Qro. | 20.6920 | -99.8107 | [node 4810656326](https://www.openstreetmap.org/node/4810656326) | Como Cadereyta |
| `jardin-botanico-cadereyta` | Jardín Botánico Regional de Cadereyta | Qro. | 20.6839 | -99.8024 | [way 260194145](https://www.openstreetmap.org/way/260194145) | Como Cadereyta |
| `tzibanza` | Isla Tzibanzá | Qro. | 20.6079 | -99.6047 | El islote, [way 224269122](https://www.openstreetmap.org/way/224269122) | No se encontró |
| `presa-zimapan` | Presa Zimapán (cortina) | Qro./Hgo. | 20.6635 | -99.5013 | [way 1211482369](https://www.openstreetmap.org/way/1211482369) | No se encontró |
| `colon` | Colón | Qro. | 20.7872 | -100.0455 | Iglesia de San Francisco de Asís, [node 3702197143](https://www.openstreetmap.org/node/3702197143) | Transbordo (Querétaro o San Juan del Río) |
| `soriano` | Basílica de Soriano | Qro. | 20.7794 | -100.0525 | [way 368018475](https://www.openstreetmap.org/way/368018475) | Transbordo (San Juan del Río o Querétaro) |
| `amealco` | Amealco de Bonfil | Qro. | 20.1859 | -100.1441 | Jardín Hidalgo, [way 1314078316](https://www.openstreetmap.org/way/1314078316) | Transbordo (San Juan del Río) |
| `queretaro` | Santiago de Querétaro | Qro. | 20.5930 | -100.3896 | Plaza de Armas, [way 586150290](https://www.openstreetmap.org/way/586150290) | Directo (Flecha Azul, Flecha Amarilla, ETN) |
| `juriquilla` | Juriquilla | Qro. | 20.7126 | -100.4584 | Centro de la localidad, [relation 4062439](https://www.openstreetmap.org/relation/4062439) | Transbordo (Querétaro); línea no se encontró |
| `san-joaquin` | San Joaquín | Qro. | 20.9161 | -99.5660 | Parroquia de San Joaquín, [way 1083256774](https://www.openstreetmap.org/way/1083256774) | Transbordo (Querétaro o Cadereyta) |
| `penamiller` | Peñamiller | Qro. | 21.0537 | -99.8141 | Templo, calle Niños Héroes, [node 2150778126](https://www.openstreetmap.org/node/2150778126) | Transbordo (Querétaro) |
| `canon-del-paraiso` | Cañón del Paraíso | Qro. | 21.0210 | -99.6997 | [node 4792567034](https://www.openstreetmap.org/node/4792567034) | No se encontró |
| `pinal-de-amoles` | Pinal de Amoles | Qro. | 21.1346 | -99.6253 | Parroquia de San José, [way 1080863785](https://www.openstreetmap.org/way/1080863785) | Transbordo (San Juan del Río, Ezequiel Montes o Cadereyta) |
| `jalpan` | Jalpan de Serra | Qro. | 21.2168 | -99.4739 | Misión de Santiago, [way 203390656](https://www.openstreetmap.org/way/203390656) | Transbordo (San Juan del Río o Cadereyta) |
| `xilitla` | Xilitla | SLP | 21.3865 | -98.9920 | Punto del pueblo, [node 1703068009](https://www.openstreetmap.org/node/1703068009) | No se encontró ruta; Primera Plus vende a Xilitla |
| `las-pozas` | Las Pozas | SLP | 21.3965 | -98.9967 | [node 1703101156](https://www.openstreetmap.org/node/1703101156) | Como Xilitla |
| `san-miguel-de-allende` | San Miguel de Allende | Gto. | 20.9142 | -100.7438 | Jardín Allende, [way 174712146](https://www.openstreetmap.org/way/174712146) | Transbordo (Querétaro) |
| `atotonilco` | Santuario de Atotonilco | Gto. | 21.0046 | -100.7933 | [way 203400664](https://www.openstreetmap.org/way/203400664) | Transbordo (Querétaro y San Miguel) |
| `tolantongo` | Grutas de Tolantongo | Hgo. | 20.6423 | -98.9919 | Caseta de cobro de la entrada, [node 4983982666](https://www.openstreetmap.org/node/4983982666) | Transbordo (Querétaro o San Juan del Río → Ixmiquilpan → camioneta) |
| `el-geiser` | El Géiser — **CERRADO** | Hgo. | 20.5775 | -99.6933 | [node 4565358765](https://www.openstreetmap.org/node/4565358765) | Transbordo (terceros) |
| `tecozautla` | Tecozautla | Hgo. | 20.5341 | -99.6332 | Parroquia de Santiago Apóstol, [way 1079106758](https://www.openstreetmap.org/way/1079106758) | Transbordo (terceros) |
| `huichapan` | Huichapan | Hgo. | 20.3752 | -99.6506 | Jardín Ignacio Zaragoza, [way 326253039](https://www.openstreetmap.org/way/326253039) | Transbordo (San Juan del Río, terceros) |
| `ixmiquilpan` | Ixmiquilpan | Hgo. | 20.4841 | -99.2187 | Jardín principal, [way 627075967](https://www.openstreetmap.org/way/627075967) | Transbordo (Querétaro o San Juan del Río, terceros) |
| `zimapan` | Zimapán | Hgo. | 20.7377 | -99.3828 | Jardín Principal, [way 303410804](https://www.openstreetmap.org/way/303410804) | Transbordo (Querétaro) |
| `huasca` | Huasca de Ocampo | Hgo. | 20.2028 | -98.5758 | Punto del pueblo, [node 459393086](https://www.openstreetmap.org/node/459393086) | Transbordo (CDMX o Pachuca); no hay ruta desde Tequis |
| `pachuca` | Pachuca | Hgo. | 20.1276 | -98.7318 | Reloj Monumental, [way 207202263](https://www.openstreetmap.org/way/207202263) | No se encontró |
| `guanajuato` | Guanajuato | Gto. | 21.0159 | -101.2528 | Jardín de la Unión, [way 27356583](https://www.openstreetmap.org/way/27356583) | Transbordo (Querétaro) |
| `mineral-de-pozos` | Mineral de Pozos | Gto. | 21.2234 | -100.4937 | Jardín Principal, [way 688917282](https://www.openstreetmap.org/way/688917282) | Transbordo (Querétaro y San Luis de la Paz) |
| `dolores-hidalgo` | Dolores Hidalgo | Gto. | 21.1574 | -100.9349 | Kiosco del Jardín Principal, [node 5319702262](https://www.openstreetmap.org/node/5319702262) | Transbordo (Querétaro) |
| `toluca` | Toluca | Edomex | 19.2925 | -99.6565 | Plaza de los Mártires, [relation 4851677](https://www.openstreetmap.org/relation/4851677) | No se encontró |
| `cdmx-zocalo` | Ciudad de México (Zócalo) | CDMX | 19.4326 | -99.1332 | [relation 19430125](https://www.openstreetmap.org/relation/19430125) | Directo a la Central del Norte (ETN) |
| `cdmx-central-norte` | CDMX, Central del Norte | CDMX | 19.4793 | -99.1393 | [way 32455081](https://www.openstreetmap.org/way/32455081) | Directo (ETN) |
| `guadalajara` | Guadalajara | Jal. | 20.6762 | -103.3472 | Plaza de Armas, [relation 11634834](https://www.openstreetmap.org/relation/11634834) | Directo (ETN) |
| `leon` | León | Gto. | 21.1229 | -101.6831 | Plaza Fundadores, [way 468830274](https://www.openstreetmap.org/way/468830274) | No investigado (lejos) |
| `morelia` | Morelia | Mich. | 19.7023 | -101.1937 | Plaza de Armas, [way 159971248](https://www.openstreetmap.org/way/159971248) | No investigado (lejos) |
| `puebla` | Puebla | Pue. | 19.0437 | -98.1981 | Zócalo, [way 528509571](https://www.openstreetmap.org/way/528509571) | No investigado (lejos) |
| `monterrey` | Monterrey | N.L. | 25.6708 | -100.3092 | Macroplaza, [relation 17418332](https://www.openstreetmap.org/relation/17418332) | No investigado (lejos) |
| `san-luis-potosi` | San Luis Potosí | SLP | 22.1517 | -100.9764 | Plaza de Armas, [way 1366343609](https://www.openstreetmap.org/way/1366343609) | No investigado (lejos) |
| `aguascalientes` | Aguascalientes | Ags. | 21.8807 | -102.2959 | Plaza de la Patria, [way 418583784](https://www.openstreetmap.org/way/418583784) | No investigado (lejos) |

---

## Notas por destino

### Destinos de la guía `alrededores`
Qué son y sus fuentes ya están en la guía (`web/lib/guides.ts`, `slug: 'alrededores'`). Aquí solo va lo nuevo: punto de llegada y transporte.

- **Peña de Bernal.** Punto: el Templo de San Sebastián, en el centro del pueblo. Sin auto: QroVan de Tequis a Ezequiel Montes (cada 5 a 10 min, unos $20, unos 30 min [FRÁGIL], [adn40, 9-sep-2026](https://www.adn40.mx/mexico/2026-09-09/el-balneario-de-tequisquiapan-queretaro-con-descuento-inapam-al-que-llegas-en-autobus-por-60-en-septiembre-2026-rutas-y-transporte-publico/)), y otra de Ezequiel Montes a Bernal (unos 20 min, $19 [FRÁGIL], [chipviajero, mar-2025](https://chipviajero.com/como-llegar-a-pena-de-bernal-queretaro-mexico/) (terceros)). "No hay un bus directo de Bernal a Tequisquiapan" (misma fuente). Detalle en [`investigacion-transporte-2026-11.md`](investigacion-transporte-2026-11.md) §4.
- **Ezequiel Montes.** Punto: Jardín Adolfo López Mateos. OSM no tiene la parroquia de San Sebastián Mártir con nombre; el jardín está a unos pasos del templo de La Divina Providencia ([node 7747219986](https://www.openstreetmap.org/node/7747219986)). Sin auto: QroVan directa (ver Bernal). La ruta se anunció en dic-2024 con 16 unidades ([Plaza de Armas, 18-dic-2024](https://plazadearmas.com.mx/abriran-ruta-ezequiel-montes-tequisquiapan-con-16-unidades)).
- **Viñedos La Redonda.** Punto: el centro del polígono del viñedo en OSM (va de lat 20.6349 a 20.6399 y de lng -99.9076 a -99.9000). El lado este del polígono da a la carretera. Dirección: "Carr. San Juan del Río a Ezequiel Montes km 33.5", tel. 441 277 0919 ([queretaro.travel – La Redonda](https://queretaro.travel/fichas/vinedos-la-redonda/?lang=en)). Si OSRM pega el punto a un camino interno, usar un punto sobre la carretera en ese tramo. Sin auto: no se encontró si la QroVan Tequis–Ezequiel Montes para ahí.
- **Finca Sala Vivé by Freixenet.** Punto: el nodo de OSM "Finca Sala Vive Freixenet", sobre el Libramiento Ezequiel Montes Norte. Dirección publicada: "Carr. San Juan del Río – Cadereyta km 40.5, Ezequiel Montes" ([queretaro.travel – Finca Sala Vivé](https://queretaro.travel/fichas/finca-sala-vive-by-freixenet/?lang=en); [Zonaturística](https://www.zonaturistica.com/que-hacer-en/queretaro/ezequiel-montes/finca-sala-vive-by-freixenet-mexico) (terceros)). Sin auto: no se encontró.
- **San Juan del Río.** Punto: Plaza Independencia, junto a "La parroquia" ([way 556911808](https://www.openstreetmap.org/way/556911808)). Sin auto: directo. QroVan por la federal 120, $20 en 2023 [FRÁGIL] ([Plaza de Armas, 9-feb-2023](https://plazadearmas.com.mx/arranca-el-transporte-intermunicipal-ameq)), y ETN, 40 min ([etn.com.mx](https://etn.com.mx/english/bus-tickets/tequisquiapan.html)).
- **Cadereyta de Montes** (con la Quinta Schmoll y el Jardín Botánico). Punto: Jardín Principal, junto a la parroquia de San Pedro y San Pablo ([way 260194167](https://www.openstreetmap.org/way/260194167)). Sin auto: Wikivoyage dice que de la terminal de Tequis salen autobuses a "Mexico City, Querétaro, and Cadereyta" ([Wikivoyage](https://en.wikivoyage.org/wiki/Tequisquiapan)) (terceros). Primera Plus lista Cadereyta como destino. No se encontró horario.
- **Colón y Soriano.** Punto de Colón: Iglesia de San Francisco de Asís, en el centro. Soriano: la basílica. Sin auto: no se encontró ruta directa desde Tequis. Según queretaro.travel, Flecha Azul va de la TAQ (Querétaro) a Colón y Flecha Amarilla llega a Colón y a Soriano; también aparece "Soriano" entre los destinos desde San Juan del Río ([queretaro.travel – Enjoying Querétaro by bus](https://queretaro.travel/lugares/enjoying-queretaro-by-bus/?lang=en)). La página no tiene fecha.
- **Amealco.** Punto: Jardín Hidalgo. Sin auto: transbordo en San Juan del Río; queretaro.travel pone Amealco entre los destinos desde San Juan del Río (misma página). Primera Plus lista Amealco.
- **Querétaro.** Punto: Plaza de Armas. Sin auto: directo, Flecha Azul y Flecha Amarilla a la TAQ y ETN. Unos $60 y 1 h–1 h 15 min [FRÁGIL] ([adn40, 9-sep-2026](https://www.adn40.mx/mexico/2026-09-09/el-balneario-de-tequisquiapan-queretaro-con-descuento-inapam-al-que-llegas-en-autobus-por-60-en-septiembre-2026-rutas-y-transporte-publico/)).
- **San Joaquín.** Punto: Parroquia de San Joaquín. Sin auto: Flecha Amarilla y Flecha Azul llegan a San Joaquín desde la TAQ, y la página menciona un "entronque San Joaquín" para transbordos desde Cadereyta y Jalpan ([queretaro.travel](https://queretaro.travel/lugares/enjoying-queretaro-by-bus/?lang=en)). Desde Tequis no se encontró corrida directa. Ranas sigue cerrada desde el 10-oct-2025 según la guía (INAH) [FRÁGIL].
- **Peñamiller y Cañón del Paraíso.** Punto: templo del centro de Peñamiller (sin nombre en OSM, calle Niños Héroes). El Cañón del Paraíso tiene su propio nodo en OSM. Sin auto: Flecha Azul sale de la TAQ a Peñamiller y Flecha Amarilla también llega ([queretaro.travel](https://queretaro.travel/lugares/enjoying-queretaro-by-bus/?lang=en)). Al cañón: no se encontró.
- **Pinal de Amoles y Jalpan de Serra.** Puntos: Parroquia de San José (Pinal) y Misión de Santiago (Jalpan). Sin auto: Flecha Amarilla llega a los dos. queretaro.travel lista transbordos a Pinal desde Cadereyta, Ezequiel Montes y San Juan del Río, y a Jalpan desde San Juan del Río y Cadereyta (misma página). Primera Plus vende boletos a los dos. No se encontró una corrida confirmada que salga de Tequis. Rome2Rio da Cadereyta–Pinal en unas 2 h 10 min, 3 veces al día ([Rome2Rio](https://www.rome2rio.com/s/Cdmx/Pinal-de-Amoles)) (terceros) [FRÁGIL].
- **Xilitla y Las Pozas.** Punto: el nodo del pueblo de Xilitla y el nodo del parque de Las Pozas. Sin auto: Primera Plus vende boletos a Xilitla ([primeraplus.com.mx/destinos](https://www.primeraplus.com.mx/es-MX/destinos)); no se encontró desde dónde ni si pasa por Tequis. En 2026 Las Pozas cerraba los martes y pedía reservación (ya en la guía, [laspozasxilitla.org.mx](https://laspozasxilitla.org.mx)) [FRÁGIL].
- **San Miguel de Allende y Atotonilco.** Punto: Jardín Allende, frente a la parroquia, y el Santuario de Jesús Nazareno de Atotonilco. Sin auto: transbordo en Querétaro. ETN vende Querétaro → San Miguel "desde $210 MXN" (en las preguntas frecuentes dice $175 [CONFLICTO], [FRÁGIL]) ([etn.com.mx – San Miguel de Allende](https://etn.com.mx/boletos-autobus/san-miguel-de-allende.html)). A Atotonilco: no se encontró transporte desde San Miguel.

### Destinos nuevos

#### Grutas de Tolantongo (Cardonal, Hidalgo)
- **Qué es:** cuevas y grutas de las que sale agua termal al río Tolantongo, que alimenta pozas cercanas. Lo opera la "Sociedad Cooperativa Ejido de las Grutas de Tolantongo" ([Wikipedia](https://es.wikipedia.org/wiki/Grutas_de_Tolantongo)).
- **Punto:** la caseta de cobro de la entrada (en OSM, "Caseta de Cobro Grutas de Tolantongo").
- **Sitio oficial:** [grutastolantongo.com.mx](https://www.grutastolantongo.com.mx/), que dice ser "la única página oficial" y advierte de sitios falsos.
- **Precio** [FRÁGIL], "actualizados al año 2026" ([costos](https://www.grutastolantongo.com.mx/costos.html)):
  - Entrada: $230 por persona, por día. Incluye Paraíso Escondido y La Gruta.
  - Pagan desde los 5 años. Con INAPAM, 50 % de descuento.
  - Estacionamiento: $50 por auto, por día ("se proporciona espacio, no custodia").
  - "Todos los pagos en el parque son en EFECTIVO".
  - [CONFLICTO] La portada del mismo sitio dice "Entrada General $200 por persona", sin año. adn40 (ene-2026) daba $150 adultos ([adn40](https://www.adn40.mx/tiempo-libre/2026-01-13/hidalgo-2-aguas-termales-por-menos-250-este-domingo/)). Para redactar, mejor la página de costos ($230) con fecha.
- **Horario:** el boleto vale de 7:00 a 20:00 y "no es por 24 hrs" ([costos](https://www.grutastolantongo.com.mx/costos.html)). No se encontró un día de cierre fijo. Una guía dice que en lluvias el parque puede restringir el acceso al río ([Eje Central](https://www.ejecentral.com.mx/nuestro-eje/es-seguro-ir-a-las-grutas-de-tolantongo-en-las-vacaciones-precio-y-guia-completa-para-evitar-un-mal-rato)) (terceros).
- **Transporte público:**
  - Camioneta del parque desde Ixmiquilpan. Sale del "estacionamiento de San Antonio", "al norte del centro de Ixmiquilpan, junto a la Iglesia San Antonio". De lunes a jueves a las 9:30, 11:30, 13:30, 15:30 y 17:30; de viernes a domingo "desde las 09:30 a.m. hasta las 17:30 p.m." ([transporte](https://www.grutastolantongo.com.mx/transporte.html)) [FRÁGIL]. Tarifa: no la publica; Rome2Rio dice ~$70 ([Rome2Rio](https://www.rome2rio.com/s/Cdmx/Grutas-de-Tolantongo)) (terceros).
  - De Tequis a Ixmiquilpan no hay ruta directa. Rome2Rio arma la ruta con un autobús de Querétaro (TAQ, acceso 3) a Ixmiquilpan cada hora, unas 3 h ([Rome2Rio, Morelia → Tolantongo](https://www.rome2rio.com/s/Morelia/Tolantongo)) (terceros). CheckMyBus lista Conexión entre San Juan del Río e Ixmiquilpan, ~2 h ([CheckMyBus](https://www.checkmybus.com/san-juan-del-rio-qo/ixmiquilpan-hg)) (terceros). Ninguna fuente oficial lo confirma.
  - Para redactar: "sin auto es un viaje largo: a Ixmiquilpan cambiando en Querétaro o San Juan del Río, y de ahí la camioneta del parque".

#### El Géiser (Uxdejhé, Tecozautla, Hidalgo) — CERRADO
- **Qué es:** balneario de aguas termales con un géiser, en Uxdejhé, Tecozautla. Dirección: "El Géiser sin número, Uxdejhé, Tecozautla, Hidalgo" ([adn40, 6-ago-2026](https://www.adn40.mx/mexico/2026-08-06/el-geiser-el-balneario-a-3-horas-de-cdmx-con-aguas-termales-de-45-y-descuentos-para-adultos-mayores-del-inapam-cuanto-cuesta-entrar-y-como-llegar/)).
- **Punto:** el nodo "El Geiser" de OSM (water_park), sobre el "E.C. San Juan del Río – Xilitla – Geiser".
- **Estado** [FRÁGIL]:
  - adn40 informó el cierre el 2-oct-2026: cerró sin fecha de regreso; la administración habló de mantenimiento ([adn40, 2-oct-2026](https://www.adn40.mx/tiempo-libre/2026-10-02/el-geiser-de-tecozautla-cierra-que-pasa-con-el-balneario-de-aguas-termales-en-hidalgo/)). El 10 y el 16 de octubre "sigue cerrado" ([adn40, 10-oct](https://www.adn40.mx/mexico/2026-10-10/el-geiser-de-tecozautla-sigue-cerrado-pero-este-balneario-del-mismo-municipio-tiene-aguas-termales-a-37-grados-por-120-pesos-como-llegar-desde-cdmx/); [adn40, 16-oct](https://www.adn40.mx/mexico/2026-10-16/cerro-el-geiser-en-hidalgo-los-balnearios-de-aguas-termales-en-tecozautla-que-siguen-abiertos-y-cuanto-cuesta-entrar-con-inapam/)).
  - Xataka (1-nov-2026): "a más de un mes del cierre". La asociación estatal de balnearios lo atribuye a "una disminución en el flujo del agua y vapor en el géiser"; "esta versión no ha sido confirmada oficialmente". La secretaria de Turismo de Hidalgo anunció una mesa de trabajo con universidades, geólogos y la CFE. No hay fecha de reapertura ([Xataka, 1-nov-2026](https://www.xataka.com.mx/empresas-y-economia/geiser-tacozautla-cumple-mes-cerrado-impacto-se-siente-economia-empresarios-piden-ayuda-al-gobierno)).
  - No es el primer cierre: el 31 de enero de 2026 hubo una suspensión preventiva por protocolos de riesgo sísmico, y reabrió el 1 de febrero ([Escapadah, 5-feb-2026](https://www.escapadah.com/pueblos-magicos/2026/2/5/vuelve-abrir-el-geiser-el-balneario-de-aguas-termales-en-hidalgo-cuanto-cuesta-visitarlo-35789.html)) (terceros).
  - No se encontró ningún aviso de reapertura al 29-nov-2026.
- **Precio antes del cierre** [FRÁGIL / CONFLICTO]: adn40 (ago-2026) cita el sitio oficial: entrada general $220, INAPAM $110, campamento $220; abierto 24 h ([adn40, 6-ago-2026](https://www.adn40.mx/mexico/2026-08-06/el-geiser-el-balneario-a-3-horas-de-cdmx-con-aguas-termales-de-45-y-descuentos-para-adultos-mayores-del-inapam-cuanto-cuesta-entrar-y-como-llegar/)). El sitio [elgeiser.mx](https://www.elgeiser.mx), que adn40 llama oficial, dice ahora $150 general e INSEN $75, no menciona el cierre y declara: "Este sitio no es un sitio oficial del balneario EL GEISER". No usar sus precios. Tels. de reservaciones: 761 733 5253, 761 733 5242.
- **Transporte público** (terceros): elgeiser.mx dice que desde Querétaro se toma Flecha Azul a Tequisquiapan, se cambia a otra línea a Tecozautla y se baja en la desviación antes de Tecozautla, para seguir en combi o taxi. Nombra la línea "Corsarios Rojos", pero ese nombre no apareció en ninguna otra fuente. No confirmado.
- **Alternativas abiertas en Tecozautla** (adn40, 16-oct-2026) [FRÁGIL]: Gandhó ($160, 8:00–18:00), Bosque de las Ánimas ($120, fines de semana y vacaciones) y El Arenal ($200, 8:00–18:00). La misma nota dice que "el balneario Uxdejhé" suspendió el 26-sep-2026 "por causas de fuerza mayor y trabajos de mantenimiento" y que Turismo de Hidalgo revisa una baja en la presión del agua termal. [CONFLICTO] No queda claro si habla de El Géiser (que está en Uxdejhé) o de otro balneario; si es el mismo, esa es la fecha del cierre.

#### Tecozautla (Hidalgo)
- **Qué es:** Pueblo Mágico desde el 26 de septiembre de 2015 ([Wikipedia](https://es.wikipedia.org/wiki/Tecozautla)). Ahí está El Géiser y otros balnearios termales (ver arriba).
- **Punto:** Parroquia de Santiago Apóstol.
- **Transporte:** no se encontró ruta directa desde Tequis confirmada. Ver El Géiser (elgeiser.mx, no oficial). Busbud lista autobuses Huichapan–Tecozautla ([Busbud](https://www.busbud.com/en/bus-tecozautla/c/9g9huc)) (terceros).

#### Huichapan (Hidalgo)
- **Qué es:** Pueblo Mágico desde el 6 de octubre de 2012. En el centro están la Parroquia de San Mateo Apóstol y un Museo de Arqueología e Historia ([Wikipedia](https://es.wikipedia.org/wiki/Huichapan)).
- **Punto:** Jardín Ignacio Zaragoza, junto a la "Iglesia y exconvento de Huichapan" ([way 325638536](https://www.openstreetmap.org/way/325638536)).
- **Transporte** (terceros): Busbud lista Conexión San Juan del Río–Huichapan, ~15 salidas al día, ~1 h ([Busbud](https://busbud.com/en-gb/bus-huichapan-san-juan-del-rio/r/9g95um-9g8gux)). Es decir: QroVan o ETN a San Juan del Río y ahí el autobús a Huichapan. No confirmado en fuente oficial.

#### Ixmiquilpan (Hidalgo)
- **Qué es:** cabecera del Valle del Mezquital. Su ex convento de San Miguel Arcángel (agustinos, hacia 1550) tiene "pinturas murales pintadas hacia 1572 por pintores indígenas sobre modelos europeos"; el turismo gira en torno al convento y los balnearios ([Wikipedia](https://es.wikipedia.org/wiki/Ixmiquilpan)). Es la base para ir a Tolantongo. No es Pueblo Mágico (no aparece en la [lista de Wikipedia](https://es.wikipedia.org/wiki/Pueblos_M%C3%A1gicos)).
- **Punto:** Jardín principal.
- **Transporte:** ver Tolantongo (transbordo en Querétaro o San Juan del Río, terceros).

#### Zimapán, presa Zimapán e isla Tzibanzá
- **Zimapán (Hidalgo):** Pueblo Mágico desde el 11 de octubre de 2018 ([Wikipedia](https://es.wikipedia.org/wiki/Zimap%C3%A1n)). Punto: Jardín Principal. Sin auto: Flecha Azul sale de la TAQ (Querétaro) a "ZIMAPÁN Hidalgo" ([queretaro.travel](https://queretaro.travel/lugares/enjoying-queretaro-by-bus/?lang=en)). Desde Tequis: transbordo en Querétaro. Las Grutas de Xajhá, en Zimapán, estaban cerradas "hasta nuevo aviso" desde junio de 2026 por las lluvias ([Criterio Hidalgo](https://criteriohidalgo.com/noticias/regiones/zimapan-suspenden-el-acceso-a-las-grutas-de-xajha-por-este-motivo)) [FRÁGIL].
- **Presa Zimapán:** presa hidroeléctrica sobre el río Moctezuma, terminada en 1993, de 203 m de alto; su central de 292 MW opera desde 1995 ([Wikipedia](https://en.wikipedia.org/wiki/Zimap%C3%A1n_Dam)). Punto: la cortina en OSM. Sirve como referencia; no es un sitio de visita en sí.
- **Isla Tzibanzá (Cadereyta, Querétaro):** campamento ecoturístico en una isla de la presa, con 12 cabañas. Lo lleva una cooperativa de unos 300 habitantes. Hay que reservar "about a month in advance" ([queretaro.travel – Tzibanzá](https://queretaro.travel/lugares/tzibanza/?lang=en)). Dirección: "La Isla 115, 76547 Tzibantzá, Qro." (misma fuente). Las reservaciones incluyen estacionamiento en el Hotel El Anzuelo y el cruce en lancha ([México Desconocido](https://www.mexicodesconocido.com.mx/tzibanza.html)) (terceros). Precio 2026: $2,050 por persona por noche ([Telediario, 29-mar-2026](https://www.telediario.mx/comunidad/playa-queretaro-isla-tzibanza-ubicacion-precios-y-como-llegar)) [FRÁGIL]. **Coordenada:** la del islote; el embarcadero y el Hotel El Anzuelo no están en OSM (no se encontró), así que la ruta en auto termina en la orilla. Acceso en auto: por la federal 120 hasta El Palmar y luego unos 14 km al sur ([México Desconocido](https://www.mexicodesconocido.com.mx/tzibanza.html)) (terceros). Flecha Azul conecta Cadereyta con Tzibanzá ([queretaro.travel](https://queretaro.travel/lugares/enjoying-queretaro-by-bus/?lang=en)), sin horario.

#### Huasca de Ocampo (Hidalgo)
- **Qué es:** el primer Pueblo Mágico del país, desde el 5 de octubre de 2001. Sus ex haciendas de Santa María Regla y San Miguel Regla son hoy hoteles ([Wikipedia](https://es.wikipedia.org/wiki/Huasca_de_Ocampo)). En el municipio están los Prismas Basálticos de Santa María Regla, columnas de basalto de 30 a 40 m ([Wikipedia](https://es.wikipedia.org/wiki/Prismas_bas%C3%A1lticos_de_Santa_Mar%C3%ADa_Regla)).
- **Punto:** el nodo del pueblo en OSM (la parroquia no tiene nombre ahí; el templo más cercano está en la Av. Hidalgo, 20.2036, -98.5762).
- **Transporte:** no hay ruta desde Tequis. Desde la Central de Pachuca hay combis "Huasca de Ocampo / San Miguel Regla" ([México Desconocido Escapadas](https://escapadas.mexicodesconocido.com.mx/como-llegar-a-huasca-desde-cdmx/)) (terceros). A Pachuca desde Tequis: no se encontró ruta directa.

#### Guanajuato capital
- **Qué es:** "Villa histórica de Guanajuato y minas adyacentes", Patrimonio de la Humanidad desde 1988 ([Wikipedia](https://en.wikipedia.org/wiki/Guanajuato_City)).
- **Punto:** Jardín de la Unión.
- **Transporte:** transbordo en Querétaro. Primera Plus lista Guanajuato como destino ([primeraplus.com.mx/destinos](https://www.primeraplus.com.mx/es-MX/destinos)). ETN solo publica salidas a Guanajuato desde la CDMX ([etn.com.mx](https://etn.com.mx/boletos-autobus/guanajuato.html)). No se confirmó la corrida Querétaro–Guanajuato en fuente oficial.

#### Juriquilla (Querétaro)
- **Qué es:** localidad del municipio de Querétaro que fue hacienda agrícola. Hoy tiene fraccionamientos residenciales y varias universidades, entre ellas el campus Juriquilla de la UNAM ([Wikipedia](https://es.wikipedia.org/wiki/Juriquilla)).
- **Punto:** el centro del polígono de la localidad en OSM. No tiene una plaza principal clara.
- **Transporte:** transbordo en la ciudad de Querétaro. No se encontró la línea urbana.

#### Mineral de Pozos (Guanajuato)
- **Qué es:** antiguo pueblo minero del municipio de San Luis de la Paz, Pueblo Mágico desde 2012 ([Wikipedia](https://es.wikipedia.org/wiki/Mineral_de_Pozos)).
- **Punto:** Jardín Principal.
- **Transporte:** queda a unos 20 minutos al norte de San Luis de la Paz en taxi, y hay combis y autobuses ([Visit Mexico](https://visitmexico.com/en/destino/2674/mineral-de-pozos)). Primera Plus lista San Luis de la Paz como destino. Desde Tequis: Querétaro → San Luis de la Paz → Pozos. No se confirmaron horarios.

#### Dolores Hidalgo (Guanajuato)
- **Qué es:** ahí empezó la Independencia: el Grito del 16 de septiembre de 1810, en el atrio de la parroquia. Es conocido por su cerámica mayólica y sus nieves de tuna y garambullo ([Wikipedia](https://es.wikipedia.org/wiki/Dolores_Hidalgo_Cuna_de_la_Independencia_Nacional)). Pueblo Mágico desde 2002 ([Wikipedia – Pueblos Mágicos](https://es.wikipedia.org/wiki/Pueblos_M%C3%A1gicos)).
- **Punto:** el kiosco del Jardín Principal.
- **Transporte:** transbordo en Querétaro. Primera Plus lista Dolores Hidalgo como destino. Sin horario confirmado.

#### Pachuca, Toluca y Ciudad de México
- **Pachuca:** capital de Hidalgo. Punto: Reloj Monumental (Plaza Independencia). Transporte desde Tequis: no se encontró ruta directa.
- **Toluca:** capital del Estado de México. Punto: Plaza de los Mártires. Transporte: no se encontró ruta directa. Primera Plus lista Toluca como destino, sin decir desde dónde.
- **Ciudad de México:** dos puntos, el Zócalo y la Central del Norte. ETN Turistar va directo de Tequis a la Central del Norte, unas 3 h, "desde $418.50" con anticipación [FRÁGIL] ([etn.com.mx](https://etn.com.mx/boletos-autobus/tequisquiapan.html)). Detalle completo en [`investigacion-transporte-2026-11.md`](investigacion-transporte-2026-11.md) §1.

#### Lejos (solo coordenada)
Guadalajara, León, Morelia, Puebla, Monterrey, San Luis Potosí y Aguascalientes: plaza principal en la tabla. Solo una nota de transporte: **ETN tiene ruta Guadalajara–Tequisquiapan** (lista Guadalajara entre los orígenes a Tequis, [etn.com.mx](https://etn.com.mx/boletos-autobus/tequisquiapan.html)). Primera Plus vende boletos a las siete ciudades menos Puebla y Monterrey ([primeraplus.com.mx/destinos](https://www.primeraplus.com.mx/es-MX/destinos)); lo práctico es salir de Querétaro (no verificado por ruta). Para León se usó la Plaza Fundadores, que está junto a la Plaza Principal.

---

## Lo que no se pudo confirmar

- Si sale de Tequis alguna corrida directa a Cadereyta, Pinal de Amoles, Jalpan o Xilitla (Primera Plus y Flecha Amarilla tienen esos destinos, pero su buscador pide sesión).
- La línea "Corsarios Rojos" Tequis–Tecozautla que menciona elgeiser.mx (sitio no oficial).
- Cualquier ruta directa de Tequis a Hidalgo (Huichapan, Tecozautla, Ixmiquilpan, Zimapán). Todo lo encontrado son agregadores.
- La reapertura de El Géiser.
- La tarifa de la camioneta Ixmiquilpan–Tolantongo (el sitio oficial no la publica).
- La coordenada del embarcadero de Tzibanzá (Hotel El Anzuelo): no está en OpenStreetMap.
- La entrada exacta de La Redonda sobre la carretera: en OSM solo está el polígono del viñedo.
- La parroquia de Ezequiel Montes, la de Huasca y la de Peñamiller con nombre en OSM (se usaron el jardín, el punto del pueblo y un templo sin nombre del centro).

## Método

- Coordenadas: Nominatim (`nominatim.openstreetmap.org/search`, una petición por segundo), con búsquedas por nombre de la plaza o de la iglesia, y Overpass para los jardines de Ezequiel Montes, San Juan del Río y Huichapan. Overpass dejó de responder (502) a mitad de la consulta; lo que faltaba salió de Nominatim. Redondeo a 4 decimales (unos 10 m).
- Se descartaron los centroides de los municipios (`boundary=administrative`), porque caen lejos del pueblo (Cadereyta, Pinal, Jalpan y Peñamiller tenían el centroide del municipio a varios km de la cabecera). La única excepción es Juriquilla, donde se usó el centro del polígono de la localidad (no del municipio).
