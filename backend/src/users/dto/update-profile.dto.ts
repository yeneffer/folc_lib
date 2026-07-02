import { IsOptional, IsString, IsUrl, MaxLength, MinLength } from 'class-validator';

export class UpdateProfileDto {
  @IsOptional()
  @IsString()
  @MinLength(2)
  @MaxLength(120)
  nome?: string;

  // require_tld: false permite URLs de storage local (http://localhost:8000/...)
  @IsOptional()
  @IsUrl({ require_tld: false }, { message: 'avatarUrl deve ser uma URL valida' })
  avatarUrl?: string;
}
