const API_BASE = "/api";
const ADMIN_TOKEN_KEY = "wordlab-admin-token";

let wordList = [];
let currentQuiz = [];
let currentQuestionIndex = 0;
let quizScore = 0;
let correctAnswers = 0;
let wrongAnswers = 0;
let editingWordId = null;

const tabs = document.querySelectorAll(".tab");
const tabPanels = document.querySelectorAll(".tab-content");
const importArea = document.getElementById("importArea");
const wordCount = document.getElementById("wordCount");
const editArea = document.getElementById("editArea");
const wordListEl = document.getElementById("wordList");

function normalizeWords(words) {
  return words.map((item, index) => ({
    id: Number(item.id) || Date.now() + index,
    word: String(item.word || "").trim().toLowerCase(),
    meaning: String(item.meaning || "").trim(),
    learning_content: String(item.learning_content || "").trim(),
  })).filter((item) => item.word);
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

function getAdminToken() {
  let token = sessionStorage.getItem(ADMIN_TOKEN_KEY) || "";
  if (!token) {
    token = window.prompt("请输入 WordLab 管理员口令。口令只保存在当前浏览器标签页中。") || "";
    token = token.trim();
    if (token) sessionStorage.setItem(ADMIN_TOKEN_KEY, token);
  }
  return token;
}

async function loadWords() {
  try {
    const data = await apiRequest("/words");
    wordList = normalizeWords(data.data || []);
    updateWordCount();
  } catch (error) {
    wordList = [];
    updateWordCount();
    console.error("加载公共词库失败:", error);
    wordListEl.innerHTML = `<div class="error">公共词库加载失败：${escapeHtml(error.message)}</div>`;
  }
}

function updateWordCount() {
  wordCount.textContent = wordList.length.toLocaleString("zh-CN");
}

function setupTabs() {
  tabs.forEach((tab) => {
    tab.addEventListener("click", () => {
      tabs.forEach((item) => item.classList.remove("active"));
      tabPanels.forEach((panel) => panel.classList.remove("active"));
      tab.classList.add("active");
      document.getElementById(tab.dataset.tab).classList.add("active");
    });
  });
}

function setupImport() {
  document.getElementById("importBtn").addEventListener("click", importWords);
  document.getElementById("clearBtn").addEventListener("click", clearWords);
}

async function importWords() {
  const text = importArea.value.trim();
  if (!text) {
    alert("请输入单词");
    return;
  }

  const incoming = [];
  text.split(/\r?\n/).forEach((line) => {
    const parts = line.split(/[,，]/);
    if (parts.length < 2) return;
    const word = parts.shift().trim().toLowerCase();
    const meaning = parts.join(",").trim();
    if (word && meaning) incoming.push({ word, meaning });
  });

  if (!incoming.length) {
    alert("没有识别到有效单词，请使用“英文,中文”的格式。");
    return;
  }

  try {
    const result = await apiRequest("/words", {
      method: "POST",
      body: JSON.stringify({ words: incoming }),
    }, true);
    await loadWords();
    importArea.value = "";
    alert(`成功导入 ${result.addedCount} 个单词。`);
  } catch (error) {
    alert(`导入失败：${error.message}`);
  }
}

async function clearWords() {
  if (!confirm("确定要清空所有访客共享的词库吗？此操作不可恢复。")) return;
  try {
    await apiRequest("/words", { method: "DELETE" }, true);
    wordList = [];
    updateWordCount();
    renderWordList();
    alert("公共词库已清空");
  } catch (error) {
    alert(`清空失败：${error.message}`);
  }
}

function setupEdit() {
  document.getElementById("editBtn").addEventListener("click", showEditArea);
  document.getElementById("saveEditBtn").addEventListener("click", saveEdit);
  document.getElementById("cancelEditBtn").addEventListener("click", hideEditArea);
}

function showEditArea() {
  if (!wordList.length) {
    alert("词库为空");
    return;
  }
  renderWordList();
  editArea.style.display = "block";
  editArea.scrollIntoView({ behavior: "smooth", block: "start" });
}

function hideEditArea() {
  editArea.style.display = "none";
  importArea.value = "";
  editingWordId = null;
}

function renderWordList() {
  wordListEl.replaceChildren();
  wordList.forEach((item) => {
    const row = document.createElement("div");
    row.className = "word-item";
    row.innerHTML = `
      <div class="word-info">
        <div class="word-word">${escapeHtml(item.word)}</div>
        <div class="word-meaning">${escapeHtml(item.meaning)}</div>
      </div>
      <div class="word-actions">
        <button class="btn-icon" type="button" data-action="edit" data-id="${item.id}">编辑</button>
        <button class="btn-icon" type="button" data-action="delete" data-id="${item.id}" style="color: var(--red);">删除</button>
      </div>
    `;
    wordListEl.appendChild(row);
  });
}

wordListEl.addEventListener("click", (event) => {
  const button = event.target.closest("[data-action]");
  if (!button) return;
  const id = Number(button.dataset.id);
  if (button.dataset.action === "edit") editWord(id);
  if (button.dataset.action === "delete") deleteWord(id);
});

function editWord(id) {
  const word = wordList.find((item) => item.id === id);
  if (!word) return;
  hideEditArea();
  editingWordId = id;
  importArea.value = `${word.word},${word.meaning}`;
  importArea.focus();
  importArea.scrollIntoView({ behavior: "smooth", block: "center" });
}

async function deleteWord(id) {
  if (!confirm("确定要删除这个单词吗？")) return;
  try {
    await apiRequest(`/words/${id}`, { method: "DELETE" }, true);
    await loadWords();
    renderWordList();
  } catch (error) {
    alert(`删除失败：${error.message}`);
  }
}

async function saveEdit() {
  if (editingWordId === null) {
    alert("请先在词库中点击一个单词的“编辑”按钮。");
    return;
  }

  const text = importArea.value.trim();
  const parts = text.split(/[,，]/);
  const word = parts.shift()?.trim().toLowerCase();
  const meaning = parts.join(",").trim();
  if (!word || !meaning) {
    alert("请使用“英文,中文”的格式。");
    return;
  }

  try {
    await apiRequest(`/words/${editingWordId}`, {
      method: "PUT",
      body: JSON.stringify({ word, meaning }),
    }, true);
    await loadWords();
    hideEditArea();
    alert("修改已保存");
  } catch (error) {
    alert(`保存失败：${error.message}`);
  }
}

function setupTraining() {
  document.getElementById("startTrainingBtn").addEventListener("click", startTraining);
  document.getElementById("nextWordBtn").addEventListener("click", nextQuestion);
  document.getElementById("retryTrainingBtn").addEventListener("click", startTraining);
}

function startTraining() {
  const validWords = wordList.filter((item) => item.meaning);
  if (validWords.length < 4) {
    alert(`词库中至少需要 4 个有释义的单词才能开始训练（当前 ${validWords.length} 个）。`);
    return;
  }

  currentQuiz = shuffleArray(validWords).slice(0, 10);
  currentQuestionIndex = 0;
  quizScore = 0;
  correctAnswers = 0;
  wrongAnswers = 0;

  document.getElementById("trainingStart").style.display = "none";
  document.getElementById("trainingQuiz").style.display = "block";
  document.getElementById("trainingResult").style.display = "none";
  showQuestion();
}

function pickMeaningLine(meaning) {
  const lines = meaning.split("\n").map((line) => line.trim()).filter(Boolean);
  return lines[Math.floor(Math.random() * lines.length)] || meaning;
}

function showQuestion() {
  const question = currentQuiz[currentQuestionIndex];
  const correctAnswer = pickMeaningLine(question.meaning);
  const options = generateOptions(correctAnswer, question);

  document.getElementById("quizProgress").textContent = `${currentQuestionIndex + 1}/${currentQuiz.length}`;
  document.getElementById("quizScore").textContent = quizScore;
  document.getElementById("quizWord").textContent = question.word;
  document.getElementById("feedback").textContent = "";
  document.getElementById("nextWordBtn").style.visibility = "hidden";

  const optionsContainer = document.getElementById("options");
  optionsContainer.replaceChildren();
  options.forEach((option) => {
    const button = document.createElement("button");
    button.type = "button";
    button.className = "option-btn";
    button.textContent = option;
    button.addEventListener("click", () => checkAnswer(option, correctAnswer, button));
    optionsContainer.appendChild(button);
  });
}

function generateOptions(correctAnswer, correctWord) {
  const otherWords = shuffleArray(wordList.filter((item) => item.word !== correctWord.word && item.meaning));
  const options = [correctAnswer];
  otherWords.forEach((item) => {
    if (options.length >= 4) return;
    const meaning = pickMeaningLine(item.meaning);
    if (meaning && !options.includes(meaning)) options.push(meaning);
  });
  return shuffleArray(options);
}

function checkAnswer(selected, correct, button) {
  document.querySelectorAll(".option-btn").forEach((item) => {
    item.disabled = true;
  });

  const feedback = document.getElementById("feedback");
  if (selected === correct) {
    button.classList.add("correct");
    feedback.innerHTML = '<span class="feedback-success">✓ 正确！</span>';
    quizScore += 10;
    correctAnswers += 1;
  } else {
    button.classList.add("wrong");
    feedback.innerHTML = `<span class="feedback-error">✗ 正确答案：${escapeHtml(correct)}</span>`;
    wrongAnswers += 1;
  }

  document.getElementById("quizScore").textContent = quizScore;
  if (currentQuestionIndex < currentQuiz.length - 1) {
    document.getElementById("nextWordBtn").style.visibility = "visible";
  } else {
    setTimeout(showResult, 1100);
  }
}

function nextQuestion() {
  currentQuestionIndex += 1;
  showQuestion();
}

function showResult() {
  document.getElementById("trainingQuiz").style.display = "none";
  document.getElementById("trainingResult").style.display = "block";
  document.getElementById("finalScore").textContent = quizScore;
  document.getElementById("correctCount").textContent = correctAnswers;
  document.getElementById("wrongCount").textContent = wrongAnswers;
}

function shuffleArray(array) {
  const copy = [...array];
  for (let i = copy.length - 1; i > 0; i -= 1) {
    const j = Math.floor(Math.random() * (i + 1));
    [copy[i], copy[j]] = [copy[j], copy[i]];
  }
  return copy;
}

function setupLearning() {
  document.getElementById("learnBtn").addEventListener("click", generateLearningContent);
  document.getElementById("learnWordInput").addEventListener("keydown", (event) => {
    if (event.key === "Enter") generateLearningContent();
  });
  document.getElementById("backToInput").addEventListener("click", () => {
    document.getElementById("learningContent").style.display = "none";
    document.getElementById("learningInput").style.display = "grid";
    document.getElementById("learnWordInput").value = "";
  });
}

async function generateLearningContent() {
  const word = document.getElementById("learnWordInput").value.trim();
  if (!word) {
    alert("请输入单词");
    return;
  }
  if (!/^[a-zA-Z]+(?:['\-\s][a-zA-Z]+)*$/.test(word)) {
    alert("请输入有效的英文单词");
    return;
  }

  const normalized = word.toLowerCase();
  const localWord = wordList.find((item) => item.word === normalized);
  displayLearningContent(word, "", localWord?.meaning || "");

  try {
    if (localWord?.learning_content) {
      showLearningBody(word, localWord.learning_content);
      return;
    }

    document.getElementById("learnContentBody").innerHTML =
      '<div class="panel-index">SEARCHING PUBLIC DICTIONARY...</div>';
    const result = await fetchDictionary(normalized);
    const generated = buildDictionaryNote(normalized, result, localWord?.meaning || "");
    showLearningBody(word, generated);
  } catch (error) {
    document.getElementById("learnContentBody").innerHTML =
      `<div class="error">暂时无法获取这个单词的学习内容。请检查网络连接后重试。<br>${escapeHtml(error.message)}</div>`;
  }
}

function displayLearningContent(word, content, meaning) {
  document.getElementById("learningInput").style.display = "none";
  document.getElementById("learningContent").style.display = "block";
  document.getElementById("learnWordTitle").textContent = word;
  const meaningEl = document.getElementById("learnWordMeaning");
  if (meaning) {
    meaningEl.textContent = formatMeaningInline(meaning);
    meaningEl.style.display = "inline-block";
  } else {
    meaningEl.style.display = "none";
  }
  document.getElementById("learnContentBody").innerHTML = content ? formatLearningContent(content) : "";
  document.getElementById("learningContent").scrollIntoView({ behavior: "smooth", block: "start" });
}

function showLearningBody(word, content) {
  document.getElementById("learningInput").style.display = "none";
  document.getElementById("learningContent").style.display = "block";
  document.getElementById("learnWordTitle").textContent = word;
  document.getElementById("learnContentBody").innerHTML = formatLearningContent(content);
}

async function fetchDictionary(word) {
  const response = await fetch(`https://api.dictionaryapi.dev/api/v2/entries/en/${encodeURIComponent(word)}`);
  if (!response.ok) throw new Error("公开词典中没有找到该词");
  return response.json();
}

function buildDictionaryNote(word, data, localMeaning) {
  const entry = data?.[0] || {};
  const phonetic = entry.phonetic || entry.phonetics?.find((item) => item.text)?.text || "暂无音标";
  const meanings = (entry.meanings || []).slice(0, 3).map((meaning) => {
    const definitions = meaning.definitions.slice(0, 3).map((item, index) =>
      `- **${meaning.partOfSpeech} ${index + 1}:** ${item.definition}`
    ).join("\n");
    return `## ${meaning.partOfSpeech || "definition"}\n${definitions}`;
  }).join("\n\n");

  const examples = (entry.meanings || [])
    .flatMap((meaning) => meaning.definitions)
    .map((item) => item.example)
    .filter(Boolean)
    .slice(0, 4)
    .map((text) => `- ${text}`)
    .join("\n");

  return `# ${word}

## 词条概览
${localMeaning ? `**中文释义：** ${localMeaning}\n` : ""}**音标：** ${phonetic}

${meanings}

## 例句
${examples || "- 公开词典暂未提供例句。建议在阅读中补充一个属于自己的语境。"}

## 记忆提示
- 大声朗读这个词，注意重音和音节边界。
- 把它放进一个与你有关的句子里，比单独重复释义更容易形成长期记忆。
- 回到“导入单词”页面，将自定义联想补充到词库中。`;
}

function formatLearningContent(content) {
  let html = escapeHtml(content)
    .replace(/^### (.+)$/gm, "<h3>$1</h3>")
    .replace(/^## (.+)$/gm, "<h2>$1</h2>")
    .replace(/^# (.+)$/gm, "<h1>$1</h1>")
    .replace(/\*\*(.+?)\*\*/g, "<strong>$1</strong>")
    .replace(/^- (.+)$/gm, "<li>$1</li>")
    .replace(/(<li>.*<\/li>\n?)+/g, "<ul>$&</ul>");

  html = html.replace(/\n\n/g, "</p><p>").replace(/\n/g, "<br>");
  return `<p>${html}</p>`;
}

function formatMeaningInline(meaning) {
  return meaning.split("\n").map((line) => line.trim()).filter(Boolean).join("、");
}

function escapeHtml(text) {
  return String(text)
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;")
    .replaceAll('"', "&quot;")
    .replaceAll("'", "&#039;");
}

document.addEventListener("DOMContentLoaded", async () => {
  setupTabs();
  setupImport();
  setupTraining();
  setupLearning();
  setupEdit();
  await loadWords();
});
