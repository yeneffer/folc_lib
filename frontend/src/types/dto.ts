// Payloads de entrada (request) — espelham CONTRATOS-API.md. Apenas tipos.

import type { ContentType, UserRole, CurationDecision } from './enums';
import type { UserProfile } from './entities';

// ----- auth (RF01) -----
export interface RegisterRequest {
  nome: string;
  email: string;
  senha: string;
  role: UserRole;
  aceiteTermos: true;
}

export interface LoginRequest {
  email: string;
  senha: string;
}

export interface AuthResponse {
  user: UserProfile;
  accessToken: string;
  refreshToken: string;
  expiresIn: number;
}

// ----- content / acervo (RF03) -----
/** PATCH /contents/:id — todos os campos opcionais. */
export interface UpdateContentRequest {
  titulo?: string;
  descricao?: string;
  tipo?: ContentType;
  origemCultural?: string;
  estado?: string;
  evento?: string;
  comunidade?: string;
  ano?: number;
  mediaUrl?: string;
  thumbUrl?: string;
  pedagogico?: boolean;
  metadata?: Record<string, unknown>; // receita: { ingredientes[], modoPreparo }
  categorias?: string[]; // slugs
}

// ----- curation (RF04) -----
export interface ReviewRequest {
  decisao: CurationDecision;
  comentario?: string;
}

// ----- contributions (RF05) -----
export interface ContributionRequest {
  titulo: string;
  descricao: string;
  arquivos: { nome: string; url: string }[];
  nomeContato?: string;
  emailContato?: string;
  aceiteTermos: true;
}

// ----- support (NF04) -----
export interface ErrorReportRequest {
  descricao: string;
  url?: string;
}
