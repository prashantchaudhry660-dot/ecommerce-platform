# Cartly deployment notes

## Vercel backend deployment

The backend is a Spring Boot 3 / Java 17 HTTP service. Vercel can deploy an OCI container as a Function when the project root contains `Dockerfile.vercel`.

1. Create or open the Vercel project for the backend.
2. Set **Root Directory** to `backend`.
3. Keep the framework preset as **Other** if Vercel asks.
4. Deploy the project. Vercel will build `backend/Dockerfile.vercel`.
5. Add the environment variables listed below in Vercel Project Settings → Environment Variables, for Production (and Preview if needed).
6. Redeploy after adding or changing variables.

### Required production environment variables

- `DB_URL`: JDBC URL from your managed MySQL provider, for example `jdbc:mysql://HOST:3306/DATABASE?useSSL=true&serverTimezone=UTC`.
- `DB_USERNAME`: database username.
- `DB_PASSWORD`: database password.
- `JWT_SECRET`: 64-character hexadecimal key. Generate one with `openssl rand -hex 32`.
- `ADMIN_PASSWORD`: a unique strong initial administrator password.
- `FRONTEND_URL`: exact deployed frontend origin, e.g. `https://your-store.vercel.app`.
- `RAZORPAY_KEY_ID`: Razorpay API key ID (use a test key for initial validation).
- `RAZORPAY_KEY_SECRET`: matching Razorpay API secret; backend only, never add it to `VITE_*` variables or source control.
- Optional: `ADMIN_EMAIL`, `ADMIN_NAME`, `DB_POOL_SIZE` (start with 3–5), `JWT_EXPIRATION_MS`, `JWT_REFRESH_EXPIRATION_MS`.

For Razorpay, set `RAZORPAY_KEY_ID` and `RAZORPAY_KEY_SECRET` in the backend Vercel project's encrypted Environment Variables, then redeploy. Use Razorpay test credentials until test payments are verified. Do not commit real credentials or paste them into GitHub issues. Use Vercel's encrypted environment-variable settings. Do not use `localhost` as the production database host.

### Frontend connection

In the existing frontend Vercel project, set:

- `VITE_API_URL` = the deployed backend URL (without a trailing slash; the frontend client appends `/api`).

Redeploy the frontend after changing this variable.

### Database migrations

Flyway runs the checked-in SQL migrations at backend startup. Back up a production database before deploying schema changes. Use a managed MySQL database with persistent storage; do not run MySQL inside the Vercel function container.

### Local development

1. Start MySQL: `docker compose up -d` from the repository root.
2. Set local environment variables before starting Spring Boot:

```bash
cd backend
export JWT_SECRET="$(openssl rand -hex 32)"
export ADMIN_PASSWORD="choose-a-local-admin-password"
export PORT=8080
./mvnw spring-boot:run
```

3. In another terminal, run the frontend:

```bash
cd frontend
npm install
npm run dev
```

The local MySQL defaults are the values in `.env.example`; Spring Boot does not automatically load a plain `.env` file, so export variables in your shell or configure them in your IDE.
