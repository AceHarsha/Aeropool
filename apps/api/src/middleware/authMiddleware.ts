import { Request, Response, NextFunction } from 'express';
import { prisma } from '../prisma.js';

export interface AuthenticatedRequest extends Request {
  user?: {
    id: string;
    email: string;
    displayName: string;
    fullName: string;
    verificationStatus: string;
    gender: string;
    genderPreference: string;
    luggageSize: string;
    luggageUnits: number;
    destinationZoneId?: string | null;
  };
}

export async function authMiddleware(
  req: AuthenticatedRequest,
  res: Response,
  next: NextFunction
): Promise<void> {
  const authHeader = req.headers.authorization;
  if (!authHeader || !authHeader.startsWith('Bearer ')) {
    res.status(401).json({
      success: false,
      error: {
        code: 'UNAUTHORIZED',
        message: 'Missing or invalid Authorization header. Expected Bearer token.',
      },
    });
    return;
  }

  const token = authHeader.substring(7).trim();
  // Token convention: mock_session_<userId> or direct userId
  const userId = token.startsWith('mock_session_') ? token.replace('mock_session_', '') : token;

  try {
    const user = await prisma.user.findUnique({
      where: { id: userId },
    });

    if (!user) {
      res.status(401).json({
        success: false,
        error: {
          code: 'UNAUTHORIZED',
          message: 'Invalid session token or user does not exist.',
        },
      });
      return;
    }

    req.user = {
      id: user.id,
      email: user.email,
      displayName: user.displayName,
      fullName: user.fullName,
      verificationStatus: user.verificationStatus,
      gender: user.gender,
      genderPreference: user.genderPreference,
      luggageSize: user.luggageSize,
      luggageUnits: user.luggageUnits,
      destinationZoneId: user.destinationZoneId,
    };

    next();
  } catch (error) {
    res.status(500).json({
      success: false,
      error: {
        code: 'INTERNAL_AUTH_ERROR',
        message: 'Could not verify session.',
      },
    });
  }
}
