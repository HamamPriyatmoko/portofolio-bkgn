import winston from 'winston';

const myCustomLevels = {
  info: 0,
  warn: 1,
  error: 2,
};

winston.addColors({
  info: 'blue',
  warn: 'yellow',
  error: 'red',
});

export const logger = winston.createLogger({
  levels: myCustomLevels,
  format: winston.format.combine(
    winston.format.colorize(),
    winston.format.timestamp(),
    winston.format.printf(({ level, message, timestamp }) => {
      return `${timestamp} [${level}] ${message}`;
    }),
  ),
  transports: [
    new winston.transports.Console(),
    new winston.transports.File({
      filename: 'debbug.log',
      format: winston.format.json(),
    }),
    new winston.transports.File({
      filename: 'combined.log',
    }),
  ],
});
