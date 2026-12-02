-- 2 dic 2026: fiestas de fecha fija pasan a 2027 (ya corrido en el VPS; respaldo antes:
-- /srv/tequis/backups/events-antes-2027-2026-12-02.dump). Fuente de fechas y de que hay celebración
-- pública: docs/datos/investigacion-eventos-2027.md (revisión del 2 dic 2026). Mismas fotos de 2026.
-- Sin fecha 2027 anunciada todavía (no se tocan): Feria del Queso y Vino, Fiesta del Pueblo,
-- Enamórate, Papalotes, Artesano, Espíritus de Primavera, vendimias.
UPDATE events SET start_date = '2027-05-03', end_date = '2027-05-03', updated_at = now()
 WHERE id = '0d094ed3-5ce4-4d8c-b7c2-7348b8bcc3ec'; -- Fiesta de la Santa Cruz (Barrio de San Juan)
UPDATE events SET start_date = '2027-08-15', end_date = '2027-08-15', updated_at = now()
 WHERE id = '22d15e1f-283f-406b-a617-87261cd55d06'; -- Fiesta de Santa María de la Asunción
