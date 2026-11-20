# Revisión de eventos (nov 2026)

Pedido del dueño del sitio (19 nov 2026), después de hoteles, compras y turísticos: revisar [/eventos](https://tequismagico.com/eventos) con fotos e información reales. Hasta entonces los 17 eventos usaban fotos genéricas de Commons (la parroquia, la plaza, una cata, artesanías).

## Método

- Casi todos los eventos los organiza el **Municipio**: su Facebook oficial ([facebook.com/tequismpio](https://www.facebook.com/tequismpio), administración 2024-2027) es la fuente principal de fotos. Su pestaña de fotos llega hasta mayo 2025 (unas 2,700): se revisaron todas en hojas de contacto y se eligieron fotos del propio evento, fechadas por su publicación.
- **tequis.travel** (Turismo municipal) tiene una API de medios de WordPress (`/wp-json/wp/v2/media?search=…`). Casi todo son carteles o fotos de banco; se usaron solo dos fotos reales (procesión de la Asunción y Año Nuevo en la plaza).
- **Commons** tiene la Feria del Queso y Vino de 2011 (serie FeriaQuesoVino) y altares de Día de Muertos de 2019; no hicieron falta, porque el Municipio tiene fotos más recientes.
- No se usan carteles, fotos de banco ni fotos donde una persona sea el tema principal.
- **Evento sin ninguna foto real** del propio evento: se da de baja (`is_active = false`), igual que los lugares ("los que no tengan foto, quítalos").

## Estado

| Evento | id (8) | Estado | Fotos |
|---|---|---|---|
| Fiesta de la Santa Cruz | 0d094ed3 | hecho | 2: castillo de la fiesta del Barrio de San Juan (FB, 5 may 2025). Las fotos de cruces con flores del 3 may 2025 son de un festejo con albañiles, no de esta fiesta |
| Feria Nacional del Queso y Vino | de96a0ba | hecho | 6: puestos y cata (2026), inauguración con la parroquia, noche y fuegos (2025). Cartel 2026: «Festival Internacional del Arte, Queso y Vino, del 7 al 24 de mayo», igual que la base |
| Fiesta de la Fundación | 758cca0d | dado de baja | nada; ya tenía la fecha en duda (24 jun, 24 jul o 25 jul) |
| La Fiesta del Pueblo | 9c3e4505 | hecho | 4: rueda de la fortuna junto a la parroquia y escenario del kiosco (FB, 16 ago 2025) |
| Fiesta de Santa María de la Asunción | 22d15e1f | hecho | 1: procesión con banda (tequis.travel) |
| Noches de Leyendas | 7edfd256 | dado de baja | nada |
| Fiestas Patrias | 0e352881 | hecho | 7: parroquia iluminada, fuegos, antorcha, pabellón y banderas (FB, 15-16 sep 2025) |
| Día de Muertos (Tejedores de Luz) | 4ea723ab | hecho | 6: catrinas monumentales, papel picado, altar, alebrije (FB, 30 oct 2025) |
| Estrellas y Raíces | ceb180a5 | dado de baja | nada (las fotos del 6 nov 2026 son de otro acto) |
| Villa Navideña | fce52c67 | hecho | 5: carrusel con la parroquia, árbol, casitas y puestos (FB, 31 dic 2025) |
| Posadas Navideñas | 82ab91dd | dado de baja | nada; no aparecen en el programa municipal de 2025 (en 2019 las coordinaba un comité ciudadano). La guía de Navidad sigue mencionándolas, sin link |
| Año Nuevo en la Plaza | 81d4781f | hecho | 1: plaza con el árbol y gente (tequis.travel) |
| Enamórate en Tequisquiapan | 016d54df | hecho | 3: corazón iluminado, juegos y plaza (FB, 12 feb 2026) |
| Festival del Artesano | 8005da75 | dado de baja | solo carteles |
| Espíritus de Primavera | a0fd09dd | dado de baja | nada |
| Semana Santa | a25e9aa4 | dado de baja | nada (ni en FB desde mayo 2025, ni en tequis.travel, ni en Commons) |
| Temporada de vendimias | a5268b28 | dado de baja | solo carteles de cada viñedo; la guía de viñedos sigue explicando las vendimias |

## Para retomar

Si el Municipio publica fotos de un evento dado de baja (Semana Santa, Festival del Artesano, Noches de Leyendas), se puede reactivar por SQL (`is_active = true`) con esas fotos. Los organizadores son el Municipio o la parroquia, no negocios: no van al registro de prospectos.
