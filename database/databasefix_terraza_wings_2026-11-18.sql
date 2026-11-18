-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-wings.sql.
-- Wings Bar -> Terraza Wings: nombre actual, datos y redes de sus cuentas oficiales (18 nov 2026).
-- Cuentas (las dio el dueño del sitio): Facebook facebook.com/TerrazaWingsTx ("Terraza Wings", 4.6 mil; "un lugar de
--   Alitas y Snaks, con Música en Vivo fines de semana, donde podrás disfrutar de los amigos y Eventos Deportivos";
--   "Bar · $$"; "Crucero Carr Querétaro - Ezequiel Montes" y 414 219 7095, iguales a la base, tequis.travel y el PDF
--   2025) e Instagram @terrazawingstx ("Terraza Wings", 76; "Bar deportivo"; "Lun - Dom. 13:00 - 00:30"; enlaza a esa
--   página de Facebook). Activas (publicación del 11 nov 2026). Sus carteles dicen "Terraza Wings Restaurante Bar".
-- Nombre: "Wings Bar" -> "Terraza Wings" (el slug cambia; redirect wings-bar -> terraza-wings en web/lib/redirects.ts).
-- Lo que publican (sep-nov 2026): alitas, boneless y papas; "todos los miércoles bufet de alitas, boneless y papas fritas,
--   todo lo que puedas comer" ($199); hamburguesas, 1 kg de arrachera para 3 o 4 personas ($420), tostadas de camarón,
--   cazuela de mariscos, molcajete mar y tierra; micheladas, cantaritos y cubetas de litro ($149); partidos de futbol y
--   béisbol en pantalla; música en vivo (rock, grupos versátiles, karaoke) los fines de semana -> moderate.
-- Fotos: ver databasefix_terraza_wings_fotos_2026-11-18.sql (portada y fotos del local de dic 2024). Al principio se
--   dejó la genérica porque casi todo lo que publican son carteles.
BEGIN;
UPDATE places SET
  name = $v$Terraza Wings$v$,
  instagram_url = 'https://www.instagram.com/terrazawingstx/',
  facebook_url = 'https://www.facebook.com/TerrazaWingsTx',
  short_description = $v$Restaurante bar deportivo de alitas, con partidos y música en vivo$v$,
  full_description = $v$Restaurante bar deportivo en el crucero de las carreteras a Querétaro y a Ezequiel Montes, a poco más de un kilómetro de la plaza. Sirve alitas, boneless y botanas, además de hamburguesas, arrachera y mariscos, como tostadas de camarón, cazuela y molcajete mar y tierra, con micheladas, cantaritos y cubetas. Transmite partidos y tiene música en vivo los fines de semana; los miércoles hay bufet de alitas, boneless y papas fritas. Abre todos los días de 13:00 a 00:30.$v$,
  schedule_json = $v${"lunes": "13:00–00:30", "martes": "13:00–00:30", "miércoles": "13:00–00:30", "jueves": "13:00–00:30", "viernes": "13:00–00:30", "sábado": "13:00–00:30", "domingo": "13:00–00:30"}$v$::jsonb,
  price_range = 'moderate',
  amenities = ARRAY[$v$Música en vivo$v$, $v$Bar$v$]::text[],
  tags = ARRAY[$v$Alitas$v$, $v$Hamburguesas$v$, $v$Mariscos$v$, $v$De noche$v$]::text[],
  content_verified = true,
  updated_at = NOW()
WHERE id = 'a4bfbdc1-4e54-5544-aac9-8492ec73fc4d'; -- Terraza Wings (antes Wings Bar)
COMMIT;
