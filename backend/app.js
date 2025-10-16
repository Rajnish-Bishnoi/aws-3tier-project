// Simple Express app that connects to MySQL RDS and returns a message
const express = require('express');
const mysql = require('mysql2/promise');


const app = express();
const PORT = process.env.PORT || 3000;


// Read DB config from environment variables (set these in EC2 user-data or systemd service)
const DB_HOST = process.env.DB_HOST || 'your-rds-endpoint';
const DB_USER = process.env.DB_USER || 'admin';
const DB_PASS = process.env.DB_PASS || 'yourpassword';
const DB_NAME = process.env.DB_NAME || 'myappdb';


app.get('/hello', async (req, res) => {
try {
const conn = await mysql.createConnection({ host: DB_HOST, user: DB_USER, password: DB_PASS, database: DB_NAME });
const [rows] = await conn.execute('SELECT message, created_at FROM greetings ORDER BY id DESC LIMIT 1');
await conn.end();


if (rows.length > 0) {
res.send(`DB: ${rows[0].message} (at ${rows[0].created_at})`);
} else {
res.send('DB empty — add rows using db/schema.sql');
}
} catch (err) {
console.error(err);
res.status(500).send('Error connecting to DB: ' + err.message);
}
});


app.get('/', (req, res) => res.send('Hello from backend'));


app.listen(PORT, () => console.log(`App listening on ${PORT}`));