# GetYourGuide

Programa de afiliados directo ([partner.getyourguide.com](https://partner.getyourguide.com/es-es)). Por qué: tiene 14 tours de queso y vino que pasan por Tequis o Bernal ([investigación](investigacion-2026-11/tours.md)).

## Cuenta (29 nov 2026)

| Qué | Valor |
|---|---|
| ID de afiliado | **MWFKQ4L** |
| Comisión | 8 % |
| Tipo | Creador de contenido, con el sitio web `https://tequismagico.com` (sin redes) |
| Correo | `hola@tequismagico.com` |
| Verificación en 2 pasos | Activada (obligatoria para entrar a la configuración) |
| Datos de contacto | A nombre del dueño, persona física, domicilio fiscal en Tequisquiapan. Los datos personales no van en este repo |
| Moneda de pago | USD, fija: para cambiarla hay que escribirles |
| Información fiscal | Sin NIF-IVA de la UE; RFC como número fiscal local; código postal fiscal del RFC |
| Método de pago | Transferencia bancaria (BBVA México, SWIFT `BCMRMXMMPYM`). **Pendiente**: ver abajo |

## Pendiente: no deja guardar la CLABE

El formulario de datos de pago tiene un error:
- El campo **"Clave Bancaria Estandarizada (CLABE)"** pide los 18 dígitos de la CLABE, pero solo acepta 12 caracteres. Ningún número pasa.
- **"Número de cuenta"** acepta los 18 dígitos.

El dueño no quiere cobrar por PayPal. Se decidió escribirle a soporte (Ayuda → Contacto) con el ID de afiliado para que arreglen el campo o registren la cuenta. Mientras no haya comisiones no se pierde nada.

### Mensaje para soporte (listo, 29 nov 2026)

Se manda desde el portal de socios (Ayuda → Contacto), con la sesión iniciada, para que llegue ligado a la cuenta. Va en inglés porque el equipo de socios está en Berlín.

> **Subject:** Payment details: the CLABE field only accepts 12 characters (Partner ID MWFKQ4L)
>
> Hello,
>
> I'm trying to add my bank details in Settings → Payment details (bank transfer, BBVA México, SWIFT BCMRMXMMPYM). The field "Clave Bancaria Estandarizada (CLABE)" asks for the CLABE, but Mexican CLABE numbers always have 18 digits and the field only accepts 12 characters, so I can't save the form. The "Account number" field does accept the 18 digits.
>
> Could you please fix the field or register the account for me? I don't want to be paid through PayPal. I can send the details through a secure channel if you need them.
>
> Partner ID: MWFKQ4L
> Website: https://tequismagico.com
>
> Thank you!

No se ponen la CLABE ni el número de cuenta en el mensaje: si los piden, que sea por el canal que ellos indiquen.

- [x] Mensaje enviado por el dueño (29 nov 2026).
- [ ] Respuesta de soporte de GetYourGuide sobre la CLABE.
- [ ] Datos bancarios guardados.

## Reglas

- Los enlaces van solo en nuestro sitio, por `/go/` cuando exista la variante para guías (`/go/x/<clave>`, ver [`oportunidades-2026-11.md`](oportunidades-2026-11.md)).
- Antes de enlazar tours de viñedos, revisar qué dicen sus términos sobre alcohol.
- Pago mínimo por banco: $50 según sus términos de agosto de 2024. Por PayPal no hay mínimo, pero el dueño prefiere banco.
