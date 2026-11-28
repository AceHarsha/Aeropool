import { Response, NextFunction } from 'express';
import { prisma } from '../prisma.js';
import { UserPreferencesSchema, LUGGAGE_UNITS } from '@aeropool/shared';
import { AuthenticatedRequest } from '../middleware/authMiddleware.js';

export async function updatePreferences(
  req: AuthenticatedRequest,
  res: Response,
  next: NextFunction
): Promise<void> {
  try {
    const data = UserPreferencesSchema.parse(req.body);
    const userId = req.user!.id;

    const luggageUnits = data.luggage_size ? LUGGAGE_UNITS[data.luggage_size] : undefined;

    const updatedUser = await prisma.user.update({
      where: { id: userId },
      data: {
        gender: data.gender,
        genderPreference: data.gender_preference,
        luggageSize: data.luggage_size,
        luggageUnits,
        destinationZoneId: data.destination_zone_id,
      },
    });

    res.status(200).json({
      success: true,
      message: 'Preferences updated successfully',
      data: {
        user: updatedUser,
        preferences_saved: true,
      },
    });
  } catch (error) {
    next(error);
  }
}
