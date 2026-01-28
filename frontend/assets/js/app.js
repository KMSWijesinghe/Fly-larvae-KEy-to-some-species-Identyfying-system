
/**
 * Frontend wizard (plain JS).
 * Configure backend URL here.
 */
const API_BASE = "http://localhost:5000/api";

const el = (id) => document.getElementById(id);

let currentQuestionId = null;
let currentSpeciesId = null;

function setStatus(ok) {
  el("statusBadge").textContent = ok ? "Connected" : "Disconnected";
  el("statusBadge").style.background = ok ? "#ecfeff" : "#fff7ed";
  el("statusBadge").style.borderColor = ok ? "#a5f3fc" : "#fed7aa";
}

async function apiGet(path) {
  const r = await fetch(API_BASE + path);
  if (!r.ok) throw new Error(await r.text());
  return r.json();
}

async function apiPost(path, body) {
  const r = await fetch(API_BASE + path, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(body),
  });
  if (!r.ok) throw new Error(await r.text());
  return r.json();
}

function renderImages(container, images) {
  container.innerHTML = "";
  if (!images || images.length === 0) {
    container.innerHTML = `<div class="muted">No images yet. Add images from Admin page.</div>`;
    return;
  }
  for (const im of images) {
    const div = document.createElement("div");
    div.className = "imgbox";
    div.innerHTML = `
      <img src="http://localhost:5000${im.imageUrl}" alt="">
      <div class="cap">${im.caption ? im.caption : ""}</div>
    `;
    container.appendChild(div);
  }
}

function renderChoices(choices) {
  const wrap = el("choices");
  wrap.innerHTML = "";

  for (const c of choices) {
    const d = document.createElement("div");
    d.className = "choice";

    let imgsHtml = "";
    if (c.images && c.images.length) {
      // show first choice image only (keeps UI clean)
      const im = c.images[0];
      imgsHtml = `
        <div class="imgbox" style="margin-top:10px;">
          <img src="http://localhost:5000${im.imageUrl}" alt="">
          <div class="cap">${im.caption ? im.caption : ""}</div>
        </div>
      `;
    }

    d.innerHTML = `
      <div class="label">${c.label}</div>
      <div class="text">${c.text}</div>
      ${c.helpText ? `<div class="help">${c.helpText}</div>` : ""}
      ${imgsHtml}
    `;
    d.addEventListener("click", async () => {
      await handleAnswer(c.id);
    });
    wrap.appendChild(d);
  }
}

async function loadQuestion(qid) {
  currentQuestionId = qid;
  currentSpeciesId = null;

  el("loading").style.display = "block";
  el("content").style.display = "none";
  el("result").style.display = "none";

  const data = await apiGet(`/questions/${qid}`);
  const q = data.question;

  el("qCode").textContent = q.code || "Q";
  el("qTitle").textContent = q.title || "";
  el("qPrompt").textContent = q.prompt || "";
  el("whereToLook").textContent = q.whereToLook ? ("Where to look: " + q.whereToLook) : "";
  el("whatToLookFor").textContent = q.whatToLookFor ? ("What to look for: " + q.whatToLookFor) : "";

  renderImages(el("qImages"), q.images);
  renderChoices(q.choices);

  el("loading").style.display = "none";
  el("content").style.display = "block";
}

async function showSpecies(sid) {
  currentSpeciesId = sid;
  const data = await apiGet(`/species/${sid}`);
  const sp = data.species;

  el("spCommon").textContent = sp.commonName || "Species result";
  el("spSci").textContent = sp.scientificName || "";
  el("spDesc").textContent = sp.description || "";

  renderImages(el("spImages"), sp.images);

  el("result").style.display = "block";
}

async function handleAnswer(choiceId) {
  const out = await apiPost("/answer", { choiceId });

  if (out.type === "question") {
    await loadQuestion(out.questionId);
  } else if (out.type === "species") {
    await showSpecies(out.speciesId);
  }
}

async function start() {
  try {
    setStatus(true);
    const s = await apiGet("/start");
    await loadQuestion(s.questionId);
  } catch (e) {
    console.error(e);
    setStatus(false);
    el("loading").textContent = "Backend not reachable. Start backend at http://localhost:5000";
  }
}

el("restartBtn").addEventListener("click", start);

el("submitUploadBtn").addEventListener("click", async () => {
  const msg = el("uploadMsg");
  msg.textContent = "";

  if (!currentSpeciesId) {
    msg.textContent = "Identify a species first.";
    return;
  }

  const file = el("uploadFile").files[0];
  if (!file) {
    msg.textContent = "Choose an image file first.";
    return;
  }

  try {
    // Create submission
    const sub = await apiPost("/submissions", {
      speciesId: currentSpeciesId,
      userName: el("userName").value || null,
      userEmail: el("userEmail").value || null,
      notes: el("userNotes").value || null,
    });

    // Upload image
    const fd = new FormData();
    fd.append("image", file);
    fd.append("caption", el("uploadCaption").value || "");

    const r = await fetch(`http://localhost:5000/api/submissions/${sub.submissionId}/images`, {
      method: "POST",
      body: fd,
    });
    if (!r.ok) throw new Error(await r.text());

    msg.textContent = "Uploaded successfully. Thank you!";
    el("uploadFile").value = "";
    el("uploadCaption").value = "";
  } catch (e) {
    console.error(e);
    msg.textContent = "Upload failed: " + e.message;
  }
});

start();
