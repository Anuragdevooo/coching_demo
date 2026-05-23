# Coching dummy backend

Tiny zero-dependency Node.js server used by the Flutter login screen during development.

## Run it

```bash
node server.js
```

The server starts on `http://localhost:3000`.

## Endpoint

`POST /api/login`

```json
{
  "email": "demo@coching.app",
  "password": "password123"
}
```

### Success — 200

```json
{
  "token": "demo-jwt-token-...",
  "user": {
    "id": "usr_01HZ8K9V3W4N7Q5R",
    "email": "demo@coching.app",
    "name": "Alex Morgan"
  }
}
```

### Failure — 401

```json
{ "message": "Invalid email or password." }
```

## Connecting from the Flutter app

The Dart client reads its base URL from
[lib/core/network/api_endpoints.dart](../lib/core/network/api_endpoints.dart).
Defaults:

| Platform              | Host to use            |
| --------------------- | ---------------------- |
| Android emulator      | `http://10.0.2.2:3000` |
| iOS simulator         | `http://localhost:3000`|
| Physical device       | `http://<your-LAN-ip>:3000` |

> Android requires `android:usesCleartextTraffic="true"` in
> `android/app/src/main/AndroidManifest.xml` for plain-HTTP development traffic.
