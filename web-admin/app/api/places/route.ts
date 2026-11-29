import { NextResponse } from 'next/server';
import { pool } from '@/lib/db';
import { validatePlaceFields } from '@/lib/validation';
import { hasAffiliate, type Platform } from '@/lib/go';


export const dynamic = 'force-dynamic';

export async function GET(request: Request) {
  const { searchParams } = new URL(request.url);
  const category = searchParams.get('category');
  const featured = searchParams.get('featured');
  // Sin `limit` se devuelven todos: con el tope de 100 que había, la app iOS y el panel (que no
  // mandan `limit`) solo veían 100 de los 174 lugares activos.
  const limit = searchParams.get('limit') || '1000';
  
  try {
    // booking_links: en qué plataformas está el lugar (sin la URL: la web y la app mandan a
    // /go/<id>/<plataforma>, que la resuelve). `affiliate` dice si ya tenemos afiliado ahí, para
    // elegir el botón principal y poner el aviso de afiliado.
    let query = `SELECT places.*,
      COALESCE((SELECT json_agg(b.platform ORDER BY b.platform) FROM place_booking_links b WHERE b.place_id = places.id), '[]') AS booking_platforms
      FROM places WHERE is_active = true`;
    const params: any[] = [];
    let paramCount = 1;
    
    if (category && category !== 'all') {
      query += ` AND category = $${paramCount}`;
      params.push(category);
      paramCount++;
    }
    
    if (featured === 'true') {
      query += ` AND is_featured = true`;
    }
    
    query += ' ORDER BY rating DESC, created_at DESC';
    query += ` LIMIT $${paramCount}`;
    params.push(parseInt(limit));
    
    const result = await pool.query(query, params);
    const places = result.rows.map(({ booking_platforms, ...place }) => ({
      ...place,
      booking_links: (booking_platforms as Platform[]).map((platform) => ({ platform, affiliate: hasAffiliate(platform) })),
    }));
    
    return NextResponse.json({
      success: true,
      count: result.rowCount,
      places
    }, {
      headers: {
        'Cache-Control': 'no-store, must-revalidate',
      }
    });
  } catch (error) {
    console.error('Database error:', error);
    return NextResponse.json(
      { 
        success: false, 
        error: 'Failed to fetch places',
        details: error instanceof Error ? error.message : 'Unknown error'
      },
      { status: 500 }
    );
  }
}

export async function POST(request: Request) {
  try {
    const body = await request.json();

    const validationError = validatePlaceFields(body, { requireAll: true });
    if (validationError) {
      return NextResponse.json(
        { success: false, error: validationError },
        { status: 400 }
      );
    }
    
    const query = `
      INSERT INTO places (
        name, category, subcategory, latitude, longitude,
        address, short_description, full_description, price_range,
        image_urls, thumbnail_url, amenities, tags, phone_number, email,
        website, whatsapp_number, rating, reviews_count,
        is_verified, is_featured, schedule_json, instagram_url, facebook_url
      ) VALUES (
        $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $20, $21, $22, $23, $24
      )
      RETURNING *
    `;

    const values = [
      body.name,
      body.category,
      body.subcategory || '',
      body.latitude,
      body.longitude,
      body.address || '',
      body.short_description || '',
      body.full_description || '',
      body.price_range || 'moderate',
      body.image_urls || [],
      body.thumbnail_url || null,
      body.amenities || [],
      body.tags || [],
      body.phone_number || null,
      body.email || null,
      body.website || null,
      body.whatsapp_number || null,
      body.rating || 0,
      body.reviews_count || 0,
      body.is_verified || false,
      body.is_featured || false,
      body.schedule_json || null,
      body.instagram_url || null,
      body.facebook_url || null
    ];
    
    const result = await pool.query(query, values);
    
    return NextResponse.json({
      success: true,
      place: result.rows[0]
    }, { status: 201 });
    
  } catch (error) {
    console.error('Database error:', error);
    return NextResponse.json(
      { 
        success: false, 
        error: 'Failed to create place',
        details: error instanceof Error ? error.message : 'Unknown error'
      },
      { status: 500 }
    );
  }
}
