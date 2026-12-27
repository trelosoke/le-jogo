import { sql } from '../db.ts';

try {
    const [row] = await sql`
        SELECT current_database() AS db,
        current_user AS usr,
        now() AS agora
    `;
    console.log(row);
} finally {
    await sql.end();
}