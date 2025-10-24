import { SignJWT, jwtVerify } from 'jose';
import { ResponseError } from '../error/respons-error';

const secretKey = process.env.SESSION_SECRET;
const encodedKey = new TextEncoder().encode(secretKey);

export const encrypt = (request) => {
  return new SignJWT(request)
    .setProtectedHeader({ alg: 'HS256', typ: 'JWT' })
    .setIssuedAt()
    .setExpirationTime('3 day')
    .sign(encodedKey);
};

export const decrypt = async (request) => {
  try {
    const result = await jwtVerify(request, encodedKey, { algorithms: ['HS256'] });
    return result.payload;
  } catch (error) {
    console.error('JWT Decryption Failed:', error);
    throw new ResponseError('Anda Belum Login', '401');
  }
};
// console.log(encrypt());
