-- Civitatis quitó el tour a Tolantongo: la página en inglés redirige al listado de Querétaro y la de español
-- dice "Actualmente no tenemos fechas previstas" (revisado en el navegador el 19 dic 2026, tras su aviso de
-- "actividades desactivadas"). /distancias se queda con el de GetYourGuide (gyg-qro-tolantongo), que sigue activo.
-- Correr DESPUÉS de desplegar la web: una clave inactiva manda a la portada. No se borran, por su historia de clics.
UPDATE affiliate_links SET is_active = false
WHERE key IN ('civitatis-qro-tolantongo', 'civitatis-qro-tolantongo-en');
