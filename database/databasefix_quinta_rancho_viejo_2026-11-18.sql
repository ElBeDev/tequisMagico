-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-ranchoviejo.sql.
-- Cabañas Quinta Rancho Viejo: datos y fotos de sus cuentas oficiales (18 nov 2026).
-- Cuentas: Facebook facebook.com/quintaranchoviejo ("Quinta Rancho Viejo Cabañas", 3 mil, 90 % de 17 opiniones;
--   "HERMOSA PROPIEDAD CON 5 CABAÑAS MUY CERCA DEL CENTRO ... CONTAMOS CON ALBERCA CLIMATIZADA"; 414 122 8246, también
--   WhatsApp; hotelquintaranchoviejo@gmail.com; publicación del 21 oct 2026, marcada "Contenido de IA") e Instagram
--   @quintaranchoviejo ("QUINTA VACACIONAL CON ALBERCA Y ESPACIO PARA EVENTOS CON ALOJAMIENTO EN 5 CABAÑAS RÚSTICAS";
--   414 122 8246; última publicación del 2 abr 2026).
-- Teléfono: sus publicaciones de 2018 a 2023 dan "Reservaciones 4142196469", el de la base (y del directorio de
--   Turismo): así se confirma que es este lugar. Desde oct 2025 publican el 414 122 8246: se usa ese.
-- No publican dirección: se queda la de la base (Turismo y DENUE, que registra su salón de eventos en la misma calle).
-- Fotos de su Instagram (sin etiqueta de IA): alberca (p/DPsDZtrD3JV, 11 oct 2025), jardín con las cabañas
--   (p/DQKiM6Vj-ms, 23 oct 2025), una cabaña por fuera (p/DPsEo8-j_gH, 11 oct 2025), dos recámaras de madera
--   (p/DPothS-jnU5, 10 oct 2025; p/DQPjfq1Dxzl, 25 oct 2025) y el comedor techado (p/C0tuOiBOo7b, 11 dic 2023).
BEGIN;
UPDATE places SET
  phone_number = '414-122-8246',
  whatsapp_number = '414-122-8246',
  email = 'hotelquintaranchoviejo@gmail.com',
  instagram_url = 'https://www.instagram.com/quintaranchoviejo/',
  facebook_url = 'https://www.facebook.com/quintaranchoviejo',
  short_description = $v$Cinco cabañas rústicas de madera con alberca climatizada y jardín para eventos$v$,
  full_description = $v$Quinta vacacional con cinco cabañas rústicas de madera en la calle Prof. Francisco Martínez Elías, en el Barrio de la Magdalena, a 1.9 km de la Plaza Miguel Hidalgo. Las cabañas rodean un jardín con árboles y una alberca climatizada, y tiene un comedor techado y un jardín para eventos sociales. Reservas por teléfono o WhatsApp.$v$,
  amenities = ARRAY[$v$Alberca$v$, $v$Alberca climatizada$v$, $v$Bodas y eventos$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/quinta-rancho-viejo-alberca.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/quinta-rancho-viejo-cabanas.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/quinta-rancho-viejo-recamara.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/quinta-rancho-viejo-cabana.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/quinta-rancho-viejo-recamara2.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/quinta-rancho-viejo-comedor.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/quinta-rancho-viejo-alberca.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = 'b94dcf1a-a598-5805-bc8c-2127c5a0ae85'; -- Cabañas Quinta Rancho Viejo
COMMIT;
