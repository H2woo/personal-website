const JSON_HEADERS = {
  "Content-Type": "application/json; charset=utf-8",
  "Cache-Control": "no-store",
};

function json(data, status = 200) {
  return new Response(JSON.stringify(data), { status, headers: JSON_HEADERS });
}

function isAdmin(request, env) {
  if (!env.ADMIN_TOKEN) return false;
  const auth = request.headers.get("Authorization") || "";
  return auth === `Bearer ${env.ADMIN_TOKEN}`;
}

async function listWords(env) {
  const result = await env.DB.prepare(
    `SELECT id, word, meaning, learning_content, created_at, updated_at
     FROM words
     ORDER BY created_at DESC, id DESC`
  ).all();
  return result.results || [];
}

async function handleWords(request, env, url) {
  if (request.method === "GET") {
    const words = await listWords(env);
    return json({ success: true, data: words, total: words.length });
  }

  if (!isAdmin(request, env)) {
    return json({ success: false, message: "管理员口令无效或缺失" }, 401);
  }

  if (request.method === "POST") {
    const body = await request.json().catch(() => ({}));
    if (!Array.isArray(body.words) || body.words.length === 0) {
      return json({ success: false, message: "请提供单词列表" }, 400);
    }

    let addedCount = 0;
    for (const item of body.words.slice(0, 500)) {
      const word = String(item.word || "").trim().toLowerCase();
      const meaning = String(item.meaning || "").trim();
      if (!word || !meaning) continue;
      await env.DB.prepare(
        `INSERT INTO words (word, meaning)
         VALUES (?, ?)
         ON CONFLICT(word) DO UPDATE SET
           meaning = excluded.meaning,
           updated_at = CURRENT_TIMESTAMP`
      ).bind(word, meaning).run();
      addedCount += 1;
    }
    return json({ success: true, addedCount });
  }

  if (request.method === "DELETE" && url.pathname === "/api/words") {
    await env.DB.prepare("DELETE FROM words").run();
    return json({ success: true, message: "词库已清空" });
  }

  return json({ success: false, message: "不支持的请求" }, 405);
}

async function handleWordById(request, env, id) {
  if (!isAdmin(request, env)) {
    return json({ success: false, message: "管理员口令无效或缺失" }, 401);
  }

  if (request.method === "PUT") {
    const body = await request.json().catch(() => ({}));
    const word = String(body.word || "").trim().toLowerCase();
    const meaning = String(body.meaning || "").trim();
    if (!word || !meaning) {
      return json({ success: false, message: "单词和翻译不能为空" }, 400);
    }
    const result = await env.DB.prepare(
      `UPDATE words
       SET word = ?, meaning = ?, updated_at = CURRENT_TIMESTAMP
       WHERE id = ?`
    ).bind(word, meaning, id).run();
    if (!result.meta.changes) {
      return json({ success: false, message: "单词不存在" }, 404);
    }
    return json({ success: true });
  }

  if (request.method === "DELETE") {
    const result = await env.DB.prepare("DELETE FROM words WHERE id = ?").bind(id).run();
    if (!result.meta.changes) {
      return json({ success: false, message: "单词不存在" }, 404);
    }
    return json({ success: true });
  }

  return json({ success: false, message: "不支持的请求" }, 405);
}

async function handleApi(request, env, url) {
  if (url.pathname === "/api/words") {
    return handleWords(request, env, url);
  }

  const wordMatch = url.pathname.match(/^\/api\/words\/(\d+)$/);
  if (wordMatch) {
    return handleWordById(request, env, Number(wordMatch[1]));
  }

  if (url.pathname.startsWith("/api/learn/") && request.method === "GET") {
    const word = decodeURIComponent(url.pathname.slice("/api/learn/".length)).toLowerCase();
    const row = await env.DB.prepare(
      "SELECT word, meaning, learning_content FROM words WHERE word = ? COLLATE NOCASE"
    ).bind(word).first();
    return json({ success: true, data: row || null });
  }

  if (url.pathname === "/api/health") {
    return json({ success: true, database: Boolean(env.DB) });
  }

  return json({ success: false, message: "接口不存在" }, 404);
}

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    try {
      if (url.pathname.startsWith("/api/")) {
        return await handleApi(request, env, url);
      }
      return env.ASSETS.fetch(request);
    } catch (error) {
      console.error(error);
      return json({ success: false, message: "服务器处理失败" }, 500);
    }
  },
};
