-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-caterin.sql.
-- Caterin Pizzería Ristorante: datos y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/RistoranteCaterin ("Pizzería Ristorante Caterin", 1.4 mil, 88 % de 18 opiniones; "La
--   mejor experiencia de Tequisquiapan. Somos Pet Friendly"; "Pizzería · $$"; "Carretera Tequisquiapan a Ezequiel
--   Montes, km. 23, colonia Hacienda Grande", igual a la base; servicios: consumo en el lugar y retiro en el negocio) e
--   Instagram @caterinristorante ("Restaurante italiano", misma dirección, enlaza el Facebook). Publicaciones del 8 sep,
--   31 oct y 1 nov 2026.
-- Teléfono: las dos cuentas y sus carteles (2022 y 2023, junto con caterinristorante@gmail.com, el correo de la base)
--   dan 414 219 2133; el 414 273 1608 de la base no aparece en ninguna. Se reemplaza.
-- Horario: bio de Instagram "Miércoles a Domingo de 1:30 p.m. a 9:00 p.m."; Facebook dice miércoles a domingo de 12:30
--   a 19:30, pero marca que se actualizó hace unos tres años. Se usa el de Instagram.
-- Local: desde 2023 está en un edificio nuevo, blanco y de vidrio (foto de portada, 29 dic 2023). El cartel de 2022
--   ("Área de juegos infantiles, área para mascotas"; "Pizzas, empanadas, entradas, ensaladas, pastas, crepas saladas,
--   carnes y pescados, postres"; "Servicio para llevar") y las fotos del comedor amarillo y del horno de ladrillo son
--   del local anterior: no se marca "Área de juegos". "Estacionamiento" no aparece en sus cuentas: se quita.
-- Platillos en sus publicaciones recientes: pizza cuatro stagioni, rústica y vegetariana, focaccia, pasta cuatro
--   formaggi, frutti di mare y salmone a la griglia ("el favorito del menú").
-- Fotos de su Facebook: fachada (foto de portada, fbid 918751463316081, 29 dic 2023), pizza vegetariana con el comedor
--   al fondo (1785310809993471, 31 oct 2026), salmone a la griglia (1729205788937307, 8 sep 2026), pasta
--   (1786616969862855, 1 nov 2026) y mesa junto al ventanal (789599506231278, 12 jun 2023).
BEGIN;
UPDATE places SET
  phone_number = '414-219-2133',
  instagram_url = 'https://www.instagram.com/caterinristorante/',
  facebook_url = 'https://www.facebook.com/RistoranteCaterin',
  short_description = $v$Pizzas, pastas y cocina italiana, pet friendly, camino a Ezequiel Montes$v$,
  full_description = $v$Restaurante italiano y pizzería en la carretera a Ezequiel Montes, km 23, en Hacienda Grande, a unos 10 minutos del centro, en un edificio de vidrio con comedor amplio. Sirve pizzas como cuatro stagioni, rústica y vegetariana, focaccia, pastas como cuatro quesos o frutti di mare, salmón a la parrilla y ensaladas. Admite mascotas y se puede pedir para llevar. Abre de miércoles a domingo desde la 1:30 de la tarde.$v$,
  schedule_json = $v${"lunes": "cerrado", "martes": "cerrado", "miércoles": "13:30–21:00", "jueves": "13:30–21:00", "viernes": "13:30–21:00", "sábado": "13:30–21:00", "domingo": "13:30–21:00"}$v$::jsonb,
  price_range = 'moderate',
  amenities = ARRAY[$v$Pet Friendly$v$, $v$Para llevar$v$]::text[],
  tags = ARRAY[$v$Pizza$v$, $v$Italiana$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/caterin-fachada.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/caterin-pizza.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/caterin-salmon.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/caterin-pasta.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/caterin-vista.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/caterin-fachada.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = 'f0eafec4-b696-5f8f-a480-a8a8d46b9250'; -- Caterin Pizzería Ristorante
COMMIT;
