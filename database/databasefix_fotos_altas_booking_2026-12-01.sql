-- APLICADA el 2026-12-01 en la base del VPS (respaldo: /root/respaldos/places-links-20261201.sql, de antes de las altas).
-- Fotos y datos reales de las altas del 1 dic (databaseseed_hospedaje_booking_2026-12-01.sql), que habían
-- entrado con la foto genérica. Fotos solo de la web propia, reducidas a 1600 px, en /srv/tequis/uploads/lugares/.
-- Créditos en docs/datos/creditos-imagenes.md.

BEGIN;

-- Hotel Maridelfi. Web propia nueva: hotelmaridelfi.mx (WordPress, © 2026). Su página de contacto da
-- "Independencia 3, Col. Centro", igual que Expedia, el DENUE y Turismo: es suya → content_verified.
-- Teléfono de la web: 414 219 1840; correo reservaciones@hotelmaridelfi.mx. La web dice: TV por cable,
-- wifi, aire acondicionado, "alberca templada" (tequis.travel: "alberca climatizada"), áreas verdes,
-- restaurante (desayunos, comidas y cenas) y eventos sociales, gubernamentales y corporativos.
-- Fotos (biblioteca de medios de su web, 2025): DJI_0449, portada, Pagina-1-seccion, HMPortada02,
-- Hotel-Maridelfi-Pasillo-Arcos, HB01, HB03, Habitacion0101, Habitacion0301. Fuera: duplicados de la
-- portada, Habitacion0202 (se ve una persona) y las de banco del tema (unsplash).
UPDATE places SET
  website = $v$https://hotelmaridelfi.mx$v$,
  phone_number = $v$414-219-1840$v$,
  email = $v$reservaciones@hotelmaridelfi.mx$v$,
  short_description = $v$Hotel con alberca templada, jardín y restaurante a media cuadra de la plaza$v$,
  full_description = $v$Hotel en el Andador Independencia 3, en el centro, a unos 75 metros de la Plaza Miguel Hidalgo. Sus habitaciones y suites, con TV por cable, wifi y aire acondicionado, dan a pasillos con arcos alrededor de un jardín con palmeras y una alberca templada con camastros y sombrillas. Tiene restaurante con desayunos, comidas y cenas, y organiza eventos sociales y de empresa. El estacionamiento está a unos metros del hotel. Reserva en su web.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Alberca climatizada$v$, $v$WiFi$v$, $v$Restaurante$v$, $v$Bodas y eventos$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-maridelfi-alberca-aerea.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-maridelfi-jardin.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-maridelfi-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-maridelfi-arcos.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-maridelfi-patio.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-maridelfi-habitacion-doble.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-maridelfi-habitacion-king.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-maridelfi-habitacion-dos-camas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-maridelfi-habitacion-doble-2.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/hotel-maridelfi-alberca-aerea.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '39dcf998-df82-4172-8cd2-24766c88a971';

-- Hotel El Patio. Web propia: hotelelpatio.godaddysites.com (GoDaddy). Teléfono 442 817 9804 y "Calle Juárez
-- Poniente 67", iguales al DENUE → content_verified. La web: a 2 cuadras de la plaza, habitaciones con una o
-- dos camas matrimoniales, agua caliente, wifi, TV por cable, toallas y amenidades, acceso 24 h y
-- estacionamiento. Fotos de la web: fachada, pasillo y habitación (fuera: la plaza con las letras TEQUIS).
UPDATE places SET
  website = $v$https://hotelelpatio.godaddysites.com$v$,
  whatsapp_number = $v$442-817-9804$v$,
  short_description = $v$Hotel pequeño con pasillos de ladrillo, a dos cuadras de la plaza$v$,
  full_description = $v$Hotel pequeño en Av. Juárez Poniente 67, en el centro, a unos 400 metros de la Plaza Miguel Hidalgo. Sus habitaciones, con una o dos camas matrimoniales, agua caliente, wifi y TV por cable, dan a pasillos con arcos de ladrillo y plantas. Tiene acceso las 24 horas y estacionamiento. Reserva por teléfono o WhatsApp.$v$,
  amenities = ARRAY[$v$WiFi$v$, $v$Estacionamiento$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-el-patio-pasillo.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-el-patio-fachada.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/hotel-el-patio-habitacion.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/hotel-el-patio-pasillo.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '3ab500d1-e9c5-487b-b4ae-f6644be8ccbb';

COMMIT;

-- =====================================================================================
-- Segunda parte (mismo día): fotos de Facebook oficial, bajadas en ZIP desde el Chrome del dueño
-- (con su permiso) y reducidas a 1600 px. fbid de cada foto en docs/datos/creditos-imagenes.md.
-- =====================================================================================
BEGIN;

-- Casa Martha Hotel Boutique. Su Facebook (profile.php?id=100063941387498) e Instagram (@casamarthahotel)
-- son oficiales: Nogal 30, colonia Vista Hermosa y tel. 442 598 5258, iguales a Turismo; el Instagram da
-- además WhatsApp 446 105 6438. Su web casamarthahotel.com ya no resuelve. Última publicación: 2 dic 2025
-- (FB) y sep 2025 (IG): sin actividad en 2026 → content_verified sigue en false. Un cartel suyo dice "Ya no
-- aceptamos mascotas" (Booking también: no). Fotos: 12 de 110, sin gente ni carteles.
UPDATE places SET
  whatsapp_number = $v$446-105-6438$v$,
  email = $v$casamarthahotel@gmail.com$v$,
  facebook_url = $v$https://www.facebook.com/profile.php?id=100063941387498$v$,
  instagram_url = $v$https://www.instagram.com/casamarthahotel/$v$,
  short_description = $v$Hotel boutique de piedra y muros blancos, con patio techado y ventanales en arco$v$,
  full_description = $v$Hotel boutique en Nogal 30, en la colonia Vista Hermosa, a unos 900 metros de la Plaza Miguel Hidalgo, que se presenta como un hotel romántico. Sus muros de piedra y blancos, con ventanales en arco y linternas colgantes, rodean un patio con techo de cristal donde están la sala y el comedor. Hay habitaciones de techo alto con tapanco y una con tina exenta en el baño. Organiza bodas en la casa. No admite mascotas. Reserva por teléfono o WhatsApp.$v$,
  amenities = ARRAY[$v$Bodas y eventos$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/casa-martha-patio-comedor.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-martha-habitacion-ventanales.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-martha-estancia.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-martha-habitacion-linternas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-martha-comedor.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-martha-habitacion-tapanco.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-martha-patio-sala.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-martha-bano-tina.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-martha-habitacion-2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-martha-habitacion.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-martha-habitacion-doble.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/casa-martha-patio.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/casa-martha-estancia.jpg$v$,
  updated_at = NOW()
WHERE id = '935aaaa2-4130-4dc1-bee2-0488de54cbe5';

-- Hotel Boutique La Herencia. Facebook "Residencia La Herencia" (facebook.com/hotellaherencia, logo "La
-- Herencia Tequisquiapan", CP 76755 igual a Booking). Su teléfono (55 8804 3636) no es el de Turismo, pero
-- la fuente de cantera con el yin-yang en el muro de piedra y los cipreses de sus fotos es la misma de la
-- foto principal de su ficha de Expedia (h31926903): mismo lugar. Se toma como oficial por eso (anotado).
-- Última publicación: 19 ene 2026, pero el teléfono no coincide con ninguna otra fuente → content_verified
-- sigue en false. Jacuzzi: sus fotos (tina de hidromasaje al aire libre) y Booking ("bañera de hidromasaje").
-- Fotos: 9 de 150 (muchas son de la plaza, carteles o eventos del pueblo: fuera).
UPDATE places SET
  whatsapp_number = $v$55-8804-3636$v$,
  facebook_url = $v$https://www.facebook.com/hotellaherencia$v$,
  short_description = $v$Hotel boutique con jardines, fuente y jacuzzi al aire libre, al sur del centro$v$,
  full_description = $v$Hotel boutique en Noradino Rubio 45, sobre el Camino al Cerrito, a unos 1.9 km al sur de la Plaza Miguel Hidalgo. Sus habitaciones, en edificios de ladrillo, dan a jardines con lavanda, cipreses, sombrillas y una fuente de cantera, y hay un jacuzzi al aire libre y camastros. Según su ficha en las plataformas de reserva, cierra del 22 de diciembre al 3 de enero. Reserva por WhatsApp.$v$,
  amenities = ARRAY[$v$Jacuzzi$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/la-herencia-jardin.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/la-herencia-fuente.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/la-herencia-habitaciones-jardin.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/la-herencia-jardin-lavanda.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/la-herencia-patio-fuente.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/la-herencia-jardin-camastros.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/la-herencia-jacuzzi.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/la-herencia-pasillo.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/la-herencia-habitacion.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/la-herencia-jardin.jpg$v$,
  updated_at = NOW()
WHERE id = 'b373a972-ed32-40d0-972d-679ce2ec93f3';

COMMIT;
