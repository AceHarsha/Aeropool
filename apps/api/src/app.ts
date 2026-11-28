import express from 'express';
import cors from 'cors';
import { apiRouter } from './routes/api.js';
import { errorHandler } from './middleware/errorHandler.js';

export function createApp() {
  const app = express();

  // Enable CORS for all local and remote origins (web, mobile, emulators)
  app.use(cors({
    origin: true,
    credentials: true,
  }));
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
