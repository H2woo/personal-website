const API_BASE = "/api";
const ADMIN_TOKEN_KEY = "wordlab-admin-token";
const WORD_RE = /^[a-zA-Z]+(?:['\-\s][a-zA-Z]+)*$/;

let wordList = [];
let currentQuiz = [];
let currentQuestionIndex = 0;
let quizScore = 0;
let correctAnswers = 0;
let wrongAnswers = 0;
let editingWordId = null;
let learnRequestId = 0;

const $ = (selector) => document.querySelector(selector);
const $$ = (selector) => Array.from(document.querySelectorAll(selector));

/* ---------- Utilities ---------- */

let toastTimer = null;
function toast(message, type = "info") {
  const el = $("#toast");
  if (!el) return;
  el.textContent = message;
  el.classList.toggle("is-error", type === "error");
  el.classList.add("is-visible");
  window.clearTimeout(toastTimer);
  toastTimer = window.setTimeout(() => el.classList.remove("is-visible"), 2800);
}

function escapeHtml(text) {
  return String(text == null ? "" : text)
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;")
    .replaceAll('"', "&quot;")
    .replaceAll("'", "&#039;");
}

function shuffleArray(array) {
  const copy = [...array];
  for (let i = copy.length - 1; i > 0; i -= 1) {
    const j = Math.floor(Math.random() * (i + 1));
    [copy[i], copy[j]] = [copy[j], copy[i]];
  }
  return copy;
}

function formatMeaningInline(meaning) {
  return String(meaning || "")
    .split(/\r?\n/)
    .map((line) => line.trim())
    .filter(Boolean)
    .join("、");
}

function inlineFormat(text) {
  return text
    .replace(/\*\*(.+?)\*\*/g, "<strong>$1</strong>")
    .replace(/`([^`]+)`/g, "<code>$1</code>");
}

function stripWordHeading(content, word) {
  if (!content) return "";
  const lines = String(content).split(/\r?\n/);
  while (lines.length && !lines[0].trim()) lines.shift();
  const first = (lines[0] || "").trim();
  const match = first.match(/^#{1,3}\s+(.+)$/);
  if (match && match[1].trim().toLowerCase() === String(word || "").trim().toLowerCase()) {
    lines.shift();
  }
  return lines.join("\n").trim();
}

function formatLearningContent(markdown) {
  if (!markdown) return "";
  let content = String(markdown);

  const headingMatch = content.match(/^#{1,3}\s.*$/m);
  if (headingMatch) {
    const index = content.indexOf(headingMatch[0]);
    if (index > 0) content = content.slice(index);
  }

  const lines = escapeHtml(content).split(/\r?\n/);
  let html = "";
  let listOpen = false;
  let paragraph = [];

  const flushParagraph = () => {
    if (paragraph.length) {
      html += `<p>${paragraph.join("<br>")}</p>`;
      paragraph = [];
    }
  };
  const closeList = () => {
    if (listOpen) {
      html += "</ul>";
      listOpen = false;
    }
  };

  for (const rawLine of lines) {
    const line = rawLine.trim();
    if (!line) {
      flushParagraph();
      closeList();
      continue;
    }

    let match = line.match(/^(#{1,3})\s+(.+)$/);
    if (match) {
      flushParagraph();
      closeList();
      const level = Math.min(3, match[1].length);
      html += `<h${level}>${inlineFormat(match[2])}</h${level}>`;
      continue;
    }

    match = line.match(/^(?:[-*•]|\d+[.)])\s+(.+)$/);
    if (match) {
      flushParagraph();
      if (!listOpen) {
        html += "<ul>";
        listOpen = true;
      }
      html += `<li>${inlineFormat(match[1])}</li>`;
      continue;
    }

    if (listOpen) closeList();
    paragraph.push(inlineFormat(line));
  }

  flushParagraph();
  closeList();
  return html;
}

/* ---------- API ---------- */

function getAdminToken(force = false) {
  let token = sessionStorage.getItem(ADMIN_TOKEN_KEY) || "";
  if (!token || force) {
    token = (window.prompt("请输入 WordLab 管理员口令（只保存在当前浏览器标签页）") || "").trim();
    if (token) sessionStorage.setItem(ADMIN_TOKEN_KEY, token);
  }
  return token;
}

async function apiRequest(path, options = {}, requiresAdmin = false) {
  const headers = new Headers(options.headers || {});
  headers.set("Content-Type", "application/json");

  if (requiresAdmin) {
    const token = getAdminToken();
    if (!token) throw new Error("需要管理员口令才能修改公共词库");
    headers.set("Authorization", `Bearer ${token}`);
  }

  const response = await fetch(`${API_BASE}${path}`, { ...options, headers });
  const data = await response.json().catch(() => ({}));

  if (!response.ok || !data.success) {
    if (response.status === 401) sessionStorage.removeItem(ADMIN_TOKEN_KEY);
    throw new Error(data.message || `请求失败 (${response.status})`);
  }
  return data;
}

async function adminRequest(path, options = {}) {
  try {
    return await apiRequest(path, options, true);
  } catch (error) {
    if (/口令/.test(error.message)) {
      sessionStorage.removeItem(ADMIN_TOKEN_KEY);
      return apiRequest(path, options, true);
    }
    throw error;
  }
}

function normalizeWords(words) {
  return (words || [])
    .map((item, index) => ({
      id: Number(item.id) || Date.now() + index,
      word: String(item.word || "").trim().toLowerCase(),
      meaning: String(item.meaning || "").trim(),
      learning_content: String(item.learning_content || "").trim(),
    }))
    .filter((item) => item.word);
}

async function loadWords() {
  try {
    const data = await apiRequest("/words");
    wordList = normalizeWords(data.data);
    updateCounts();
    renderWordList();
  } catch (error) {
    wordList = [];
    updateCounts();
    renderWordList(error.message);
    console.error("加载词库失败:", error);
  }
}

function updateCounts() {
  const total = wordList.length.toLocaleString("zh-CN");
  const trainable = wordList.filter((item) => item.meaning.trim()).length.toLocaleString("zh-CN");
  $("#wordCount").textContent = total;
  $("#listCount").textContent = total;
  $("#trainableCount").textContent = trainable;
}

/* ---------- Tabs ---------- */

function setupTabs() {
  const tabs = $$(".wl-tab");
  const panels = $$(".wl-panel");

  const activate = (name) => {
    tabs.forEach((tab) => {
      const active = tab.dataset.tab === name;
      tab.classList.toggle("is-active", active);
      tab.setAttribute("aria-selected", active ? "true" : "false");
    });
    panels.forEach((panel) => {
      const active = panel.id === name;
      panel.classList.toggle("is-active", active);
      panel.hidden = !active;
    });
  };

  tabs.forEach((tab) => {
    tab.addEventListener("click", () => {
      activate(tab.dataset.tab);
      if (history.replaceState) history.replaceState(null, "", `#${tab.dataset.tab}`);
    });
  });

  const initial = (location.hash || "").replace("#", "");
  if (["learning", "training", "library"].includes(initial)) activate(initial);
}

/* ---------- Learning ---------- */

function setupLearning() {
  $("#learnForm").addEventListener("submit", (event) => {
    event.preventDefault();
    generateLearningContent($("#learnWordInput").value);
  });

  $$(".learn-hints button").forEach((button) => {
    button.addEventListener("click", () => {
      const word = button.dataset.word;
      $("#learnWordInput").value = word;
      generateLearningContent(word);
    });
  });

  $("#backToInput").addEventListener("click", resetLearning);
}

function resetLearning() {
  learnRequestId += 1;
  const output = $("#learningContent");
  output.classList.remove("is-streaming");
  $("#learnOutputLabel").textContent = "WORD NOTE / STANDBY";
  $("#learnWordTitle").textContent = "READY.";
  const meaningEl = $("#learnWordMeaning");
  meaningEl.hidden = true;
  meaningEl.textContent = "";
  $("#backToInput").hidden = true;
  $("#learnContentBody").innerHTML =
    '<div class="learn-empty"><span class="learn-empty__index">A—Z</span><p>输入一个单词，AI 会在这里实时写下词义、词根、例句和记忆技巧。</p></div>';
  $("#learnWordInput").value = "";
  $("#learnWordInput").focus();
}

async function generateLearningContent(rawWord) {
  const word = String(rawWord || "").trim().toLowerCase();
  if (!word) {
    toast("请输入一个英文单词", "error");
    $("#learnWordInput").focus();
    return;
  }
  if (!WORD_RE.test(word)) {
    toast("请输入有效的英文单词", "error");
    return;
  }

  const requestId = ++learnRequestId;
  const output = $("#learningContent");
  const body = $("#learnContentBody");
  const title = $("#learnWordTitle");
  const label = $("#learnOutputLabel");
  const meaningEl = $("#learnWordMeaning");
  const backButton = $("#backToInput");

  label.textContent = "WORD NOTE / LIVE";
  title.textContent = word;
  meaningEl.hidden = true;
  meaningEl.textContent = "";
  backButton.hidden = false;
  output.classList.add("is-streaming");
  body.innerHTML = '<div class="learn-loading">CHECKING LIBRARY...</div>';

  if (window.matchMedia("(max-width: 1080px)").matches) {
    output.scrollIntoView({ behavior: "smooth", block: "start" });
  }

  try {
    const saved = await apiRequest(`/learn/${encodeURIComponent(word)}`);
    if (requestId !== learnRequestId) return;

    if (saved.data && saved.data.learning_content) {
      output.classList.remove("is-streaming");
      label.textContent = "WORD NOTE / CACHED";
      if (saved.data.meaning) {
        meaningEl.textContent = formatMeaningInline(saved.data.meaning);
        meaningEl.hidden = false;
      }
      body.innerHTML = formatLearningContent(stripWordHeading(saved.data.learning_content, word));
      return;
    }

    body.innerHTML = '<div class="learn-loading">AI IS WRITING...</div>';

    apiRequest(`/meaning/${encodeURIComponent(word)}`)
      .then((result) => {
        if (requestId !== learnRequestId) return;
        if (result.meaning) {
          meaningEl.textContent = formatMeaningInline(result.meaning);
          meaningEl.hidden = false;
        }
      })
      .catch(() => {});

    const response = await fetch(`${API_BASE}/learn`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ word }),
    });

    if (!response.ok) {
      const errorData = await response.json().catch(() => ({}));
      throw new Error(errorData.message || `请求失败 (${response.status})`);
    }
    if (!response.body) throw new Error("当前浏览器不支持流式响应");

    const reader = response.body.getReader();
    const decoder = new TextDecoder();
    let buffer = "";
    let currentEvent = "";
    let fullText = "";
    let received = false;

    while (true) {
      const { done, value } = await reader.read();
      if (done) break;
      if (requestId !== learnRequestId) {
        reader.cancel().catch(() => {});
        return;
      }

      buffer += decoder.decode(value, { stream: true });
      const lines = buffer.split("\n");
      buffer = lines.pop() || "";

      for (const rawLine of lines) {
        const line = rawLine.replace(/\r$/, "");
        if (line.startsWith("event:")) {
          currentEvent = line.slice(6).trim();
          continue;
        }
        if (!line.startsWith("data:")) continue;

        let data;
        try {
          data = JSON.parse(line.slice(5).trim());
        } catch {
          continue;
        }

        if (currentEvent === "delta" && data.text) {
          fullText += data.text;
          received = true;
          body.innerHTML = formatLearningContent(fullText);
        } else if (currentEvent === "error") {
          throw new Error(data.message || "AI 生成失败");
        }
      }
    }

    if (requestId !== learnRequestId) return;
    output.classList.remove("is-streaming");
    label.textContent = "WORD NOTE / SAVED";

    if (!received || !fullText.trim()) {
      throw new Error("AI 没有返回内容，请稍后再试");
    }

    body.innerHTML = formatLearningContent(stripWordHeading(fullText, word));
    loadWords();
  } catch (error) {
    if (requestId !== learnRequestId) return;
    output.classList.remove("is-streaming");
    label.textContent = "WORD NOTE / ERROR";
    body.innerHTML = `<div class="learn-error">生成失败：${escapeHtml(error.message || "未知错误")}</div>`;
  }
}

/* ---------- Training ---------- */

function setupTraining() {
  $("#startTrainingBtn").addEventListener("click", startTraining);
  $("#nextWordBtn").addEventListener("click", nextQuestion);
  $("#retryTrainingBtn").addEventListener("click", startTraining);
}

async function startTraining() {
  await loadWords();

  const validWords = wordList.filter((item) => item.meaning && item.meaning.trim());
  if (validWords.length < 4) {
    toast(`词库中至少需要 4 个有释义的单词（当前 ${validWords.length} 个）`, "error");
    return;
  }

  currentQuiz = shuffleArray(validWords).slice(0, 10);
  currentQuestionIndex = 0;
  quizScore = 0;
  correctAnswers = 0;
  wrongAnswers = 0;

  $("#trainingStart").hidden = true;
  $("#trainingResult").hidden = true;
  $("#trainingQuiz").hidden = false;
  showQuestion();
}

function pickMeaningLine(meaning) {
  const lines = String(meaning || "")
    .split(/\r?\n/)
    .map((line) => line.trim())
    .filter(Boolean);
  return lines.length ? lines[Math.floor(Math.random() * lines.length)] : String(meaning || "");
}

function showQuestion() {
  const question = currentQuiz[currentQuestionIndex];
  const correctAnswer = pickMeaningLine(question.meaning);
  const options = generateOptions(correctAnswer, question);

  $("#quizProgress").textContent = `${currentQuestionIndex + 1}/${currentQuiz.length}`;
  $("#quizScore").textContent = quizScore;
  $("#quizBar").style.width = `${((currentQuestionIndex + 1) / currentQuiz.length) * 100}%`;
  $("#quizWord").textContent = question.word;
  $("#feedback").textContent = "";
  $("#feedback").className = "feedback";
  $("#nextWordBtn").hidden = true;

  const container = $("#options");
  container.replaceChildren();
  options.forEach((option) => {
    const button = document.createElement("button");
    button.type = "button";
    button.className = "option-btn";
    button.textContent = option;
    button.addEventListener("click", () => checkAnswer(option, correctAnswer, button));
    container.appendChild(button);
  });
}

function generateOptions(correctAnswer, correctWord) {
  const others = shuffleArray(
    wordList.filter((item) => item.word !== correctWord.word && item.meaning && item.meaning.trim())
  );
  const options = [correctAnswer];

  for (const item of others) {
    if (options.length >= 4) break;
    const meaning = pickMeaningLine(item.meaning);
    if (meaning && !options.includes(meaning)) options.push(meaning);
  }
  return shuffleArray(options);
}

function checkAnswer(selected, correct, button) {
  $$(".option-btn").forEach((item) => {
    item.disabled = true;
  });

  const feedback = $("#feedback");
  if (selected === correct) {
    button.classList.add("correct");
    feedback.className = "feedback feedback-success";
    feedback.textContent = "✓ 正确";
    quizScore += 10;
    correctAnswers += 1;
  } else {
    button.classList.add("wrong");
    feedback.className = "feedback feedback-error";
    feedback.textContent = `✗ 正确答案：${correct}`;
    wrongAnswers += 1;
  }

  $("#quizScore").textContent = quizScore;

  if (currentQuestionIndex < currentQuiz.length - 1) {
    $("#nextWordBtn").hidden = false;
  } else {
    window.setTimeout(showResult, 1300);
  }
}

function nextQuestion() {
  currentQuestionIndex += 1;
  showQuestion();
}

function showResult() {
  $("#trainingQuiz").hidden = true;
  $("#trainingResult").hidden = false;
  $("#finalScore").textContent = quizScore;
  $("#correctCount").textContent = correctAnswers;
  $("#wrongCount").textContent = wrongAnswers;
}

/* ---------- Library ---------- */

function setupLibrary() {
  $("#importBtn").addEventListener("click", importWords);
  $("#clearBtn").addEventListener("click", clearWords);
  $("#saveEditBtn").addEventListener("click", saveEdit);
  $("#cancelEditBtn").addEventListener("click", closeEdit);
  $("#searchInput").addEventListener("input", () => renderWordList());

  $("#wordList").addEventListener("click", (event) => {
    const button = event.target.closest("[data-action]");
    if (!button) return;
    const id = Number(button.dataset.id);
    if (button.dataset.action === "edit") startEdit(id);
    if (button.dataset.action === "delete") deleteWord(id);
  });
}

function renderWordList(errorMessage) {
  const list = $("#wordList");
  if (!list) return;

  if (errorMessage) {
    list.innerHTML = `<div class="error">词库加载失败：${escapeHtml(errorMessage)}</div>`;
    return;
  }

  const query = ($("#searchInput").value || "").trim().toLowerCase();
  const items = query
    ? wordList.filter(
        (item) => item.word.includes(query) || item.meaning.toLowerCase().includes(query)
      )
    : wordList;

  if (!items.length) {
    list.innerHTML = `<div class="empty-state">${
      wordList.length ? "没有匹配的词条" : "词库为空，先在左侧导入一些单词吧"
    }</div>`;
    return;
  }

  list.innerHTML = items
    .map(
      (item) => `
      <div class="word-item">
        <div class="word-info">
          <div class="word-word">${escapeHtml(item.word)}${
            item.learning_content ? '<span class="word-flag">NOTE</span>' : ""
          }</div>
          <div class="word-meaning">${escapeHtml(item.meaning || "（暂无释义）")}</div>
        </div>
        <div class="word-actions">
          <button class="btn-icon" type="button" data-action="edit" data-id="${item.id}">编辑</button>
          <button class="btn-icon" type="button" data-action="delete" data-id="${item.id}">删除</button>
        </div>
      </div>`
    )
    .join("");
}

async function importWords() {
  const text = $("#importArea").value.trim();
  if (!text) {
    toast("请先输入单词", "error");
    return;
  }

  const words = [];
  text.split(/\r?\n/).forEach((line) => {
    const index = line.search(/[,，]/);
    if (index <= 0) return;
    const word = line.slice(0, index).trim().toLowerCase();
    const meaning = line.slice(index + 1).trim();
    if (word && meaning) words.push({ word, meaning });
  });

  if (!words.length) {
    toast("没有识别到有效词条，请使用 英文,中文 格式", "error");
    return;
  }

  try {
    const result = await adminRequest("/words", {
      method: "POST",
      body: JSON.stringify({ words }),
    });
    $("#importArea").value = "";
    await loadWords();
    const skipped = result.errors && result.errors.length ? `，跳过 ${result.errors.length} 个` : "";
    toast(`已导入 ${result.addedCount} 个词条${skipped}`);
  } catch (error) {
    toast(`导入失败：${error.message}`, "error");
  }
}

async function clearWords() {
  if (!window.confirm("确定要清空所有访客共享的词库吗？此操作不可恢复。")) return;
  try {
    await adminRequest("/words", { method: "DELETE" });
    closeEdit();
    await loadWords();
    toast("词库已清空");
  } catch (error) {
    toast(`清空失败：${error.message}`, "error");
  }
}

function startEdit(id) {
  const word = wordList.find((item) => item.id === id);
  if (!word) return;
  editingWordId = id;
  $("#editBoxId").textContent = String(id).padStart(3, "0");
  $("#editWordInput").value = word.word;
  $("#editMeaningInput").value = word.meaning;
  $("#editBox").hidden = false;
  $("#editBox").scrollIntoView({ behavior: "smooth", block: "center" });
  $("#editWordInput").focus({ preventScroll: true });
}

function closeEdit() {
  editingWordId = null;
  $("#editBox").hidden = true;
  $("#editWordInput").value = "";
  $("#editMeaningInput").value = "";
}

async function saveEdit() {
  if (editingWordId === null) return;
  const word = $("#editWordInput").value.trim().toLowerCase();
  const meaning = $("#editMeaningInput").value.trim();
  if (!word || !meaning) {
    toast("单词和释义都不能为空", "error");
    return;
  }
  try {
    await adminRequest(`/words/${editingWordId}`, {
      method: "PUT",
      body: JSON.stringify({ word, meaning }),
    });
    closeEdit();
    await loadWords();
    toast("修改已保存");
  } catch (error) {
    toast(`保存失败：${error.message}`, "error");
  }
}

async function deleteWord(id) {
  if (!window.confirm("确定要删除这个单词吗？")) return;
  try {
    await adminRequest(`/words/${id}`, { method: "DELETE" });
    if (editingWordId === id) closeEdit();
    await loadWords();
    toast("单词已删除");
  } catch (error) {
    toast(`删除失败：${error.message}`, "error");
  }
}

/* ---------- Init ---------- */

document.addEventListener("DOMContentLoaded", async () => {
  setupTabs();
  setupLearning();
  setupTraining();
  setupLibrary();
  await loadWords();
});
