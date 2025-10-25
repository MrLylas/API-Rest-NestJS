import { ApiProperty } from '@nestjs/swagger';

/**
 * User entity representing a user in the system
 */
export class User {
  @ApiProperty({
    description: 'Unique identifier for the user',
    example: '1',
  })
  id: string;

  @ApiProperty({
    description: 'User email address',
    example: 'user@example.com',
  })
  email: string;

  @ApiProperty({
    description: 'User full name',
    example: 'John Doe',
  })
  name: string;

  /**
   * Password hash - not exposed in API responses
   */
  password: string;

  @ApiProperty({
    description: 'User creation timestamp',
    example: '2023-01-01T00:00:00.000Z',
  })
  createdAt: Date;

  @ApiProperty({
    description: 'User last update timestamp',
    example: '2023-01-01T00:00:00.000Z',
  })
  updatedAt: Date;
}
