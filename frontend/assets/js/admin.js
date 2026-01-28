
const API_ADMIN = "http://localhost:5000/api/admin";

const el = (id) => document.getElementById(id);

async function apiGet(path) {
  const r = await fetch(API_ADMIN + path);
  if (!r.ok) throw new Error(await r.text());
  return r.json();
}
async function apiPost(path, body) {
  const r = await fetch(API_ADMIN + path, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(body),
  });
  if (!r.ok) throw new Error(await r.text());
  return r.json();
}

async function refreshLists() {
  const [q, s] = await Promise.all([apiGet("/questions"), apiGet("/species")]);

  const qs = q.questions;
  const ss = s.species;

  function fillSelect(select, items, labelFn) {
    select.innerHTML = "";
    for (const it of items) {
      const opt = document.createElement("option");
      opt.value = it.id;
      opt.textContent = labelFn(it);
      select.appendChild(opt);
    }
  }

  fillSelect(el("speciesSelect"), ss, (x) => `${x.scientific_name} ${x.common_name ? "(" + x.common_name + ")" : ""}`);
  fillSelect(el("questionSelect"), qs, (x) => `${x.code} ${x.title ? "- " + x.title : ""}${x.is_root ? " [ROOT]" : ""}`);
  fillSelect(el("choiceQuestionSelect"), qs, (x) => `${x.code} ${x.title ? "- " + x.title : ""}`);
  fillSelect(el("choiceImgQuestionSelect"), qs, (x) => `${x.code} ${x.title ? "- " + x.title : ""}`);
  fillSelect(el("routeQuestionSelect"), qs, (x) => `${x.code} ${x.title ? "- " + x.title : ""}`);

  // next question select with a blank option
  const nq = el("routeNextQuestionSelect");
  nq.innerHTML = `<option value="">(none)</option>`;
  for (const it of qs) {
    const opt = document.createElement("option");
    opt.value = it.id;
    opt.textContent = `${it.code} ${it.title ? "- " + it.title : ""}`;
    nq.appendChild(opt);
  }

  // species route select with a blank option
  const rs = el("routeSpeciesSelect");
  rs.innerHTML = `<option value="">(none)</option>`;
  for (const it of ss) {
    const opt = document.createElement("option");
    opt.value = it.id;
    opt.textContent = `${it.scientific_name} ${it.common_name ? "(" + it.common_name + ")" : ""}`;
    rs.appendChild(opt);
  }

  // load route choices for selected question
  await loadChoicesForRoute();
  await loadChoicesForChoiceImages();
}

async function loadChoicesForRoute() {
  const qid = el("routeQuestionSelect").value;
  const data = await apiGet(`/questions/${qid}/choices`);
  const sel = el("routeChoiceSelect");
  sel.innerHTML = "";
  for (const c of data.choices) {
    const opt = document.createElement("option");
    opt.value = c.id;
    opt.textContent = `${c.label}: ${c.choice_text}`;
    sel.appendChild(opt);
  }
}

async function loadChoicesForChoiceImages() {
  const qid = el("choiceImgQuestionSelect").value;
  const data = await apiGet(`/questions/${qid}/choices`);
  const sel = el("choiceSelect");
  sel.innerHTML = "";
  for (const c of data.choices) {
    const opt = document.createElement("option");
    opt.value = c.id;
    opt.textContent = `${c.label}: ${c.choice_text}`;
    sel.appendChild(opt);
  }
}

el("routeQuestionSelect").addEventListener("change", loadChoicesForRoute);
el("choiceImgQuestionSelect").addEventListener("change", loadChoicesForChoiceImages);

el("createSpeciesBtn").addEventListener("click", async () => {
  const msg = el("spMsg");
  msg.textContent = "";
  try {
    const out = await apiPost("/species", {
      scientificName: el("spSci").value.trim(),
      commonName: el("spCommon").value.trim() || null,
      description: el("spDesc").value.trim() || null,
    });
    msg.textContent = `Created species ID: ${out.speciesId}`;
    el("spSci").value = ""; el("spCommon").value = ""; el("spDesc").value = "";
    await refreshLists();
  } catch (e) {
    msg.textContent = "Error: " + e.message;
  }
});

el("createQuestionBtn").addEventListener("click", async () => {
  const msg = el("qMsg");
  msg.textContent = "";
  try {
    const out = await apiPost("/questions", {
      code: el("qCode").value.trim(),
      title: el("qTitle").value.trim() || null,
      prompt: el("qPrompt").value.trim(),
      whereToLook: el("qWhere").value.trim() || null,
      whatToLookFor: el("qWhat").value.trim() || null,
      isRoot: el("qRoot").checked
    });
    msg.textContent = `Created question ID: ${out.questionId}`;
    el("qCode").value=""; el("qTitle").value=""; el("qPrompt").value=""; el("qWhere").value=""; el("qWhat").value=""; el("qRoot").checked=false;
    await refreshLists();
  } catch (e) {
    msg.textContent = "Error: " + e.message;
  }
});

el("createChoiceBtn").addEventListener("click", async () => {
  const msg = el("choiceMsg");
  msg.textContent = "";
  try {
    const out = await apiPost("/choices", {
      questionId: el("choiceQuestionSelect").value,
      label: el("choiceLabel").value.trim(),
      text: el("choiceText").value.trim(),
      helpText: el("choiceHelp").value.trim() || null,
      sortOrder: Number(el("choiceSort").value) || 0
    });
    msg.textContent = `Created choice ID: ${out.choiceId}`;
    el("choiceLabel").value=""; el("choiceText").value=""; el("choiceHelp").value=""; el("choiceSort").value="0";
    await refreshLists();
  } catch (e) {
    msg.textContent = "Error: " + e.message;
  }
});

el("createRouteBtn").addEventListener("click", async () => {
  const msg = el("routeMsg");
  msg.textContent = "";
  try {
    const nextQ = el("routeNextQuestionSelect").value;
    const sp = el("routeSpeciesSelect").value;

    const out = await apiPost("/routes", {
      choiceId: el("routeChoiceSelect").value,
      nextQuestionId: nextQ ? Number(nextQ) : null,
      resultSpeciesId: sp ? Number(sp) : null
    });
    msg.textContent = "Route saved.";
  } catch (e) {
    msg.textContent = "Error: " + e.message;
  }
});

async function uploadImage(url, fileInputId, captionInputId, msgElId) {
  const msg = el(msgElId);
  msg.textContent = "";
  const file = el(fileInputId).files[0];
  if (!file) { msg.textContent = "Choose an image file."; return; }

  const fd = new FormData();
  fd.append("image", file);
  fd.append("caption", el(captionInputId).value || "");

  const r = await fetch(url, { method: "POST", body: fd });
  if (!r.ok) { msg.textContent = "Upload error: " + (await r.text()); return; }

  msg.textContent = "Uploaded.";
  el(fileInputId).value = "";
  el(captionInputId).value = "";
}

el("uploadSpeciesImgBtn").addEventListener("click", async () => {
  const sid = el("speciesSelect").value;
  await uploadImage(`${API_ADMIN}/species/${sid}/images`, "spImageFile", "spImageCap", "spImgMsg");
});

el("uploadQuestionImgBtn").addEventListener("click", async () => {
  const qid = el("questionSelect").value;
  await uploadImage(`${API_ADMIN}/questions/${qid}/images`, "qImageFile", "qImageCap", "qImgMsg");
});

el("uploadChoiceImgBtn").addEventListener("click", async () => {
  const cid = el("choiceSelect").value;
  await uploadImage(`${API_ADMIN}/choices/${cid}/images`, "choiceImageFile", "choiceImageCap", "choiceImgMsg");
});

refreshLists().catch(err => {
  console.error(err);
  alert("Admin cannot connect to backend. Start backend at http://localhost:5000");
});
