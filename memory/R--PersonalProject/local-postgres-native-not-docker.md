---
name: local-postgres-native-not-docker
description: "Use the native PostgreSQL 18 Windows service on port 5432 (pgAdmin setup) for local DB work, never Docker"
metadata:
  node_type: memory
  type: feedback
  originSessionId: df05c99a-4d09-4595-897d-d1b24250d917
  modified: 2026-12-07T09:59:48.223Z
---

User rule (2026-12-07): "पोस्टग्रे डेटाबेस सेटअप कर रहे हो तो डॉकर से मत करना" - any local Postgres setup/restore uses the user's
real install: Windows service `postgresql-x64-18`, port **5432**, user `postgres`, tools in `F:\Program Files\PostgreSQL\18\bin`
(pgAdmin uses the same server). The user gives the password in chat when needed; never save it in files or memory.

**Why:** the user manages their databases in pgAdmin on the native server; Docker Postgres is not their setup.

**How to apply:** port 5433 on this PC is Docker (com.docker.backend), even though MoneyControl's scripts default to 5433 -
pass MONEYCONTROL_DB_PORT=5432 / connect to 5432 instead. On 2026-12-07 there was no `moneycontrol` database on 5432 yet
(only e.g. trading_brain for R&D, see [[projects-map]]). The app's `.env` DATABASE_URL is the user's to change.
