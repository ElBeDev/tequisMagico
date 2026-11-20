-- APLICADA el 2026-11-19 en la base del VPS, con respaldo previo en /root/respaldos/places-20261119-auditoria.sql.
-- Los textos en inglés de estos lugares ya están cambiados en web/lib/i18n/data-en.ts: despliega `web` después.
BEGIN;

-- 1. Teléfonos con otro formato ("+52 441 277 0147"): el resto de la base usa 414-273-0000.
UPDATE places SET phone_number = '441-277-0147', updated_at = NOW()
WHERE id = 'db284afc-c328-4fca-9bec-2bbc453c222f' AND phone_number = '+52 441 277 0147'; -- Freixenet México
UPDATE places SET phone_number = '414-273-0051', updated_at = NOW()
WHERE id = '81c5c200-1fcb-4943-a4df-8cb6395f3e50' AND phone_number = '+52 414 273 0051'; -- Templo de Santa María de la Asunción

-- 2. Templo de la Asunción: la dirección terminaba en el código postal suelto (la ficha mostraba
--    "…, Centro, 76750, Tequisquiapan, Qro.") y "Histórico" estaba como servicio además de etiqueta.
UPDATE places SET address = 'Emiliano Zapata s/n, Centro',
                  amenities = array_remove(amenities, 'Histórico'),
                  updated_at = NOW()
WHERE id = '81c5c200-1fcb-4943-a4df-8cb6395f3e50';

-- 3. Notas internas de investigación que salían en la ficha pública ("Figura en el DENUE del INEGI").
UPDATE places SET full_description = 'Restaurante, bar y grill a unos 300 metros de la Plaza Miguel Hidalgo. Su especialidad es la barbacoa con "el sabor de Hidalgo", horneada en hoyo, y por las tardes sirve carne asada.',
                  updated_at = NOW()
WHERE id = 'e0494707-e05f-59c2-be0f-cd6726e19c3c'; -- Xayu
UPDATE places SET full_description = 'Restaurante cafetería sobre Juárez Poniente, a unos 90 metros de la Plaza Miguel Hidalgo. Figura en el directorio de Turismo municipal. Confirma horario antes de ir.',
                  updated_at = NOW()
WHERE id = '8cb4cb03-a520-519a-a8ca-ce88ef17f3a5'; -- La Puerta

-- 4. Hotel San Carlos: sigue abierto, ahora como "Hecthorny San Carlos Tequisquiapan, BW Signature
--    Collection" (Best Western). Su ficha en bestwestern.com da la misma dirección (Heroico Colegio
--    Militar 7, Col. Centro) y el mismo teléfono (+52 414 273 6006), igual que queretaro.travel
--    ("Hotel Hectorny San Carlos"). La web anterior (hotelsancarlostx.com) abre con el aviso de
--    "cierre de operaciones" del 1 may 2020: quien entraba desde nuestra ficha creía que estaba cerrado.
--    Fuentes: https://www.bestwestern.com/en_US/book/hotel-rooms.70360.html (consultada el 19 nov 2026;
--    a veces responde 403 a peticiones automáticas, ábrela en el navegador) y
--    https://queretaro.travel/fichas/hotel-hectorny-san-carlos/
UPDATE places SET website = 'https://www.bestwestern.com/en_US/book/hotel-rooms.70360.html',
                  full_description = 'Hotel en el centro, a unos 500 metros de la Plaza Miguel Hidalgo, con habitaciones sencillas, dobles, junior suites y master suites. Tiene alberca, gimnasio, el restaurante La Spezia y el Spa Studio 7, con sauna o vapor, tina de hidromasaje y masajes. También tiene sala de juntas y salón de eventos, estacionamiento gratis y cargador para autos eléctricos. Hoy opera como Hecthorny San Carlos, de la BW Signature Collection de Best Western, y se reserva en bestwestern.com; la entrada es a las 15 h y la salida a las 12 h.',
                  amenities = ARRAY['Alberca', 'Spa', 'Jacuzzi', 'Restaurante', 'Gimnasio', 'Estacionamiento', 'WiFi', 'Accesible'],
                  content_verified = true,
                  updated_at = NOW()
WHERE id = 'b8af5274-eaa2-51a2-95c7-f36bd866e8eb';

COMMIT;
