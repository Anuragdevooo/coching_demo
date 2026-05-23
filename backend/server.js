// Minimal dummy Node.js backend for the Flutter login screen.
// Run with: node server.js
// Endpoint: POST http://localhost:3000/api/login
//   Body: { "email": "demo@coching.app", "password": "password123" }

const http = require('http');

const PORT = process.env.PORT || 3000;

const DEMO_USER = {
  email: 'demo@coching.app',
  password: 'password123',
  profile: {
    id: 'usr_01HZ8K9V3W4N7Q5R',
    email: 'demo@coching.app',
    name: 'Alex Morgan',
  },
};

function readJsonBody(req) {
  return new Promise((resolve, reject) => {
    let raw = '';
    req.on('data', (chunk) => {
      raw += chunk;
      if (raw.length > 1e6) {
        req.destroy();
        reject(new Error('Payload too large'));
      }
    });
    req.on('end', () => {
      if (!raw) return resolve({});
      try {
        resolve(JSON.parse(raw));
      } catch (err) {
        reject(new Error('Invalid JSON'));
      }
    });
    req.on('error', reject);
  });
}

function sendJson(res, status, payload) {
  res.writeHead(status, {
    'Content-Type': 'application/json',
    'Access-Control-Allow-Origin': '*',
    'Access-Control-Allow-Headers': 'Content-Type, Authorization',
    'Access-Control-Allow-Methods': 'POST, OPTIONS',
  });
  res.end(JSON.stringify(payload));
}

const server = http.createServer(async (req, res) => {
  if (req.method === 'OPTIONS') {
    return sendJson(res, 204, {});
  }

  if (req.method === 'POST' && req.url === '/api/login') {
    try {
      const body = await readJsonBody(req);
      const { email, password } = body;

      if (typeof email !== 'string' || typeof password !== 'string') {
        return sendJson(res, 400, { message: 'Email and password are required.' });
      }

      await new Promise((r) => setTimeout(r, 700));

      if (email.toLowerCase() !== DEMO_USER.email || password !== DEMO_USER.password) {
        return sendJson(res, 401, { message: 'Invalid email or password.' });
      }

      return sendJson(res, 200, {
        token: 'demo-jwt-token-' + Date.now(),
        user: DEMO_USER.profile,
      });
    } catch (err) {
      return sendJson(res, 400, { message: err.message || 'Bad request.' });
    }
  }

  sendJson(res, 404, { message: 'Not found.' });
});

server.listen(PORT, () => {
  console.log(`[coching-backend] listening on http://localhost:${PORT}`);
  console.log(`[coching-backend] demo credentials -> ${DEMO_USER.email} / ${DEMO_USER.password}`);
});
