-- Plataformas de reserva de los alojamientos que se quedaron sin ninguna el 28 nov 2026.
-- Fuente y comprobación: docs/datos/hospedaje-plataformas-2026-11.md, sección "Revisión del 29 nov 2026".
-- Cada URL se abrió el 29 nov 2026 en el navegador: la ficha existe y su nombre y dirección coinciden
-- con los nuestros. 9 alojamientos, 27 fichas. Solo Booking tiene afiliado por ahora; las demás salen
-- como botón sin afiliado (web/lib/go.ts las ordena después de las de afiliado).
-- Correr DESPUÉS de databasemigration_monetizacion_2026-11-28.sql. Se puede correr más de una vez.
-- SIN CORRER: falta la validación del dueño.

BEGIN;

INSERT INTO place_booking_links (place_id, platform, url, notes) VALUES
  -- Cabañas Quinta Rancho Viejo
  ('b94dcf1a-a598-5805-bc8c-2127c5a0ae85', 'booking', 'https://www.booking.com/hotel/mx/quinta-rancho-viejo-tequisquiapan.html', 'Booking muestra Quinta RANCHO VIEJO · Prof. Francisco Martínez Elías, 76750. Ficha nueva (la anterior, quinta-rancho-viejo, ya no existe); sin reseñas todavía'),
  ('b94dcf1a-a598-5805-bc8c-2127c5a0ae85', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Quinta-RANCHO-VIEJO.h134122083.Informacion-Hotel', 'Expedia muestra Quinta RANCHO VIEJO · Prof. Francisco Martínez Elías'),
  ('b94dcf1a-a598-5805-bc8c-2127c5a0ae85', 'hotelscom', 'https://www.hoteles.com/ho4292906656/quinta-rancho-viejo/', 'Hoteles.com muestra Quinta RANCHO VIEJO · Prof. Francisco Martínez Elías'),
  ('b94dcf1a-a598-5805-bc8c-2127c5a0ae85', 'agoda', 'https://www.agoda.com/es-mx/quinta-rancho-viejo-h84552811/hotel/tequisquiapan-mx.html', 'Agoda muestra Quinta RANCHO VIEJO · Prof. Francisco Martínez Elías, Magdalena'),
  -- Casa Geranios
  ('e5d5a3dc-4c48-5973-b949-1aad29b8e01f', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Casa-Geranios-Tequisquiapan.h8435380.Informacion-Hotel', 'Expedia muestra Casa Geranios Tequisquiapan · Moctezuma 29'),
  ('e5d5a3dc-4c48-5973-b949-1aad29b8e01f', 'hotelscom', 'https://www.hoteles.com/ho463349/casa-geranios-tequisquiapan-tequisquiapan-mexico/', 'Hoteles.com muestra Casa Geranios Tequisquiapan · Moctezuma 29'),
  -- Hotel Jardín del Edén
  ('eedad335-01c3-52e3-a74d-a333ac42817f', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-El-Jardin-Del-Eden.h15835585.Informacion-Hotel', 'Expedia muestra El Jardin Del Edén · Plan de Ayala 72, Adolfo López Mateos'),
  ('eedad335-01c3-52e3-a74d-a333ac42817f', 'hotelscom', 'https://www.hoteles.com/ho619377/el-jardin-del-eden-tequisquiapan-mexico/', 'Hoteles.com muestra El Jardin Del Edén · Plan de Ayala 72'),
  -- Hotel Sauces
  ('52ebc80f-5e8b-5bab-8846-f70df879d17e', 'expedia', 'https://www.expedia.mx/Hotel-Sauces.h103978828.Informacion-Hotel', 'Expedia muestra Hotel sauces · 1 De Los Sauces, Centro (Hotel OHMS Sauces, h121008364, es otra ficha en la misma dirección)'),
  ('52ebc80f-5e8b-5bab-8846-f70df879d17e', 'hotelscom', 'https://www.hoteles.com/ho3328322496/hotel-sauces-tequisquiapan-mexico/', 'Hoteles.com muestra Hotel sauces · 1 De Los Sauces, Centro'),
  ('52ebc80f-5e8b-5bab-8846-f70df879d17e', 'agoda', 'https://www.agoda.com/es-mx/hotel-sauces/hotel/tequisquiapan-mx.html', 'Agoda muestra Hotel Sauces Tequisquiapan · De Los Sauces #1, Centro'),
  -- Hotel Villa Florencia (no se carga Gran Hotel Firenze: el nombre no coincide)
  ('70c6ecf0-77ee-52ee-af28-8be3d00b2fea', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Hotel-Villa-Florencia.h32702557.Informacion-Hotel', 'Expedia muestra Hotel Villa Florencia · Nautha 6, Col. Centro'),
  ('70c6ecf0-77ee-52ee-af28-8be3d00b2fea', 'hotelscom', 'https://www.hoteles.com/ho1047481824/hotel-villa-florencia-tequisquiapan-mexico/', 'Hoteles.com muestra Hotel Villa Florencia · Nautha 6, Col. Centro'),
  ('70c6ecf0-77ee-52ee-af28-8be3d00b2fea', 'agoda', 'https://www.agoda.com/es-mx/hotel-villa-florencia-h9025665/hotel/tequisquiapan-mx.html', 'Agoda muestra Hotel Villa Florencia · Nautha 6, Col. Centro'),
  ('70c6ecf0-77ee-52ee-af28-8be3d00b2fea', 'tripcom', 'https://www.trip.com/hotels/tequisquiapan-hotel-detail-23007477/hotel-villa-florencia/', 'Trip.com muestra Hotel Villa Florencia · Nautha 6, Centro'),
  -- Hotel del Parque
  ('180cf741-c189-5561-946f-0b05d6792ee2', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Hotel-Del-Parque.h36109881.Informacion-Hotel', 'Expedia muestra Hotel Del Parque · Calle Cerrada de Camelinas 1'),
  ('180cf741-c189-5561-946f-0b05d6792ee2', 'hotelscom', 'https://www.hoteles.com/ho1156516192/hotel-del-parque-tequisquiapan-mexico/', 'Hoteles.com muestra Hotel Del Parque · Calle Cerrada de Camelinas 1'),
  ('180cf741-c189-5561-946f-0b05d6792ee2', 'agoda', 'https://www.agoda.com/es-mx/hotel-del-parque-tequisquiapan-h26459345/hotel/tequisquiapan-mx.html', 'Agoda muestra Hotel del Parque Tequisquiapan · Calle Cerrada de Camelinas 1, Centro'),
  ('180cf741-c189-5561-946f-0b05d6792ee2', 'tripcom', 'https://www.trip.com/hotels/tequisquiapan-hotel-detail-14219197/hotel-del-parque/', 'Trip.com muestra Hotel Del Parque · Camelinas 1, Centro'),
  -- La Casa Roja
  ('94d1081f-d203-5acc-95b2-828d057a7dcf', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-LA-CASA-ROJA.h115412621.Informacion-Hotel', 'Expedia muestra LA CASA ROJA · 65 Camino al Sauz'),
  ('94d1081f-d203-5acc-95b2-828d057a7dcf', 'hotelscom', 'https://www.hoteles.com/ho3694203872/la-casa-roja/', 'Hoteles.com muestra LA CASA ROJA · 65 Camino al Sauz'),
  ('94d1081f-d203-5acc-95b2-828d057a7dcf', 'tripcom', 'https://www.trip.com/hotels/tequisquiapan-hotel-detail-123026054/la-casa-roja/', 'Trip.com muestra LA CASA ROJA · 65 Camino al Sauz'),
  -- Matian Hotel Boutique
  ('56d20bea-e58d-5269-8a84-bcf606a6c716', 'expedia', 'https://www.expedia.mx/Queretaro-Hoteles-Matian-Hotel-Boutique.h33348580.Informacion-Hotel', 'Expedia muestra Matian Hotel Boutique · Centenario 27, Col. Centro'),
  ('56d20bea-e58d-5269-8a84-bcf606a6c716', 'hotelscom', 'https://www.hoteles.com/ho1068154560/matian-hotel-boutique-tequisquiapan-mexico/', 'Hoteles.com muestra Matian Hotel Boutique · Centenario 27, Col. Centro'),
  ('56d20bea-e58d-5269-8a84-bcf606a6c716', 'agoda', 'https://www.agoda.com/es-mx/matian-hotel-boutique_2/hotel/tequisquiapan-mx.html', 'Agoda muestra Matian Hotel Boutique · Centenario Norte 27, Centro'),
  ('56d20bea-e58d-5269-8a84-bcf606a6c716', 'tripcom', 'https://www.trip.com/hotels/tequisquiapan-hotel-detail-30012559/matian-hotel-boutique/', 'Trip.com muestra Matian Hotel Boutique · Centenario Norte 27, Centro'),
  -- Suites Paraíso
  ('c90388df-515a-5e1a-afa6-48b6ec6ba05c', 'agoda', 'https://www.agoda.com/es-mx/hotel-suites-paraiso-tequis/hotel/tequisquiapan-mx.html', 'Agoda muestra Hotel Suites Paraiso Tequis · Privada de Camelinas 12, Col. Centro')
ON CONFLICT (place_id, platform) DO UPDATE SET url = EXCLUDED.url, notes = EXCLUDED.notes, checked_at = CURRENT_DATE;

COMMIT;
