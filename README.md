# BloomPath AI Backend

Production-oriented Spring Boot 3 / Java 21 API for a student's digital identity. It provides JWT access/rotating refresh authentication, document ingestion and extraction, portfolio modules, timeline/search/dashboard views, MySQL persistence, and OpenAPI documentation.

## Run

```bash
docker compose up --build
```

API: `http://localhost:8080`; Swagger: `http://localhost:8080/swagger-ui.html`. The configured React/Vite origin is `http://localhost:5173`.

For local development, start MySQL 8 with database `bloompath`, then run `mvn spring-boot:run`. Override secrets and connection settings with `JWT_SECRET`, `DB_URL`, `DB_USERNAME`, and `DB_PASSWORD`. Production must use a random JWT secret of at least 32 bytes and schema migrations before changing the production profile from `validate`.

## Main APIs

- `POST /api/auth/register`, `/login`, `/refresh`, `/logout`
- `GET|PUT /api/users/me`
- `POST /api/documents/upload`; `GET /api/documents` and `/api/documents/{id}`
- CRUD `/api/portfolio` for skills, projects, certificates, internships, achievements, academics and portfolio links via `category`
- `POST /api/search`; `GET /api/dashboard`

Uploads accept PDF, DOC, DOCX, JPG/JPEG, PNG and WEBP up to 20MB. Server-side content detection, UUID storage names, normalized per-user paths and SHA-256 metadata protect ingestion. PDFBox, POI, Tesseract, then Tika fallback perform extraction. The provider abstraction always falls back to deterministic rule-based analysis.

## Authentication

Use the returned access token as `Authorization: Bearer <token>`. Refresh tokens are opaque, hashed at rest, rotated on refresh, and revoked by logout.
