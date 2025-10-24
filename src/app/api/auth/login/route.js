import { encrypt } from '../../../../libs/session.js';
import adminService from '../../../../service/adminService.js';
import { cookies } from 'next/headers';

export async function POST(request) {
  try {
    const body = await request.json();
    console.log(body);
    const admin = await adminService.login(body);
    const token = await encrypt(admin);
    const expires = new Date(Date.now() + 24 * 60 * 60 * 1000);
    const cookieStore = await cookies();

    cookieStore.set('session', token, {
      path: '/',
      httpOnly: true,
      secure: process.env.NODE_ENV === 'production',
      sameSite: 'strict',
      expires: expires,
    });

    return Response.json({ data: admin.email, token });
  } catch (error) {
    // console.log(error);
    return Response.json({ errors: error.message }, { status: error.status || 500 });
  }
}
