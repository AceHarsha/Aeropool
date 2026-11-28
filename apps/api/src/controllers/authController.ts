import { Request, Response, NextFunction } from 'express';
import { prisma } from '../prisma.js';
import { MockLoginSchema } from '@aeropool/shared';
import { AuthenticatedRequest } from '../middleware/authMiddleware.js';

export async function mockLogin(req: Request, res: Response, next: NextFunction): Promise<void> {
  try {
    const { email, full_name, verification_method, demo_user_id } = MockLoginSchema.parse(req.body);

    let user;
    if (demo_user_id) {
      user = await prisma.user.findUnique({ where: { id: demo_user_id } });
    }

    if (!user) {
      user = await prisma.user.findUnique({ where: { email } });
    }

    if (!user) {
      const displayName = full_name || email.split('@')[0];
      user = await prisma.user.create({
        data: {
          fullName: full_name || displayName,
          displayName,
          email,
          verificationMethod: verification_method,
          verificationStatus: 'VERIFIED',
          verificationIsSimulated: true,
          gender: 'MAN',
          genderPreference: 'ANY',
          luggageSize: 'MEDIUM',
          luggageUnits: 2,
          destinationZoneId: 'DEL_GUR_CYBER',
          rating: 4.9,
          ratingIsSimulated: true,
        },
      });
    }

    const sessionToken = `mock_session_${user.id}`;
    const expiresAt = new Date(Date.now() + 7 * 24 * 60 * 60 * 1000).toISOString();

    res.status(200).json({
      success: true,
      message: 'Demo login successful',
      data: {
        session_token: sessionToken,
        user: {
          id: user.id,
          fullName: user.fullName,
          displayName: user.displayName,
          email: user.email,
          verificationMethod: user.verificationMethod,
          verificationStatus: user.verificationStatus,
          verificationIsSimulated: user.verificationIsSimulated,
          corporateDomain: user.corporateDomain,
          linkedinProfileUrl: user.linkedinProfileUrl,
          gender: user.gender,
          genderPreference: user.genderPreference,
          luggageSize: user.luggageSize,
          luggageUnits: user.luggageUnits,
          destinationZoneId: user.destinationZoneId,
          rating: user.rating,
          ratingIsSimulated: user.ratingIsSimulated,
          completedRides: user.completedRides,
          createdAt: user.createdAt.toISOString(),
          updatedAt: user.updatedAt.toISOString(),
        },
        expires_at: expiresAt,
        verification_is_simulated: true,
      },
    });
  } catch (error) {
    next(error);
  }
}

export async function getMe(req: AuthenticatedRequest, res: Response, next: NextFunction): Promise<void> {
  try {
    const user = await prisma.user.findUnique({
      where: { id: req.user!.id },
    });

    if (!user) {
      res.status(404).json({
        success: false,
        error: { code: 'USER_NOT_FOUND', message: 'User does not exist' },
      });
      return;
    }

    res.status(200).json({
      success: true,
      data: {
        user: {
          id: user.id,
          fullName: user.fullName,
          displayName: user.displayName,
          email: user.email,
          verificationMethod: user.verificationMethod,
          verificationStatus: user.verificationStatus,
          verificationIsSimulated: user.verificationIsSimulated,
          corporateDomain: user.corporateDomain,
          linkedinProfileUrl: user.linkedinProfileUrl,
          gender: user.gender,
          genderPreference: user.genderPreference,
          luggageSize: user.luggageSize,
          luggageUnits: user.luggageUnits,
          destinationZoneId: user.destinationZoneId,
          rating: user.rating,
          ratingIsSimulated: user.ratingIsSimulated,
          completedRides: user.completedRides,
          createdAt: user.createdAt.toISOString(),
          updatedAt: user.updatedAt.toISOString(),
        },
        authenticated: true,
      },
    });
  } catch (error) {
    next(error);
  }
}

// Guest accounts use the existing demo session convention and never grant airport verification.
export async function guestLogin(req: Request, res: Response, next: NextFunction) {
  try {
    const { randomUUID } = await import('node:crypto');
    const user = await prisma.user.create({ data: {
      email: `guest-${randomUUID()}@demo.aeropool.invalid`, fullName: 'City Guest', displayName: 'City Guest',
      verificationMethod: 'MOCK_GUEST', verificationStatus: 'UNVERIFIED', gender: 'UNDISCLOSED',
      genderPreference: 'ANY', luggageSize: 'SMALL', luggageUnits: 1,
    }});
    res.json({ success: true, data: { user, session_token: `mock_session_${user.id}`, verification_is_simulated: true } });
  } catch (error) { next(error); }
}
