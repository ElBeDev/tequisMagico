import Link from 'next/link';
import { LogoutButton } from './LogoutButton';

export default function AdminDashboard() {
  return (
    <div className="min-h-screen bg-gray-50">
      <header className="bg-white shadow">
        <div className="max-w-7xl mx-auto px-4 py-6 flex justify-between items-center">
          <h1 className="text-3xl font-bold text-gray-900 flex items-center gap-3">
            <img src="/logo/globo-sobre-claro.svg" alt="" width={356} height={473} className="h-12 w-auto" />
            Tequisquiapan Mágico - Admin
          </h1>
          <LogoutButton />
        </div>
      </header>
      <main className="max-w-7xl mx-auto px-4 py-8">
        <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
          <Link href="/api/places" className="block p-6 bg-white rounded-lg shadow hover:shadow-lg">
            <h2 className="text-xl font-semibold mb-2">📍 API Places</h2>
            <p className="text-gray-600">Ver todos los lugares</p>
          </Link>
          <Link href="/admin/places" className="block p-6 bg-white rounded-lg shadow hover:shadow-lg">
            <h2 className="text-xl font-semibold mb-2">⚙️ Gestionar Lugares</h2>
            <p className="text-gray-600">Crear, editar y borrar lugares</p>
          </Link>
          <Link href="/admin/events" className="block p-6 bg-white rounded-lg shadow hover:shadow-lg">
            <h2 className="text-xl font-semibold mb-2">📅 Gestionar Eventos</h2>
            <p className="text-gray-600">Crear, editar y borrar eventos</p>
          </Link>
          <Link href="/admin/clics" className="block p-6 bg-white rounded-lg shadow hover:shadow-lg">
            <h2 className="text-xl font-semibold mb-2">📈 Clics y vistas</h2>
            <p className="text-gray-600">Botones de salida y vistas de ficha, por lugar y canal</p>
          </Link>
          <Link href="/admin/analytics" className="block p-6 bg-white rounded-lg shadow hover:shadow-lg">
            <h2 className="text-xl font-semibold mb-2">📊 Analytics</h2>
            <p className="text-gray-600">Lugares por categoría, mejor calificados</p>
          </Link>
        </div>
      </main>
    </div>
  );
}
