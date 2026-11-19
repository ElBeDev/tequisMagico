-- APLICADA el 2026-11-18 en la base del VPS, con respaldo previo en /root/respaldos/places-20261118-cortijo.sql.
-- El Cortijo: datos y fotos de su cuenta oficial (18 nov 2026).
-- Cuenta: Instagram @el_cortijo_restaurante ("El Cortijo Tradición Mexicana", 36 publicaciones; "Cocina Mexicana y
--   tradición. Dentro de @hotellaquerenciatx"; "Juárez Ote. s/n, Hotel La Querencia", igual a la base). Varias
--   publicaciones son compartidas con el Instagram del hotel. Última publicación: 26 mar 2026.
-- Teléfono: sus publicaciones dicen "Haz tu reserva llamando al 414 1062170" (buffet de barbacoa, nov 2025), el mismo de
--   reservaciones de la bio del hotel. El 414 100 7295 de la base no aparece: se reemplaza. Sin Facebook propio.
-- Buffets: barbacoa los sábados desde las 8:30 (adulto $320, niño $180, con una Coronita de cortesía; nov 2025) y buffet
--   dominical de 8:30 a 12:30 (adulto $270, niño $180; publicación fija). Platillos en sus publicaciones: quesabirrias,
--   pulpo, huevos ahogados en mole, paella, chamorro en mole, gin de frutos rojos de la barra y cena navideña para llevar
--   por temporada. No publica horario del restaurante: se deja vacío.
-- Fotos de su Instagram: platillo con el comedor al fondo (p/DTdY08UDqKV, 13 ene 2026, recortada para quitar su logo),
--   paella en la terraza frente al jardín (p/DQpDJCeDnwz, oct 2025, recortada para quitar el texto y el logo), pulpo
--   (p/DHR6kytOJ6a, 16 mar 2025), huevos en mole (p/DGLpdP-O8wS, 17 feb 2025) y chamorro en mole (p/DA-AFYgO_nq).
BEGIN;
UPDATE places SET
  phone_number = '414-106-2170',
  instagram_url = 'https://www.instagram.com/el_cortijo_restaurante/',
  short_description = $v$Cocina mexicana del Hotel La Querencia, con buffet de barbacoa los sábados$v$,
  full_description = $v$El restaurante del Hotel La Querencia, en la Av. Juárez Oriente, en el Barrio de San Juan, con comedor y terraza frente a los jardines del hotel. Se presenta como "Tradición mexicana": quesabirrias, pulpo, huevos ahogados en mole, chamorro en mole o paella, con barra de coctelería. Los sábados desde las 8:30 de la mañana hay buffet de barbacoa con tortillas hechas a mano, y los domingos, buffet de 8:30 a 12:30. Toma reservaciones por teléfono.$v$,
  price_range = 'moderate',
  amenities = ARRAY[$v$Desayunos$v$, $v$Terraza$v$, $v$Bar$v$, $v$Reservaciones$v$]::text[],
  tags = ARRAY[$v$Mexicana$v$, $v$Barbacoa$v$]::text[],
  image_urls = ARRAY[
    $v$https://panel.tequismagico.com/uploads/lugares/el-cortijo-salon.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/el-cortijo-jardin.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/el-cortijo-pulpo.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/el-cortijo-huevos.jpg$v$,
    $v$https://panel.tequismagico.com/uploads/lugares/el-cortijo-mole.jpg$v$]::text[],
  thumbnail_url = $v$https://panel.tequismagico.com/uploads/lugares/el-cortijo-salon.jpg$v$,
  content_verified = true,
  updated_at = NOW()
WHERE id = '553902ff-88c4-59b7-b1eb-9c0eccfd044e'; -- El Cortijo
COMMIT;
