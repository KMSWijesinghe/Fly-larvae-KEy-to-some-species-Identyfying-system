
const { getPool } = require("../db");

async function listQuestions(req, res) {
  const pool = getPool();
  const [rows] = await pool.query(
    "SELECT id, code, title, is_root FROM questions ORDER BY id ASC"
  );
  res.json({ questions: rows });
}

async function listSpecies(req, res) {
  const pool = getPool();
  const [rows] = await pool.query(
    "SELECT id, scientific_name, common_name FROM species ORDER BY scientific_name ASC"
  );
  res.json({ species: rows });
}

async function listChoicesForQuestion(req, res) {
  const qid = Number(req.params.id);
  if (!Number.isFinite(qid)) return res.status(400).json({ error: "Invalid question id." });
  const pool = getPool();
  const [rows] = await pool.query(
    "SELECT id, label, choice_text FROM choices WHERE question_id=? ORDER BY sort_order ASC, id ASC",
    [qid]
  );
  res.json({ choices: rows });
}

async function createSpecies(req, res) {
  const { scientificName, commonName, description } = req.body || {};
  if (!scientificName) return res.status(400).json({ error: "scientificName is required." });
  const pool = getPool();
  const [r] = await pool.query(
    "INSERT INTO species (scientific_name, common_name, description) VALUES (?,?,?)",
    [scientificName, commonName || null, description || null]
  );
  res.json({ speciesId: r.insertId });
}

async function createQuestion(req, res) {
  const { code, title, prompt, whereToLook, whatToLookFor, isRoot } = req.body || {};
  if (!code || !prompt) return res.status(400).json({ error: "code and prompt are required." });
  const pool = getPool();

  if (isRoot) {
    await pool.query("UPDATE questions SET is_root=0");
  }

  const [r] = await pool.query(
    "INSERT INTO questions (code, title, prompt, where_to_look, what_to_look_for, is_root) VALUES (?,?,?,?,?,?)",
    [code, title || null, prompt, whereToLook || null, whatToLookFor || null, isRoot ? 1 : 0]
  );
  res.json({ questionId: r.insertId });
}

async function createChoice(req, res) {
  const { questionId, label, text, helpText, sortOrder } = req.body || {};
  const qid = Number(questionId);
  if (!Number.isFinite(qid) || !label || !text) {
    return res.status(400).json({ error: "questionId, label, text are required." });
  }
  const pool = getPool();
  const [r] = await pool.query(
    "INSERT INTO choices (question_id, label, choice_text, help_text, sort_order) VALUES (?,?,?,?,?)",
    [qid, label, text, helpText || null, Number(sortOrder) || 0]
  );
  res.json({ choiceId: r.insertId });
}

async function createRoute(req, res) {
  const { choiceId, nextQuestionId, resultSpeciesId } = req.body || {};
  const cid = Number(choiceId);
  const nq = nextQuestionId !== undefined && nextQuestionId !== null ? Number(nextQuestionId) : null;
  const rs = resultSpeciesId !== undefined && resultSpeciesId !== null ? Number(resultSpeciesId) : null;

  if (!Number.isFinite(cid)) return res.status(400).json({ error: "choiceId is required." });
  const hasNq = Number.isFinite(nq);
  const hasRs = Number.isFinite(rs);
  if (hasNq === hasRs) {
    return res.status(400).json({ error: "Provide exactly one of nextQuestionId or resultSpeciesId." });
  }

  const pool = getPool();

  // upsert route for choice
  await pool.query("DELETE FROM routes WHERE choice_id=?", [cid]);
  await pool.query(
    "INSERT INTO routes (choice_id, next_question_id, result_species_id) VALUES (?,?,?)",
    [cid, hasNq ? nq : null, hasRs ? rs : null]
  );
  res.json({ ok: true });
}

module.exports = {
  listQuestions, listSpecies, listChoicesForQuestion,
  createSpecies, createQuestion, createChoice, createRoute
};
