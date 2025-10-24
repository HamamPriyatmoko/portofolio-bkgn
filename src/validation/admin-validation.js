import * as Yup from 'yup';

const loginAdminValidation = Yup.object({
  email: Yup.string()
    .max(150)
    .matches(/^[a-zA-Z0-9._%+-]+@bkgnumy\.com$/)
    .required(),
  password: Yup.string().max(100).required(),
});
const logoutAdminValidation = Yup.string()
  .max(150)
  .matches(/^[a-zA-Z0-9._%+-]+@bkgnumy\.com$/)
  .required();

export { loginAdminValidation, logoutAdminValidation };
