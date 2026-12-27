import 'dotenv/config';
import postgres from 'postgres';

const databaseUrl = process.env.DATABASE_URL;

if (!databaseUrl) {
    throw new Error('Undefined DATABASE_URL (configure the .env)');
}

export const sql = postgres(databaseUrl, {
    max: 10
});