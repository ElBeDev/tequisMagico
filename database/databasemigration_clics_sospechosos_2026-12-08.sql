-- Clics de /go/ sospechosos (8 dic 2026). Ver docs/negocio/fase1-monetizacion-avance.md.
--
-- Desde el 2 dic, un rastreador con IPs rotativas pide los enlaces /go/ que encuentra en el HTML sin
-- cargar la página ni su JavaScript: inflaba click_events unas 15 veces y mandaba clics falsos con
-- nuestro código de afiliado a Booking/CJ. Ahora la web marca cada enlace /go/ con JavaScript al
-- tocarlo (?h=…); un clic sin marca (y que no venga de la app) se registra con suspect = true, redirige
-- SIN afiliado y no cuenta en los reportes del panel.

ALTER TABLE click_events ADD COLUMN IF NOT EXISTS suspect boolean NOT NULL DEFAULT false;

COMMENT ON COLUMN click_events.suspect IS
  'Clic sin la marca ?h= que pone el JavaScript de la web (y no es de la app): casi seguro un bot. No cuenta en reportes.';
