import type { Metadata } from 'next';
import { CONTACT_EMAIL, LegalPage, LegalSection } from '@/components/LegalPage';
import { alternates, langOf } from '@/lib/i18n';

export async function generateMetadata({ params }: PageProps<'/[lang]/privacidad'>): Promise<Metadata> {
  const lang = langOf(await params);
  return {
    title: lang === 'en' ? 'Privacy notice' : 'Aviso de privacidad',
    description: lang === 'en' ? 'What data the Tequisquiapan Mágico website and app collect, and what they do with it.' : 'Qué datos recogen el sitio y la app de Tequisquiapan Mágico y qué se hace con ellos.',
    alternates: alternates(lang, '/privacidad'),
  };
}

// Adaptado del borrador de la app (ViewsLegalViews.swift). Igual que aquel, falta que lo
// revise un abogado antes de darlo por definitivo. La versión en inglés es una traducción: la
// que vale es la de español (lo dice el subtítulo).
export default async function PrivacidadPage({ params }: PageProps<'/[lang]/privacidad'>) {
  const lang = langOf(await params);
  if (lang === 'en') {
    return (
      <LegalPage
        title="Privacy notice"
        subtitle="Under Mexico’s Federal Law on the Protection of Personal Data Held by Private Parties (LFPDPPP). Last updated: December 2026. This is a translation; the Spanish version prevails."
      >
        <LegalSection title="Who is responsible">
          <p>Tequisquiapan Mágico is responsible for the personal data collected through this site and its app.</p>
        </LegalSection>
        <LegalSection title="Data we collect">
          <p>You can use this site without creating an account or giving us personal data. We don’t use advertising or tracking cookies.</p>
          <p>The iPhone app doesn’t ask for an account either. If you use “Near me”, your location is used only on your phone to sort places by distance: it never reaches us and isn’t stored. What you save in “My trip” and your recent searches also stay on your phone.</p>
          <p>If you write to us, or if a business signs up with us, we receive the data you share: name, email and phone number.</p>
          <p>Our server logs technical data about each visit, such as IP address and browser, to run and protect the site.</p>
          <p>To know how many people visit the site and which pages they use, we run Umami, an open-source statistics tool installed on our own server. It doesn’t use cookies and doesn’t store your IP address: it uses it, together with your browser’s data, only to compute an anonymous identifier that changes over time and your approximate country and city. It records the pages you visit, the site you came from, your type of device and browser, and buttons such as “Share” or “Add to calendar”. That data stays on our server and isn’t shared with anyone. If your browser sends the “Do Not Track” signal, nothing is recorded.</p>
          <p>The videos on some event pages are played by Facebook. They load only when you press play; from then on Meta may store cookies in your browser and receive your IP address, under its own privacy policy.</p>
          <p>If you use “Near you” on the map page, your location is used only in your browser to sort places by distance: it doesn’t reach us and isn’t stored.</p>
        </LegalSection>
        <LegalSection title="What we use your data for">
          <p>To run and improve the site and the app, reply to your messages and manage the information businesses publish.</p>
        </LegalSection>
        <LegalSection title="Booking and affiliate links">
          <p>Some booking buttons (hotels, transfers, car rental, tours) are affiliate links: if you book, we may earn a commission at no extra cost to you. Booking.com, Discover Cars and Suntransfers reach us through the CJ affiliate network; Expedia and Hotels.com through the Expedia Group Travel Creator Program, run on the Partnerize network; GetYourGuide and Civitatis through their own programs.</p>
          <p>When you click one, you leave this site and go through the affiliate network and then the booking platform. They, not us, may store cookies in your browser to credit the booking: CJ keeps its cookies for up to 13 months, can record your IP address, browser, the time of the click and the page you came from, may link different devices, and keeps that pseudonymized data for up to 6 years, on servers in the United States. Each one follows its own privacy policy; you can view or delete what CJ stores about your browser at <a href="https://www.cj.com/dsr" target="_blank" rel="noopener" className="underline">cj.com/dsr</a>.</p>
          <p>On our side, we only count which button was clicked and which page it was on, without cookies, without your IP address and without personal data.</p>
        </LegalSection>

        <LegalSection title="Who we share data with">
          <p>We don’t sell personal data. We use a hosting provider to run the service, under its own privacy policy.</p>
        </LegalSection>
        <LegalSection title="Your ARCO rights">
          <p>
            You can Access, Rectify, Cancel or Oppose the processing of your data by writing to{' '}
            <a href={`mailto:${CONTACT_EMAIL}`} className="underline">{CONTACT_EMAIL}</a>. We’ll reply within the time limits set by the LFPDPPP.
          </p>
        </LegalSection>
        <LegalSection title="Changes to this notice">
          <p>We’ll post any relevant change on this page.</p>
        </LegalSection>
      </LegalPage>
    );
  }
  return (
    <LegalPage
      title="Aviso de privacidad"
      subtitle="Conforme a la Ley Federal de Protección de Datos Personales en Posesión de los Particulares (LFPDPPP). Última actualización: diciembre de 2026."
    >
      <LegalSection title="Responsable">
        <p>Tequisquiapan Mágico es responsable del tratamiento de los datos personales que se recaben a través de este sitio y de su app.</p>
      </LegalSection>
      <LegalSection title="Datos que recopilamos">
        <p>Este sitio se puede usar sin crear una cuenta ni darnos datos personales. No usamos cookies de publicidad ni de seguimiento.</p>
        <p>La app para iPhone tampoco pide cuenta. Si usas “Cerca de mí”, tu ubicación se usa solo dentro del teléfono para ordenar los lugares por distancia: no nos llega ni se guarda. Lo que guardas en “Mi viaje” y tus búsquedas recientes también se quedan solo en tu teléfono.</p>
        <p>Si nos escribes, o si un negocio se registra con nosotros, recibimos los datos que nos compartas: nombre, correo y teléfono.</p>
        <p>Nuestro servidor registra datos técnicos de cada visita, como la dirección IP y el navegador, para operar y proteger el sitio.</p>
        <p>Para saber cuánta gente visita el sitio y qué páginas usa, tenemos Umami, una herramienta de estadísticas de código abierto instalada en nuestro propio servidor. No usa cookies y no guarda tu dirección IP: la usa, junto con datos de tu navegador, solo para calcular un identificador anónimo que cambia con el tiempo y tu país y ciudad aproximados. Registra las páginas que visitas, el sitio del que llegaste, el tipo de dispositivo y navegador, y botones como “Compartir” o “Agregar a mi calendario”. Esos datos se quedan en nuestro servidor y no se comparten con nadie. Si tu navegador manda la señal “No rastrear” (Do Not Track), no se registra nada.</p>
        <p>Los videos de algunas fichas de eventos se ven con el reproductor de Facebook. Se cargan solo cuando les das play; a partir de ahí, Meta puede guardar cookies en tu navegador y recibir tu dirección IP, según su propia política de privacidad.</p>
        <p>Si usas “Cerca de ti” en la página del mapa, tu ubicación se usa solo en tu navegador para ordenar los lugares por distancia: no nos llega ni se guarda.</p>
      </LegalSection>
      <LegalSection title="Para qué usamos tus datos">
        <p>Para operar y mejorar el sitio y la app, responder tus mensajes y gestionar la información que publican los negocios.</p>
      </LegalSection>
      <LegalSection title="Enlaces de reserva y afiliados">
        <p>Algunos botones de reserva (hoteles, traslados, renta de autos, tours) son enlaces de afiliado: si reservas, podemos recibir una comisión, sin costo extra para ti. Booking.com, Discover Cars y Suntransfers llegan por la red de afiliados CJ; Expedia y Hoteles.com, por el Travel Creator Program de Expedia Group, que opera la red Partnerize; GetYourGuide y Civitatis, por sus propios programas.</p>
        <p>Al pulsar uno sales de este sitio y pasas por la red de afiliados y luego por la plataforma de reservas. Ellas, no nosotros, pueden guardar cookies en tu navegador para atribuir la reserva: CJ las guarda hasta 13 meses, puede registrar tu IP, tu navegador, la hora del clic y la página de origen, relacionar distintos dispositivos y conservar esos datos, seudonimizados, hasta 6 años, con servidores en Estados Unidos. Cada una se rige por su propia política de privacidad; puedes ver o borrar lo que CJ guarda de tu navegador en <a href="https://www.cj.com/dsr" target="_blank" rel="noopener" className="underline">cj.com/dsr</a>.</p>
        <p>Por nuestra parte, solo contamos en qué botón se hizo clic y en qué página, sin cookies, sin tu IP y sin datos personales.</p>
      </LegalSection>

      <LegalSection title="Con quién compartimos datos">
        <p>No vendemos datos personales. Usamos un proveedor de hospedaje para operar el servicio, bajo sus propias políticas de privacidad.</p>
      </LegalSection>
      <LegalSection title="Derechos ARCO">
        <p>
          Puedes Acceder, Rectificar, Cancelar u Oponerte al tratamiento de tus datos escribiendo a{' '}
          <a href={`mailto:${CONTACT_EMAIL}`} className="underline">{CONTACT_EMAIL}</a>. Responderemos en los plazos que marca la LFPDPPP.
        </p>
      </LegalSection>
      <LegalSection title="Cambios a este aviso">
        <p>Publicaremos cualquier cambio relevante en esta página.</p>
      </LegalSection>
    </LegalPage>
  );
}
