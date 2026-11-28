import express from 'express';
import cors from 'cors';
import { apiRouter } from './routes/api.js';
import { errorHandler } from './middleware/errorHandler.js';

export function createApp() {
  const app = express();

  // Basic middleware
  const origins = (process.env.CORS_ORIGIN || 'http://localhost:3000,http://localhost,https://localhost,capacitor://localhost').split(',').map(x => x.trim());
  app.use(cors({ origin: (origin, cb) => cb(null, !origin || origins.includes(origin)) }));
  app.use(express.json());

  // Request logger
  app.use((req, res, next) => {
    console.log(`[API] ${req.method} ${req.url}`);
    next();
  });

  // Health check
  app.get('/health', (req, res) => {
    res.json({ status: 'healthy', timestamp: new Date().toISOString() });
  });

  // Mount API v1 routes
  app.use('/api/v1', apiRouter);

  // Error handler
  app.use(errorHandler);

  return app;
}
