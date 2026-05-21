# API for The Trick List client.
# Run alongside the React app in ../trick-list

## Setup

```bash
bundle install
bin/rails db:create db:migrate
bin/rails server
```

API runs at **http://localhost:3000**

## Endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | `/api/v1/entries` | List entries (newest first) |
| POST | `/api/v1/entries` | Create an entry |
| GET | `/up` | Health check |

### Create entry

```json
POST /api/v1/entries
{
  "entry": {
    "name": "Jessica",
    "instagram_handle": "@jessica",
    "spoil_level": "3 — Nails + lashes emergency fund"
  }
}
```

## Environment

| Variable | Default | Description |
|----------|---------|-------------|
| `CORS_ORIGINS` | `http://localhost:5173` | Comma-separated allowed frontend origins |

## Client

The React client lives in `../trick-list`. Set `VITE_API_URL=http://localhost:3000` in its `.env.development`.
