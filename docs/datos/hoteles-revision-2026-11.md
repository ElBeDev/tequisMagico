# Revisión de todos los hoteles (nov 2026)

Pedido del dueño del sitio (19 nov 2026): revisar **todos** los hospedajes de la base, uno por uno, con información y fotos reales, igual que los que mandaba a mano (Hotel del Parque, La Rinconada…), pero buscando yo las cuentas. Este archivo es la bitácora de trabajo: **antes de seguir, lee "Método" y busca el primer hotel `pendiente` de la tabla**. Al terminar cada hotel, actualiza su fila.

## Método por hotel

1. **Ficha actual:** `ssh root@72.60.173.175 "sudo -u tequis psql -d tequis -x -c \"select * from places where id='<id>'\""`. Revisa también su sección en `investigacion-hospedaje-2026-11.md` (webs muertas, pines, conflictos ya vistos).
2. **Buscar cuentas:** web propia → Facebook → Instagram (buscador de Facebook e Instagram en Chrome, y búsqueda web "<nombre> Tequisquiapan"). Una cuenta es **oficial** solo si su teléfono, dirección o web coinciden con los de la base, el DENUE o Turismo. Ojo con homónimos de otras ciudades, dominios secuestrados y portales "no oficial" (`*.com-website.com`, `*.com-hotel.com`, `*.mxhotel.site`, hotelratedirect).
3. **Datos:** dirección, teléfono/WhatsApp (de la cuenta; `display_number` en el HTML de Facebook), correo, tipos de habitación, amenidades **del vocabulario** (`base-de-datos.md`), rango de precio (`budget/moderate/expensive/luxury`, `''` si no se sabe), fecha de la última publicación. Nada que no esté en una fuente.
4. **Fotos:** solo de su web; sin web, de su Facebook/Instagram oficial (revisa la portada y la galería completa, no la primera fila). Del lugar: fachada, alberca, jardín, habitaciones, restaurante. Fuera: gente como tema principal, carteles, fotos del pueblo, banco de imágenes, IA. Sin **ninguna** presencia propia: fotos de clientes en TripAdvisor con crédito (excepción autorizada el 17 nov 2026). Técnica: mapear la cuadrícula de Facebook por fbid, bajar miniaturas en un ZIP, hoja de contacto, luego tamaño completo en otro ZIP (pestaña nueva; Chrome bloquea la segunda descarga).
5. **`content_verified = true`** solo con cuenta oficial confirmada **y** actividad en 2026. Si no, `false` (y sin web queda `noindex`).
6. **SQL** `database/databasefix_<slug>_2026-11-DD.sql` con encabezado (`-- APLICADA…`, fuentes, conflictos, fbids de fotos). Respaldo antes: `pg_dump -t places > /root/respaldos/places-2026MMDD-<x>.sql`. Fotos con `scp` a `/srv/tequis/uploads/lugares/` + `chown tequis:tequis`.
7. **Documentos:** `web/lib/i18n/data-en.ts` (descripciones en inglés), `docs/datos/creditos-imagenes.md` (una fila por foto), `docs/web/bitacora.md` (una línea), `docs/negocio/prospectos-presencia-digital.md` (si no tiene web o la tiene mal) y la fila de este archivo.
8. **Commit** por hotel (`feat(datos): …`). Los cambios de la base salen en la web en ≤5 min sin desplegar; `data-en.ts` necesita `./deploy/deploy.sh web`: despliega cada 3-4 hoteles y siempre al final de la tanda. Verifica con `curl` la ficha en español y en inglés. Sin push a GitHub.

### Lo que NO decido solo
- **Bajas** (`is_active = false`): si un hotel parece cerrado o no existe, anótalo en "Para decidir" y sigue; el dueño decide.
- **Hoteles nuevos** que no están en la base: anótalos en "Para decidir", no los des de alta.
- Renombrar sí (con redirect en `web/lib/redirects.ts`), si su letrero/cuenta usa otro nombre.

## Estado

Leyenda: `pendiente` · `hecho` (fecha, commit) · `sin rastro` (no hay nada propio; queda como está) · `repaso` (ya tiene datos y fotos propias de antes; revisar solo si falta algo).

### Tanda 1: con foto genérica (prioridad)

| Hotel | id (8) | Estado | Notas |
|---|---|---|---|
| 7 Soles | f9676129 | hecho (19 nov) | Renombrado a Posada Siete Soles (redirect). FB personal sin teléfono/dirección: propiedad solo por nombre + municipio. 7 fotos. Sin publicar desde feb 2025, sin verificar |
| Bungalows Tequisquiapan | fe244dcb | hecho (19 nov) | FB activo (nov 2026), teléfono igual. 7 fotos sin logo; muchas de sus imágenes son collages o IA. Verificado |
| Cabañas Gil | 0b38abb1 | hecho (19 nov) | FB oficial (teléfono y dirección iguales); última actividad dic 2023, sin verificar. 9 fotos |
| Casa Geranios | e5d5a3dc | hecho (19 nov) | FB oficial (teléfono y calle iguales), sin publicar desde mar 2023; sin verificar. 5 fotos |
| Chalets Media Luna | 561f2a98 | hecho (19 nov) | FB oficial (dirección y teléfono iguales); web caída; sin publicar desde jul 2024. 9 fotos. Sin verificar |
| Elohim | 88604a35 | hecho (19 nov) | Renombrado a Hotel Elohim (redirect). FB oficial (dirección y 2.º teléfono iguales), sin publicar desde 2022; sin verificar. 9 fotos |
| Hostal Pahpaqui | 215572ec | hecho (19 nov) | Renombrado a Casa Pahpaqui (redirect). FB oficial sin publicar desde may 2020: ¿sigue abierto? Sin verificar. 8 fotos. **Dado de baja el 19 nov** (`databasefix_sin_confirmar_2026-11-19.sql`), igual que Hotel Boutique M&F y Hotel Villa 12: no se pudo confirmar que sigan operando |
| Hotel Boutique Bello Atardecer | cb296b5a | hecho (19 nov) | Web propia nueva (hotelbelloatardecer.com) + FB activo. 9 fotos de su web. Verificado |
| Hotel Boutique Casa Grande | 582272a9 | hecho (19 nov) | FB activo (may 2026), calle y teléfono iguales. 6 fotos de 2018 (las demás con logo). Verificado |
| Hotel Bugambilias Rooms | 875c0753 | hecho (19 nov) | FB activo (abr 2026), dirección igual. 9 fotos. Verificado |
| Hotel El Mirador | b2cd923b | hecho (19 nov) | FB oficial (teléfono y dirección iguales), sin publicar desde sep 2024; sin verificar. 7 fotos (2 recortadas por logo) |
| Hotel Jardín del Edén | eedad335 | hecho (19 nov) | FB activo (oct 2026), teléfono y dirección iguales. 9 fotos. Verificado |
| Hotel La Baronesa | 5c063219 | dado de baja (19 nov) | Sin nada propio en línea (web vencida, FB vacío): baja a petición del dueño del sitio. Sigue en prospectos |
| Hotel Neptuno | 15274b9f | hecho (19 nov) | FB oficial (dirección y teléfono iguales), sin publicar desde dic 2024; sin verificar. Solo 3 fotos sin fiesta |
| Hotel Real de TX | 7e47a447 | hecho (19 nov) | Web propia + FB activo (oct 2026). 10 fotos de su web. Verificado |
| Hotel Sol y Fiesta | fbfe15e1 | hecho (19 nov) | Web nueva solyfiestavillas.com + FB/IG activos. 11 fotos de su web. Verificado |
| Hotel Villa Campestre | 95f464c1 | hecho (19 nov) | Renombrado a Hospedaje Villa Campestre (redirect). Web propia + FB (administrado desde la cuenta del dueño del sitio). 10 fotos. Verificado |
| Hotel Villas Tequisquiapan | 52a01acf | hecho (19 nov) | FB activo (jun 2026), dirección y teléfono iguales. 7 fotos (2020). Verificado |
| Hotel del Pedregal | 1f6a9890 | hecho (19 nov) | Renombrado a Hotel El Pedregal (redirect). FB oficial, última publicación dic 2025; sin verificar. 6 fotos |
| Los Sauces | 52ebc80f | hecho (19 nov) | Renombrado a Hotel Sauces (redirect). FB activo (abr 2026), dirección igual. 7 fotos. Verificado |
| Posada El Arrullo | dbec32a9 | hecho (19 nov) | Renombrado a Hotel El Arrullo (redirect). FB e IG activos (jun 2026). 5 fotos. Verificado |
| Posada Mezquites | 5ddf88f6 | hecho (19 nov) | Renombrado a Hotel Los Mezquites (redirect). FB oficial, sin publicar desde sep 2023; sin verificar. 9 fotos |
| Posada San Francisco | 05327264 | hecho (19 nov) | FB oficial abandonado desde 2013; sin verificar. 9 fotos |
| Posada San Javier | a4ab2745 | hecho (19 nov) | FB oficial (dirección igual), sin publicar desde ago 2025; teléfono de la base corregido. 9 fotos. Sin verificar |
| Posada del Virrey | 69d3c36a | hecho (19 nov) | FB activo (nov 2026), dirección y teléfono iguales. 9 fotos. Verificado. **Corrección del 26 nov:** la web no está caída; es `posadadelvirrey.com.mx` (su FB enlaza la anterior, `posadadelvirrey.mx`). Puesta en la ficha el 26 nov |
| Quinta Cobos TX | 8d6de3f5 | hecho (19 nov) | Casa completa en renta. FB oficial (teléfono igual) poco activo; sin verificar. 9 fotos |
| Rancho Los Venados | acc203d5 | hecho (19 nov) | Fotos de su web (11). Ya verificado |
| Suites Paraíso | c90388df | hecho (19 nov) | FB e IG activos (sep 2026), teléfono igual. 13 fotos. Verificado. **Nota del 26 nov:** tienen dominio propio, `suitesparaisotx.com.mx`, pero la página está a medias (portada "en construcción" y secciones con el texto de la plantilla); no se pone en la ficha |
| Villas Amalu | 9d817ec8 | hecho (19 nov) | Renombrado a Villas Amalur (redirect). FB oficial sin publicar desde 2020; sin verificar. 5 fotos |

### Tanda 2: repaso (ya con fotos propias, revisar huecos)

| Hotel | id (8) | Estado | Qué revisar |
|---|---|---|---|
| Hotel St. George Spa & Temazcal | e73d6ed4 | hecho (19 nov): IG y WhatsApp de su web; sin actividad 2026 visible, sigue sin verificar | `content_verified` en false; la web no respondía el 11 nov |
| Suites Poza Real | bfddee5f | hecho (19 nov): web desaparecida → FB PozaReal (activo ago 2026); descripción sin los precios viejos | pozareal.com.mx ya no existe: buscar redes |
| Hotel La Plaza de Tequisquiapan | cec87023 | hecho (19 nov): FB e IG de su web | la web no respondía el 11 nov; sin redes en la base |
| Hotel Río Tequisquiapan | 66903af1 | revisado (19 nov): sin cambios (su IG es del restaurante Río 33; "Experiencias Rio" es otra página) | sin redes en la base |
| Quinta Los Vela | 47a75d2a | hecho (19 nov): FB e IG de su web | sin redes en la base |
| Hotel San Carlos | b8af5274 | revisado (19 nov): fotos sí son del hotel; FB sin publicar desde 2023, sigue sin verificar | `content_verified` false; fotos "dudosas" |
| La Toscana de Tequisquiapan | 31b8af78 | hecho (19 nov): FB activo jun 2026 → verificado | `content_verified` false |
| Hotel Casa de Vino | 3711e4c6 | revisado (19 nov): sin Instagram; sin cambios | sin Instagram |
| Arantia, Tres Vidas, La Granja, Quinta Tequisquiapan, Villa Antigua, La Casona, San Juanito, Matian, Salterra, Villa Bugambilia | — | repaso | revisados el 16 nov con web propia; solo si sobra tiempo |

### Ya hechos con este método (18-19 nov 2026)

Cabañas Quinta Rancho Viejo, Hotel Asunción, Hotel Boutique M&F, Regalo del Alma, Hotel Casa Frida, Hotel Casa Jasave, Hotel La Querencia, Hotel La Rinconada, Hotel Las Delicias, Hotel Real de San José, Hotel Villa 12, Hotel Villa Florencia, Hotel del Parque, La Casa Roja, Posada de Don Juan. Dada de baja: Posada Tequisquiapan.

## Para decidir (dueño del sitio)

_(bajas sugeridas y hoteles que faltan en la base; se llena conforme avanzo)_

- ~~Hotel La Baronesa~~: dado de baja el 19 nov (el dueño del sitio pidió quitar los que no tienen nada).
- **Posada Siete Soles**: la propiedad del perfil de Facebook se confirmó solo por el nombre y el municipio (no da teléfono ni dirección). Si no te convence, se quitan sus fotos.
- **Gran Hotel Firenze Tequisquiapan** (Nautha 6, centro): página de Facebook con 13 seguidores, apareció al buscar "hotel elohim". No está en la base; sin revisar.
