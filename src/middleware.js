import { NextResponse } from 'next/server';
import { prismaClient } from './libs/database';
import { decrypt } from './libs/session';

export async function middleware(request) {
  const { pathname } = request.nextUrl;
  const sessionCookie = request.cookies.get('session')?.value;

  try {
    if (!sessionCookie) {
      throw new Error('No session cookie found');
    }

    const token = await decrypt(sessionCookie);
    if (!token?.id) {
      throw new Error('Invalid token structure');
    }

    const adminResult = await prismaClient.admin.findUnique({
      where: { id: token.id },
      select: { email: true },
    });

    if (!adminResult) {
      throw new Error('User not found');
    }

    const newHeaders = new Headers(request.headers);
    newHeaders.set('User', adminResult.email);
    return NextResponse.next({
      request: { headers: newHeaders },
    });
  } catch (error) {
    console.error(`Middleware Error on ${pathname}:`, error.message);

    if (pathname.startsWith('/api/')) {
      return NextResponse.json({ errors: 'Unauthorized Access' }, { status: 401 });
    }

    const loginUrl = new URL('/login', request.url);
    const response = NextResponse.redirect(loginUrl);

    response.cookies.set('session', '', { maxAge: -1 });

    return response;
  }
}

export const config = {
  runtime: 'nodejs',
  matcher: ['/api/admin/:path*', '/api/auth/logout', '/admin/:path*'],
};
