import { ResponseError } from '../error/respons-error.js';
import { prismaClient } from '../libs/database.js';
import { loginAdminValidation, logoutAdminValidation } from '../validation/admin-validation.js';
import { validate } from '../validation/validation.js';
import bcrypt from 'bcrypt';

const login = async (request) => {
  const result = await validate(loginAdminValidation, request);

  const admin = await prismaClient.admin.findUnique({
    where: {
      email: result.email,
    },
  });

  if (!admin) throw new ResponseError('Email or Password is Wrong', 401);

  const isPasswordValid = await bcrypt.compare(result.password, admin.password);
  if (!isPasswordValid) throw new ResponseError('Email or Password is Wrong', 401);

  return { id: admin.id, email: admin.email };
};

const logout = async (email) => {
  email = await validate(logoutAdminValidation, email);

  const user = await prismaClient.admin.count({
    where: {
      email: email,
    },
  });

  if (!user) throw new ResponseError('User is not found', 404);

  return user;
};

const adminService = {
  login,
  logout,
};

export default adminService;
