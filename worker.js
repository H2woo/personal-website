const JSON_HEADERS = {
  "Content-Type": "application/json; charset=utf-8",
  "Cache-Control": "no-store",
};

const WORD_RE = /^[a-zA-Z]+(?:['\-\s][a-zA-Z]+)*$/;

const LEARNING_SYSTEM = [
  "你是一位严谨、耐心的英语词汇老师，正在为一个中文母语的学习者写单词笔记。",
  "请使用 Markdown 输出，不要任何开场白、结束语或单独的单词标题，第一行必须直接是 ## 词义。",
  "固定使用以下结构：",
  "## 词义",
  "用 2-4 行列出最常见的中文义项，每行以 - 开头，不要编号。",
  "## 发音与词性",
  "给出 IPA 音标与常见词性。",
  "## 词根与联想",
  "拆解词根词缀，或给出 2-3 个形近词 / 同源词。",
  "## 例句",
  "给出 3 个中英对照例句，每句单独一行，英文在前，中文翻译放在括号里。",
  "## 记忆技巧",
  "用 2-3 条简短、具体、可执行的记忆方法收尾。",
].join("\n");

const MEANING_SYSTEM = [
  "你是一位简洁的英汉词典编辑。",
  "只输出中文释义，每行一个义项，不超过 4 行，不要编号、不要解释、不要英文。",
].join("\n");

function json(data, status = 200) {
  return new Response(JSON.stringify(data), { status, headers: JSON_HEADERS });
}

function normalizeWord(value) {
  return String(value || "").trim().toLowerCase().replace(/\s+/g, " ");
}

function isAdmin(request, env) {
  if (!env.ADMIN_TOKEN) return false;
  const auth = request.headers.get("Authorization") || "";
  return auth === `Bearer ${env.ADMIN_TOKEN}`;
}

function aiBaseUrl(env) {
  return String(env.AI_BASE_URL || "https://api.deepseek.com/anthropic").replace(/\/+$/, "");
}

function aiModel(env) {
  return env.AI_MODEL || "deepseek-v4-flash";
}

async function callAI(env, { system, prompt, maxTokens = 900 }) {
  if (!env.AI_API_KEY) throw new Error("AI 服务尚未配置");
  const response = await fetch(`${aiBaseUrl(env)}/v1/messages`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      "x-api-key": env.AI_API_KEY,
      "anthropic-version": "2023-06-01",
    },
    body: JSON.stringify({
      model: aiModel(env),
      max_tokens: maxTokens,
      system,
      messages: [{ role: "user", content: prompt }],
    }),
  });

  if (!response.ok) {
    const detail = await response.text().catch(() => "");
    throw new Error(`AI 请求失败 (${response.status}) ${detail.slice(0, 120)}`);
  }

  const data = await response.json();
  const text = (data.content || [])
    .filter((block) => block.type === "text")
    .map((block) => block.text)
    .join("")
    .trim();

  if (!text) throw new Error("AI 没有返回内容");
  return text;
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
    const errors = [];

    for (const item of body.words.slice(0, 500)) {
      const word = normalizeWord(item.word);
      const meaning = String(item.meaning || "").trim();
      if (!word || !meaning || !WORD_RE.test(word)) {
        errors.push(String(item.word || ""));
        continue;
      }
      await env.DB.prepare(
        `INSERT INTO words (word, meaning)
         VALUES (?, ?)
         ON CONFLICT(word) DO UPDATE SET
           meaning = excluded.meaning,
           updated_at = CURRENT_TIMESTAMP`
      ).bind(word, meaning).run();
      addedCount += 1;
    }

    return json({ success: true, addedCount, errors });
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
    const word = normalizeWord(body.word);
    const meaning = String(body.meaning || "").trim();
    if (!word || !meaning) {
      return json({ success: false, message: "单词和翻译不能为空" }, 400);
    }
    if (!WORD_RE.test(word)) {
      return json({ success: false, message: "请输入有效的英文单词" }, 400);
    }
    try {
      const result = await env.DB.prepare(
        `UPDATE words
         SET word = ?, meaning = ?, updated_at = CURRENT_TIMESTAMP
         WHERE id = ?`
      ).bind(word, meaning, id).run();
      if (!result.meta.changes) {
        return json({ success: false, message: "单词不存在" }, 404);
      }
      return json({ success: true });
    } catch (error) {
      return json({ success: false, message: "词库中已存在同名单词" }, 409);
    }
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

async function handleMeaning(env, word) {
  if (!word || !WORD_RE.test(word)) {
    return json({ success: false, message: "请输入有效的英文单词" }, 400);
  }

  const row = await env.DB.prepare(
    "SELECT word, meaning FROM words WHERE word = ? COLLATE NOCASE"
  ).bind(word).first();

  if (row && String(row.meaning || "").trim()) {
    return json({ success: true, meaning: row.meaning });
  }

  if (!env.AI_API_KEY) {
    return json({ success: true, meaning: "" });
  }

  try {
    const text = await callAI(env, {
      system: MEANING_SYSTEM,
      prompt: `英文单词：${word}`,
      maxTokens: 120,
    });
    const meaning = text
      .split(/\r?\n/)
      .map((line) => line.replace(/^[-*•\d.、)\s]+/, "").trim())
      .filter(Boolean)
      .slice(0, 4)
      .join("\n");

    if (meaning) {
      await env.DB.prepare(
        `INSERT INTO words (word, meaning)
         VALUES (?, ?)
         ON CONFLICT(word) DO UPDATE SET
           meaning = CASE WHEN TRIM(words.meaning) = '' THEN excluded.meaning ELSE words.meaning END,
           updated_at = CURRENT_TIMESTAMP`
      ).bind(word, meaning).run();
    }

    return json({ success: true, meaning });
  } catch (error) {
    console.error("meaning error", error);
    return json({ success: true, meaning: "" });
  }
}

async function handleLearnStream(request, env) {
  const body = await request.json().catch(() => ({}));
  const word = normalizeWord(body.word);

  if (!word || !WORD_RE.test(word)) {
    return json({ success: false, message: "请输入有效的英文单词" }, 400);
  }
  if (!env.DB) {
    return json({ success: false, message: "词库数据库尚未配置" }, 503);
  }
  if (!env.AI_API_KEY) {
    return json({ success: false, message: "AI 学习服务尚未配置" }, 503);
  }

  let upstream;
  try {
    upstream = await fetch(`${aiBaseUrl(env)}/v1/messages`, {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        "x-api-key": env.AI_API_KEY,
        "anthropic-version": "2023-06-01",
      },
      body: JSON.stringify({
        model: aiModel(env),
        max_tokens: 1400,
        stream: true,
        system: LEARNING_SYSTEM,
        messages: [{ role: "user", content: `请为英文单词 "${word}" 生成学习笔记。` }],
      }),
    });
  } catch (error) {
    console.error("upstream fetch error", error);
    return json({ success: false, message: "无法连接 AI 服务" }, 502);
  }

  if (!upstream.ok || !upstream.body) {
    const detail = await upstream.text().catch(() => "");
    console.error("upstream error", upstream.status, detail.slice(0, 200));
    return json({ success: false, message: `AI 服务暂时不可用 (${upstream.status})` }, 502);
  }

  const encoder = new TextEncoder();
  const decoder = new TextDecoder();
  let buffer = "";
  let fullText = "";

  const stream = new ReadableStream({
    async start(controller) {
      const send = (event, payload) => {
        controller.enqueue(encoder.encode(`event: ${event}\ndata: ${JSON.stringify(payload)}\n\n`));
      };

      const consumeLine = (line) => {
        if (!line.startsWith("data:")) return;
        const raw = line.slice(5).trim();
        if (!raw || raw === "[DONE]") return;
        let payload;
        try {
          payload = JSON.parse(raw);
        } catch {
          return;
        }
        if (
          payload.type === "content_block_delta" &&
          payload.delta &&
          payload.delta.type === "text_delta" &&
          payload.delta.text
        ) {
          fullText += payload.delta.text;
          send("delta", { text: payload.delta.text });
        } else if (payload.type === "error") {
          send("error", { message: (payload.error && payload.error.message) || "AI 生成失败" });
        }
      };

      try {
        const reader = upstream.body.getReader();
        while (true) {
          const { done, value } = await reader.read();
          if (done) break;
          buffer += decoder.decode(value, { stream: true });
          let index;
          while ((index = buffer.indexOf("\n")) >= 0) {
            const line = buffer.slice(0, index).replace(/\r$/, "");
            buffer = buffer.slice(index + 1);
            consumeLine(line);
          }
        }
        buffer += decoder.decode();
        if (buffer.trim()) consumeLine(buffer.replace(/\r$/, "").trim());

        const cleaned = fullText.trim();
        if (cleaned) {
          await env.DB.prepare(
            `INSERT INTO words (word, meaning, learning_content)
             VALUES (?, '', ?)
             ON CONFLICT(word) DO UPDATE SET
               learning_content = excluded.learning_content,
               updated_at = CURRENT_TIMESTAMP`
          ).bind(word, cleaned).run();
        }
        send("done", { saved: Boolean(cleaned) });
      } catch (error) {
        console.error("stream error", error);
        send("error", { message: error.message || "AI 生成失败" });
      } finally {
        controller.close();
      }
    },
  });

  return new Response(stream, {
    headers: {
      "Content-Type": "text/event-stream; charset=utf-8",
      "Cache-Control": "no-cache, no-transform",
      "X-Accel-Buffering": "no",
    },
  });
}

async function handleApi(request, env, url) {
  const path = url.pathname;
  const method = request.method;

  if (path === "/api/health") {
    return json({
      success: true,
      database: Boolean(env.DB),
      ai: Boolean(env.AI_API_KEY),
    });
  }

  if (path === "/api/words/count" && method === "GET") {
    const row = await env.DB.prepare("SELECT COUNT(*) AS total FROM words").first();
    return json({ success: true, total: row ? row.total : 0 });
  }

  if (path === "/api/words") {
    return handleWords(request, env, url);
  }

  const wordMatch = path.match(/^\/api\/words\/(\d+)$/);
  if (wordMatch) {
    return handleWordById(request, env, Number(wordMatch[1]));
  }

  if (path.startsWith("/api/learn/") && method === "GET") {
    const word = normalizeWord(decodeURIComponent(path.slice("/api/learn/".length)));
    if (!word) return json({ success: false, message: "请输入单词" }, 400);
    const row = await env.DB.prepare(
      "SELECT word, meaning, learning_content FROM words WHERE word = ? COLLATE NOCASE"
    ).bind(word).first();
    return json({ success: true, data: row || null });
  }

  if (path === "/api/learn" && method === "POST") {
    return handleLearnStream(request, env);
  }

  if (path.startsWith("/api/meaning/") && method === "GET") {
    const word = normalizeWord(decodeURIComponent(path.slice("/api/meaning/".length)));
    return handleMeaning(env, word);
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
