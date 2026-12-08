const fs = require("fs");
const mysql = require("D:/DTCT/2026.4/4.24/node_modules/mysql2/promise");

const sourceDir = "D:/DTCT/2026.4/4.24";
const source = fs.readFileSync(`${sourceDir}/server.js`, "utf8");
const password = (source.match(/password:\s*'([^']+)'/) || [])[1];
const sqlString = (value) => `'${String(value ?? "").replaceAll("'", "''")}'`;

async function main() {
  const database = await mysql.createConnection({
    host: "127.0.0.1",
    port: 3306,
    user: "root",
    password,
    database: "wordlab",
    charset: "utf8mb4",
  });
  const [rows] = await database.query(
    "SELECT word, meaning, COALESCE(learning_content, '') AS learning_content FROM words ORDER BY id"
  );
  await database.end();

  const statements = [
    "BEGIN TRANSACTION;",
    ...rows.map((row) =>
      `INSERT INTO words (word, meaning, learning_content) VALUES (${sqlString(row.word)}, ${sqlString(row.meaning)}, ${sqlString(row.learning_content)}) ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;`
    ),
    "COMMIT;",
    "",
  ];
  const output = "D:/DTCT/11.6/personal-site/db/seed.sql";
  fs.writeFileSync(output, statements.join("\n"), "utf8");
  console.log(JSON.stringify({ count: rows.length, bytes: fs.statSync(output).size }));
}

main().catch((error) => {
  console.error(error.message);
  process.exit(1);
});
