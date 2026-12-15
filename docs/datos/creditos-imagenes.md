# Créditos de fotos

Las fotos de `places`/`events` son de dos tipos: genéricas de Wikimedia Commons (esta primera tabla) y reales de cada negocio, de su propia web (más abajo). Las de Commons tienen licencias libres que exigen atribución, y son **representativas por categoría** (p. ej. una foto genérica de "quesería" para todos los negocios de esa subcategoría), no necesariamente del negocio exacto — excepción hecha de las de la Plaza Miguel Hidalgo, la Iglesia y los globos, que sí son de Tequisquiapan/Querétaro específicamente.

La app muestra el crédito agregado en Perfil → Créditos de fotos (`ViewsProfileView.swift`). La web (tequismagico.com) usa las mismas fotos de la base y, además, 20 fotos editoriales, 16 de Tequis y 4 de pueblos cercanos (portada, historia, guía), que viven en `web/lib/photos.ts` con autor y licencia; todas aparecen solas en https://tequismagico.com/creditos. Si se reemplaza cualquiera de estas fotos por una real del negocio, hay que quitar su fila de aquí.

| Foto | Autor | Licencia | Uso |
|---|---|---|---|
| [Plaza_principal_en_Tequisquiapan.jpg](https://commons.wikimedia.org/wiki/File:Plaza_principal_en_Tequisquiapan.jpg) | A01651034 MaferGonzález | CC BY-SA 4.0 | turistico/Plaza; eventos: Fiestas Patrias, Año Nuevo en la Plaza, Día de Muertos |
| [Iglesia_Tequisquiapan.jpg](https://commons.wikimedia.org/wiki/File:Iglesia_Tequisquiapan.jpg) | A01197141 Zuriel | CC BY-SA 4.0 | turistico/Templo; evento: Semana Santa |
| [Portales_de_Tequisquiapan.jpg](https://commons.wikimedia.org/wiki/File:Portales_de_Tequisquiapan.jpg) | A01703787 Edith | CC BY-SA 4.0 | turistico/Grutas,Monumento,Museo,Naturaleza,Parque; experiencias/Taller,Tour |
| [Globos_Querétaro.jpg](https://commons.wikimedia.org/wiki/File:Globos_Quer%C3%A9taro.jpg) | Melissaromeroor | CC BY-SA 4.0 | experiencias/Globo Aerostático; evento: Festival del Globo |
| [Cata_de_quesos_y_vino.jpg](https://commons.wikimedia.org/wiki/File:Cata_de_quesos_y_vino.jpg) | Axel Ricardo Ramos Muñoz | CC BY-SA 4.0 | experiencias/Quesería,Viñedo; eventos: Feria Nacional del Queso y Vino, Festival del Vino Joven |
| [Tequis_Hotel_Pool_(4)_-_Flickr_-_Carl_Campbell.jpg](https://commons.wikimedia.org/wiki/File:Tequis_Hotel_Pool_(4)_-_Flickr_-_Carl_Campbell.jpg) | Carl Campbell ([Flickr](https://www.flickr.com/photos/carlbcampbell/50321347871/)) | CC BY 2.0 | experiencias/Balneario,Spa; hospedaje (todas) |
| [Gastronomía_mexicana.jpg](https://commons.wikimedia.org/wiki/File:Gastronom%C3%ADa_mexicana.jpg) | Enrique Damián (Kikeedm) | CC BY-SA 4.0 | gastronomia (todas las subcategorías) — genérica |
| [Artesanías_en_Tequisquiapan.jpg](https://commons.wikimedia.org/wiki/File:Artesan%C3%ADas_en_Tequisquiapan.jpg) | WikiMZC | CC BY-SA 4.0 | compras (todas las subcategorías); evento: Festival de la Cestería |

Asignación aplicada con `database/databaseseed_images.sql`.

## Fotos reales de negocios (5 nov 2026)

Regla: la foto real de un lugar sale **solo de su propia web**, revisada a mano. Desde el 16 nov 2026, si no tiene web, también valen **sus cuentas oficiales** de Facebook o Instagram (ver la sección de esa fecha). Si no tiene ninguna, se queda con la genérica de categoría.

Estas 25 fotos se copiaron a `/srv/tequis/uploads/lugares/` (se sirven desde `panel.tequismagico.com`, ya no son hotlink) y se aplicaron con `database/databaseseed_business_photos_2026-11.sql` y `database/databaseseed_lugares_reales_2026-11.sql`.

| Lugar | Archivo | Página de origen | Archivo original |
|---|---|---|---|
| K'puchinos Restaurant | `kpuchinos-entrada.jpg` | [kpuchinos.com.mx/blog-kpuchinos-tequisquiapan-queretaro](https://kpuchinos.com.mx/blog-kpuchinos-tequisquiapan-queretaro/) | [original](https://kpuchinos.com.mx/wp-content/uploads/2026/04/IMG_5279-scaled.jpg) |
| K'puchinos Restaurant | `kpuchinos-salon.jpg` | [kpuchinos.com.mx/blog-kpuchinos-tequisquiapan-queretaro](https://kpuchinos.com.mx/blog-kpuchinos-tequisquiapan-queretaro/) | [original](https://kpuchinos.com.mx/wp-content/uploads/2023/05/Instalacion-Kpuchinos-2048x1560.png) |
| K'puchinos Restaurant | `kpuchinos-terraza-la-luna.jpg` | [kpuchinos.com.mx/blog-kpuchinos-tequisquiapan-queretaro](https://kpuchinos.com.mx/blog-kpuchinos-tequisquiapan-queretaro/) | [original](https://kpuchinos.com.mx/wp-content/uploads/2023/05/laLunaTerraza.jpeg) |
| K'puchinos Restaurant | `kpuchinos-bar.jpg` | [kpuchinos.com.mx/blog-kpuchinos-tequisquiapan-queretaro](https://kpuchinos.com.mx/blog-kpuchinos-tequisquiapan-queretaro/) | [original](https://kpuchinos.com.mx/wp-content/uploads/2023/06/DSC_1544-scaled-e1686840977709.jpg) |
| K'puchinos Restaurant | `kpuchinos-platillos.jpg` | [kpuchinos.com.mx/blog-kpuchinos-tequisquiapan-queretaro](https://kpuchinos.com.mx/blog-kpuchinos-tequisquiapan-queretaro/) | [original](https://kpuchinos.com.mx/wp-content/uploads/2026/04/IMG_3193-scaled-e1775202211138.jpg) |
| K'puchinos Restaurant | `kpuchinos-escamoles.jpg` | [kpuchinos.com.mx/blog-kpuchinos-tequisquiapan-queretaro](https://kpuchinos.com.mx/blog-kpuchinos-tequisquiapan-queretaro/) | [original](https://kpuchinos.com.mx/wp-content/uploads/2025/04/Escamoles1-2048x1536.jpg) |
| Viñedos Azteca | `vinedos-azteca-fuente.jpg` | [vinedosazteca.com/kowine](https://vinedosazteca.com/kowine/) | [original](https://vinedosazteca.com/kowine/wp-content/uploads/2026/01/Vinedo1.jpg) |
| Viñedos Azteca | `vinedos-azteca-lago.jpg` | [vinedosazteca.com/kowine/nosotros](https://vinedosazteca.com/kowine/nosotros/) | [original](https://vinedosazteca.com/kowine/wp-content/uploads/2025/01/vinedo-azteca_lago-1024x768.webp) |
| Freixenet México | `sala-vive-vinedo.jpg` | [salavive.mx/inicio-2/nuestra-historia](https://salavive.mx/inicio-2/nuestra-historia/) | [original](https://salavive.mx/wp-content/uploads/2022/05/Vinedos-Freixenet-Mexico-historia.jpg) |
| Freixenet México | `sala-vive-edificio.jpg` | [salavive.mx/inicio-2/nuestra-historia](https://salavive.mx/inicio-2/nuestra-historia/) | [original](https://salavive.mx/wp-content/uploads/2022/11/nuestra-historia_NOV22_min.jpg) |
| Freixenet México | `sala-vive-cava.jpg` | [salavive.mx](https://salavive.mx) | [original](https://salavive.mx/wp-content/uploads/2021/09/Botellas-de-vino-espumoso-en-cava-1024x683.jpg) |
| Freixenet México | `sala-vive-cabalgata.jpg` | [salavive.mx/inicio-2/enoturismo/cabalgando-en-vinedos](https://salavive.mx/inicio-2/enoturismo/cabalgando-en-vinedos/) | [original](https://salavive.mx/wp-content/uploads/2022/05/Enoturismo-Freixenet-Mexico-cabalgando.jpg) |
| Freixenet México | `sala-vive-tunel.jpg` (16 nov 2026; sustituye a la cabalgata y al edificio) | [salavive.mx/inicio-2/enoturismo/visita-sala-vive](https://salavive.mx/inicio-2/enoturismo/visita-sala-vive/) | [original](https://salavive.mx/wp-content/uploads/2022/03/enoturismo-visita-clasica-freixenet-Mexico.jpg) |
| Freixenet México | `sala-vive-cata.jpg` (16 nov 2026) | [salavive.mx/inicio-2/enoturismo/cata-de-vinos](https://salavive.mx/inicio-2/enoturismo/cata-de-vinos/) | [original](https://salavive.mx/wp-content/uploads/2022/03/enoturismo-cata-de-vinos-Freixenen-Mexico.jpg) |
| Globos Aerostáticos Tequisquiapan | `globos-tequis-hacienda.jpg` | [vuelaenglobo.com/tequisquiapan](https://vuelaenglobo.com/tequisquiapan/) | [original](https://vuelaenglobo.com/wp-content/uploads/2018/06/ale_3750.jpg) |
| Globos Aerostáticos Tequisquiapan | `globos-tequis-despegue.jpg` | [vuelaenglobo.com/tequisquiapan](https://vuelaenglobo.com/tequisquiapan/) | [original](https://vuelaenglobo.com/wp-content/uploads/2018/06/ale_3736.jpg) |
| Globos Aerostáticos Tequisquiapan | `globos-tequis-vinedo.jpg` | [vuelaenglobo.com/tequisquiapan](https://vuelaenglobo.com/tequisquiapan/) | [original](https://vuelaenglobo.com/wp-content/uploads/2018/06/img_8807.jpg) |
| Globos Aerostáticos Tequisquiapan | `globos-tequis-valle.jpg` | [vuelaenglobo.com/tequisquiapan](https://vuelaenglobo.com/tequisquiapan/) | [original](https://vuelaenglobo.com/wp-content/uploads/2018/06/ale_5291.jpg) |
| Globos Aerostáticos Tequisquiapan | `globos-tequis-parroquia.jpg` | [vuelaenglobo.com/tequisquiapan](https://vuelaenglobo.com/tequisquiapan/) | [original](https://vuelaenglobo.com/wp-content/uploads/2018/06/1-VUELO-compartido.jpg) |
| Cava de Quesos Bocanegra | `cava-bocanegra-cava.jpg` | [www.cavabocanegra.com/experiencias](https://www.cavabocanegra.com/experiencias) | [original](https://images.squarespace-cdn.com/content/v1/6194526668de7b677826a3d7/0a2ccbf0-9de0-478b-a363-e0f80a84d899/IMG_2157.jpg) |
| Cava de Quesos Bocanegra | `cava-bocanegra-estantes.jpg` | [www.cavabocanegra.com/cava-de-quesos](https://www.cavabocanegra.com/cava-de-quesos) | [original](https://images.squarespace-cdn.com/content/v1/6194526668de7b677826a3d7/0e874b9b-0559-4101-8b21-4cbd9db076c3/CB_QUESOS_SEP-79.jpg) |
| Cava de Quesos Bocanegra | `cava-bocanegra-queso.jpg` | [www.cavabocanegra.com](https://www.cavabocanegra.com/) | [original](https://images.squarespace-cdn.com/content/v1/6194526668de7b677826a3d7/d319e678-bfa5-44a0-9004-9fa8852d9020/CB_QUESOS_SEP-86.jpg) |
| Cava de Quesos Bocanegra | `cava-bocanegra-terraza.jpg` | [www.cavabocanegra.com/restaurante](https://www.cavabocanegra.com/restaurante) | [original](https://images.squarespace-cdn.com/content/v1/6194526668de7b677826a3d7/8f573f29-6b6d-40a3-b3c3-e2c268f57772/CBN_FIESTA_PAPALOTES-146.jpg) |
| Bodegas De Cote | `de-cote-vista-aerea.jpg` | [decote.mx](https://decote.mx) | [original](https://decote.mx/mediamanager/33df3d065f0130255d455a86c0f3ea7d2cacbc58.jpg) |
| Bodegas De Cote | `de-cote-barricas.jpg` | [decote.mx/blog/posts/clima_en_de_cote_el_sol_la_temperatura_y_las_lluvias_en_el_vinedo](https://decote.mx/blog/posts/clima_en_de_cote_el_sol_la_temperatura_y_las_lluvias_en_el_vinedo) | [original](https://decote.mx/mediamanager/5b1bcaecff428c9a5b3e835b6f99a80f4e806b22.jpg) |
| Finca VAI | `finca-vai-rancho.jpg` | [www.quesosvai.com/nosotros.html](https://www.quesosvai.com/nosotros.html) | [original](https://www.quesosvai.com/images/12.jpg) |
| Finca VAI | `finca-vai-sotano.jpg` | [www.quesosvai.com/nosotros.html](https://www.quesosvai.com/nosotros.html) | [original](https://www.quesosvai.com/images/11.jpg) |

⚠️ **Permisos**: ninguna tiene autorización escrita del negocio. Hay que pedirla o quitarlas. Si un negocio lo pide, borra su archivo y cambia `image_urls` y `thumbnail_url` en `places`. Se descartaron dos: una de Globos firmada "© Samuel Vega", porque tiene otro autor, y la fachada de K'puchinos, porque es una prueba de color con el texto "Pantone 475" sobre la pared.

**Sin foto real, y por qué:**
- **Mercado Tequesquicalli**: no tiene web. Usa `Tequis009.jpg` de Wikimedia Commons (Thelmadatter, CC BY-SA 4.0), que es de ese mismo mercado y ya se acreditaba en la web; también está en los créditos de la app.
- **Telésforo Trejo, Guadalupano, Parador Colosio, El Oasis y Termas del Rey**: no tenían web el 5 nov (El Oasis y Termas del Rey sí la tienen; ver la sección del 9 nov). Usan las genéricas de categoría ya acreditadas.
- **Viñedos La Redonda**: su web está en mantenimiento y la tienda pide contraseña. Se desactivó el 11 nov 2026 (`database/databasefix_vinedos_2026-11-11.sql`).
- **Los Rosales Viñedos**: `vinedoslosrosales.com.mx` hoy es un sitio de apuestas. El dominio fue secuestrado; no se usó nada de ahí.
- **Hotel Museo La Casona**: `lacasonatequisquiapan.com` redirige a un sitio de tragamonedas, y ese hotel está en otra dirección (Camino al Sauz, no Morelos 11).
- **La Casa del Atrio** y **Hotel Hidalgo**: los que aparecen con ese nombre están en Querétaro capital.
- **Templo, Plaza Miguel Hidalgo, La Pila, Parque La Pila y Presa Centenario**: son lugares públicos, sin web propia.
- **Los otros lugares sin confirmar**: no se les encontró web en un buscador general (5 nov 2026).

## Fotos reales de negocios (9 nov 2026)

Misma regla y mismo destino (`/srv/tequis/uploads/lugares/`), aplicadas con `database/databasefix_lugares_busquedas_2026-11-09.sql`. Investigación en `docs/datos/investigacion-negocios-2026-11.md`. Se convirtieron a JPG y se redujeron a 1920 px como máximo, sin agrandar las chicas (las de ORIGENS miden 500 px en su web). **La Luna Terraza** usa `kpuchinos-terraza-la-luna.jpg`, que ya estaba (de la web de K'puchinos, el mismo negocio).

| Lugar | Archivo | Página de origen | Archivo original |
|---|---|---|---|
| El Maravillas | `el-maravillas-terraza.jpg` | [www.elmaravillas.com.mx](https://www.elmaravillas.com.mx) | [original](https://www.elmaravillas.com.mx/images/Restaurante/Terraza%20+%20iglesia.jpg) |
| El Maravillas | `el-maravillas-tacos.jpg` | [www.elmaravillas.com.mx](https://www.elmaravillas.com.mx) | [original](https://www.elmaravillas.com.mx/images/2026/tacos-olvidados.jpg) |
| El Maravillas | `el-maravillas-camarones.jpg` | [www.elmaravillas.com.mx](https://www.elmaravillas.com.mx) | [original](https://www.elmaravillas.com.mx/images/2026/camarones-roca.jpg) |
| ORIGENS | `origens-platillo.jpg` | [origens.mx](https://origens.mx) | [original](https://origens.mx/wp-content/uploads/2024/05/ORIGENS-SW-Principales-Home-500x350px-01.jpg) |
| ORIGENS | `origens-deli.jpg` | [origens.mx](https://origens.mx) | [original](https://origens.mx/wp-content/uploads/2024/05/ORIGENS-SW-Principales-Home-500x350px-02.jpg) |
| ORIGENS | `origens-patio.jpg` | [origens.mx](https://origens.mx) | [original](https://origens.mx/wp-content/uploads/2024/05/ORIGENS-SW-Principales-Home-500x456px-01.jpg) |
| Río 33 | `rio-33-comedor.jpg` | [hotelesriotequisquiapan.com/restaurants.html](https://www.hotelesriotequisquiapan.com/restaurants.html) | [original](https://webbox.imgix.net/images/mfnwobnjdatqgshi/bc67d772-3259-4069-b535-35ece8f42c7a.jpg) |
| Río 33 | `rio-33-cava.jpg` | [hotelesriotequisquiapan.com/restaurants.html](https://www.hotelesriotequisquiapan.com/restaurants.html) | [original](https://webbox.imgix.net/images/mfnwobnjdatqgshi/4ab3ef9e-1a4a-4c97-a09f-55586162619c.jpg) |
| Espacio Sense Spa – La Casona | `espacio-sense-cabina.jpg` | [lacasonatequisquiapan.mx/es/espacio-sense](https://lacasonatequisquiapan.mx/es/espacio-sense) | [original](https://lacasonatequisquiapan.mx/images/sliders/gal-sense-slider/image-04.jpg) |
| Espacio Sense Spa – La Casona | `espacio-sense-jardin.jpg` | [lacasonatequisquiapan.mx/es/espacio-sense](https://lacasonatequisquiapan.mx/es/espacio-sense) | [original](https://lacasonatequisquiapan.mx/images/sliders/gal-sense-slider/image-01.jpg) |
| Espacio Sense Spa – La Casona | `espacio-sense-temazcal.jpg` | [lacasonatequisquiapan.mx/es/espacio-sense](https://lacasonatequisquiapan.mx/es/espacio-sense) (agregada el 16 nov 2026) | [original](https://lacasonatequisquiapan.mx/images/sliders/gal-sense-slider/image-10.jpg) |
| Espacio Sense Spa – La Casona | `espacio-sense-sauna.jpg` | [lacasonatequisquiapan.mx/es/espacio-sense](https://lacasonatequisquiapan.mx/es/espacio-sense) (agregada el 16 nov 2026) | [original](https://lacasonatequisquiapan.mx/images/sliders/gal-sense-slider/image-05.jpg) |
| Balneario La Vega | `balneario-la-vega-jardin.jpg` | [balneariolavega.mx](https://balneariolavega.mx) | [original](https://balneariolavega.mx/templates/plantilla_balneario/imagenes/fondo-banner.jpg) |
| Vinícola San Juanito | `san-juanito-terraza.jpg` | [www.sanjuanito.com.mx](https://www.sanjuanito.com.mx) | [original](https://www.sanjuanito.com.mx/wp-content/uploads/2024/09/paisaje-bodega.webp) |
| Vinícola San Juanito | `san-juanito-cava.jpg` | [www.sanjuanito.com.mx](https://www.sanjuanito.com.mx) | [original](https://www.sanjuanito.com.mx/wp-content/uploads/2024/09/cava-vinos.webp) |
| Vinícola San Juanito | `san-juanito-cosecha.jpg` | [www.sanjuanito.com.mx](https://www.sanjuanito.com.mx) | [original](https://www.sanjuanito.com.mx/wp-content/uploads/2024/09/Uva-cosecha.webp) |
| Termas del Rey | `termas-del-rey-campamento.jpg` | [www.termasdelrey.com](https://www.termasdelrey.com) | [original](https://irp.cdn-website.com/32521487/dms3rep/multi/opt/camp-1920w.jpg) |
| Termas del Rey | `termas-del-rey-isla.jpg` | [www.termasdelrey.com](https://www.termasdelrey.com) | [original](https://irp.cdn-website.com/32521487/dms3rep/multi/opt/La+Isla-1920w.jpg) |
| Termas del Rey | `termas-del-rey-castillo.jpg` | [www.termasdelrey.com](https://www.termasdelrey.com) (agregada el 16 nov 2026) | [original](https://irp.cdn-website.com/32521487/dms3rep/multi/IMG_4449.jpg) |

⚠️ **Permisos**: igual que las anteriores, sin autorización escrita del negocio.

**Sin foto real, y por qué:** Spa Studio 7 (su única foto es una tira de 1200×301 px), El Oasis (su portada solo tiene un cartel) y el jacuzzi de Espacio Sense (360 px, se descartó). Usan las genéricas de categoría ya acreditadas.

## Fotos reales de hospedaje (10 nov 2026)

Misma regla y mismo destino (`/srv/tequis/uploads/lugares/`), para `database/databaseseed_hospedaje_2026-11-10.sql`. Investigación en `docs/datos/investigacion-hospedaje-2026-11.md`. Todas salen de la web propia de cada hotel y se revisaron a ojo (se descartaron logos, dibujos, banners con texto, fotos del pueblo, de banco y con personas como protagonistas). Se convirtieron a JPG y se redujeron a 1920 px como máximo, sin agrandar las chicas. Las de Arantia y La Casona de San Juanito se bajaron por la API de WordPress de su sitio, porque la página pide verificación anti-bots. **La Casona de San Juanito** usa además `san-juanito-terraza.jpg`, que ya estaba (de la web del mismo viñedo). Sin foto propia (foto genérica de hospedaje): Hotel Sol y Fiesta (su web solo tiene un dibujo y el logo), Hotel Real de TX y Rancho Los Venados (sus webs bloquean descargas automáticas) y todos los del bloque de solo Turismo.

| Lugar | Archivo | Página de origen | Archivo original |
|---|---|---|---|
| Hotel Río Tequisquiapan | `hotel-rio-tequisquiapan-fachada.jpg` | [www.hotelesriotequisquiapan.com/gallery.html](https://www.hotelesriotequisquiapan.com/gallery.html) | [original](https://webbox.imgix.net/images/mfnwobnjdatqgshi/62b0cc18-6121-4820-8f88-258b7dda9da7.jpg) |
| Hotel Río Tequisquiapan | `hotel-rio-tequisquiapan-alberca.jpg` | [www.hotelesriotequisquiapan.com/gallery.html](https://www.hotelesriotequisquiapan.com/gallery.html) | [original](https://webbox.imgix.net/images/mfnwobnjdatqgshi/04272146-84b1-4563-b943-f4e0a39ae9a3.jpg) |
| Hotel Río Tequisquiapan | `hotel-rio-tequisquiapan-jardin.jpg` | [www.hotelesriotequisquiapan.com/gallery.html](https://www.hotelesriotequisquiapan.com/gallery.html) | [original](https://webbox.imgix.net/images/mfnwobnjdatqgshi/17420ac3-3e5a-43c4-9058-d366c7ca3ad6.jpg) |
| Hotel San Carlos | `hotel-san-carlos-fachada.jpg` | [www.hotelsancarlostx.com](https://www.hotelsancarlostx.com/) | [original](https://www.hotelsancarlostx.com/images/hotel-san-carlos-tequisquiapan.jpg) |
| Hotel San Carlos | `hotel-san-carlos-alberca.jpg` | [www.hotelsancarlostx.com/servicios/alberca.php](https://www.hotelsancarlostx.com/servicios/alberca.php) | [original](https://www.hotelsancarlostx.com/images/alberca/jumbotron.jpg) |
| Hotel San Carlos | `hotel-san-carlos-master-suite.jpg` | [www.hotelsancarlostx.com](https://www.hotelsancarlostx.com/) | [original](https://www.hotelsancarlostx.com/images/habitacion-master-suite-hotel-san-carlos-tequis.jpg) |
| Matian Hotel Boutique | `matian-hotel-boutique-alberca.jpg` | [hotelmatian.com/es](https://hotelmatian.com/es) | [original](https://img.guruhotel.dev/insecure/rs:fill:1600:0/g:sm/czM6Ly9ndXJ1aG90ZWxmaWxlcy9wcm9kdWN0aW9uLzBkYzQzMTNmLTQ1NDYtNDE0YS04NGFjLWY4OTU2MDExNDA5Zi9pbWFnZS0xNzg4Mjg5MzEyNjA3LTJoM3Q3ZWwzcXl1LmpwZWc=) |
| Matian Hotel Boutique | `matian-hotel-boutique-jardin.jpg` | [hotelmatian.com/es](https://hotelmatian.com/es) | [original](https://img.guruhotel.dev/insecure/rs:fill:1600:0/g:sm/czM6Ly9ndXJ1aG90ZWxmaWxlcy9wcm9kdWN0aW9uLzBkYzQzMTNmLTQ1NDYtNDE0YS04NGFjLWY4OTU2MDExNDA5Zi9pbWFnZS0xNzg4Mjg5MzEyNTY1LWl6bmFxOGR2enMuanBlZw==) |
| Matian Hotel Boutique | `matian-hotel-boutique-habitacion.jpg` | [hotelmatian.com/es](https://hotelmatian.com/es) | [original](https://img.guruhotel.dev/insecure/rs:fill:1600:0/g:sm/czM6Ly9ndXJ1aG90ZWxmaWxlcy9wcm9kdWN0aW9uLzBkYzQzMTNmLTQ1NDYtNDE0YS04NGFjLWY4OTU2MDExNDA5Zi9pbWFnZS0xNzg4Mjg5NzU1MDg1LWgxOHk4dWMwOHcuanBn) |
| Hotel La Plaza de Tequisquiapan | `hotel-la-plaza-de-tequisquiapan-fachada.jpg` | [hotelplazatequis.com](https://hotelplazatequis.com) | [original](https://hotelplazatequis.com/wp-content/uploads/2024/10/fechada-hotel-la-plaza-de-tequisquiapan-hero.webp) |
| Hotel La Plaza de Tequisquiapan | `hotel-la-plaza-de-tequisquiapan-alberca.jpg` | [hotelplazatequis.com](https://hotelplazatequis.com) | [original](https://hotelplazatequis.com/wp-content/uploads/2024/10/alberca-jardin-hotel-la-plaza-de-tequisquiapan-img.jpg) |
| Hotel La Plaza de Tequisquiapan | `hotel-la-plaza-de-tequisquiapan-habitacion-jacuzzi.jpg` | [hotelplazatequis.com](https://hotelplazatequis.com) | [original](https://hotelplazatequis.com/wp-content/uploads/2024/10/habitacion-con-jacuzzi-hotel-la-plaza-de-tequisquiapan-img.jpg) |
| Hotel Quinta Tequisquiapan | `hotel-quinta-tequisquiapan-fachada.jpg` | [quintatequisquiapan.mx](http://quintatequisquiapan.mx/) | [original](http://quintatequisquiapan.mx/images/courtyard-03.jpg) |
| Hotel Quinta Tequisquiapan | `hotel-quinta-tequisquiapan-alberca.jpg` | [quintatequisquiapan.mx](http://quintatequisquiapan.mx/) | [original](http://quintatequisquiapan.mx/images/pool-02.jpg) |
| Hotel Quinta Tequisquiapan | `hotel-quinta-tequisquiapan-suite-jacuzzi.jpg` | [quintatequisquiapan.mx](http://quintatequisquiapan.mx/) | [original](http://quintatequisquiapan.mx/images/room-suite-02.jpg) |
| Suites Poza Real | `suites-poza-real-fachada.jpg` | [www.pozareal.com.mx/Galer%C3%ADa](https://www.pozareal.com.mx/Galer%C3%ADa/) | [original](https://www.pozareal.com.mx/gallery_gen/f10741b0b0c2015824c455fa3bb27598_fit.jpg) |
| Suites Poza Real | `suites-poza-real-poza-privada.jpg` | [www.pozareal.com.mx/Galer%C3%ADa](https://www.pozareal.com.mx/Galer%C3%ADa/) | [original](https://www.pozareal.com.mx/gallery_gen/0937e6c23425d2666b8e1833dd0f0195_fit.jpg) |
| Suites Poza Real | `suites-poza-real-alberca.jpg` | [www.pozareal.com.mx/Galer%C3%ADa](https://www.pozareal.com.mx/Galer%C3%ADa/) | [original](https://www.pozareal.com.mx/gallery_gen/eb8b07032627eda492d72d82d840ea6b_fit.jpg) |
| Quinta Los Vela | `quinta-los-vela-jardin.jpg` | [quintalosvela.com.mx/jardines](https://quintalosvela.com.mx/jardines/) | [original](https://quintalosvela.com.mx/wp-content/uploads/2023/07/portada-introduccion-cabanas-quinta-patricia-min.jpg) |
| Quinta Los Vela | `quinta-los-vela-alberca.jpg` | [quintalosvela.com.mx](https://quintalosvela.com.mx/) | [original](https://quintalosvela.com.mx/wp-content/uploads/2025/09/quinta-los-vela-hero-2.jpg) |
| Quinta Los Vela | `quinta-los-vela-cabana.jpg` | [quintalosvela.com.mx/cabanas](https://quintalosvela.com.mx/cabanas/) | [original](https://quintalosvela.com.mx/wp-content/uploads/2023/08/hospedaje-cabana-8-quinta-patricia-portada.jpg) |
| Hotel Boutique La Granja | `hotel-boutique-la-granja-alberca.jpg` | [hotelboutiquelagranja.com](http://hotelboutiquelagranja.com) | [original](https://0201.nccdn.net/1_2/000/000/183/711/img_8437.jpg) |
| Hotel Boutique La Granja | `hotel-boutique-la-granja-patio.jpg` | [hotelboutiquelagranja.com](http://hotelboutiquelagranja.com) | [original](https://0201.nccdn.net/4_2/000/000/03f/ac7/img_9353.jpg) |
| Hotel Boutique La Granja | `hotel-boutique-la-granja-suite.jpg` | [hotelboutiquelagranja.com](http://hotelboutiquelagranja.com) | [original](https://0201.nccdn.net/1_2/000/000/11d/6f6/img_4096-copy-1280x853.jpg) |
| Arantia Hotel Boutique | `arantia-hotel-boutique-alberca.jpg` | [hotelboutiquearantia.com.mx/galeria](https://hotelboutiquearantia.com.mx/galeria/) | [original](https://hotelboutiquearantia.com.mx/wp-content/uploads/2023/08/DSC07256.jpg) |
| Arantia Hotel Boutique | `arantia-hotel-boutique-jardin.jpg` | [hotelboutiquearantia.com.mx/galeria](https://hotelboutiquearantia.com.mx/galeria/) | [original](https://hotelboutiquearantia.com.mx/wp-content/uploads/2023/07/DSC07434.jpg) |
| Arantia Hotel Boutique | `arantia-hotel-boutique-entrada.jpg` | [hotelboutiquearantia.com.mx/galeria](https://hotelboutiquearantia.com.mx/galeria/) | [original](https://hotelboutiquearantia.com.mx/wp-content/uploads/2023/07/DSC07320.jpg) |
| La Casona Tequisquiapan Hotel & Spa | `la-casona-tequisquiapan-hotel-spa-alberca.jpg` | [lacasonatequisquiapan.mx/es/instalaciones](https://lacasonatequisquiapan.mx/es/instalaciones) | [original](https://lacasonatequisquiapan.mx/images/alberca.jpg) |
| La Casona Tequisquiapan Hotel & Spa | `la-casona-tequisquiapan-hotel-spa-terraza.jpg` | [lacasonatequisquiapan.mx/es/instalaciones](https://lacasonatequisquiapan.mx/es/instalaciones) | [original](https://lacasonatequisquiapan.mx/images/terraza.jpg) |
| La Casona Tequisquiapan Hotel & Spa | `la-casona-tequisquiapan-hotel-spa-deluxe-suite.jpg` | [lacasonatequisquiapan.mx/es/habitaciones/deluxe](https://lacasonatequisquiapan.mx/es/habitaciones/deluxe) | [original](https://lacasonatequisquiapan.mx/images/sliders/deluxe/image-01.jpg) |
| Hotel St. George Spa & Temazcal | `hotel-st-george-spa-temazcal-alberca.jpg` | [hotelstgeorge.mx](http://hotelstgeorge.mx/) | [original](http://hotelstgeorge.mx/wp-content/uploads/2024/11/DSC_0520-scaled.jpg) |
| Hotel St. George Spa & Temazcal | `hotel-st-george-spa-temazcal-temazcal.jpg` | [hotelstgeorge.mx/spa](http://hotelstgeorge.mx/spa/) | [original](http://hotelstgeorge.mx/wp-content/uploads/2024/11/Editada-2-1980-scaled.jpg) |
| Hotel St. George Spa & Temazcal | `hotel-st-george-spa-temazcal-habitacion.jpg` | [hotelstgeorge.mx](http://hotelstgeorge.mx/) | [original](http://hotelstgeorge.mx/wp-content/uploads/2024/11/20211030161044_IMG_0781.jpg) |
| La Toscana de Tequisquiapan | `la-toscana-de-tequisquiapan-fogata.jpg` | [www.hoteltoscanadetequisquiapan.com/instalaciones](https://www.hoteltoscanadetequisquiapan.com/instalaciones) | [original](https://images.squarespace-cdn.com/content/v1/63d0384d73628f6370d9c663/185bdb08-6b4a-4862-8d54-fbed7215d4bc/DSC07896.jpg?format=1500w) |
| La Toscana de Tequisquiapan | `la-toscana-de-tequisquiapan-habitacion.jpg` | [www.hoteltoscanadetequisquiapan.com/instalaciones](https://www.hoteltoscanadetequisquiapan.com/instalaciones) | [original](https://images.squarespace-cdn.com/content/v1/63d0384d73628f6370d9c663/33c6b90c-f40b-4534-bf11-0c465d55eede/IMG_6571.JPG?format=1500w) |
| La Toscana de Tequisquiapan | `la-toscana-de-tequisquiapan-terraza.jpg` | [www.hoteltoscanadetequisquiapan.com/instalaciones](https://www.hoteltoscanadetequisquiapan.com/instalaciones) | [original](https://images.squarespace-cdn.com/content/v1/63d0384d73628f6370d9c663/4ea17f62-2974-4c5e-8e7b-741ab000b3d2/IMG_6605.JPG?format=1500w) |
| Villa Bugambilia | `villa-bugambilia-alberca.jpg` | [www.villabugambilia.mx](https://www.villabugambilia.mx) | [original](https://images.squarespace-cdn.com/content/v1/65539047a17a3e443a71321e/bc54c5e4-4e75-47f8-955f-4330437b005f/WhatsApp+Image+2023-10-12+at+9.38.53+PM.jpeg?format=1500w) |
| Villa Bugambilia | `villa-bugambilia-cabana.jpg` | [www.villabugambilia.mx](https://www.villabugambilia.mx) | [original](https://images.squarespace-cdn.com/content/v1/65539047a17a3e443a71321e/75c5562e-8821-4380-8031-21b1e9027dc3/IMG_0237.jpg?format=1500w) |
| Villa Bugambilia | `villa-bugambilia-habitacion.jpg` | [www.villabugambilia.mx](https://www.villabugambilia.mx) | [original](https://images.squarespace-cdn.com/content/v1/65539047a17a3e443a71321e/0c130cf2-9907-458e-a851-b845799c6680/WhatsApp+Image+2025-06-09+at+12.13.36+p.m.+%281%29.jpeg?format=1500w) |
| Salterra Glamping | `salterra-glamping-tienda.jpg` | [www.salterraglamping.com](https://www.salterraglamping.com) | [original](https://imagedelivery.net/xaKlCos5cTg_1RWzIu_h-A/03d373f5-24db-4fef-bd73-3b34c2582900/public) |
| Salterra Glamping | `salterra-glamping-vista-aerea.jpg` | [www.salterraglamping.com](https://www.salterraglamping.com) | [original](https://imagedelivery.net/xaKlCos5cTg_1RWzIu_h-A/09f1ee20-7f89-4b05-033b-e8b95f70ba00/public) |
| Salterra Glamping | `salterra-glamping-estanque.jpg` | [www.salterraglamping.com](https://www.salterraglamping.com) | [original](https://imagedelivery.net/xaKlCos5cTg_1RWzIu_h-A/6bb63a90-3570-4d38-c68a-cf4930eeb500/public) |
| Hotel Villa Antigua | `hotel-villa-antigua-jardin.jpg` | [www.villa-antigua.com.mx/galeria.html](http://www.villa-antigua.com.mx/galeria.html) | [original](http://www.villa-antigua.com.mx/img/VA-08.jpg) |
| Hotel Villa Antigua | `hotel-villa-antigua-alberca.jpg` | [www.villa-antigua.com.mx/galeria.html](http://www.villa-antigua.com.mx/galeria.html) | [original](http://www.villa-antigua.com.mx/img/VA-14.jpg) |
| Hotel Villa Antigua | `hotel-villa-antigua-terraza.jpg` | [www.villa-antigua.com.mx/galeria.html](http://www.villa-antigua.com.mx/galeria.html) | [original](http://www.villa-antigua.com.mx/img/VA-04.jpg) |
| Hotel & Spa Hacienda Tres Vidas | `hotel-spa-hacienda-tres-vidas-alberca.jpg` | [haciendatresvidas.com.mx](https://haciendatresvidas.com.mx/) | [original](https://img1.wsimg.com/isteam/ip/58999d59-7816-4f37-96f1-d8d53786b683/WhatsApp%20Image%202023-04-23%20at%206.10.53%20-d104c8f.jpeg) |
| Hotel & Spa Hacienda Tres Vidas | `hotel-spa-hacienda-tres-vidas-fachada.jpg` | [haciendatresvidas.com.mx](https://haciendatresvidas.com.mx/) | [original](https://img1.wsimg.com/isteam/ip/58999d59-7816-4f37-96f1-d8d53786b683/WhatsApp%20Image%202023-04-23%20at%206.08.26%20PM.jpeg) |
| Hotel & Spa Hacienda Tres Vidas | `hotel-spa-hacienda-tres-vidas-habitacion.jpg` | [haciendatresvidas.com.mx](https://haciendatresvidas.com.mx/) | [original](https://img1.wsimg.com/isteam/ip/58999d59-7816-4f37-96f1-d8d53786b683/_CHG9862.jpg) |
| La Casona de San Juanito | `la-casona-de-san-juanito-habitacion.jpg` | [www.sanjuanito.com.mx/la-casona](https://www.sanjuanito.com.mx/la-casona/) | [original](https://www.sanjuanito.com.mx/wp-content/uploads/2024/12/Sobre-la-casona-img.webp) |
| La Casona de San Juanito | `la-casona-de-san-juanito-comedor.jpg` | [www.sanjuanito.com.mx/la-casona](https://www.sanjuanito.com.mx/la-casona/) | [original](https://www.sanjuanito.com.mx/wp-content/uploads/2024/12/la-casona-cover-img.webp) |

## Fotos reales de negocios: gastronomía (10 nov 2026)

Misma regla y mismo destino (`/srv/tequis/uploads/lugares/`), para `database/databaseseed_gastronomia_2026-11-10.sql`. Investigación en `docs/datos/investigacion-gastronomia-2026-11.md`. Se convirtieron a JPG y se redujeron a 1920 px como máximo, sin agrandar las chicas (las del Hotel La Plaza miden 960 px en su web y la de Rincón Austriaco, 640 px). Las de La Valentina, Las Brasas y La Cantina son de la web del Hotel La Plaza, dueño de los tres. Se descartaron: el banner con texto de Rincón Mexicano, las fotos de banco de El Atorón, la foto con texto de Capricho's y sus páginas de menú, y las ilustraciones de La Palapa Sensorial; esos lugares llevan la foto genérica de Commons.

| Lugar | Archivo | Página de origen | Archivo original |
|---|---|---|---|
| La Valentina | `la-valentina-comedor.jpg` | [hotelplazatequis.com/restaurantes-en-tequisquiapan](https://hotelplazatequis.com/restaurantes-en-tequisquiapan/) | [original](https://hotelplazatequis.com/wp-content/uploads/2024/11/restaurante-la-valentina-cocina-mexicana-y-buffet-dominical.jpg) |
| Las Brasas | `las-brasas-entrada.jpg` | [hotelplazatequis.com/restaurantes-en-tequisquiapan](https://hotelplazatequis.com/restaurantes-en-tequisquiapan/) | [original](https://hotelplazatequis.com/wp-content/uploads/2024/11/restaurante-las-brasas-especialidad-en-carnes-al-carbon.jpg) |
| La Cantina (Hotel La Plaza) | `la-cantina-barra.jpg` | [hotelplazatequis.com/restaurantes-en-tequisquiapan](https://hotelplazatequis.com/restaurantes-en-tequisquiapan/) | [original](https://hotelplazatequis.com/wp-content/uploads/2024/11/restaurante-la-cantina-el-bar-de-tequisquiapan.jpg) |
| Capricho's | `capricho-s-comedor.jpg` | [caprichosrestaurante-com.webnode.mx](https://caprichosrestaurante-com.webnode.mx/) | [original](https://eb95ecd7c0.cbaul-cdnwnd.com/e50b489cfaae3496f6adde4d736d1c1a/200000095-4aaaa4aaab/cap.%202.jpg) |
| Capricho's | `capricho-s-salon.jpg` | [caprichosrestaurante-com.webnode.mx/el-restaurante](https://caprichosrestaurante-com.webnode.mx/el-restaurante/) | [original](https://eb95ecd7c0.cbaul-cdnwnd.com/e50b489cfaae3496f6adde4d736d1c1a/200000077-bd066bd069/Eventos%202.jpg) |
| Rincón Austriaco | `rincon-austriaco-tabla.jpg` | [rinconaustriaco.com.mx](https://rinconaustriaco.com.mx/) | [original](https://rinconaustriaco.com.mx/wp-content/uploads/2024/02/20140129_IMG_2646.jpg) |
| Alux Resto Café | `alux-resto-cafe-chilaquiles.jpg` | [casaaluxtx.wixsite.com/tequis](https://casaaluxtx.wixsite.com/tequis) | [original](https://static.wixstatic.com/media/d4ee0c_d0d2a60e725d41a49a89c28720d4c977~mv2.jpg) |
| Alux Resto Café | `alux-resto-cafe-hotcakes.jpg` | [casaaluxtx.wixsite.com/tequis](https://casaaluxtx.wixsite.com/tequis) | [original](https://static.wixstatic.com/media/d4ee0c_5794ada7246a4e83916b28ea594d47f0~mv2.jpg) |
| Alux Resto Café | `alux-resto-cafe-cafe.jpg` | [casaaluxtx.wixsite.com/tequis](https://casaaluxtx.wixsite.com/tequis) | [original](https://static.wixstatic.com/media/d4ee0c_5011bfe6c8d74b47880733b8dffea238~mv2.jpg) |
| La Casa del Horno | `la-casa-del-horno-terraza.jpg` | [www.lacasadelhorno.com.mx](https://www.lacasadelhorno.com.mx/) | [original](https://static.wixstatic.com/media/b704d8_6967ac017f044f00a85044eda205881d~mv2.jpeg) |
| La Casa del Horno | `la-casa-del-horno-fachada.jpg` | [www.lacasadelhorno.com.mx](https://www.lacasadelhorno.com.mx/) | [original](https://static.wixstatic.com/media/b704d8_954033890481490c943d23bb41eb1b6e~mv2.jpeg) |
| La Casa del Horno | `la-casa-del-horno-patio.jpg` | [www.lacasadelhorno.com.mx](https://www.lacasadelhorno.com.mx/) | [original](https://static.wixstatic.com/media/b704d8_d726ac86626449f38e8d47d4a69c334a~mv2.jpeg) |

## Fotos reales de negocios: balnearios y viñedos (10 nov 2026)

Misma regla y mismo destino (`/srv/tequis/uploads/lugares/`), aplicadas con `database/databaseseed_balnearios_vinedos_2026-11-10.sql`. Investigación en `docs/datos/investigacion-balnearios-globo-vinedos-2026-11.md`. Se convirtieron a JPG y se redujeron a 1920 px como máximo, sin agrandar las chicas. **Norte B** solo tiene fotos en tiras panorámicas; se usó la menos estrecha (2500×907). **Viajes y Enoturismo**, **Viña Magal** y **Vinícola San Patricio** se quedan con la genérica de viñedo (la primera solo tiene separadores gráficos en su web; las otras dos no tienen web que funcione).

| Lugar | Archivo | Página de origen | Archivo original |
|---|---|---|---|
| Parque Acuático El Oasis | `parque-acuatico-el-oasis-olas.jpg` | [eloasistequisquiapan.com](https://eloasistequisquiapan.com) (Galería) | [original](https://eloasistequisquiapan.com/storage/media/gallery/fTukBW7e0waplfrJ6gsWbVSx83W8nmn2VxlpWyn0.jpg) |
| Parque Acuático El Oasis | `parque-acuatico-el-oasis-vista.jpg` | [eloasistequisquiapan.com](https://eloasistequisquiapan.com) (Galería) | [original](https://eloasistequisquiapan.com/storage/media/gallery/TllZIpKDZZVpaKLUN8NKvKLDzSMC5DPdKCKh5DCU.jpg) |
| Parque Acuático El Oasis | `parque-acuatico-el-oasis-toboganes.jpg` | [eloasistequisquiapan.com](https://eloasistequisquiapan.com) (Galería) | [original](https://eloasistequisquiapan.com/storage/media/gallery/lKqsfgbHsQ4ics3zHeyk8IIrRev0FGEkbkZfAtFg.jpg) |
| Parque Acuático El Oasis | `parque-acuatico-el-oasis-fantasia.jpg` | [eloasistequisquiapan.com](https://eloasistequisquiapan.com) (Galería, agregada el 16 nov 2026) | [original](https://eloasistequisquiapan.com/storage/media/gallery/GFmDgUYbEuipPpQS52GfMP1kLrWqxq5aW7SqZucA.jpg) |
| Parque Acuático El Oasis | `parque-acuatico-el-oasis-campamento.jpg` | [eloasistequisquiapan.com](https://eloasistequisquiapan.com) (Galería, agregada el 16 nov 2026) | [original](https://eloasistequisquiapan.com/storage/media/gallery/wqp890M52wSP9eJ4VBb4Dh8vPuKGviT1FG5CPwHe.jpg) |
| Norte B | `norte-b-bodega.jpg` (retirada el 16 nov 2026: tira panorámica; ver abajo) | [norteb.mx](https://norteb.mx) | [original](https://norteb.mx/wp-content/uploads/2020/02/seccion-vinos.jpg) |
| CR Vinos MX | `cr-vinos-mx-picnic.jpg` | [crvinosmx.com/enotourism/experiences](https://crvinosmx.com/enotourism/experiences) | [original](https://cdn.sanity.io/images/25ql29fy/production/378d1879e986d0d300b66f9620c3afc9c0e937cc-5184x3456.jpg) |
| CR Vinos MX | `cr-vinos-mx-tanques.jpg` | [crvinosmx.com/enotourism/experiences](https://crvinosmx.com/enotourism/experiences) | [original](https://cdn.sanity.io/images/25ql29fy/production/c02db05fdfa682998843f6b749a685902e90322d-1080x1080.jpg) |
| CR Vinos MX | `cr-vinos-mx-cartinto.jpg` | [crvinosmx.com/restaurant](https://crvinosmx.com/restaurant) | [original](https://cdn.sanity.io/images/25ql29fy/production/15f23ea55f168cfd49c6c14f1a363e966c13a63f-6240x4160.jpg) |
| Viñedo La Revuelta | `vinedo-la-revuelta-vinedo.jpg` | [larevuelta.com.mx](https://larevuelta.com.mx) | [original](https://img1.wsimg.com/isteam/ip/235efc7c-73f3-4650-85cd-ce9ee72e249b/IMG_9268.JPG) |
| Viñedo La Revuelta | `vinedo-la-revuelta-comedor.jpg` | [larevuelta.com.mx](https://larevuelta.com.mx) | [original](https://img1.wsimg.com/isteam/ip/235efc7c-73f3-4650-85cd-ce9ee72e249b/WhatsApp%20Image%202021-10-27%20at%2018.46.34.jpeg) |
| Viñedo La Revuelta | `vinedo-la-revuelta-platillo.jpg` | [larevuelta.com.mx/gran-reserva](https://larevuelta.com.mx/gran-reserva) | [original](https://img1.wsimg.com/isteam/ip/235efc7c-73f3-4650-85cd-ce9ee72e249b/WhatsApp%20Image%202021-10-27%20at%2018.47.12.jpeg) |

## Fotos reales de negocios: altas con el DENUE (11 nov 2026)

Misma regla y mismo destino (`/srv/tequis/uploads/lugares/`), para `database/databaseseed_denue_2026-11-11.sql`. Todas salen de la web propia de cada negocio (confirmada con el teléfono o la dirección del DENUE y de Turismo) y se revisaron a ojo. Se convirtieron a JPG y se redujeron a 1920 px como máximo, sin agrandar las chicas. Los otros 79 negocios de esa alta no tienen web propia que funcione y se quedan con la genérica de su categoría.

| Lugar | Archivo | Página de origen | Archivo original |
|---|---|---|---|
| MD Turismo y Experiencias | `md-turismo-y-experiencias-tranvia-vinedo.jpg` | [mdturismoyexperiencias.com/productos/tranvia-tequisquiapan](https://www.mdturismoyexperiencias.com/productos/tranvia-tequisquiapan/) | [original](https://dcdn-us.mitiendanube.com/stores/004/612/648/products/img_20191223_143841-5d80635bf68a3a3ed217278931765170-1024-1024.webp) |
| MD Turismo y Experiencias | `md-turismo-y-experiencias-tram-43.jpg` | [mdturismoyexperiencias.com/productos/tranvia-tequisquiapan](https://www.mdturismoyexperiencias.com/productos/tranvia-tequisquiapan/) | [original](https://dcdn-us.mitiendanube.com/stores/004/612/648/products/_ago7223-99895ac6ac4309df6117257385263563-1024-1024.webp) |
| MD Turismo y Experiencias | `md-turismo-y-experiencias-tranvia-paseo.jpg` | [mdturismoyexperiencias.com/productos/tranvia-tequisquiapan](https://www.mdturismoyexperiencias.com/productos/tranvia-tequisquiapan/) (agregada el 16 nov 2026) | [original](https://dcdn-us.mitiendanube.com/stores/004/612/648/products/_ago7252-45b62451269a88bc8e17257377417833-1024-1024.webp) |
| MD Turismo y Experiencias | `md-turismo-y-experiencias-chocolate-vino.jpg` | [mdturismoyexperiencias.com, tour nocturno](https://www.mdturismoyexperiencias.com/productos/tour-nocturno-gastronomico-sabor-de-la-noche-en-tequisquiapan/) (agregada el 16 nov 2026) | [original](https://dcdn-us.mitiendanube.com/stores/004/612/648/products/vino-choco-d20b43725b2bc5debd17235086784460-1024-1024.webp) |
| TX Ecotours | `tx-ecotours-ruta-4x4.jpg` | [txecotours.com/rutas](https://txecotours.com/rutas) | [original](https://img1.wsimg.com/isteam/ip/35ea4618-6a4e-4e88-9f5b-ce672b680c30/Magia%20tres%20rzrs%20(2).jpg) |
| TX Ecotours | `tx-ecotours-mina-de-opalo.jpg` | [txecotours.com/rutas](https://txecotours.com/rutas) | [original](https://img1.wsimg.com/isteam/ip/35ea4618-6a4e-4e88-9f5b-ce672b680c30/79fb964d-678c-4b65-94d3-c7e5ccefeb47.jpg) |
| TX Ecotours | `tx-ecotours-presa-atardecer.jpg` | [txecotours.com/rutas](https://txecotours.com/rutas) | [original](https://img1.wsimg.com/isteam/ip/35ea4618-6a4e-4e88-9f5b-ce672b680c30/txe2.jpg) |
| Quesería La Vaca Feliz | `queseria-la-vaca-feliz-fachada-auditorio.jpg` | [lavacafeliz.com.mx/sucursales.html](https://lavacafeliz.com.mx/sucursales.html) | [original](https://lavacafeliz.com.mx/imgque/Heroes2.jpg) |
| Quesería La Vaca Feliz | `queseria-la-vaca-feliz-fachada-juarez.jpg` | [lavacafeliz.com.mx/sucursales.html](https://lavacafeliz.com.mx/sucursales.html) | [original](https://lavacafeliz.com.mx/imgque/Maridelfi2.jpg) |
| Quesería La Vaca Feliz | `queseria-la-vaca-feliz-quesos.jpg` | [lavacafeliz.com.mx](https://lavacafeliz.com.mx/) | [original](https://lavacafeliz.com.mx/img/IMG-20240811-WA0004.jpg) |
| Quesería La Vaca Feliz | `queseria-la-vaca-feliz-tabla.jpg` | [lavacafeliz.com.mx](https://lavacafeliz.com.mx/) | [original](https://lavacafeliz.com.mx/img/IMG-20240811-WA0011.jpg) |
| Xayu | `xayu-comedor.jpg` | [xayurestaurante.com](https://www.xayurestaurante.com/) | [original](https://static.wixstatic.com/media/5cc8ec_5370d735fad1493daa39f0441481f708~mv2.jpg) |
| Hotel Casa de Vino | `hotel-casa-de-vino-patio.jpg` | [hotelcasadevino.com](https://www.hotelcasadevino.com/) | [original](https://irp.cdn-website.com/f8909327/dms3rep/multi/opt/Hotel-casa-de-vino-tequisquiapan-queretaro+%281%29-1920w.webp) |
| Hotel Casa de Vino | `hotel-casa-de-vino-habitacion-superior-king.jpg` | [hotelcasadevino.com/habitaciones](https://www.hotelcasadevino.com/habitaciones) | [original](https://irp.cdn-website.com/f8909327/dms3rep/multi/opt/hotel-casa-de-vino-habitacion-superior-King-tequisquiapan+%2811%29-1920w.webp) |
| Hotel Casa de Vino | `hotel-casa-de-vino-jacuzzi.jpg` | [hotelcasadevino.com/restaurant](https://www.hotelcasadevino.com/restaurant) | [original](https://irp.cdn-website.com/f8909327/dms3rep/multi/opt/Casa+del+vino+Rose+y+brindis+%287%29-1920w.webp) |
| Hotel Casa de Vino | `hotel-casa-de-vino-habitacion-superior.jpg` | [hotelcasadevino.com/habitacion-superior](https://www.hotelcasadevino.com/habitacion-superior) | [original](https://irp.cdn-website.com/f8909327/dms3rep/multi/opt/HOTEL+CASA+DE+VINO-cb8a0814-1920w.webp) |
| Hotel Casa de Vino | `hotel-casa-de-vino-entrada.jpg` | [hotelcasadevino.com](https://www.hotelcasadevino.com/) | [original](https://irp.cdn-website.com/f8909327/dms3rep/multi/opt/Hotel-casa-de-vino-tequisquiapan-queretaro+%285%29-1920w.webp) |

## Viñedos: acomodo (11 nov 2026)

Misma regla y mismo destino (`/srv/tequis/uploads/lugares/`), aplicadas con `database/databasefix_vinedos_2026-11-11.sql`. Cuando la web propia está caída, en mantenimiento o el dominio ya no es del negocio, se vale su copia en el [Internet Archive](https://web.archive.org/) de cuando sí era suya (sigue siendo la web del negocio). No se usan agregadores (viñedosqueretaro.com, queretaro.travel), TripAdvisor ni Instagram.

| Lugar | Archivo | Página de origen | Archivo original |
|---|---|---|---|
| Los Rosales Viñedos | `los-rosales-vinedos-uvas.jpg` | [vinedoslosrosales.com.mx (archivo, 2018-12-08)](http://web.archive.org/web/20181208042339/http://vinedoslosrosales.com.mx/) | [original](http://web.archive.org/web/20181208042339im_/http://vinedoslosrosales.com.mx/images/slide_vinedo.jpg) |
| Los Rosales Viñedos | `los-rosales-vinedos-barricas.jpg` | [vinedoslosrosales.com.mx (archivo, 2018-07-28)](http://web.archive.org/web/20180728065556/http://vinedoslosrosales.com.mx/) | [original](http://web.archive.org/web/20180728065556im_/http://www.vinedoslosrosales.com.mx/images/slide_home_2.jpg) |
| Los Rosales Viñedos | `los-rosales-vinedos-botellas.jpg` | [vinedoslosrosales.com.mx (archivo, 2018-07-28)](http://web.archive.org/web/20180728070702/http://vinedoslosrosales.com.mx/) | [original](http://web.archive.org/web/20180728070702im_/http://www.vinedoslosrosales.com.mx/images/slide_home_3.jpg) |
| Los Rosales Viñedos | `los-rosales-vinedos-jardin.jpg` | [vinedoslosrosales.com.mx (archivo, 2018-12-08)](http://web.archive.org/web/20181208034443/http://vinedoslosrosales.com.mx/) | [original](http://web.archive.org/web/20181208034443im_/http://vinedoslosrosales.com.mx/images/slide_vinos.jpg) |
| Los Rosales Viñedos | `los-rosales-vinedos-barrica.jpg` | [vinedoslosrosales.com.mx (archivo, 2018-12-08)](http://web.archive.org/web/20181208033804/http://vinedoslosrosales.com.mx/) | [original](http://web.archive.org/web/20181208033804im_/http://vinedoslosrosales.com.mx/images/slide_nosotros.jpg) |

## Vinícola Tequisquiapan (16 nov 2026)

La ficha decía que no tenía web, pero sí la tiene. Tres fotos son de [vinicolatequisquiapanboutique.com](https://www.vinicolatequisquiapanboutique.com/) y la del patio es de su Instagram oficial, que da la misma dirección. Se descartaron las fotos donde el protagonista es un cliente, el render de una botella, la de la plaza del pueblo y la del patio durante un evento.

| Lugar | Archivo | Página de origen | Archivo original |
|---|---|---|---|
| Vinícola Tequisquiapan | `vinicola-tequisquiapan-salon.jpg` | [vinicolatequisquiapanboutique.com](https://www.vinicolatequisquiapanboutique.com/) | [original](https://www.vinicolatequisquiapanboutique.com/images/imagen-20de-20whatsapp-202024-06-05-20a-20las-2012.23.57_7119116c.jpg) |
| Vinícola Tequisquiapan | `vinicola-tequisquiapan-cata.jpg` | [vinicolatequisquiapanboutique.com/cataVinos](https://www.vinicolatequisquiapanboutique.com/cataVinos/index.html) | [original](https://www.vinicolatequisquiapanboutique.com/cataVinos/images/fotos5.png) (convertida a JPG) |
| Vinícola Tequisquiapan | `vinicola-tequisquiapan-desayuno.jpg` | [vinicolatequisquiapanboutique.com/desayunos](https://www.vinicolatequisquiapanboutique.com/desayunos/index.html) | [original](https://www.vinicolatequisquiapanboutique.com/images/img_6438-202-20-1-.jpg) (reducida a 1600 px) |
| Vinícola Tequisquiapan | `vinicola-tequisquiapan-patio.jpg` | [Instagram @vinicola_tequisquiapan_, 26 jul 2022](https://www.instagram.com/p/Cge-ts8JR5j/) | — |

## Vinícola San Patricio (16 nov 2026)

La ficha decía que su web no respondía; el 16 nov 2026 [vinicolasp.com.mx](https://www.vinicolasp.com.mx/) ya cargaba, con el mismo teléfono de queretaro.travel. Se descartaron las fotos de grupos y personas, los diseños gráficos y los logotipos.

| Lugar | Archivo | Página de origen | Archivo original |
|---|---|---|---|
| Vinícola San Patricio | `vinicola-san-patricio-barricas.jpg` | [vinicolasp.com.mx](https://www.vinicolasp.com.mx/) | [original](https://www.vinicolasp.com.mx/wp-content/uploads/2025/02/barricas.png) (convertida a JPG) |
| Vinícola San Patricio | `vinicola-san-patricio-fachada.jpg` | [vinicolasp.com.mx](https://www.vinicolasp.com.mx/) | [original](https://www.vinicolasp.com.mx/wp-content/uploads/2025/02/378388692_613815600961942_2015451979119934768_n-2.jpg) |
| Vinícola San Patricio | `vinicola-san-patricio-vinedo.jpg` | [vinicolasp.com.mx](https://www.vinicolasp.com.mx/) | [original](https://www.vinicolasp.com.mx/wp-content/uploads/2025/02/414106465_671552885188213_6995592898515857457_n.jpg) |
| Vinícola San Patricio | `vinicola-san-patricio-botellas.jpg` | [vinicolasp.com.mx](https://www.vinicolasp.com.mx/) | [original](https://www.vinicolasp.com.mx/wp-content/uploads/2025/07/IMG_6809-1.jpg) (reducida a 1920 px) |

## Norte B (16 nov 2026)

Cuatro fotos de [norteb.mx](https://norteb.mx/) que sustituyen la tira panorámica. Se descartaron las de personas como protagonistas y las panorámicas.

| Lugar | Archivo | Página de origen | Archivo original |
|---|---|---|---|
| Norte B | `norte-b-entrada.jpg` | [norteb.mx](https://norteb.mx/) | [original](https://norteb.mx/wp-content/uploads/2022/11/Norte-B-01.jpg) |
| Norte B | `norte-b-cervezas.jpg` | [norteb.mx/experiencias](https://norteb.mx/experiencias/) | [original](https://norteb.mx/wp-content/uploads/2022/11/japi-01.jpg) |
| Norte B | `norte-b-cata-vino.jpg` | [norteb.mx/experiencias](https://norteb.mx/experiencias/) | [original](https://norteb.mx/wp-content/uploads/2022/11/binu-03.jpg) |
| Norte B | `norte-b-quesos.jpg` | [norteb.mx/experiencias](https://norteb.mx/experiencias/) | [original](https://norteb.mx/wp-content/uploads/2022/11/zote-02.jpg) |

## Temazcal Tonatiu Iquzayampa (16 nov 2026)

De su web propia, [sites.google.com/view/temazcaltonatiuiquzayampa](https://sites.google.com/view/temazcaltonatiuiquzayampa) (portada). Google Sites solo sirve las imágenes con sesión iniciada, así que no hay enlace directo al original.

| Archivo | Qué es |
|---|---|
| `temazcal-tonatiu-interior.jpg` | Interior del temazcal (fondo de la cabecera), 1280×853 |
| `temazcal-tonatiu-fuego.jpg` | Piedra al rojo en olla de barro ("Fuego") |
| `temazcal-tonatiu-hierbas.jpg` | Hierbas y piedras ("Plantas") |
| `temazcal-tonatiu-vapor.jpg` | Vapor dentro del temazcal |

## Piadina Beer & Kitchen (18 nov 2026)

Dos fotos de su web propia ([lapiadinakitchen.wixsite.com/piadina](https://lapiadinakitchen.wixsite.com/piadina/galeria)), que da el teléfono 55 1011 8296 y la dirección Av. Juárez Poniente 8 de la base. Se descartaron las de la galería con carteles o con clientes.

| Lugar | Archivo | Página de origen | Archivo original |
|---|---|---|---|
| Piadina Beer & Kitchen | `piadina-pizza.jpg` | [Galería](https://lapiadinakitchen.wixsite.com/piadina/galeria) (recortada para quitar la marca "PIADINA") | [original](https://static.wixstatic.com/media/3acc4c_8c5fd3f3651f4130b7f0becb91a1b964~mv2.jpg) |
| Piadina Beer & Kitchen | `piadina-cerveza.jpg` | [Galería](https://lapiadinakitchen.wixsite.com/piadina/galeria) | [original](https://static.wixstatic.com/media/3acc4c_4a82e7e843d045d0b42c6a2720c3abf0~mv2.png) |

## Fotos de cuentas oficiales en redes (16 nov 2026)

Para negocios sin web propia. Una cuenta cuenta como oficial si su teléfono, dirección o web coinciden con los del negocio. Se descartan las imágenes que Facebook o Instagram marcan como "Contenido generado con IA", los carteles, las de banco y aquellas donde el protagonista es un cliente. Sin permiso escrito todavía, igual que las de webs propias.

| Lugar | Archivo | Página de origen | Cómo se confirmó la cuenta |
|---|---|---|---|
| Vinícola Terra Salvador | `terra-salvador-terraza.jpg` | [Facebook, foto de portada del 13 nov 2026](https://www.facebook.com/photo.php?fbid=1188738567060232) | Teléfono 414 140 9038 y correo iguales al DENUE y a tequis.travel; su Instagram @terrasalvador.vinicola enlaza a esa página |
| La Fromelier | `la-fromelier-tabla-plaza.jpg` | [Facebook, 8 jun 2026](https://www.facebook.com/photo.php?fbid=1016373204112678) | Dirección de Matamoros 17, igual que el DENUE; teléfono 427 212 0326 también en los carteles de su Instagram @lafromeliertx |
| La Fromelier | `la-fromelier-tabla-larga.jpg` | [Facebook, 25 mar 2026](https://www.facebook.com/photo.php?fbid=956409153442417) | Misma cuenta |
| La Biquette | `la-biquette-cava.jpg` | [Facebook, 16 abr 2025](https://www.facebook.com/photo.php?fbid=1229900732474619) | Teléfono 414 112 3575, el de tequis.travel; su Instagram @quesoslabiquette enlaza a su dominio |
| La Biquette | `la-biquette-quesos.jpg` | [Facebook, 4 may 2025](https://www.facebook.com/photo.php?fbid=1246190324178993) | Misma cuenta |
| La Biquette | `la-biquette-cabras.jpg` | [Facebook, 20 sep 2025](https://www.facebook.com/photo.php?fbid=1372870268177664) | Misma cuenta |
| Quesos Quiroz | `quesos-quiroz-quesos.jpg` | [Facebook, 1 ene 2026](https://www.facebook.com/photo.php?fbid=1365280678731695) | Andador Morelos 5 y 414 273 2315, iguales a Turismo y el DENUE; su Instagram @quesosquiroz repite el lema "pioneros del queso… desde 1972" |
| Quesos Quiroz | `quesos-quiroz-piocolo.jpg` | [Facebook, 20 nov 2025](https://www.facebook.com/photo.php?fbid=1334299061829857) | Misma cuenta |
| Queserías La Mexicana Olé | `la-mexicana-ole-carrizal.jpg` | [Instagram @lamexicanaoleoficial, 6 nov 2026](https://www.instagram.com/p/DfZ4ObRj6TG/) (fachada de Carrizal 4) | Su Instagram enlaza a lamexicanaole.com, que da el teléfono de la base |
| Viña Magal | `vina-magal-terraza.jpg` | [Facebook, 2 jul 2026](https://www.facebook.com/photo.php?fbid=1426564742612600) | Teléfono 427 229 0487, correo y dirección iguales a tequis.travel y queretaro.travel; su Instagram @vinamagal da el mismo número |
| Viña Magal | `vina-magal-tabla.jpg` | [Instagram @vinamagal, 19 oct 2026](https://www.instagram.com/p/DeribAyxTQx/) | Misma cuenta |
| Yoot Masajes y Bienestar | `yoot-masajes-cabina.jpg` | [Facebook, 15 jul 2024](https://www.facebook.com/photo.php?fbid=908954097910610) (recortada para quitar dos logos) | Teléfonos 55 3727 1001 / 1020, iguales al DENUE y a Turismo; su Instagram @yoottequisquiapan da los mismos |
| Yoot Masajes y Bienestar | `yoot-masajes-fachada.jpg` | [Facebook, 23 nov 2024](https://www.facebook.com/photo.php?fbid=1003306398475379) (recortada para quitar el marco y el texto) | Misma cuenta |
| Xantico Spa | `xantico-spa-jardin.jpg` | [Facebook, 1 sep 2025](https://www.facebook.com/photo.php?fbid=1630734908292314) ("Experiencia Xantico spa Garden") | Su botón de WhatsApp marca 414 114 0271, el del directorio de Turismo; su Instagram @spaxantico da el mismo |
| Xantico Spa | `xantico-spa-piedras.jpg` | [Facebook, 19 mar 2026](https://www.facebook.com/photo.php?fbid=1815437823155354) | Misma cuenta |
| Temazcal Tres Marías | `temazcal-tres-marias-temazcal.jpg` | [Facebook, 16 ene 2025](https://www.facebook.com/photo.php?fbid=1053300126602292) | Margarita 42, 427 182 4352 y su correo, iguales al DENUE y a Turismo |
| Temazcal Tres Marías | `temazcal-tres-marias-alberca.jpg` | [Facebook, 16 ene 2025](https://www.facebook.com/photo.php?fbid=1053300069935631) | Misma cuenta |
| Temazcal Tres Marías | `temazcal-tres-marias-jacuzzi.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=927620892503550) | Misma cuenta |
| Casa Gayatri | `casa-gayatri-temazcal.jpg` | [Facebook, 7 oct 2026](https://www.facebook.com/photo.php?fbid=1401153138883211) | 414 226 3552 y su correo, iguales a Turismo; su Instagram @casagayatri.temazcal enlaza al mismo WhatsApp |
| Casa Gayatri | `casa-gayatri-fuego.jpg` | [Facebook, 7 oct 2026](https://www.facebook.com/photo.php?fbid=1401153112216547) | Misma cuenta |
| Casa Gayatri | `casa-gayatri-camino.jpg` | [Facebook, 7 oct 2026](https://www.facebook.com/photo.php?fbid=1401153115549880) | Misma cuenta |
| Casa Gayatri | `casa-gayatri-jardin.jpg` | [Facebook, 7 oct 2026](https://www.facebook.com/photo.php?fbid=1401153132216545) | Misma cuenta |
| Vino Tours | `vino-tours-barricas.jpg` | [Facebook, 4 jul 2026](https://www.facebook.com/photo.php?fbid=1503530345119951) (Fiesta de la Vendimia) | Niños Héroes 42 y reservaciones@vinotours.mx, iguales al DENUE y a Turismo; su Instagram @vino_tours da la misma dirección |
| Delicias del Mar | `delicias-del-mar-tostadas.jpg` | [Facebook, 12 abr 2021](https://www.facebook.com/photo.php?fbid=4405831822779738) | 441 100 5676, igual a tequis.travel; sus carteles dan el 414 273 5511 del PDF de Turismo |
| Chiltepín | `chiltepin-mariscos-caldo.jpg` | [Instagram @chiltepin_seafood, 10 oct 2026](https://www.instagram.com/p/DeVFQpboyh_/) | 414 231 0019 y Plan de Guadalupe 58, iguales a tequis.travel y al DENUE; su Facebook da el mismo teléfono |
| Chiltepín | `chiltepin-mariscos-interior.jpg` | [Instagram, 12 sep 2026](https://www.instagram.com/p/DdMzu9NO4qm/) | Misma cuenta |
| Chiltepín | `chiltepin-mariscos-pescadillas.jpg` | [Instagram, 7 ago 2026](https://www.instagram.com/p/DbwDtqUOo91/) | Misma cuenta |
| Birria Los Compadres | `birria-los-compadres-birria.jpg` | [Instagram @birria_los_compadres_tequis, 7 nov 2026](https://www.instagram.com/p/DfdCuVRElIB/) | 414 104 3252 y el km 16.3 de la carretera, iguales al DENUE y a tequis.travel; su Facebook da lo mismo |
| La Ranchería | `la-rancheria-tomahawk.jpg` | [Facebook, 24 oct 2026](https://www.facebook.com/photo.php?fbid=1740380128097552) | 414 690 2303, igual a tequis.travel y al PDF de Turismo; misma carretera que el DENUE |
| La Ranchería | `la-rancheria-parrilla.jpg` | [Facebook, 24 oct 2026](https://www.facebook.com/photo.php?fbid=1740380134764218) | Misma cuenta |
| La Ranchería | `la-rancheria-parrillada.jpg` | [Facebook, 24 oct 2026](https://www.facebook.com/photo.php?fbid=1740380138097551) | Misma cuenta |
| Portal del Cabrito | `portal-del-cabrito-cabrito.jpg` | [cabrito.mx](https://cabrito.mx/) (Galería) | [original](https://cabrito.mx/images/cabrito-in-cast-iron-plate-6.jpg) |
| Portal del Cabrito | `portal-del-cabrito-comedor.jpg` | [cabrito.mx](https://cabrito.mx/) (Galería) | [original](https://cabrito.mx/images/restaurant-interior-1.jpg) |
| Portal del Cabrito | `portal-del-cabrito-horno.jpg` | [cabrito.mx](https://cabrito.mx/) (Galería) | [original](https://cabrito.mx/images/brick-oven-6.jpg) |
| Portal del Cabrito | `portal-del-cabrito-machitos.jpg` | [cabrito.mx](https://cabrito.mx/) (Galería) | [original](https://cabrito.mx/images/machitos-2.jpg) |
| Bucaneros Mariscos | `bucaneros-mariscos-pescado.jpg` | [Facebook, 21 jul 2026](https://www.facebook.com/photo.php?fbid=1630674089063986) | 442 391 0412, igual a tequis.travel; Andador Vista Hermosa, como el DENUE |
| Quekas TX | `quekas-tx-quesadillas.jpg` | [Facebook, 30 oct 2024](https://www.facebook.com/photo.php?fbid=1061554505976243) | 5 de Mayo 20, igual al DENUE y a Turismo |
| Quekas TX | `quekas-tx-fachada.jpg` | [Facebook, 1 abr 2024](https://www.facebook.com/photo.php?fbid=907379441393751) | Misma cuenta |
| Mi Cabaña | `mi-cabana-chile-en-nogada.jpg` | [Instagram @mi_cabana.tx, 23 ago 2026](https://www.instagram.com/p/DcZZXWkqzOi/) | Carretera a Querétaro, como el DENUE; su Facebook y su Instagram dan el mismo teléfono (427 195 0343) |
| Camino a Bremen | `camino-a-bremen-pizza.jpg` | [Facebook, 30 abr 2023](https://www.facebook.com/photo.php?fbid=712991024163955) | Guillermo Prieto Norte 19, igual al DENUE y a Turismo; su Instagram @caminoabremen enlaza a la misma marca |
| Camino a Bremen | `camino-a-bremen-fachada.jpg` | [Facebook, 23 abr 2023](https://www.facebook.com/photo.php?fbid=707992257997165) | Misma cuenta |
| Camino a Bremen | `camino-a-bremen-horno.jpg` | [Facebook, abr 2023](https://www.facebook.com/photo.php?fbid=702113328585058) | Misma cuenta |
| La Gallera | `la-gallera-fachada.jpg` | [Facebook, 18 sep 2025](https://www.facebook.com/photo.php?fbid=1388247529971649) | Es la cuenta que enlaza su web lagallera.com.mx |
| La Gallera | `la-gallera-guacamole.jpg` | [Facebook, 14 jul 2026](https://www.facebook.com/photo.php?fbid=1685451190251280) (recortada para quitar texto) | Misma cuenta |
| La Antigua | `la-antigua-terraza.jpg` | [Facebook, oct 2024](https://www.facebook.com/photo.php?fbid=1165548498307588) | 414 118 1957 y km 21.5 de la carretera 120, iguales al DENUE y a Turismo; el teléfono sale en su letrero |
| La Antigua | `la-antigua-letrero.jpg` | [Facebook, oct 2024](https://www.facebook.com/photo.php?fbid=1165548001640971) | Misma cuenta |
| La Antigua | `la-antigua-comedor.jpg` | [Facebook, 2024](https://www.facebook.com/photo.php?fbid=1147974000065038) | Misma cuenta |
| La Quercia Ristorante | `la-quercia-pasta.jpg` | [Facebook, 24 nov 2025](https://www.facebook.com/photo.php?fbid=122256792530182995) | 414 273 6211 y Niños Héroes 4, iguales al DENUE y a Turismo |
| La Quercia Ristorante | `la-quercia-comedor.jpg` | [Facebook, 9 oct 2024](https://www.facebook.com/photo.php?fbid=122180896676182995) | Misma cuenta |
| Santo Tomate | `santo-tomate-waffle.jpg` | [Instagram @santotomate, 29 jun 2026](https://www.instagram.com/p/DaLHdzShrod/) | 414 122 8544 y Juárez Poniente 47, iguales al DENUE y a Turismo |
| Helados Rollato | `helados-rollato-vaso.jpg` | [Instagram @rollato_tequis, 31 oct 2021](https://www.instagram.com/p/CVtbPiVpOkm/) | Juárez 3B, junto al Hotel Neptuno, la calle del DENUE; su Facebook da la misma dirección |
| Cafetería Laysu | `cafeteria-laysu-tarta.jpg` | [Instagram @laysucentro, 4 abr 2026](https://www.instagram.com/p/DWukJTjgiob/) (recortada para quitar la etiqueta) | 414 273 0383 y Niños Héroes 43 local 4, iguales a tequis.travel; su Facebook da lo mismo |
| Cafetería Laysu | `cafeteria-laysu-espresso.jpg` | [Instagram, 19 feb 2026](https://www.instagram.com/p/DU8n5-yETil/) (recortada para quitar el logo) | Misma cuenta |
| Sala Vivé Wine Bar | `sala-vive-wine-bar-fachada.jpg` | [salavive.mx](https://salavive.mx/que-hacer-en-tequisquiapan-disfruta-del-wine-bar-de-sala-vive/) (`uploads/2026/10/Wine-Bar-Tequisquiapan-1`) | Web de la vinícola, enlazada desde @winebarsalavive; su carta da Juárez 4C, la dirección de la base |
| Sala Vivé Wine Bar | `sala-vive-wine-bar-tapas.jpg` | [salavive.mx, cartas del wine bar](https://salavive.mx/cartas-wine-bar/) (`uploads/2025/12/WB_01-3`) | Misma web; tapas de su carta |
| Sala Vivé Wine Bar | `sala-vive-wine-bar-terraza.jpg` | [salavive.mx](https://salavive.mx/que-hacer-en-tequisquiapan-disfruta-del-wine-bar-de-sala-vive/) (`uploads/2026/10/Wine-Bar-Tequisquiapan`) | Misma web |
| Dudi Coffee House | `dudi-coffee-house-tartas.jpg` | [Facebook DuDicoffeehouse, 30 nov 2023](https://www.facebook.com/photo.php?fbid=756963436470110) | Su Facebook da Ezequiel Montes 142, la dirección de la base (Turismo y DENUE) |
| Dudi Coffee House | `dudi-coffee-house-capuchino.jpg` | [Facebook, 30 nov 2023](https://www.facebook.com/photo.php?fbid=756963463136774) (recortada para quitar el rótulo) | Misma cuenta |
| Dudi Coffee House | `dudi-coffee-house-te-helado.jpg` | [Facebook, 15 jun 2023](https://www.facebook.com/photo.php?fbid=657151973117924) (recortada para quitar la etiqueta) | Misma cuenta |
| La Crepe | `la-crepe-crepa-chocolate.jpg` | [Facebook CrepasTequis, 20 abr 2026](https://www.facebook.com/photo.php?fbid=1563781371969912) | 442 321 1950 y Plaza Los Arcos local 1, iguales a la base; su Instagram @la_crepetx da lo mismo |
| La Crepe | `la-crepe-waffles.jpg` | [Facebook, 1 may 2026](https://www.facebook.com/photo.php?fbid=1573292071018842) (recortada para quitar el logo) | Misma cuenta |
| La Crepe | `la-crepe-interior.jpg` | [Facebook, 18 abr 2026](https://www.facebook.com/photo.php?fbid=1561871598827556) | Misma cuenta |
| Alita Mía | `alita-mia-alitas-tamarindo.jpg` | [Instagram @alitamiaoficial, 22 ene 2026](https://www.instagram.com/p/DT1OjBbgQHS/) | WhatsApp 414 107 8338, igual a la base; su Facebook AlitamiaTx da lo mismo. Sin etiqueta de IA |
| Alita Mía | `alita-mia-hamburguesa.jpg` | [Instagram, 15 ene 2026](https://www.instagram.com/p/DTiwUIPAfX7/) | Misma cuenta |
| Alita Mía | `alita-mia-alitas-parmesano.jpg` | [Instagram, 14 ene 2026](https://www.instagram.com/p/DTgf_fdAeIG/) | Misma cuenta |
| Chocolate Molinillo | `chocolate-molinillo-interior.jpg` | [Facebook chocolatemolinillotequis, 11 jul 2026](https://www.facebook.com/photo.php?fbid=1517032503555308) | Andador Independencia 17, igual a la base; su Instagram @chocolate_molinillotx da lo mismo |
| Chocolate Molinillo | `chocolate-molinillo-tienda.jpg` | [Facebook, 11 jul 2026](https://www.facebook.com/photo.php?fbid=1517032496888642) | Misma cuenta |
| El Carbonero | `carbonero-jardin.jpg` | [Instagram @carbonero.tequis, 7 abr 2024](https://www.instagram.com/p/C5JNAA9OquO/) | Ezequiel Montes 140, igual a la base. El Facebook "Carbonero tequis" es otro negocio |
| El Carbonero | `carbonero-entrada.jpg` | [Instagram, 2 may 2024](https://www.instagram.com/p/C6eLO5aO5hp/) | Misma cuenta |
| El Carbonero | `carbonero-rib-eye.jpg` | [Instagram, 5 jun 2024](https://www.instagram.com/p/C71-XFwpnXQ/) (recortada para quitar el logo) | Misma cuenta |
| El Carbonero | `carbonero-area-de-juegos.jpg` | [Instagram, 19 abr 2024](https://www.instagram.com/p/C58hYLLiqfb/) (recortada para quitar el logo) | Misma cuenta |
| La Puerta | `la-puerta-huevos.jpg` | [TripAdvisor](https://www.tripadvisor.com.mx/Restaurant_Review-g1101793-d4227204-Reviews-La_Puerta-Tequisquiapan_Central_Mexico_and_Gulf_Coast.html), subida por Mariana Espinosa De Los M (may 2018) | **Foto de cliente**, no del negocio: excepción autorizada por el usuario (17 nov 2026), sin web ni redes propias. Juárez Poniente 5, igual a la base |
| La Puerta | `la-puerta-fachada.jpg` | [TripAdvisor](https://www.tripadvisor.com.mx/Restaurant_Review-g1101793-d4227204-Reviews-La_Puerta-Tequisquiapan_Central_Mexico_and_Gulf_Coast.html), subida por mavilesdelrio (ago 2013) | Foto de cliente (misma excepción); muestra el letrero "La Puerta, Restaurante cafetería" |
| La Puerta | `la-puerta-sandwich.jpg` | [TripAdvisor](https://www.tripadvisor.com.mx/Restaurant_Review-g1101793-d4227204-Reviews-La_Puerta-Tequisquiapan_Central_Mexico_and_Gulf_Coast.html), subida por Any19 (mar 2017) | Foto de cliente (misma excepción) |
| Idearte Café | `idearte-interior.jpg` | [Facebook ideartecafe, 23 ago 2026](https://www.facebook.com/photo.php?fbid=1705004788300098) | Teléfono 56 2521 8569, el de Turismo y el DENUE; su Instagram @ideartecafe da Madero 7A esq. Colegio Militar, la segunda dirección de Turismo y del DENUE |
| Idearte Café | `idearte-barra.jpg` | [Facebook, 23 ago 2026](https://www.facebook.com/photo.php?fbid=1705004784966765) | Misma cuenta |
| Idearte Café | `idearte-letrero.jpg` | [Facebook, 31 oct 2026](https://www.facebook.com/photo.php?fbid=1777916231008953) (reducida a 1600 px) | Misma cuenta |
| Casa Rafaela | `casa-rafaela-comedor.jpg` | [Facebook Casa Rafaela Tequisquiapan, 2 mar 2024](https://www.facebook.com/photo.php?fbid=374774925331917) | Juárez Oriente 5 y 414 140 4767, iguales a la base y a tequis.travel; enlaza a su Instagram @casa.rafaela, que da la misma dirección |
| Casa Rafaela | `casa-rafaela-pozole.jpg` | [Facebook, 9 feb 2024](https://www.facebook.com/photo.php?fbid=361958819946861) | Misma cuenta |
| Casa Rafaela | `casa-rafaela-tortillas.jpg` | [Facebook, 8 mar 2024](https://www.facebook.com/photo.php?fbid=378191328323610) | Misma cuenta |
| Lula's Pizza, Pasta & Salad | `lulas-pizza-fachada.jpg` | [Facebook lulaspizza, portada de su evento del 4 dic 2019](https://www.facebook.com/events/453314068709391) | Arteaga 36 y 414 102 1949, iguales a la base, tequis.travel y el DENUE; su Instagram @lulaspizzatx da la misma dirección |
| Lula's Pizza, Pasta & Salad | `lulas-pizza-pizza.jpg` | [Facebook, álbum "Pizza", 4 jun 2018](https://www.facebook.com/photo.php?fbid=386512555406806) | Misma cuenta |
| Lula's Pizza, Pasta & Salad | `lulas-pizza-fresas.jpg` | [Facebook, álbum "Pizza", 4 jun 2018](https://www.facebook.com/photo.php?fbid=386512532073475) | Misma cuenta |
| Casa Suelem | `casa-suelem-comedor.jpg` | [Facebook casasuelemtequis, 25 jun 2024](https://www.facebook.com/photo.php?fbid=122151673868171069) | C. Morelos 21 y 414 104 1425, iguales a la base, Turismo y el DENUE; su Instagram @casasuelem y su Linktree enlazan a esa página |
| Casa Suelem | `casa-suelem-barra.jpg` | [Facebook, 24 jun 2024](https://www.facebook.com/photo.php?fbid=122151436406171069) (reducida a 1600 px) | Misma cuenta |
| Casa Suelem | `casa-suelem-cocteles.jpg` | [Instagram @casasuelem, 18 sep 2026](https://www.instagram.com/p/Ddcytz4DRFj/) (primera imagen, reducida a 1600 px) | Misma cuenta |
| Sabor a Mí | `sabor-a-mi-pozole.jpg` | [Facebook saboramitequisquiapan, 4 sep 2020](https://www.facebook.com/photo.php?fbid=645188836126487) | Juárez 1 y 414 140 5028, iguales a la base, tequis.travel y el DENUE; su Instagram @saboramitequisquiapan da la misma dirección |
| Sabor a Mí | `sabor-a-mi-tacos.jpg` | [Facebook, 4 sep 2020](https://www.facebook.com/photo.php?fbid=645190352793002) | Misma cuenta |
| Sabor a Mí | `sabor-a-mi-guacamole.jpg` | [Facebook, 4 sep 2020](https://www.facebook.com/photo.php?fbid=645189519459752) | Misma cuenta |
| Vika Gastrobar | `vika-terraza.jpg` | [Facebook vikagastrobar.tx, 30 mar 2026](https://www.facebook.com/photo.php?fbid=963729286165598) | Morelos 13 y vikaresttx@gmail.com, iguales a la base y a su ficha de Turismo; su Instagram @vikagastrobartx da la misma dirección y el mismo teléfono |
| Vika Gastrobar | `vika-platillo.jpg` | [Facebook, 20 sep 2025](https://www.facebook.com/photo.php?fbid=817711860767342) | Misma cuenta |
| Cilantro y Perejil | `cilantro-y-perejil-comedor.jpg` | [Facebook cilantroyperejil, 18 sep 2026](https://www.facebook.com/photo.php?fbid=1718027823657881) | Su botón "Llamar" marca el 414 273 4751, el de la base, tequis.travel y el DENUE; su Instagram @cilantroyperejiltx da la misma dirección nueva (5 de Mayo 6) |
| Cilantro y Perejil | `cilantro-y-perejil-balcon.jpg` | [Facebook, 18 sep 2026](https://www.facebook.com/photo.php?fbid=1718027790324551) | Misma cuenta |
| Cilantro y Perejil | `cilantro-y-perejil-fachada.jpg` | [Facebook, 11 sep 2026](https://www.facebook.com/photo.php?fbid=1711068327687164) | Misma cuenta |
| El Rincón de Tequis | `el-rincon-de-tequis-sopa-azteca.jpg` | [Facebook El Rincón de Tequis, 5 may 2026](https://www.facebook.com/photo.php?fbid=925900863773428) (recortada para quitar el rótulo) | Andador Morelos 20 esq. 5 de Mayo, igual a la base, tequis.travel y el DENUE; su teléfono 414 109 4153 es el del PDF 2025 |
| El Rincón de Tequis | `el-rincon-de-tequis-fruta.jpg` | [Facebook, 5 may 2026](https://www.facebook.com/photo.php?fbid=925900520440129) | Misma cuenta |
| El Rincón de Tequis | `el-rincon-de-tequis-mesa.jpg` | [Facebook, 5 may 2026](https://www.facebook.com/photo.php?fbid=925900430440138) | Misma cuenta |
| Mágico Tequis | `magico-tequis-fachada.jpg` | [Facebook magicotequis, 28 ago 2024](https://www.facebook.com/photo.php?fbid=1129628638551374) | Juárez 16, igual a la base; su Instagram @magico.tequis repite la dirección y el 477 670 2080 de la base, tequis.travel y el DENUE |
| Mágico Tequis | `magico-tequis-chile-en-nogada.jpg` | [Facebook, 31 ago 2024](https://www.facebook.com/photo.php?fbid=1131669655013939) | Misma cuenta |
| Museo del Queso y el Vino | `museo-queso-vino-patio.jpg` | [Facebook MuseodelQuesoydelVino, 21 jul 2022](https://www.facebook.com/photo.php?fbid=5266501033428568) | Su botón "Llamar" marca el 414 273 6485, el de la base, tequis.travel y el DENUE; enlaza a quesosvai.com |
| Museo del Queso y el Vino | `museo-queso-vino-quesos.jpg` | [Facebook, 23 jul 2022](https://www.facebook.com/photo.php?fbid=5272219412856730) | Misma cuenta |
| Museo del Queso y el Vino | `museo-queso-vino-pizza.jpg` | [Facebook, 1 jul 2022](https://www.facebook.com/photo.php?fbid=5210286229050049) | Misma cuenta |
| La Taberna Alemana | `taberna-alemana-tabla.jpg` | [Instagram @taberna.alemana, 13 dic 2023](https://www.instagram.com/p/C0zNw2_g-K2/) (recortada para quitar su logo) | Su Facebook SeckbachHaus es el que enlaza tequis.travel; sus publicaciones lo ubican frente al Mercado Guadalupano, a 50 m del pin de la base |
| Terraza Wings | `terraza-wings-fachada.jpg` | [Facebook TerrazaWingsTx, foto de portada del 26 ago 2024](https://www.facebook.com/photo.php?fbid=943415651135035) | Crucero Carr. Querétaro–Ezequiel Montes y 414 219 7095, iguales a la base y a Turismo; su Instagram @terrazawingstx enlaza a esa página |
| Terraza Wings | `terraza-wings-salon.jpg` | [Facebook, 12 dic 2024](https://www.facebook.com/photo.php?fbid=1025273879615878) | Misma cuenta |
| Terraza Wings | `terraza-wings-billar.jpg` | [Facebook, 12 dic 2024](https://www.facebook.com/photo.php?fbid=1025273792949220) | Misma cuenta |
| Terraza Wings | `terraza-wings-margaritas.jpg` | [Facebook, 28 dic 2024](https://www.facebook.com/photo.php?fbid=1037344318408834) | Misma cuenta |
| Pozolería Kauil | `pozoleria-kauil-fachada.jpg` | [Facebook pozoleriakauil, 12 jun 2023](https://www.facebook.com/photo.php?fbid=737587098366809) | Guillermo Prieto 10, 414 101 0796 y su correo, iguales a la base, Turismo y el DENUE |
| Pozolería Kauil | `pozoleria-kauil-pozole.jpg` | [Facebook, 20 jun 2023](https://www.facebook.com/photo.php?fbid=742973447828174) | Misma cuenta |
| Pozolería Kauil | `pozoleria-kauil-pambazo.jpg` | [Facebook, 15 jul 2023](https://www.facebook.com/photo.php?fbid=759071776218341) | Misma cuenta |
| Pozolería Kauil | `pozoleria-kauil-fachada-noche.jpg` | [Facebook, 23 dic 2024](https://www.facebook.com/photo.php?fbid=1129218975870284) | Misma cuenta |
| Estación 31 | `estacion-31-terraza.jpg` | [Facebook estacion31tequis, 27 sep 2026](https://www.facebook.com/photo.php?fbid=1455260903321055) (reducida a 1600 px) | Sus dos WhatsApp (414 219 2310 y 414 690 1903) son los de Turismo y el PDF 2025; foto etiquetada en Parque La Pila, Tequisquiapan |
| Estación 31 | `estacion-31-desayunos.jpg` | [Facebook, 13 nov 2026](https://www.facebook.com/photo.php?fbid=1501063322074146) (recortada para quitar su logo) | Misma cuenta |
| Estación 31 | `estacion-31-letrero.jpg` | [Facebook, 7 oct 2026](https://www.facebook.com/photo.php?fbid=1464725952374550) (reducida a 1600 px) | Misma cuenta; letrero "Estación 31 Tequisquiapan" |
| Estación 31 | `estacion-31-entrada.jpg` | [Facebook, 7 oct 2026](https://www.facebook.com/photo.php?fbid=1464725949041217) (reducida a 1600 px) | Misma cuenta |
| Tres Cuartos Cocina de Brasa | `tres-cuartos-terraza.jpg` | [Facebook trescuartoscocinadebrasa, 18 abr 2026](https://www.facebook.com/photo.php?fbid=1575142747948672) | Página verificada; teléfono 414 120 6545, el de la base y Turismo; su Instagram enlaza a esa página |
| Tres Cuartos Cocina de Brasa | `tres-cuartos-vista.jpg` | [Facebook, 18 abr 2026](https://www.facebook.com/photo.php?fbid=1575142741282006) | Misma cuenta |
| Tres Cuartos Cocina de Brasa | `tres-cuartos-aguachile.jpg` | [Facebook, 23 ene 2026](https://www.facebook.com/photo.php?fbid=1501867431942871) | Misma cuenta |
| Tres Cuartos Cocina de Brasa | `tres-cuartos-sushi.jpg` | [Facebook, 16 nov 2025](https://www.facebook.com/photo.php?fbid=1444159181047030) | Misma cuenta |
| Gorditas Las Crucitas | `gorditas-las-crucitas-gordita.jpg` | [Facebook gorditaslascrucitas, foto de portada del 30 abr 2022](https://www.facebook.com/photo.php?fbid=497760518596059) | Av. Juárez 96 y 414 105 3325, iguales a la base, Turismo y el DENUE |
| Gorditas Las Crucitas | `gorditas-las-crucitas-comal.jpg` | [Facebook, 23 oct 2021](https://www.facebook.com/photo.php?fbid=365078211864291) | Misma cuenta |
| Gorditas Las Crucitas | `gorditas-las-crucitas-patio.jpg` | [Facebook, 9 abr 2018](https://www.facebook.com/photo.php?fbid=567793850270806) | Misma cuenta |
| Gorditas Las Crucitas | `gorditas-las-crucitas-comedor.jpg` | [Facebook, 26 mar 2018](https://www.facebook.com/photo.php?fbid=561584934225031) | Misma cuenta |
| Cuatro Barrios Bistró Kitchen | `cuatro-barrios-desayuno.jpg` | [Facebook CUATROBARRIOS.BK, oct 2026](https://www.facebook.com/photo.php?fbid=1553651516780703) | Plaza Los Arcos int. 3 y 4, igual a la base; 414 140 4531, el de su ficha de Turismo; enlaza a su Instagram |
| Cuatro Barrios Bistró Kitchen | `cuatro-barrios-hot-cakes.jpg` | [Facebook, oct 2026](https://www.facebook.com/photo.php?fbid=1553651510114037) | Misma cuenta |
| Cuatro Barrios Bistró Kitchen | `cuatro-barrios-torta-cochinita.jpg` | [Facebook, 1 jul 2026](https://www.facebook.com/photo.php?fbid=1455159806629875) | Misma cuenta |
| Cuatro Barrios Bistró Kitchen | `cuatro-barrios-chile-en-nogada.jpg` | [Facebook, sep 2026](https://www.facebook.com/photo.php?fbid=1531144889031366) | Misma cuenta |
| Bacha & Co | `bacha-andador.jpg` | [Facebook Bachapizza, 16 jun 2024](https://www.facebook.com/photo.php?fbid=1033613081525956) | 20 de Noviembre 2A y 414 280 8099, iguales a la base, Turismo y el DENUE; su Instagram @bachapizza da la misma dirección |
| Bacha & Co | `bacha-pizza-vegetales.jpg` | [Facebook, 6 ago 2023](https://www.facebook.com/photo.php?fbid=830848725135727) | Misma cuenta |
| Bacha & Co | `bacha-terraza.jpg` | [Facebook, 2 abr 2023](https://www.facebook.com/photo.php?fbid=748848743335726) | Misma cuenta |
| Bacha & Co | `bacha-pizza.jpg` | [Facebook, 9 jul 2023](https://www.facebook.com/photo.php?fbid=812399136980686) | Misma cuenta |
| Restaurante Gourmet La Doña | `la-dona-fachada.jpg` | [Facebook LaDonaRestaurantTx, 23 jul 2026](https://www.facebook.com/photo.php?fbid=1509789861165430) | Carr. San Juan del Río–Xilitla km 16.3 y 414 690 3855, iguales a la base, Turismo y el DENUE; enlaza a su Instagram |
| Restaurante Gourmet La Doña | `la-dona-pulpo.jpg` | [Facebook, 29 oct 2026](https://www.facebook.com/photo.php?fbid=1602916691852746) (recortada para quitar su logo) | Misma cuenta |
| Restaurante Gourmet La Doña | `la-dona-platillo.jpg` | [Facebook, 6 jul 2026](https://www.facebook.com/photo.php?fbid=1495238052620611) (recortada para quitar sus logos) | Misma cuenta |
| Quilombo Grill | `quilombo-parrilla.jpg` | [Facebook quilombogrill, 16 sep 2026](https://www.facebook.com/photo.php?fbid=1686817206785873) | Morelos 5 y 414 273 0761, iguales a la base y a Turismo; su Instagram @quilombogrill publica en esa misma página |
| Quilombo Grill | `quilombo-terraza.jpg` | [Facebook, 16 nov 2025](https://www.facebook.com/photo.php?fbid=1405112791622984) | Misma cuenta |
| Quilombo Grill | `quilombo-parrillada.jpg` | [Facebook, 16 nov 2026](https://www.facebook.com/photo.php?fbid=1757132323087694) | Misma cuenta |
| Quilombo Grill | `quilombo-chorizo.jpg` | [Facebook, 2 feb 2026](https://www.facebook.com/photo.php?fbid=1470946901706239) | Misma cuenta |
| K-18 Grill | `k18-tuetanos.jpg` | [Facebook K - 18 Grill Restaurante, foto de portada del 6 sep 2022](https://www.facebook.com/photo.php?fbid=175671874971554) (recortada para quitar su logo) | Carretera Federal 120 km 18, 414 291 7014 y k18grill@gmail.com, iguales a la base y a Turismo; su Instagram @k18grill da el mismo teléfono en sus carteles |
| K-18 Grill | `k18-tiradito.jpg` | [Facebook, 17 nov 2026](https://www.facebook.com/photo.php?fbid=1187580620447336) | Misma cuenta |
| K-18 Grill | `k18-mesa.jpg` | [Facebook, 17 nov 2026](https://www.facebook.com/photo.php?fbid=1187580627114002) | Misma cuenta |
| K-18 Grill | `k18-postre.jpg` | [Facebook, 17 nov 2026](https://www.facebook.com/photo.php?fbid=1187580637114001) | Misma cuenta |
| Asadero Ajúa | `asadero-ajua-costillas.jpg` | [Instagram @asadero_ajua, 9 jun 2023](https://www.instagram.com/p/CtR40gnptSi/) | Bordo Blanco, frente a Refaccionaria Macías, y 442 300 5063 en sus carteles, iguales a la base |
| Asadero Ajúa | `asadero-ajua-terraza.jpg` | [Instagram, portada del reel del 14 feb 2025](https://www.instagram.com/reel/DGEUvLBsbRn/) (recortada a 4:5) | Misma cuenta |
| Asadero Ajúa | `asadero-ajua-hamburguesa.jpg` | [Instagram, 15 mar 2023](https://www.instagram.com/p/Cp0jCpdJXHD/) | Misma cuenta |
| Asadero Ajúa | `asadero-ajua-aguachile.jpg` | [Instagram, 28 jun 2023](https://www.instagram.com/p/CuCZIzYOohk/) | Misma cuenta |
| Madre Selva Pizza | `madre-selva-pizza.jpg` | [Facebook Madre Selva pizza, foto de portada del 25 oct 2026](https://www.facebook.com/photo.php?fbid=1784885726567241) (recortada abajo) | Morelos Norte 4, 414 273 2880 y madreselvapizza@gmail.com, iguales a la base; su Instagram @madreselvapizza da el mismo teléfono y dirección |
| Madre Selva Pizza | `madre-selva-salon.jpg` | [Facebook, 23 sep 2026](https://www.facebook.com/photo.php?fbid=1748667116855769) (recortada para quitar su logo) | Misma cuenta |
| Madre Selva Pizza | `madre-selva-terraza.jpg` | [Facebook, 8 ago 2026](https://www.facebook.com/photo.php?fbid=1703641811358300) (recortada para quitar su logo) | Misma cuenta |
| Madre Selva Pizza | `madre-selva-mesa.jpg` | [Facebook, 13 sep 2026](https://www.facebook.com/photo.php?fbid=1738609824528165) (recortada para quitar su logo) | Misma cuenta |
| Caterin Pizzería Ristorante | `caterin-fachada.jpg` | [Facebook Pizzería Ristorante Caterin, foto de portada del 29 dic 2023](https://www.facebook.com/photo.php?fbid=918751463316081) | Carretera a Ezequiel Montes km 23, Hacienda Grande, y caterinristorante@gmail.com, iguales a la base; su Instagram @caterinristorante da la misma dirección y enlaza el Facebook |
| Caterin Pizzería Ristorante | `caterin-pizza.jpg` | [Facebook, 31 oct 2026](https://www.facebook.com/photo.php?fbid=1785310809993471) | Misma cuenta |
| Caterin Pizzería Ristorante | `caterin-salmon.jpg` | [Facebook, 8 sep 2026](https://www.facebook.com/photo.php?fbid=1729205788937307) | Misma cuenta |
| Caterin Pizzería Ristorante | `caterin-pasta.jpg` | [Facebook, 1 nov 2026](https://www.facebook.com/photo.php?fbid=1786616969862855) | Misma cuenta |
| Caterin Pizzería Ristorante | `caterin-vista.jpg` | [Facebook, 12 jun 2023](https://www.facebook.com/photo.php?fbid=789599506231278) | Misma cuenta |
| El Cortijo | `el-cortijo-salon.jpg` | [Instagram @el_cortijo_restaurante, 13 ene 2026](https://www.instagram.com/p/DTdY08UDqKV/) (recortada para quitar su logo) | "Dentro de @hotellaquerenciatx", Juárez Ote. s/n, igual a la base; reservaciones al 414 106 2170, el mismo de la bio del hotel |
| El Cortijo | `el-cortijo-jardin.jpg` | [Instagram, oct 2025](https://www.instagram.com/p/DQpDJCeDnwz/) (recortada para quitar el texto y el logo) | Misma cuenta |
| El Cortijo | `el-cortijo-pulpo.jpg` | [Instagram, 16 mar 2025](https://www.instagram.com/p/DHR6kytOJ6a/) | Misma cuenta |
| El Cortijo | `el-cortijo-huevos.jpg` | [Instagram, 17 feb 2025](https://www.instagram.com/p/DGLpdP-O8wS/) | Misma cuenta |
| El Cortijo | `el-cortijo-mole.jpg` | [Instagram](https://www.instagram.com/p/DA-AFYgO_nq/) | Misma cuenta |
| Jäpi | `japi-patio.jpg` | [Facebook Jäpi Restaurante & Cafetería, foto de portada del 30 may 2025](https://www.facebook.com/photo.php?fbid=1083867117121895) | 414 118 2858, igual a la base; su Instagram @japi.restaurante da el mismo teléfono y Hacienda de la Asunción 205, la dirección de la base |
| Jäpi | `japi-terraza.jpg` | [Facebook, 30 may 2025](https://www.facebook.com/photo.php?fbid=1083865153788758) | Misma cuenta |
| Jäpi | `japi-mesa.jpg` | [Facebook, 1 feb 2025](https://www.facebook.com/photo.php?fbid=998307889011152) | Misma cuenta |
| Jäpi | `japi-desayuno.jpg` | [Facebook, 18 ago 2024](https://www.facebook.com/photo.php?fbid=883947930447149) | Misma cuenta |
| La Palapa Sensorial | `la-palapa-hamburguesa.jpg` | [Instagram @palapa_reataurante, 4 oct 2026](https://www.instagram.com/p/DeGS7KREamY/) | Cuenta dada por el dueño del sitio; nombre y ubicación etiquetada "La Palapa Sensorial". Las demás fotos de la cuenta son generadas con IA o de stock |
| El Atorón | `el-atoron-comedor.jpg` | [Facebook Restaurante El Atoron Antojeria, 5 ene 2019](https://www.facebook.com/photo.php?fbid=723304181386892) (recortada para dejar fuera a una clienta) | Niños Héroes 49 y 414 273 3860, iguales a la base y a su web restauranteelatoron.com.mx (cuya única foto es de la plantilla) |
| El Atorón | `el-atoron-pancita.jpg` | [Facebook, 2 oct 2019](https://www.facebook.com/photo.php?fbid=886881248362517) | Misma cuenta |
| El Atorón | `el-atoron-pozole.jpg` | [Facebook, 29 sep 2019](https://www.facebook.com/photo.php?fbid=884735538577088) | Misma cuenta |
| La Charamusca | `la-charamusca-enchiladas.jpg` | [Instagram @charamuscaoficial, 12 sep 2025](https://www.instagram.com/p/DOgkpOwEWsg/) | Cuenta de la cadena; sus publicaciones dan la Suc. Tequisquiapan Centro con el 414 273 0504 de la base y de su web lacharamusca.com.mx. Platillo de la cadena, no foto del local de Tequis |
| La Charamusca | `la-charamusca-hotcakes.jpg` | [Instagram, 7 mar 2025](https://www.instagram.com/p/DG6Ql6ARQQm/) (recortada para quitar su logo) | Misma cuenta; la publicación anuncia las sucursales de Tequisquiapan Centro y Pedregal |
| Il Sapore Italiano | `il-sapore-tabla.jpg` | [Instagram @ilsapore_tequis, 13 nov 2026](https://www.instagram.com/p/DfssgJwjSUt/) (segunda imagen del carrusel) | Fuentesillas 63 y 414 273 0229, iguales a la base |
| Il Sapore Italiano | `il-sapore-caprese.jpg` | [Instagram, 14 nov 2026](https://www.instagram.com/p/DfvAVCaAdZq/) (recortada para quitar el texto, el logo y el marco) | Misma cuenta |
| Rincón Mexicano | `rincon-mexicano-salon.jpg` | [Instagram @rinconmexicanotx, carrusel con CANIRAC Querétaro, 4 may 2026](https://www.instagram.com/p/DX7Yf9Flr8P/) (imagen 1) | Portal Independencia 5 y 414 273 4678, iguales a la base y a su Facebook; su web rinconmexicano.com.mx no tiene fotos |
| Rincón Mexicano | `rincon-mexicano-terraza.jpg` | [Instagram, portada del reel del 19 sep 2026](https://www.instagram.com/reel/DdffK8ZNLwp/) | Misma cuenta |
| Rincón Mexicano | `rincon-mexicano-fresas.jpg` | [Instagram, 4 may 2026](https://www.instagram.com/p/DX7Yf9Flr8P/) (imagen 6) | Misma cuenta |
| Rincón Mexicano | `rincon-mexicano-parrillada.jpg` | [Instagram, 4 may 2026](https://www.instagram.com/p/DX7Yf9Flr8P/) (imagen 3) | Misma cuenta |
| Rincón Mexicano | `rincon-mexicano-vista.jpg` | [Instagram, 24 ago 2026](https://www.instagram.com/p/Dcb9yAuPlCh/) | Misma cuenta |
| Rincón Mexicano | `rincon-mexicano-molcajete.jpg` | [Instagram, 6 oct 2023](https://www.instagram.com/p/CyED23TuSCf/) (recortada para quitar su logo) | Misma cuenta |
| Pizzas Don Rigo Sucursal | `pizzas-don-rigo-sucursal-horno.jpg` | [Facebook Pizzas Don Rigo Sucursal, 1 abr 2023](https://www.facebook.com/photo.php?fbid=788912989378813) | Cuenta de la sucursal: comunicado de su cambio a Campesinos de América L3 M39 (25 feb 2023) con el 414 280 5379; su Instagram @pizzasdonrigo.sucursaltx enlaza este Facebook |
| Pizzas Don Rigo Sucursal | `pizzas-don-rigo-sucursal-camaron.jpg` | [Facebook, 1 abr 2023](https://www.facebook.com/photo.php?fbid=788913012712144) | Misma cuenta |
| Pizzas Don Rigo Sucursal | `pizzas-don-rigo-sucursal-rebanada.jpg` | [Facebook, foto de portada del 9 abr 2026](https://www.facebook.com/photo.php?fbid=1650320599904710) | Misma cuenta |
| Pizzas Don Rigo | `pizzas-don-rigo-interior.jpg` | [Facebook Pizzas Don Rigo, foto de perfil del 1 sep 2022](https://www.facebook.com/photo.php?fbid=396204195963377) (recortada para dejar fuera a clientes de espaldas) | "Juárez # 102" y 414 273 3464, iguales a la base y al DENUE |
| Hotel Boutique Regalo del Alma | `regalo-del-alma-jardin.jpg` | [TripAdvisor, "Fotos de la gerencia"](https://www.tripadvisor.com.mx/Hotel_Review-g1101793-d12310447-Reviews-Hotel_Regalo_del_Alma-Tequisquiapan_Central_Mexico_and_Gulf_Coast.html) ([original](https://dynamic-media-cdn.tripadvisor.com/media/photo-o/0e/e3/db/0f/getlstd-property-photo.jpg)) | Foto subida por el propio hotel a su ficha; el hotel no tiene web ni redes propias. La web com-website.com que lleva su nombre es de un revendedor (dice "no oficial") |
| Hotel Casa Jasave | `casa-jasave-recepcion.jpg` | [Facebook Casa Jasave Hotel, foto de portada del 8 abr 2022](https://www.facebook.com/photo.php?fbid=479752063856521) | "5 Avenida Benito Juárez Oriente" y 414 108 4034, iguales a la base |
| Hotel Casa Jasave | `casa-jasave-habitacion.jpg` | [Facebook, 2014](https://www.facebook.com/photo.php?fbid=507947532680999) | Misma cuenta |
| Hotel Casa Jasave | `casa-jasave-vestibulo.jpg` | [Facebook, 22 dic 2014](https://www.facebook.com/photo.php?fbid=507955752680177) | Misma cuenta |
| Hotel Casa Jasave | `casa-jasave-habitacion2.jpg` | [Facebook, 2014](https://www.facebook.com/photo.php?fbid=507948072680945) | Misma cuenta |
| Hotel Villa Florencia | `villa-florencia-alberca.jpg` | [Facebook Hotel Villa Florencia, 30 jul 2017](https://www.facebook.com/photo.php?fbid=1875120596071372) (recortada para quitar el montaje de una boda) | "Nautha 6", igual a la base. La web hotelvillaflorenciatequisquiapan.com no se pudo confirmar como del hotel |
| Hotel Villa Florencia | `villa-florencia-arcos.jpg` | [Facebook, 29 ago 2022](https://www.facebook.com/photo.php?fbid=198246469438279) | Misma cuenta |
| Hotel Villa Florencia | `villa-florencia-jardin.jpg` | [Facebook, 21 ago 2017](https://www.facebook.com/photo.php?fbid=1891022524481179) (recortada para quitar la firma del fotógrafo) | Misma cuenta |
| La Casa Roja | `la-casa-roja-alberca.jpg` | [Instagram @lacasarojatx, 14 may 2024](https://www.instagram.com/p/C69w_-KSi_P/) | Camino al Sauz 65 y 442 186 5514, iguales a la base y a su Facebook |
| La Casa Roja | `la-casa-roja-patio.jpg` | [Instagram, 7 feb 2025](https://www.instagram.com/p/DFxp7__RtFf/) | Misma cuenta |
| La Casa Roja | `la-casa-roja-terraza.jpg` | [Instagram, 14 may 2024](https://www.instagram.com/p/C69o9VsSmjf/) | Misma cuenta |
| La Casa Roja | `la-casa-roja-habitacion.jpg` | [Instagram, 14 may 2024](https://www.instagram.com/p/C69sWj4yy3s/) | Misma cuenta |
| La Casa Roja | `la-casa-roja-billar.jpg` | [Instagram, 14 may 2024](https://www.instagram.com/p/C69qOhihNdh/) | Misma cuenta |
| Hotel Casa Frida | `casa-frida-mesa.jpg` | [Facebook Casa Frida Hotel Boutique, 11 feb 2023](https://www.facebook.com/photo.php?fbid=148208948094764) | 442 300 2501, igual a la base. El anuncio de Airbnb "Casa Frida" no se pudo ligar al hotel |
| Cabañas Quinta Rancho Viejo | `quinta-rancho-viejo-alberca.jpg` | [Instagram @quintaranchoviejo, 11 oct 2025](https://www.instagram.com/p/DPsDZtrD3JV/) | Sus publicaciones de 2018-2023 dan el 414 219 6469 de la base; hoy el 414 122 8246, igual que su Facebook |
| Cabañas Quinta Rancho Viejo | `quinta-rancho-viejo-cabanas.jpg` | [Instagram, 23 oct 2025](https://www.instagram.com/p/DQKiM6Vj-ms/) | Misma cuenta |
| Cabañas Quinta Rancho Viejo | `quinta-rancho-viejo-recamara.jpg` | [Instagram, 10 oct 2025](https://www.instagram.com/p/DPothS-jnU5/) | Misma cuenta |
| Cabañas Quinta Rancho Viejo | `quinta-rancho-viejo-cabana.jpg` | [Instagram, 11 oct 2025](https://www.instagram.com/p/DPsEo8-j_gH/) | Misma cuenta |
| Cabañas Quinta Rancho Viejo | `quinta-rancho-viejo-recamara2.jpg` | [Instagram, 25 oct 2025](https://www.instagram.com/p/DQPjfq1Dxzl/) | Misma cuenta |
| Cabañas Quinta Rancho Viejo | `quinta-rancho-viejo-comedor.jpg` | [Instagram, 11 dic 2023](https://www.instagram.com/p/C0tuOiBOo7b/) | Misma cuenta |
| Hotel Asunción | `hotel-asuncion-patio.jpg` | [Instagram @hotelasunciontx, 5 feb 2023](https://www.instagram.com/p/CoSfuPrOIfu/) | Calle Olivo 12 y 414 273 0778, iguales a la base y a su Facebook |
| Hotel Asunción | `hotel-asuncion-alberca.jpg` | [Instagram, 8 jul 2020](https://www.instagram.com/p/CCZhCFhp9V7/) | Misma cuenta |
| Hotel Asunción | `hotel-asuncion-habitacion.jpg` | [Instagram, 5 abr 2026](https://www.instagram.com/p/DWvbWGgif5c/) | Misma cuenta |
| Hotel Asunción | `hotel-asuncion-fachada.jpg` | [Instagram, 28 mar 2021](https://www.instagram.com/p/CM-H5dBpnvT/) | Misma cuenta |
| Hotel Asunción | `hotel-asuncion-alberca2.jpg` | [Instagram, 26 mar 2021](https://www.instagram.com/p/CM48CvQpw5h/) | Misma cuenta |
| Hotel Asunción | `hotel-asuncion-sala.jpg` | [Instagram, 16 sep 2020](https://www.instagram.com/p/CFN27GyJwfn/) | Misma cuenta |
| Hotel Boutique M&F | `hotel-boutique-myf-habitacion.jpg` | [Facebook Hotel boutique M&F, 14 nov 2023](https://www.facebook.com/photo.php?fbid=317884217661431) (recortada para quitar su logo) | Av. Heroico Colegio Militar 24; su Instagram da el 414 273 5801 de la base |
| Hotel Villa 12 | `hotel-villa-12-fachada.jpg` | [Facebook Hotel Villa 12 Tx](https://www.facebook.com/photo.php?fbid=501641558632186) | "Niños Héroes No. 63", 414 273 4608 y hotelvilla12tx@gmail.com, iguales a la base |
| Hotel Villa 12 | `hotel-villa-12-recepcion.jpg` | [Facebook, 6 sep 2022](https://www.facebook.com/photo.php?fbid=501641561965519) (recortada) | Misma cuenta |
| Hotel Villa 12 | `hotel-villa-12-vista.jpg` | [Facebook, 2019](https://www.facebook.com/photo.php?fbid=2292092697564728) (recortada para quitar su logo) | Misma cuenta |
| Hotel Villa 12 | `hotel-villa-12-terraza.jpg` | [Facebook, 2019](https://www.facebook.com/photo.php?fbid=2265563803550951) (recortada) | Misma cuenta |
| Hotel Villa 12 | `hotel-villa-12-habitacion2.jpg` | [Facebook, 2019](https://www.facebook.com/photo.php?fbid=2265562686884396) (recortada) | Misma cuenta |
| Posada de Don Juan | `posada-don-juan-habitacion.jpg` | [Facebook Posada Don Juan Tequis, feb 2022](https://www.facebook.com/photo.php?fbid=367615485207008) (enderezada y recortada al interior de su marco, sin texto) | "Av centenario #20", igual a la base; su Instagram @posadadonjuantx da la misma dirección |
| Posada de Don Juan | `posada-don-juan-sala.jpg` | [Facebook, feb 2022](https://www.facebook.com/photo.php?fbid=365253215443235) (ídem) | Misma cuenta |
| Posada de Don Juan | `posada-don-juan-recepcion.jpg` | [Instagram, 18 dic 2021](https://www.instagram.com/p/CXo7Coes8_h/) (recortada para quitar el texto) | Misma cuenta |
| Posada de Don Juan | `posada-don-juan-habitacion-familiar.jpg` | [Facebook, feb 2022](https://www.facebook.com/photo.php?fbid=368787648423125) (ídem) | Misma cuenta |
| Hotel del Parque | `hotel-del-parque-alberca.jpg` | [Facebook Hotel del Parque.](https://www.facebook.com/photo.php?fbid=1504591448338669) | 414 273 0938, igual a la base y a su web en construcción |
| Hotel del Parque | `hotel-del-parque-patio.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1392751286189353) | Misma cuenta |
| Hotel del Parque | `hotel-del-parque-habitacion.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1392751279522687) | Misma cuenta |
| Hotel del Parque | `hotel-del-parque-habitacion-vigas.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1399034008894414) | Misma cuenta |
| Hotel del Parque | `hotel-del-parque-sala.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1392751292856019) | Misma cuenta |
| Hotel del Parque | `hotel-del-parque-jacuzzi.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1240770458054104) | Misma cuenta |
| Hotel La Rinconada | `hotel-la-rinconada-jardin.jpg` | [Facebook Hotel La Rinconada Tequisquiapan.](https://www.facebook.com/photo.php?fbid=2475934172521865) | Misma dirección que la base (Av. Juárez Oriente 19); fotos de 2019 |
| Hotel La Rinconada | `hotel-la-rinconada-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=2138876876227598) | Misma cuenta |
| Hotel La Rinconada | `hotel-la-rinconada-palapa.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=2516079901840625) | Misma cuenta |
| Hotel La Rinconada | `hotel-la-rinconada-villas.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=2421785674603382) | Misma cuenta |
| Hotel La Rinconada | `hotel-la-rinconada-camastros.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=2117034161745203) | Misma cuenta |
| Hotel La Rinconada | `hotel-la-rinconada-sala.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=2202431903205428) | Misma cuenta |
| Hotel La Rinconada | `hotel-la-rinconada-recamara.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=2274477342667550) | Misma cuenta |
| Hotel La Rinconada | `hotel-la-rinconada-juegos.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=2248065531975398) | Misma cuenta |
| Hotel La Rinconada | `hotel-la-rinconada-letrero.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=2181286925319926) | Misma cuenta |
| Posada Siete Soles | `7-soles-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=441492704885169) | Perfil «Posada Siete Soles» (Tequisquiapan); sin teléfono ni dirección, propiedad por nombre |
| Posada Siete Soles | `7-soles-jardin.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=626008313100273) | Misma cuenta |
| Posada Siete Soles | `7-soles-alberca-habitaciones.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=626000969767674) | Misma cuenta |
| Posada Siete Soles | `7-soles-camastros.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=661474266220344) | Misma cuenta |
| Posada Siete Soles | `7-soles-kiosco.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=464496405918132) | Misma cuenta |
| Posada Siete Soles | `7-soles-pasillo.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=464496445918128) | Misma cuenta |
| Posada Siete Soles | `7-soles-globos.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=429606032740503) | Misma cuenta |
| Bungalows Tequisquiapan | `bungalows-tequisquiapan-jardin.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=3848594878551950) | 414 231 5836 y Calle Alcatraz 5, iguales a la base |
| Bungalows Tequisquiapan | `bungalows-tequisquiapan-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=3848594711885300) | Misma cuenta |
| Bungalows Tequisquiapan | `bungalows-tequisquiapan-recamara.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=2564446376966813) | Misma cuenta; recortada para quitar marco y logo |
| Bungalows Tequisquiapan | `bungalows-tequisquiapan-patio.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=960566944739791) | Misma cuenta |
| Bungalows Tequisquiapan | `bungalows-tequisquiapan-alberca-asador.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=3848595121885259) | Misma cuenta |
| Bungalows Tequisquiapan | `bungalows-tequisquiapan-eventos.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=3848613705216734) | Misma cuenta |
| Bungalows Tequisquiapan | `bungalows-tequisquiapan-salon.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=3848613505216754) | Misma cuenta |
| Cabañas Gil | `cabanas-gil-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=265276848837437) | 55 2955 9421 y Miguel Hidalgo 19, iguales a la base |
| Cabañas Gil | `cabanas-gil-cabanas-noche.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=842806251186616) | Misma cuenta |
| Cabañas Gil | `cabanas-gil-comedor.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=842806511186590) | Misma cuenta |
| Cabañas Gil | `cabanas-gil-recamara.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=842806571186584) | Misma cuenta |
| Cabañas Gil | `cabanas-gil-sala-cocina.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=842806484519926) | Misma cuenta |
| Cabañas Gil | `cabanas-gil-alberca-noche.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=816021123865129) | Misma cuenta |
| Cabañas Gil | `cabanas-gil-recamara-individuales.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=816021593865082) | Misma cuenta |
| Cabañas Gil | `cabanas-gil-jardin.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=842806284519946) | Misma cuenta |
| Cabañas Gil | `cabanas-gil-cocineta.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=154252733273183) | Misma cuenta |
| Casa Geranios | `casa-geranios-recamara.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=551027603535837) | 414 226 4008 y Moctezuma 29, iguales a la base |
| Casa Geranios | `casa-geranios-sala.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1754645871419993) | Misma cuenta |
| Casa Geranios | `casa-geranios-comedor.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1754642811420299) | Misma cuenta |
| Casa Geranios | `casa-geranios-recamara-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1754645971419983) | Misma cuenta |
| Casa Geranios | `casa-geranios-estancia.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1754642734753640) | Misma cuenta |
| Casa Pahpaqui | `casa-pahpaqui-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1785745521653932) | 442 704 6537 y Paseo del Tepozán Norte 70, iguales a la base |
| Casa Pahpaqui | `casa-pahpaqui-jardin.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=2622901377938338) | Misma cuenta |
| Casa Pahpaqui | `casa-pahpaqui-edificio.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=2079586028936545) | Misma cuenta |
| Casa Pahpaqui | `casa-pahpaqui-recamara.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1819860498242434) | Misma cuenta |
| Casa Pahpaqui | `casa-pahpaqui-fuente.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1819922528236231) | Misma cuenta |
| Casa Pahpaqui | `casa-pahpaqui-recamara-triple.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1819860321575785) | Misma cuenta |
| Casa Pahpaqui | `casa-pahpaqui-literas.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1819917584903392) | Misma cuenta |
| Casa Pahpaqui | `casa-pahpaqui-recamara-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1819860458242438) | Misma cuenta |
| Hotel Elohim | `elohim-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=496607985802334) | Lucio Blanco 49 y 414 273 0403, iguales a la base y a Turismo |
| Hotel Elohim | `elohim-recamara.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=131655788563474) | Misma cuenta |
| Hotel Elohim | `elohim-terraza.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=131656731896713) | Misma cuenta |
| Hotel Elohim | `elohim-jardin.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=131656611896725) | Misma cuenta |
| Hotel Elohim | `elohim-recamara-doble.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=131652228563830) | Misma cuenta |
| Hotel Elohim | `elohim-sala.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=131651385230581) | Misma cuenta |
| Hotel Elohim | `elohim-balcon.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=131662841896102) | Misma cuenta |
| Hotel Elohim | `elohim-recamara-comedor.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=131655655230154) | Misma cuenta |
| Hotel Elohim | `elohim-comedor.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=131651348563918) | Misma cuenta |
| Hotel El Mirador | `el-mirador-kiosco-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=3595971313825718) | Potrero Gavillero 4 y 414 226 9996, iguales a la base |
| Hotel El Mirador | `el-mirador-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=3600749503347899) | Misma cuenta |
| Hotel El Mirador | `el-mirador-jardin-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=3460741527348698) | Misma cuenta |
| Hotel El Mirador | `el-mirador-portal.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=4378709882218520) | Misma cuenta |
| Hotel El Mirador | `el-mirador-alberca-techada.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=4255755801180596) | Misma cuenta |
| Hotel El Mirador | `el-mirador-jardin.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=3595971310492385) | Misma cuenta |
| Hotel El Mirador | `el-mirador-comedor.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=4372037652885743) | Misma cuenta |
| Hotel Jardín del Edén | `jardin-del-eden-fachada.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122167125788020577) | Plan de Ayala 72 y 414 114 8318, iguales a la base |
| Hotel Jardín del Edén | `jardin-del-eden-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122167125716020577) | Misma cuenta |
| Hotel Jardín del Edén | `jardin-del-eden-patio.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122167125524020577) | Misma cuenta |
| Hotel Jardín del Edén | `jardin-del-eden-habitacion.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122212156424020577) | Misma cuenta |
| Hotel Jardín del Edén | `jardin-del-eden-restaurante.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122212156334020577) | Misma cuenta |
| Hotel Jardín del Edén | `jardin-del-eden-habitacion-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122167126124020577) | Misma cuenta |
| Hotel Jardín del Edén | `jardin-del-eden-habitacion-3.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122167126046020577) | Misma cuenta |
| Hotel Jardín del Edén | `jardin-del-eden-comedor.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122212156292020577) | Misma cuenta |
| Hotel Jardín del Edén | `jardin-del-eden-habitacion-4.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122167125992020577) | Misma cuenta |
| Hotel Neptuno | `neptuno-jardin-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122114300654299476) | Av. Juárez Ote. 5 y 414 273 0224, iguales a la base |
| Hotel Neptuno | `neptuno-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122103444740299476) | Misma cuenta |
| Hotel Neptuno | `neptuno-jardin.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122114300612299476) | Misma cuenta |
| Hotel Bugambilias Rooms | `bugambilias-rooms-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1179629923762638) | José María Arteaga 34B, igual a la base |
| Hotel Bugambilias Rooms | `bugambilias-rooms-jardin.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=914341350291498) | Misma cuenta |
| Hotel Bugambilias Rooms | `bugambilias-rooms-fachada-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=784756606583307) | Misma cuenta |
| Hotel Bugambilias Rooms | `bugambilias-rooms-habitacion.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=784756689916632) | Misma cuenta |
| Hotel Bugambilias Rooms | `bugambilias-rooms-habitacion-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=866693295056304) | Misma cuenta |
| Hotel Bugambilias Rooms | `bugambilias-rooms-pasillo.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=784756739916627) | Misma cuenta |
| Hotel Bugambilias Rooms | `bugambilias-rooms-coffee-station.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=873372291055071) | Misma cuenta |
| Hotel Bugambilias Rooms | `bugambilias-rooms-asador.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=868384081553892) | Misma cuenta |
| Hotel Bugambilias Rooms | `bugambilias-rooms-bano.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=877275843998049) | Misma cuenta |
| Hotel Boutique Casa Grande | `casa-grande-patio.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=183762739053168) | Calle Hidalgo 122 y 414 690 0787, iguales a la base y a Turismo |
| Hotel Boutique Casa Grande | `casa-grande-arcos.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=183762735719835) | Misma cuenta |
| Hotel Boutique Casa Grande | `casa-grande-habitacion.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=183761615719947) | Misma cuenta |
| Hotel Boutique Casa Grande | `casa-grande-habitacion-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=183761649053277) | Misma cuenta |
| Hotel Boutique Casa Grande | `casa-grande-habitacion-3.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=183761609053281) | Misma cuenta |
| Hotel Boutique Casa Grande | `casa-grande-habitacion-4.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=183761705719938) | Misma cuenta |
| Hotel Villas Tequisquiapan | `villas-tequisquiapan-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=183948463110658) | Francisco I. Madero 71 y 414 273 1796, iguales a la base |
| Hotel Villas Tequisquiapan | `villas-tequisquiapan-villas.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=183948709777300) | Misma cuenta |
| Hotel Villas Tequisquiapan | `villas-tequisquiapan-estancia.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=183948669777304) | Misma cuenta |
| Hotel Villas Tequisquiapan | `villas-tequisquiapan-sala.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=183948089777362) | Misma cuenta |
| Hotel Villas Tequisquiapan | `villas-tequisquiapan-recamara.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=183948326444005) | Misma cuenta |
| Hotel Villas Tequisquiapan | `villas-tequisquiapan-recamara-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=183948066444031) | Misma cuenta |
| Hotel Villas Tequisquiapan | `villas-tequisquiapan-cocina.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=183948543110650) | Misma cuenta |
| Hotel El Pedregal | `hotel-el-pedregal-jardin.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=848471048878816) | 427 130 4343 y la esquina de Hacienda Grande de la Asunción, iguales a la base |
| Hotel El Pedregal | `hotel-el-pedregal-pasillo.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=153673548358573) | Misma cuenta |
| Hotel El Pedregal | `hotel-el-pedregal-pasillo-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=119617535097508) | Misma cuenta |
| Hotel El Pedregal | `hotel-el-pedregal-habitacion.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1056553044737281) | Misma cuenta |
| Hotel El Pedregal | `hotel-el-pedregal-habitacion-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1056552921403960) | Misma cuenta |
| Hotel El Pedregal | `hotel-el-pedregal-habitacion-3.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=119616961764232) | Misma cuenta |
| Hotel El Arrullo | `el-arrullo-fachada.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=415689847352940) | Venustiano Carranza 130 y 414 273 5341, iguales a la base |
| Hotel El Arrullo | `el-arrullo-patio.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=2560173220702126) | Misma cuenta |
| Hotel El Arrullo | `el-arrullo-terraza.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=828247419430512) | Misma cuenta |
| Hotel El Arrullo | `el-arrullo-habitacion.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1258569549731628) | Misma cuenta |
| Hotel El Arrullo | `el-arrullo-calle.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=415689840686274) | Misma cuenta |
| Hotel Sauces | `hotel-sauces-alberca-jardin.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122262540338254623) | Sauces 1, igual a la base |
| Hotel Sauces | `hotel-sauces-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122111454872254623) | Misma cuenta |
| Hotel Sauces | `hotel-sauces-habitacion.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122262540386254623) | Misma cuenta |
| Hotel Sauces | `hotel-sauces-edificio.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122262539990254623) | Misma cuenta |
| Hotel Sauces | `hotel-sauces-habitacion-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122262540044254623) | Misma cuenta |
| Hotel Sauces | `hotel-sauces-habitacion-3.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122262539918254623) | Misma cuenta |
| Hotel Sauces | `hotel-sauces-habitacion-4.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122262539870254623) | Misma cuenta |
| Hotel Los Mezquites | `posada-mezquites-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1423664737725951) | Centenario 12 y 414 273 0365, iguales a la base |
| Hotel Los Mezquites | `posada-mezquites-alberca-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=969000313192398) | Misma cuenta |
| Hotel Los Mezquites | `posada-mezquites-jardin.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1728581660567589) | Misma cuenta |
| Hotel Los Mezquites | `posada-mezquites-edificio.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1423664494392642) | Misma cuenta |
| Hotel Los Mezquites | `posada-mezquites-alberca-noche.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=956024534489976) | Misma cuenta |
| Hotel Los Mezquites | `posada-mezquites-habitacion.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=478218118937289) | Misma cuenta |
| Hotel Los Mezquites | `posada-mezquites-habitacion-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=478217835603984) | Misma cuenta |
| Hotel Los Mezquites | `posada-mezquites-habitacion-3.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=478216392270795) | Misma cuenta |
| Hotel Los Mezquites | `posada-mezquites-habitacion-4.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=478215412270893) | Misma cuenta |
| Posada San Francisco | `posada-san-francisco-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=314651858666540) | Moctezuma 2 y 414 273 0231, iguales a la base |
| Posada San Francisco | `posada-san-francisco-portal.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=314650811999978) | Misma cuenta |
| Posada San Francisco | `posada-san-francisco-arcos.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=290089674456092) | Misma cuenta |
| Posada San Francisco | `posada-san-francisco-pasillo.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=290089617789431) | Misma cuenta |
| Posada San Francisco | `posada-san-francisco-alberca-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=314651641999895) | Misma cuenta |
| Posada San Francisco | `posada-san-francisco-habitacion.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=314650378666688) | Misma cuenta |
| Posada San Francisco | `posada-san-francisco-habitacion-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=290089707789422) | Misma cuenta |
| Posada San Francisco | `posada-san-francisco-habitacion-3.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=280867795378280) | Misma cuenta |
| Posada San Francisco | `posada-san-francisco-terraza.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=807459719385749) | Misma cuenta |
| Quinta Cobos TX | `quinta-cobos-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=160147786541334) | 414 101 1930, igual a la base |
| Quinta Cobos TX | `quinta-cobos-terraza.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=168990915576557) | Misma cuenta |
| Quinta Cobos TX | `quinta-cobos-portal.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=323128666909911) | Misma cuenta |
| Quinta Cobos TX | `quinta-cobos-chimenea.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=367325929156851) | Misma cuenta |
| Quinta Cobos TX | `quinta-cobos-recamara.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=510172094872233) | Misma cuenta |
| Quinta Cobos TX | `quinta-cobos-jardin.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=323128670243244) | Misma cuenta |
| Quinta Cobos TX | `quinta-cobos-entrada.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=510172098205566) | Misma cuenta |
| Quinta Cobos TX | `quinta-cobos-recamara-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=320419107180867) | Misma cuenta |
| Quinta Cobos TX | `quinta-cobos-recamara-3.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=168990938909888) | Misma cuenta |
| Suites Paraíso | `suites-paraiso-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1044794227652625) | 414 273 1035, igual a la base |
| Suites Paraíso | `suites-paraiso-patio.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1044793540986027) | Misma cuenta |
| Suites Paraíso | `suites-paraiso-fachada.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=448862737245780) | Misma cuenta |
| Suites Paraíso | `suites-paraiso-alberca-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=869037608561622) | Misma cuenta |
| Suites Paraíso | `suites-paraiso-pozas.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=2546802182077212) | Misma cuenta |
| Suites Paraíso | `suites-paraiso-suite.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=2539226782834752) | Misma cuenta |
| Suites Paraíso | `suites-paraiso-poza.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=3077298529027572) | Misma cuenta |
| Suites Paraíso | `suites-paraiso-bar.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=4890420387715368) | Misma cuenta |
| Suites Paraíso | `suites-paraiso-patio-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1044793507652697) | Misma cuenta |
| Suites Paraíso | `suites-paraiso-suite-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=2539226582834772) | Misma cuenta |
| Suites Paraíso | `suites-paraiso-patio-noche.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=2546802292077201) | Misma cuenta |
| Suites Paraíso | `suites-paraiso-bar-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=4890420364382037) | Misma cuenta |
| Suites Paraíso | `suites-paraiso-habitacion.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=3471954452895309) | Misma cuenta |
| Villas Amalur | `villas-amalur-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=112448030329012) | Vicente Suárez 28 y 414 273 0390, iguales a la base |
| Villas Amalur | `villas-amalur-recamara.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=113367730237042) | Misma cuenta |
| Villas Amalur | `villas-amalur-recamara-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=113367716903710) | Misma cuenta |
| Villas Amalur | `villas-amalur-recamara-3.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=113367656903716) | Misma cuenta |
| Villas Amalur | `villas-amalur-recamara-4.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=113366673570481) | Misma cuenta |
| Posada del Virrey | `posada-del-virrey-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1750572093745476) | Guillermo Prieto Norte 9 y 414 273 0239, iguales a la base |
| Posada del Virrey | `posada-del-virrey-vestibulo.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1455536596582362) | Misma cuenta |
| Posada del Virrey | `posada-del-virrey-patio-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1357742693028420) | Misma cuenta |
| Posada del Virrey | `posada-del-virrey-fuente.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=802206071915421) | Misma cuenta |
| Posada del Virrey | `posada-del-virrey-pasillo.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1455536633249025) | Misma cuenta |
| Posada del Virrey | `posada-del-virrey-patio.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1455536306582391) | Misma cuenta |
| Posada del Virrey | `posada-del-virrey-sala.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1357742973028392) | Misma cuenta |
| Posada del Virrey | `posada-del-virrey-habitacion.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=1357742649695091) | Misma cuenta |
| Posada del Virrey | `posada-del-virrey-alberca-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=876578884478139) | Misma cuenta |
| Posada San Javier | `posada-san-javier-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=699892932151704) | Morelos 63, igual a la base |
| Posada San Javier | `posada-san-javier-alberca-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=699890858818578) | Misma cuenta |
| Posada San Javier | `posada-san-javier-fachada.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=699890328818631) | Misma cuenta |
| Posada San Javier | `posada-san-javier-edificio.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=699891188818545) | Misma cuenta |
| Posada San Javier | `posada-san-javier-patio.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=699891068818557) | Misma cuenta |
| Posada San Javier | `posada-san-javier-habitacion.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=699892915485039) | Misma cuenta |
| Posada San Javier | `posada-san-javier-habitacion-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=699891452151852) | Misma cuenta |
| Posada San Javier | `posada-san-javier-habitacion-3.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=699891335485197) | Misma cuenta |
| Posada San Javier | `posada-san-javier-sala.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=699891238818540) | Misma cuenta |
| Chalets Media Luna | `chalets-media-luna-alberca.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=4947085845391183) | Abasolo esq. Arteaga y 414 119 0468, iguales a la base |
| Chalets Media Luna | `chalets-media-luna-chalets.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=691992136259222) | Misma cuenta |
| Chalets Media Luna | `chalets-media-luna-terraza.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=4815684311864671) | Misma cuenta |
| Chalets Media Luna | `chalets-media-luna-noche.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=4765657993533970) | Misma cuenta |
| Chalets Media Luna | `chalets-media-luna-recamara.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=585243726934064) | Misma cuenta |
| Chalets Media Luna | `chalets-media-luna-loft.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=4570222329744205) | Misma cuenta |
| Chalets Media Luna | `chalets-media-luna-recamara-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=4578807402219031) | Misma cuenta |
| Chalets Media Luna | `chalets-media-luna-entrada.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=585243763600727) | Misma cuenta |
| Chalets Media Luna | `chalets-media-luna-alberca-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=561290022662768) | Misma cuenta |
| Artesanías La Línea | `artesanias-la-linea-taller.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=3182778188432498) | Su Facebook (sin dirección) lleva el letrero «Taller La Línea» |
| Artesanías La Línea | `artesanias-la-linea-canastas-picnic.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=4775443062499328) | Misma cuenta |
| Artesanías La Línea | `artesanias-la-linea-moises.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=724179806386194) | Misma cuenta |
| Artesanías La Línea | `artesanias-la-linea-letrero.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=3182805298429787) | Misma cuenta |
| Artesanías La Línea | `artesanias-la-linea-canasta.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=3957204340989875) | Misma cuenta |
| Artesanías La Línea | `artesanias-la-linea-moises-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=3870878909622419) | Misma cuenta |
| Artesanías La Línea | `artesanias-la-linea-canastas.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=3639392059437773) | Misma cuenta |
| Artesanías La Línea | `artesanias-la-linea-canastas-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=3414991371877844) | Misma cuenta |
| Artesanías La Línea | `artesanias-la-linea-tortilleros.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=4348810715162567) | Misma cuenta |
| Casa del Artesano | `casa-del-artesano-lamparas.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=240501830702164) | Página «Casa del Artesano Tequisquiapan» (artesanías de fibras de artesanos de Tequis) |
| Casa del Artesano | `casa-del-artesano-cestos.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=258090635609950) | Misma cuenta |
| Casa del Artesano | `casa-del-artesano-canastas.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=250359216383092) | Misma cuenta |
| Casa del Artesano | `casa-del-artesano-sillon.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=227006572051690) | Misma cuenta |
| Casa del Artesano | `casa-del-artesano-sombrero.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=241854430566904) | Misma cuenta |
| Casa del Artesano | `casa-del-artesano-lampara.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=240501717368842) | Misma cuenta |
| Casa del Artesano | `casa-del-artesano-canasta.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=230379511714396) | Misma cuenta |
| Casa del Artesano | `casa-del-artesano-sillas.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=227006435385037) | Misma cuenta |
| Casa del Artesano | `casa-del-artesano-cestos-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=258090602276620) | Misma cuenta |
| Casa del Artesano | `casa-del-artesano-lampara-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=240501474035533) | Misma cuenta |
| Querencia Media Luna | `querencia-media-luna-canastas-picnic.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122104695393276272) | Margarita Maza de Juárez y 414 226 3012, iguales a la base |
| Querencia Media Luna | `querencia-media-luna-puesto.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122105098683276272) | Misma cuenta |
| Querencia Media Luna | `querencia-media-luna-picnic.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122103025149276272) | Misma cuenta |
| Querencia Media Luna | `querencia-media-luna-canastas.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122104695357276272) | Misma cuenta |
| Querencia Media Luna | `querencia-media-luna-canasta.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122103025443276272) | Misma cuenta |
| Querencia Media Luna | `querencia-media-luna-cestos.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122103025401276272) | Misma cuenta |
| Querencia Media Luna | `querencia-media-luna-canastas-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122103025311276272) | Misma cuenta |
| Querencia Media Luna | `querencia-media-luna-canasta-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122103025275276272) | Misma cuenta |
| Querencia Media Luna | `querencia-media-luna-picnic-2.jpg` | [Facebook](https://www.facebook.com/photo.php?fbid=122103025113276272) | Misma cuenta |

## Hotel La Querencia (18 nov 2026)

Fotos de su web propia [laquerenciatx.com](https://www.laquerenciatx.com), que da el 414 106 2170 de la base y enlaza su Instagram @hotellaquerenciatx.

| Archivo | Qué es | Archivo original |
|---|---|---|
| `la-querencia-alberca.jpg` | Alberca frente al edificio | [original](https://static.wixstatic.com/media/beb44e_2fb44998b5144aa18ad819519d3b30ea~mv2.png) |
| `la-querencia-jardin.jpg` | Jardín | [original](https://static.wixstatic.com/media/beb44e_ad04236918dc4de4a401bbaff035064b~mv2.png) |
| `la-querencia-alberca-jardin.jpg` | Alberca entre jardines | [original](https://static.wixstatic.com/media/beb44e_d4557383948d49cea608e97d291116ea~mv2.png) |
| `la-querencia-ruedo.jpg` | El ruedo | [original](https://static.wixstatic.com/media/beb44e_19c12cf31cfd4e5b82b6dd49ecd8eca9~mv2.png) |
| `la-querencia-habitacion.jpg` | Habitación con techo de bóveda | [original](https://static.wixstatic.com/media/beb44e_03175ba864dc460c935c618b84f54b0a~mv2.png) |
| `la-querencia-habitacion-doble.jpg` | Habitación doble | [original](https://static.wixstatic.com/media/beb44e_4762e0a80a264427aa8d3dd3edbdaa43~mv2.png) |

## Hotel Las Delicias (18 nov 2026)

Fotos de su web propia [hotellasdelicias.com.mx](https://hotellasdelicias.com.mx), que da 5 de Mayo 1 (igual a la base) y enlaza su Instagram @hotellasdelicias.

| Archivo | Qué es | Archivo original |
|---|---|---|
| `las-delicias-jardin-alberca.jpg` | Alberca y jardín frente a los edificios | [original](https://hotellasdelicias.com.mx/wp-content/uploads/2026/03/DSC07716-HDR.jpg) |
| `las-delicias-alberca.jpg` | Alberca | [original](https://hotellasdelicias.com.mx/wp-content/uploads/2026/03/DSC0690-scaled.jpg) |
| `las-delicias-corredor.jpg` | Corredor de arcos | [original](https://hotellasdelicias.com.mx/wp-content/uploads/2026/03/DSC07740-HDR.jpg) |
| `las-delicias-habitacion.jpg` | Habitación | [original](https://hotellasdelicias.com.mx/wp-content/uploads/2026/03/DSC07755-HDR.jpg) |
| `las-delicias-alberca-privada.jpg` | Alberca privada techada | [original](https://hotellasdelicias.com.mx/wp-content/uploads/2026/04/WhatsApp-Image-2026-04-21-at-5.15.06-PM.jpeg) |
| `las-delicias-comedor.jpg` | Comedor | [original](https://hotellasdelicias.com.mx/wp-content/uploads/2026/03/DSC0787-scaled.jpg) |
| `las-delicias-jardin.jpg` | Jardín | [original](https://hotellasdelicias.com.mx/wp-content/uploads/2026/03/DSC0494-scaled.jpg) |

## Hotel Real de San José (18 nov 2026)

Fotos de su web propia [realdesanjosehotel.com.mx](https://www.realdesanjosehotel.com.mx), que da Av. Juárez Ote. 113 (igual a la base) y que enlazan su Facebook e Instagram.

| Archivo | Qué es | Archivo original |
|---|---|---|
| `real-de-san-jose-alberca.jpg` | Alberca con camastros | [original](https://www.realdesanjosehotel.com.mx/realsanjose_content/uploads/2020/08/HOTEL-REAL-DE-SAN-JOSE__NOSOTROS.jpg) |
| `real-de-san-jose-villas.jpg` | Villas con jardín | [original](https://www.realdesanjosehotel.com.mx/realsanjose_content/uploads/2020/08/HOTEL-REAL-DE-SAN-JOSE__habitaciones_tequisquiapan.jpg) |
| `real-de-san-jose-suite-jacuzzi.jpg` | Suite con jacuzzi | [original](https://www.realdesanjosehotel.com.mx/realsanjose_content/uploads/2020/08/habitaciones_san_jose.jpg) |
| `real-de-san-jose-suite.jpg` | Suite junior | [original](https://www.realdesanjosehotel.com.mx/realsanjose_content/uploads/2020/08/habitaciones_junior_real-de-san-jose.jpg) |
| `real-de-san-jose-sala.jpg` | Sala con chimenea | [original](https://www.realdesanjosehotel.com.mx/realsanjose_content/uploads/2020/08/habitaciones_05.jpg) |
| `real-de-san-jose-juegos.jpg` | Área de juegos | [original](https://www.realdesanjosehotel.com.mx/realsanjose_content/uploads/2020/08/HOTEL-REAL-DE-SAN-JOSE_-TEQUISQUIAPAN_alberca.jpg) |
| `real-de-san-jose-salon-las-hadas.jpg` | Entrada del salón Las Hadas | [original](https://www.realdesanjosehotel.com.mx/realsanjose_content/uploads/2020/08/salon-de-fiestas-las-hadas.jpg) |
| Viajes y Enoturismo | `viajes-y-enoturismo-mina-redentor.jpg` | [viajesyenoturismo.com.mx, Tour a minas de ópalo](https://www.viajesyenoturismo.com.mx/tour-a-minas-de-%C3%B3palo/) | [original](https://image.jimcdn.com/app/cms/image/transf/dimension=1280x10000:format=jpg/path/sd7acf230e466b2e5/image/i97923ffae35e1342/version/1529349092/image.jpg) |
| Viajes y Enoturismo | `viajes-y-enoturismo-mina.jpg` | [viajesyenoturismo.com.mx, Tour a minas de ópalo](https://www.viajesyenoturismo.com.mx/tour-a-minas-de-%C3%B3palo/) | [original](https://image.jimcdn.com/app/cms/image/transf/dimension=1280x10000:format=jpg/path/sd7acf230e466b2e5/image/if2c0f136ec710ab1/version/1529349092/image.jpg) |
| Viajes y Enoturismo | `viajes-y-enoturismo-4x4.jpg` | [viajesyenoturismo.com.mx, Tour a minas de ópalo](https://www.viajesyenoturismo.com.mx/tour-a-minas-de-%C3%B3palo/) | [original](https://image.jimcdn.com/app/cms/image/transf/dimension=1280x10000:format=jpg/path/sd7acf230e466b2e5/image/i4bda6d6d4a0f5f1f/version/1529349093/image.jpg) |
| Balneario La Vega | `balneario-la-vega-albercas.jpg` | [Facebook, 20 may 2025](https://www.facebook.com/photo.php?fbid=122125243784819133) (también es su portada) | Teléfono 414 273 4534 y dirección iguales a su web, y enlaza a balneariolavega.mx. Tiene web, pero sin galería: "Galería" da 404 |

## Hotel Boutique Bello Atardecer (19 nov 2026)

Fotos de su web propia [hotelbelloatardecer.com](https://hotelbelloatardecer.com), que da Guillermo Prieto 4 y el 414 112 3349 (iguales a la base) y que enlaza su Facebook.

| Archivo | Qué es | Archivo original |
|---|---|---|
| `bello-atardecer-estancia.jpg` | Estancia con mural | [original](https://hotelbelloatardecer.com/wordpress/wp-content/uploads/2026/03/20260307_193815-scaled.jpg) |
| `bello-atardecer-suite.jpg` | Suite con techo de vigas | [original](https://hotelbelloatardecer.com/wordpress/wp-content/uploads/2026/03/20251201_122646-scaled.jpg) |
| `bello-atardecer-patio.jpg` | Patio con plantas | [original](https://hotelbelloatardecer.com/wordpress/wp-content/uploads/2026/03/20260307_194430-EDIT-scaled.jpg) |
| `bello-atardecer-suite-romantica.jpg` | Suite decorada para pareja | [original](https://hotelbelloatardecer.com/wordpress/wp-content/uploads/2026/03/IMG_1687-3-scaled.jpg) |
| `bello-atardecer-sala-patio.jpg` | Sala con arco hacia el patio | [original](https://hotelbelloatardecer.com/wordpress/wp-content/uploads/2026/03/HBA-entrada-4.jpg) |
| `bello-atardecer-suite-2.jpg` | Suite | [original](https://hotelbelloatardecer.com/wordpress/wp-content/uploads/2026/03/IMG_0542-scaled.jpg) |
| `bello-atardecer-suite-sala.jpg` | Suite con sala | [original](https://hotelbelloatardecer.com/wordpress/wp-content/uploads/2026/03/IMG_0619-scaled.jpg) |
| `bello-atardecer-suite-3.jpg` | Suite | [original](https://hotelbelloatardecer.com/wordpress/wp-content/uploads/2026/03/IMG_0563-scaled.jpg) |
| `bello-atardecer-suite-4.jpg` | Suite | [original](https://hotelbelloatardecer.com/wordpress/wp-content/uploads/2026/03/IMG_0621-scaled.jpg) |

## Hotel Real de TX (19 nov 2026)

Fotos de su web propia [hotelrealdetx.com.mx](https://www.hotelrealdetx.com.mx), que da el WhatsApp 442 391 8820 (igual a la base) y enlaza su Facebook (Potrero Salitrillo 89, igual a la base).

| Archivo | Qué es | Archivo original |
|---|---|---|
| `hotel-real-de-tx-alberca.jpg` | Alberca con palapa | [original](https://www.hotelrealdetx.com.mx/images/slider3.jpg) |
| `hotel-real-de-tx-alberca-2.jpg` | Alberca y edificio | [original](https://www.hotelrealdetx.com.mx/images/gallery/portfolio8.jpg) |
| `hotel-real-de-tx-fachada.jpg` | Fachada | [original](https://www.hotelrealdetx.com.mx/images/slider2.jpg) |
| `hotel-real-de-tx-palapa.jpg` | Palapa y jardín de noche | [original](https://www.hotelrealdetx.com.mx/images/gallery/portfolio2.jpg) |
| `hotel-real-de-tx-alberca-noche.jpg` | Alberca al atardecer | [original](https://www.hotelrealdetx.com.mx/images/gallery/portfolio7.jpg) |
| `hotel-real-de-tx-habitacion.jpg` | Habitación | [original](https://www.hotelrealdetx.com.mx/images/gallery/portfolio10.jpg) |
| `hotel-real-de-tx-habitacion-doble.jpg` | Habitación doble | [original](https://www.hotelrealdetx.com.mx/images/gallery/portfolio11.jpg) |
| `hotel-real-de-tx-habitacion-terraza.jpg` | Habitación con terraza | [original](https://www.hotelrealdetx.com.mx/images/gallery/portfolio12.jpg) |
| `hotel-real-de-tx-billar.jpg` | Pasillo con mesa de billar | [original](https://www.hotelrealdetx.com.mx/images/gallery/portfolio9.jpg) |
| `hotel-real-de-tx-juegos.jpg` | Jardín con juegos infantiles | [original](https://www.hotelrealdetx.com.mx/images/gallery/portfolio15.jpg) |

## Hospedaje Villa Campestre (19 nov 2026)

Fotos de su web propia [hospedajevillacampestre.com](https://hospedajevillacampestre.com), que da Santa María del Camino, enlaza su Facebook (al que lleva el 427 108 3421 de la base) y da el WhatsApp 414 245 9950.

| Archivo | Qué es | Archivo original |
|---|---|---|
| `villa-campestre-patio.jpg` | Patio con fuente | [original](https://hospedajevillacampestre.com/images/hero/patio.avif) |
| `villa-campestre-jardin.jpg` | Jardín y habitaciones | [original](https://hospedajevillacampestre.com/images/home/main.avif) |
| `villa-campestre-bugambilias.jpg` | Andador con bugambilias y rosales | [original](https://hospedajevillacampestre.com/images/nosotros/nosotros.avif) |
| `villa-campestre-habitacion.jpg` | Habitación King | [original](https://hospedajevillacampestre.com/images/habitaciones/20/principal.jpg) |
| `villa-campestre-loft.jpg` | Loft | [original](https://hospedajevillacampestre.com/images/habitaciones/loft1/principal.avif) |
| `villa-campestre-habitacion-2.jpg` | Habitación con muros de piedra | [original](https://hospedajevillacampestre.com/images/habitaciones/15/principal.jpg) |
| `villa-campestre-habitaciones-matrimoniales.jpg` | Habitación con dos camas | [original](https://hospedajevillacampestre.com/images/habitaciones/40/principal.avif) |
| `villa-campestre-habitacion-3.jpg` | Habitación | [original](https://hospedajevillacampestre.com/images/habitaciones/32/principal.jpg) |
| `villa-campestre-loft-2.jpg` | Loft tipo apartamento | [original](https://hospedajevillacampestre.com/images/habitaciones/loft2/principal.avif) |
| `villa-campestre-cocina.jpg` | Cocina compartida | [original](https://hospedajevillacampestre.com/images/habitaciones/34/cocina.jpg) |

## Hotel Sol y Fiesta (19 nov 2026)

Fotos de su web propia [solyfiestavillas.com](https://solyfiestavillas.com), que enlaza su perfil de Facebook e Instagram; su correo de 2016 ya era de ese dominio.

| Archivo | Qué es | Archivo original |
|---|---|---|
| `sol-y-fiesta-alberca.jpg` | Alberca con sombrillas | [original](https://solyfiestavillas.com/wp-content/uploads/2024/10/hero_solfiesta.jpg) |
| `sol-y-fiesta-villas.jpg` | Villas y jardín | [original](https://solyfiestavillas.com/wp-content/uploads/2024/03/Header.jpg) |
| `sol-y-fiesta-villas-2.jpg` | Villas de dos pisos | [original](https://solyfiestavillas.com/wp-content/uploads/2024/08/contact-header.jpg) |
| `sol-y-fiesta-alberca-jardin.jpg` | Alberca entre árboles | [original](https://solyfiestavillas.com/wp-content/uploads/2024/08/07090709_144-2-1-14-copia-15-scaled.jpg) |
| `sol-y-fiesta-alberca-2.jpg` | Alberca | [original](https://solyfiestavillas.com/wp-content/uploads/2024/06/amenidades.png) |
| `sol-y-fiesta-restaurante.jpg` | Restaurante | [original](https://solyfiestavillas.com/wp-content/uploads/2024/08/AboutUs-2.png) |
| `sol-y-fiesta-habitacion.jpg` | Habitación | [original](https://solyfiestavillas.com/wp-content/uploads/2024/06/1.jpg) |
| `sol-y-fiesta-habitacion-2.jpg` | Habitación con muros de piedra | [original](https://solyfiestavillas.com/wp-content/uploads/2024/06/home3.jpg) |
| `sol-y-fiesta-estancia.jpg` | Estancia de villa | [original](https://solyfiestavillas.com/wp-content/uploads/2024/06/3.jpg) |
| `sol-y-fiesta-recepcion.jpg` | Recepción | [original](https://solyfiestavillas.com/wp-content/uploads/2024/06/home4.jpg) |
| `sol-y-fiesta-villa.jpg` | Entrada de villa | [original](https://solyfiestavillas.com/wp-content/uploads/2024/08/AboutUs-1.png) |

## Rancho Los Venados (19 nov 2026)

Fotos de su web propia [rancholosvenados.com](http://rancholosvenados.com), la misma de la base, que enlaza su Instagram.

| Archivo | Qué es | Archivo original |
|---|---|---|
| `rancho-los-venados-cabanas.jpg` | Cabañas de piedra | [original](http://rancholosvenados.com/assets/images/cabanas-piedra-1.jpg) |
| `rancho-los-venados-terraza.jpg` | Terraza de cabaña | [original](http://rancholosvenados.com/assets/images/cabana-terraza.jpg) |
| `rancho-los-venados-recamara.jpg` | Recámara | [original](http://rancholosvenados.com/assets/images/interior-recamara-2.jpg) |
| `rancho-los-venados-salon.jpg` | Salón con chimenea | [original](http://rancholosvenados.com/assets/images/salon-chimenea.jpg) |
| `rancho-los-venados-comedor.jpg` | Comedor | [original](http://rancholosvenados.com/assets/images/gastro-restaurante-1.jpg) |
| `rancho-los-venados-jardin.jpg` | Jardín con cactus | [original](http://rancholosvenados.com/assets/images/jardin-cactus.jpg) |
| `rancho-los-venados-cabanas-2.jpg` | Cabañas | [original](http://rancholosvenados.com/assets/images/cabanas-piedra-2.jpg) |
| `rancho-los-venados-recamara-2.jpg` | Recámara | [original](http://rancholosvenados.com/assets/images/interior-recamara-1.jpg) |
| `rancho-los-venados-estancia.jpg` | Estancia | [original](http://rancholosvenados.com/assets/images/salon-estar.jpg) |
| `rancho-los-venados-juegos.jpg` | Sala de juegos | [original](http://rancholosvenados.com/assets/images/salon-juegos.jpg) |
| `rancho-los-venados-jardin-2.jpg` | Jardín | [original](http://rancholosvenados.com/assets/images/jardin-cipreses.jpg) |

## Hecho en Babu (19 nov 2026)

Fotos de su web propia [hechoenbabu.com](https://hechoenbabu.com), que da Paseo del Jazmín 8 y el 414 109 1951 (iguales a la base).

| Archivo | Qué es | Archivo original |
|---|---|---|
| `hecho-en-babu-lampara.jpg` | Lámpara de hojas de vidrio | [original](https://hechoenbabu.com/images/1086/24752562/9C197633-673A-4350-88A3-B35C37582CAD_1_105_c-yDBx-YAavEbIhZmGl7iniQ.jpeg) |
| `hecho-en-babu-atrapasuenos.jpg` | Atrapasueños de vidrio | [original](https://hechoenbabu.com/images/1066/21591995/PHOTO-2023-12-01-20-15-03-jgdGw_20JA4v-TwdC9Skbw.jpg) |
| `hecho-en-babu-farol.jpg` | Farol con vidrio reciclado | [original](https://hechoenbabu.com/images/1200/24752553/WhatsAppImage2022-11-10at11.33.30AM-VFRpDMUhlFmOeCu7pVVRNw.jpeg) |
| `hecho-en-babu-mural.jpg` | Mural de vidrio con viñedo | [original](https://hechoenbabu.com/images/1920/24941976/vinedomuralrestaurante-gbOjrZ9VcCVRqfeh0axYPg.jpg) |
| `hecho-en-babu-platos.jpg` | Platos y piezas de vidrio fundido | [original](https://hechoenbabu.com/images/1086/21595626/455DA71C-91D4-4EB4-9D8B-F8A0E5865401_1_105_c-ZDaZimRMUlZ2gK0igxeOXA.jpeg) |
| `hecho-en-babu-botellas.jpg` | Botellas aplanadas | [original](https://hechoenbabu.com/images/1086/24752586/C8880E34-D69D-41E9-918C-93C01BC73B5E_1_105_c-ZauwpnjR1wUhQyMrtrfMXA.jpeg) |
| `hecho-en-babu-vitral.jpg` | Panel de vidrio reciclado | [original](https://hechoenbabu.com/images/1200/21595640/DSC_0121-s8RkdN4uPZjaGrkL0EckqA.JPG) |
| `hecho-en-babu-cruz.jpg` | Panel de bloques de vidrio | [original](https://hechoenbabu.com/images/1086/24752582/9330849F-9982-43CB-BE4C-44B44430CA74_1_105_c-u-v1jB96ALGbSl-7AlYCRw.jpeg) |
| `hecho-en-babu-cuadro.jpg` | Cuadro con fondos de botella | [original](https://hechoenbabu.com/images/724/24752559/7EB0230A-B24F-4518-A819-6B65245066B6_1_105_c-qVtcdt87n9h-PaqQwV6Q4Q.jpeg) |

## Mercados públicos (19 nov 2026)

Los mercados no son negocios ni tienen web: usan fotos de Wikimedia Commons del propio mercado (acreditadas también en `web/lib/photos.ts`, que alimenta /creditos) y, el Telésforo Trejo, dos de su página de Facebook.

| Mercado | Foto | Autor | Licencia |
|---|---|---|---|
| Tequesquicalli | [Tequis009.jpg](https://commons.wikimedia.org/wiki/File:Tequis009.jpg) | Thelmadatter | CC BY-SA 4.0 |
| Tequesquicalli | [Mercado_Tequesquicalli_Tequisquiapan.jpg](https://commons.wikimedia.org/wiki/File:Mercado_Tequesquicalli_Tequisquiapan.jpg) | A01650705 Aura | CC BY-SA 4.0 |
| Tequesquicalli | [Mercado_de_Artesanías_Tequisquiapan.jpg](https://commons.wikimedia.org/wiki/File:Mercado_de_Artesan%C3%ADas_Tequisquiapan.jpg) | A01337320Rosa | CC BY-SA 4.0 |
| Tequesquicalli | [Tequis011.jpg](https://commons.wikimedia.org/wiki/File:Tequis011.jpg) | Thelmadatter | CC BY-SA 4.0 |
| Telésforo Trejo | [Mercado_de_artesanías_de_Tequisquapan._-_panoramio.jpg](https://commons.wikimedia.org/wiki/File:Mercado_de_artesan%C3%ADas_de_Tequisquapan._-_panoramio.jpg) | ArCaRa | CC BY 3.0 |
| Telésforo Trejo | `mercado-telesforo-trejo-fachada.jpg` ([Facebook](https://www.facebook.com/photo.php?fbid=184503787425470)) | Página «Mercado Artesanal Telesforo Trejo Uribe» | — |
| Telésforo Trejo | `mercado-telesforo-trejo-interior.jpg` ([Facebook](https://www.facebook.com/photo.php?fbid=184503777425471)) | Misma página | — |
| Guadalupano Municipal | [InsideMarketTequis.jpg](https://commons.wikimedia.org/wiki/File:InsideMarketTequis.jpg) | Thelmadatter | CC BY-SA 3.0 |
| Guadalupano Municipal | [MunicipalMarketTequis.jpg](https://commons.wikimedia.org/wiki/File:MunicipalMarketTequis.jpg) | Thelmadatter | CC BY-SA 3.0 |

El Parador Artesanal Luis Donaldo Colosio sigue con la genérica de artesanías: su Facebook solo tiene carteles y fotos que parecen de banco, y en Commons no hay ninguna suya.

## Eventos (19 nov 2026)

Casi todos los eventos los organiza el Municipio, así que sus fotos salen de su Facebook oficial ([facebook.com/tequismpio](https://www.facebook.com/tequismpio)) o de tequis.travel, el sitio de Turismo municipal. Están en `/srv/tequis/uploads/eventos/`. Solo fotos del propio evento: los carteles y las fotos de banco no se usan.

| Evento | Archivo | Origen | Fecha |
|---|---|---|---|
| Feria del Queso y Vino | `evento-feria-queso-vino-quesos.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1398658478966189) | 20 may 2026 |
| Feria del Queso y Vino | `evento-feria-queso-vino-parroquia.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1099207502244623) | 23 may 2025, inauguración |
| Feria del Queso y Vino | `evento-feria-queso-vino-cata.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1105478868284153) | 31 may 2025 |
| Feria del Queso y Vino | `evento-feria-queso-vino-noche.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1100218092143564) | 24 may 2025 |
| Feria del Queso y Vino | `evento-feria-queso-vino-fuegos.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1099207378911302) | 23 may 2025 |
| Feria del Queso y Vino | `evento-feria-queso-vino-vinos.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1398658412299529) | 20 may 2026 |
| Día de Muertos (Tejedores de Luz) | `evento-tejedores-de-luz-catrinas.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1230373605794678) | 30 oct 2025 |
| Día de Muertos (Tejedores de Luz) | `evento-tejedores-de-luz-papel-picado.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1230373579128014) | 30 oct 2025 |
| Día de Muertos (Tejedores de Luz) | `evento-tejedores-de-luz-parroquia.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1230373559128016) | 30 oct 2025 |
| Día de Muertos (Tejedores de Luz) | `evento-tejedores-de-luz-catrina.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1230373215794717) | 30 oct 2025 |
| Día de Muertos (Tejedores de Luz) | `evento-tejedores-de-luz-altar.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1230372895794749) | 30 oct 2025 |
| Día de Muertos (Tejedores de Luz) | `evento-tejedores-de-luz-alebrije.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1230372839128088) | 30 oct 2025 |
| Villa Navideña | `evento-villa-navidena-carrusel.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1282230813942290) | 31 dic 2025 |
| Villa Navideña | `evento-villa-navidena-arbol.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1282230817275623) | 31 dic 2025 |
| Villa Navideña | `evento-villa-navidena-casitas.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1282230830608955) | 31 dic 2025 |
| Villa Navideña | `evento-villa-navidena-puestos.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1282230820608956) | 31 dic 2025 |
| Villa Navideña | `evento-villa-navidena-atardecer.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1282230810608957) | 31 dic 2025 |
| Enamórate en Tequisquiapan | `evento-enamorate-corazon.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1317154280449943) | 12 feb 2026 |
| Enamórate en Tequisquiapan | `evento-enamorate-feria.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1317154273783277) | 12 feb 2026 |
| Enamórate en Tequisquiapan | `evento-enamorate-plaza.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1317154177116620) | 12 feb 2026 |
| La Fiesta del Pueblo | `evento-fiesta-del-pueblo-noche.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1165431845622188) | 16 ago 2025 |
| La Fiesta del Pueblo | `evento-fiesta-del-pueblo-rueda.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1165431872288852) | 16 ago 2025 |
| La Fiesta del Pueblo | `evento-fiesta-del-pueblo-parroquia.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1165388822293157) | 16 ago 2025 |
| La Fiesta del Pueblo | `evento-fiesta-del-pueblo-kiosco.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1165553872276652) | 16 ago 2025 |
| Fiesta de la Santa Cruz | `evento-santa-cruz-castillo.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1086761773489196) | 5 may 2025, Barrio de San Juan |
| Fiesta de la Santa Cruz | `evento-santa-cruz-castillo-2.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1086761746822532) | 5 may 2025 |
| Fiestas Patrias | `evento-fiestas-patrias-fuegos.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1190603719771667) | 16 sep 2025 |
| Fiestas Patrias | `evento-fiestas-patrias-parroquia.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1190603723105000) | 16 sep 2025 |
| Fiestas Patrias | `evento-fiestas-patrias-antorcha.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1190603729771666) | 16 sep 2025 |
| Fiestas Patrias | `evento-fiestas-patrias-papel-picado.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1189859236512782) | 15 sep 2025 |
| Fiestas Patrias | `evento-fiestas-patrias-pabellon.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1189859209846118) | 15 sep 2025 |
| Fiestas Patrias | `evento-fiestas-patrias-banderas.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1189859193179453) | 15 sep 2025 |
| Fiestas Patrias | `evento-fiestas-patrias-banderines.jpg` | [Facebook del Municipio](https://www.facebook.com/photo/?fbid=1189859263179446) | 15 sep 2025 |
| Fiesta de Santa María de la Asunción | `evento-asuncion-procesion.jpg` | [tequis.travel](https://tequis.travel/wp-json/wp/v2/media/2220) (procesión de la fiesta patronal) | nov 2023 |
| Año Nuevo en la Plaza | `evento-ano-nuevo-plaza.jpg` | [tequis.travel](https://tequis.travel/wp-json/wp/v2/media/2116) (plaza con el árbol en Año Nuevo) | nov 2023 |

Fotos de la Villa 2026, sacadas de los reels públicos del Municipio (sin permiso escrito todavía):

| Evento | Archivo | Origen | Fecha |
|---|---|---|---|
| Villa Navideña 2026 | `evento-villa-navidena-2026-plaza.jpg` | [Reel del Municipio](https://www.facebook.com/reel/2476259853114957/), segundo 57.5 | 14 dic 2026 |
| Villa Navideña 2026 | `evento-villa-navidena-2026-aerea.jpg` | [Reel del Municipio](https://www.facebook.com/reel/2476259853114957/), segundo 57.5 | 14 dic 2026 |
| Villa Navideña 2026 | `evento-villa-navidena-2026-cupula.jpg` | [Reel del Municipio](https://www.facebook.com/reel/2476259853114957/), segundo 52 | 14 dic 2026 |
| Villa Navideña 2026 | `evento-villa-navidena-2026-papel-picado.jpg` | [Reel del Municipio](https://www.facebook.com/reel/2476259853114957/), segundo 0.8 | 14 dic 2026 |
| Villa Navideña 2026 | `evento-villa-navidena-2026-fuegos.jpg` | [Reel del Municipio](https://www.facebook.com/reel/2476259853114957/), segundo 22 | 14 dic 2026 |
| Villa Navideña 2026 | `evento-villa-navidena-2026-letras.jpg` | [Reel del Municipio](https://www.facebook.com/reel/2476259853114957/), segundo 35.5 | 14 dic 2026 |
| Villa Navideña 2026 | `evento-villa-navidena-2026-arbol-luz.jpg` | [Reel del Municipio](https://www.facebook.com/reel/1555833959641268/), segundo 6.5 | 14 dic 2026 |
| Villa Navideña 2026 | `evento-villa-navidena-2026-video-encendido.jpg` | [Reel del Municipio](https://www.facebook.com/reel/2476259853114957/), segundo 52 | 14 dic 2026 |
| Villa Navideña 2026 | `evento-villa-navidena-2026-video-banda.jpg` | [Reel del Municipio](https://www.facebook.com/reel/1555833959641268/), segundo 6.5 | 14 dic 2026 |

Las fotos del carrusel, el árbol y el atardecer de la Villa Navideña también son la portada y dos secciones de la guía de Navidad (desde el 13 dic 2026): `PHOTOS.villaCarrusel`, `villaArbol` y `villaAtardecer` en `web/lib/photos.ts`, con el crédito "Municipio de Tequisquiapan · Facebook del Municipio" en `/creditos`. No hay fotos libres de la Villa en Commons.

## Ruta Histórica (19 nov 2026)

Lugares públicos, no negocios: fotos de Wikimedia Commons del propio lugar, acreditadas también en `web/lib/photos.ts` (alimenta /creditos).

| Lugar | Foto | Autor | Licencia |
|---|---|---|---|
| Templo de Santa María Magdalena | [Frente de la iglesia María Magdalena…](https://commons.wikimedia.org/wiki/File:Frente_de_la_iglesia_Mar%C3%ADa_Magdalena_Tequisquiapan_Quer%C3%A9taro.jpg) | Pabliotecario | CC BY-SA 4.0 |
| Templo de Santa María Magdalena | [Fachada de la iglesia del Barrio de la Magdalena…](https://commons.wikimedia.org/wiki/File:Fachada_de_la_iglesia_del_Barrio_de_la_Magdalena,_Tequisquiapan_Qro.jpg) | MariaETX | CC BY-SA 4.0 |
| Templo de Santa María Magdalena | [Iglesia barrio de la Magdalena…](https://commons.wikimedia.org/wiki/File:Iglesia_barrio_de_la_Magdalena,_Tequisquiapan,_Quer%C3%A9taro.jpg) | Erazolo | CC BY-SA 4.0 |
| Templo de Santa María Magdalena | [Interior de la iglesia de la Magdalena…](https://commons.wikimedia.org/wiki/File:%C3%89_Interior_de_la_iglesia_de_la_Magdalena_Tequisquiapan,_Queretaro.jpg) | ItzelTX | CC BY-SA 4.0 |
| Templo de Santa María Magdalena | [Fuente de la fundación](https://commons.wikimedia.org/wiki/File:Fuente_de_la_fundaci%C3%B3n.jpg) | SusanViajes | CC BY-SA 4.0 |
| Centro Geográfico | [Centro geográfico… 01](https://commons.wikimedia.org/wiki/File:Centro_geogr%C3%A1fico_de_M%C3%A9xico_en_Tequisquiapan,_Quer%C3%A9taro_01.jpg), 07 y 03 | Isaacvp | CC BY-SA 4.0 |
| Centro Geográfico | [Péndulo de Tequisquiapan](https://commons.wikimedia.org/wiki/File:P%C3%A9ndulo_de_Tequisquiapan.jpg) | Abril7j99 | CC BY-SA 4.0 |
| Parroquia | [Parroquia Santa María de la Asunción en Tequisquiapan](https://commons.wikimedia.org/wiki/File:Parroquia_Santa_Mar%C3%ADa_de_la_Asunci%C3%B3n_en_Tequisquiapan.jpg) | A01651034 MaferGonzález | CC BY-SA 4.0 |
| Parroquia | [Templo Parroquial Santa María de la Asunción de Tequisquiapan](https://commons.wikimedia.org/wiki/File:Templo_Parroquial_Santa_Mar%C3%ADa_de_la_Asunci%C3%B3n_de_Tequisquiapan.jpg) | Salazar Lira Hanna Elizabeth | CC BY-SA 4.0 |
| Parroquia | [Parroquia de Santa María de la Asunción iluminado](https://commons.wikimedia.org/wiki/File:Parroquia_de_Santa_Mar%C3%ADa_de_la_Asunci%C3%B3n_iluminado.jpg) | Mariana Lara | CC BY-SA 3.0 |
| Parroquia | [Presbiterio, Parroquia Santa María de la Asunción](https://commons.wikimedia.org/wiki/File:Presbiterio,_Parroquia_Santa_Mar%C3%ADa_de_la_Asunci%C3%B3n.JPG) | Laura Marcela Tejada López | CC BY-SA 4.0 |
| Parroquia | [Parroquia Santa María de la Asunción (Tequisquiapan)](https://commons.wikimedia.org/wiki/File:Parroquia_Santa_Mar%C3%ADa_de_la_Asunci%C3%B3n_(Tequisquiapan).jpg) | WikiMZC | CC BY-SA 4.0 |
| Plaza Miguel Hidalgo | [Vista del jardín principal de Tequis](https://commons.wikimedia.org/wiki/File:Vista_del_jardin_principal_de_Tequis.jpg) | A00826385 Daniela | CC BY-SA 4.0 |
| Plaza Miguel Hidalgo | [Tequis Plaza I](https://commons.wikimedia.org/wiki/File:Tequis_Plaza_I_(31540630618).jpg) | Carl Campbell | CC BY-SA 2.0 |
| Plaza Miguel Hidalgo | [Tequisquiapan kiosco](https://commons.wikimedia.org/wiki/File:Tequisquiapan_kiosco.jpg) | Lunita28mx | CC BY 4.0 |
| Plaza Miguel Hidalgo | [TequisquiapanCentro](https://commons.wikimedia.org/wiki/File:TequisquiapanCentro.jpg) | Susan Mendoza | CC BY-SA 4.0 |

## Parque La Pila (20 nov 2026)

Lugar público. Se reactivó (`database/databasefix_reactiva_parque_la_pila_2026-11-20.sql`) con tres fotos de Wikimedia Commons tomadas en el propio parque, cuya descripción en Commons dice "Scene at the Feria del Queso y el Vino at La Pila Park in Tequisquiapan". Son del 4 de junio de 2011, durante la feria; el título en `web/lib/photos.ts` (y en /creditos) lo dice.

| Lugar | Foto | Autor | Licencia |
|---|---|---|---|
| Parque La Pila | [FeriaQuesoVino27](https://commons.wikimedia.org/wiki/File:FeriaQuesoVino27.jpg) (principal) | AlejandroLinaresGarcia | CC BY-SA 3.0 |
| Parque La Pila | [FeriaQuesoVino30](https://commons.wikimedia.org/wiki/File:FeriaQuesoVino30.jpg) | AlejandroLinaresGarcia | CC BY-SA 3.0 |
| Parque La Pila | [FeriaQuesoVino28](https://commons.wikimedia.org/wiki/File:FeriaQuesoVino28.jpg) | AlejandroLinaresGarcia | CC BY-SA 3.0 |

**Sin foto, siguen dados de baja:** Presa Centenario y Parador Artesanal Luis Donaldo Colosio. Se buscó el 20 nov 2026 en Commons (por nombre y por coordenadas, 3 km alrededor de la presa y 600 m alrededor del Parador), en Openverse y en Flickr con licencia CC: no hay ninguna foto suya. El Facebook del Parador solo tiene un cartel, una foto de manos tejiendo que parece de banco y una foto antigua de la parroquia. Se reactivan en cuanto haya una foto propia (tomada por nosotros sirve).

## Hotel Maridelfi (1 dic 2026)

Fotos de su web propia [hotelmaridelfi.mx](https://hotelmaridelfi.mx) (su contacto da Independencia 3, igual que el DENUE y Turismo). Reducidas a 1600 px.

| Archivo | Qué es | Archivo original |
|---|---|---|
| `hotel-maridelfi-alberca-aerea.jpg` | Alberca y jardín desde el aire | [original](https://hotelmaridelfi.mx/wp-content/uploads/2025/06/DJI_0449-scaled.jpg) |
| `hotel-maridelfi-jardin.jpg` | Jardín con palmeras y alberca | [original](https://hotelmaridelfi.mx/wp-content/uploads/2025/05/portada-scaled.jpeg) |
| `hotel-maridelfi-alberca.jpg` | Alberca con sombrilla | [original](https://hotelmaridelfi.mx/wp-content/uploads/2025/08/Pagina-1-seccion.jpg) |
| `hotel-maridelfi-arcos.jpg` | Pasillo de arcos | [original](https://hotelmaridelfi.mx/wp-content/uploads/2025/05/Hotel-Maridelfi-Pasillo-Arcos.jpeg) |
| `hotel-maridelfi-patio.jpg` | Patio y jardín | [original](https://hotelmaridelfi.mx/wp-content/uploads/2025/05/HMPortada02.jpeg) |
| `hotel-maridelfi-habitacion-doble.jpg` | Habitación doble | [original](https://hotelmaridelfi.mx/wp-content/uploads/2025/08/HB01.jpeg) |
| `hotel-maridelfi-habitacion-doble-2.jpg` | Habitación doble | [original](https://hotelmaridelfi.mx/wp-content/uploads/2025/08/HB03.jpeg) |
| `hotel-maridelfi-habitacion-dos-camas.jpg` | Habitación con dos camas | [original](https://hotelmaridelfi.mx/wp-content/uploads/2025/05/Habitacion0101.jpeg) |
| `hotel-maridelfi-habitacion-king.jpg` | Habitación king | [original](https://hotelmaridelfi.mx/wp-content/uploads/2025/05/Habitacion0301.jpeg) |

## Hotel El Patio (1 dic 2026)

Fotos de su web propia [hotelelpatio.godaddysites.com](https://hotelelpatio.godaddysites.com) (teléfono 442 817 9804 y Juárez Poniente 67, iguales al DENUE).

| Archivo | Qué es | Archivo original |
|---|---|---|
| `hotel-el-patio-pasillo.jpg` | Pasillo con arcos de ladrillo | [original](https://img1.wsimg.com/isteam/ip/07e0903e-39b0-4643-a9ea-25dba3a8cdfb/IMG-20230622-WA0029.jpg) |
| `hotel-el-patio-fachada.jpg` | Fachada | [original](https://img1.wsimg.com/isteam/ip/07e0903e-39b0-4643-a9ea-25dba3a8cdfb/25a4143da527421e9a7321e24780cef0.jpg) |
| `hotel-el-patio-habitacion.jpg` | Habitación | [original](https://img1.wsimg.com/isteam/ip/07e0903e-39b0-4643-a9ea-25dba3a8cdfb/IMG-20230622-WA0037.jpg) |

## Casa Martha Hotel Boutique (1 dic 2026)

Fotos de su [Facebook oficial](https://www.facebook.com/profile.php?id=100063941387498) (Nogal 30 y 442 598 5258, iguales a Turismo); su web casamarthahotel.com ya no existe. Bajadas a tamaño completo con permiso del dueño del sitio y reducidas a 1600 px.

| Archivo | Qué es | Original |
|---|---|---|
| `casa-martha-patio-comedor.jpg` | Patio con techo de cristal y comedor | [fbid 331755508950329](https://www.facebook.com/photo.php?fbid=331755508950329) |
| `casa-martha-patio-sala.jpg` | Sala del patio | [fbid 337635718362308](https://www.facebook.com/photo.php?fbid=337635718362308) |
| `casa-martha-patio.jpg` | Patio | [fbid 331755505616996](https://www.facebook.com/photo.php?fbid=331755505616996) |
| `casa-martha-habitacion-ventanales.jpg` | Habitación con ventanales en arco | [fbid 1310921151049252](https://www.facebook.com/photo.php?fbid=1310921151049252) |
| `casa-martha-habitacion-linternas.jpg` | Habitación con linternas | [fbid 210891577703390](https://www.facebook.com/photo.php?fbid=210891577703390) |
| `casa-martha-habitacion-tapanco.jpg` | Habitación con tapanco | [fbid 210891574370057](https://www.facebook.com/photo.php?fbid=210891574370057) |
| `casa-martha-estancia.jpg` | Estancia | [fbid 492097669582778](https://www.facebook.com/photo.php?fbid=492097669582778) |
| `casa-martha-comedor.jpg` | Comedor con muro de piedra | [fbid 492097666249445](https://www.facebook.com/photo.php?fbid=492097666249445) |
| `casa-martha-habitacion.jpg` | Habitación | [fbid 732925872182119](https://www.facebook.com/photo.php?fbid=732925872182119) |
| `casa-martha-habitacion-2.jpg` | Habitación | [fbid 613541590787215](https://www.facebook.com/photo.php?fbid=613541590787215) |
| `casa-martha-habitacion-doble.jpg` | Habitación doble | [fbid 601030025371705](https://www.facebook.com/photo.php?fbid=601030025371705) |
| `casa-martha-bano-tina.jpg` | Baño con tina | [fbid 210891584370056](https://www.facebook.com/photo.php?fbid=210891584370056) |

## Hotel Boutique La Herencia (1 dic 2026)

Fotos de su Facebook ["Residencia La Herencia"](https://www.facebook.com/hotellaherencia). Su teléfono no es el de Turismo; se tomó como oficial porque la fuente con el yin-yang de sus fotos es la de la foto principal de su ficha de Expedia (mismo lugar). Bajadas con permiso del dueño del sitio; son de 720-960 px.

| Archivo | Qué es | Original |
|---|---|---|
| `la-herencia-jardin.jpg` | Jardín con sombrillas y cipreses | [fbid 2444470519177306](https://www.facebook.com/photo.php?fbid=2444470519177306) |
| `la-herencia-fuente.jpg` | Fuente de cantera | [fbid 2206134393010921](https://www.facebook.com/photo.php?fbid=2206134393010921) |
| `la-herencia-habitaciones-jardin.jpg` | Habitaciones frente al jardín | [fbid 2206134343010926](https://www.facebook.com/photo.php?fbid=2206134343010926) |
| `la-herencia-jardin-lavanda.jpg` | Jardín con lavanda | [fbid 2197307823893578](https://www.facebook.com/photo.php?fbid=2197307823893578) |
| `la-herencia-patio-fuente.jpg` | Patio de la fuente | [fbid 2239583849665975](https://www.facebook.com/photo.php?fbid=2239583849665975) |
| `la-herencia-jardin-camastros.jpg` | Jardín con camastros | [fbid 2229044757386551](https://www.facebook.com/photo.php?fbid=2229044757386551) |
| `la-herencia-jacuzzi.jpg` | Jacuzzi al aire libre | [fbid 2372020103089015](https://www.facebook.com/photo.php?fbid=2372020103089015) |
| `la-herencia-pasillo.jpg` | Pasillo | [fbid 2256525801305113](https://www.facebook.com/photo.php?fbid=2256525801305113) |
| `la-herencia-habitacion.jpg` | Habitación | [fbid 2224313637859663](https://www.facebook.com/photo.php?fbid=2224313637859663) |

## Historial anterior

### Fotos reales de negocios específicos (hasta oct 2026; ya no aplica a Freixenet ni Globos)

Para un puñado de lugares destacados (`is_featured = true`) sí conseguimos la foto real del negocio, tomada de su propio sitio oficial (no de Google Maps ni redes — eso rompe términos de servicio o no es del negocio). Se revisó a mano uno por uno, no se hizo para los 50. Aplicado con `database/databaseseed_business_photos.sql`.

| Lugar | Foto | Fuente |
|---|---|---|
| Freixenet México | Cava con botellas de espumoso | [salavive.mx](https://salavive.mx) (sitio oficial actual; el `website` que tenía la DB, freixenet.com.mx, ya no resuelve) |
| Viñedos Puerta del Lobo | Viñedo con vista al valle | [puertadellobo.mx](https://puertadellobo.mx) |
| Globos Aerostáticos Tequisquiapan | Globos inflándose en Tequisquiapan | [vuelaenglobo.com/tequisquiapan](https://vuelaenglobo.com/tequisquiapan/) |

**Corregido en septiembre 2026:**
- **La Casa del Atrio**: su foto venía de lacasadelatrio.com, que resultó ser un hotel homónimo en Querétaro capital, no el de Tequisquiapan. Se regresó a la foto genérica de hospedaje.
- **Viñedos Puerta del Lobo**: se desactivó (el negocio está en El Marqués), así que su foto ya no se muestra.

⚠️ **Permisos**: estas fotos se usan sin permiso escrito de los negocios, y desde el 1 nov 2026 la web pública (tequismagico.com) ya las muestra. Hay que pedirles autorización por escrito o reemplazarlas por fotos propias (ver `docs/negocio/propuesta-sitio-web.md`).

**No se pudo conseguir** (se quedan con la foto genérica de categoría): La Estancia Tequisquiapan (no se le encontró sitio ni redes sociales).

Estas fotos son hotlink directo a los sitios de los negocios (no se re-subieron a nuestra infraestructura). Si algún negocio pide que se quiten, hay que actualizar `thumbnail_url`/`image_urls` en `places` y borrar su fila de esta tabla.
