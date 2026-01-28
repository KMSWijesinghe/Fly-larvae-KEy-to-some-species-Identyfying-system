
const { getPool } = require("../db");

async function getRootQuestion(req, res) {
  const pool = getPool();
  const [rows] = await pool.query(
    "SELECT id FROM questions WHERE is_root = 1 ORDER BY id ASC LIMIT 1"
  );
  if (rows.length === 0) {
    return res.status(404).json({ error: "Root question not configured." });
  }
  return res.json({ questionId: rows[0].id });
}

async function getQuestion(req, res) {
  const qid = Number(req.params.id);
  if (!Number.isFinite(qid)) return res.status(400).json({ error: "Invalid question id." });

  const pool = getPool();

  const [[q]] = await pool.query(
    "SELECT id, code, title, prompt, where_to_look, what_to_look_for FROM questions WHERE id=?",
    [qid]
  );
  if (!q) return res.status(404).json({ error: "Question not found." });

  const [qimgs] = await pool.query(
    "SELECT id, image_url, caption FROM question_images WHERE question_id=? ORDER BY id ASC",
    [qid]
  );

  const [choices] = await pool.query(
    "SELECT id, label, choice_text, help_text FROM choices WHERE question_id=? ORDER BY sort_order ASC, id ASC",
    [qid]
  );

  // attach choice images
  const choiceIds = choices.map(c => c.id);
  let cimgMap = {};
  if (choiceIds.length) {
    const [cimgs] = await pool.query(
      `SELECT id, choice_id, image_url, caption FROM choice_images WHERE choice_id IN (${choiceIds.map(()=>"?").join(",")}) ORDER BY id ASC`,
      choiceIds
    );
    for (const im of cimgs) {
      if (!cimgMap[im.choice_id]) cimgMap[im.choice_id] = [];
      cimgMap[im.choice_id].push({ id: im.id, imageUrl: im.image_url, caption: im.caption });
    }
  }

  const outChoices = choices.map(c => ({
    id: c.id,
    label: c.label,
    text: c.choice_text,
    helpText: c.help_text,
    images: cimgMap[c.id] || [],
  }));

  res.json({
    question: {
      id: q.id,
      code: q.code,
      title: q.title,
      prompt: q.prompt,
      whereToLook: q.where_to_look,
      whatToLookFor: q.what_to_look_for,
      images: qimgs.map(i => ({ id: i.id, imageUrl: i.image_url, caption: i.caption })),
      choices: outChoices,
    }
  });
}

async function answer(req, res) {
  const { choiceId } = req.body || {};
  const cid = Number(choiceId);
  if (!Number.isFinite(cid)) return res.status(400).json({ error: "choiceId is required." });

  const pool = getPool();
  const [[route]] = await pool.query(
    `SELECT r.next_question_id, r.result_species_id
     FROM routes r
     WHERE r.choice_id=? LIMIT 1`,
    [cid]
  );
  if (!route) return res.status(404).json({ error: "No route configured for this choice." });

  if (route.next_question_id) {
    return res.json({ type: "question", questionId: route.next_question_id });
  }
  if (route.result_species_id) {
    return res.json({ type: "species", speciesId: route.result_species_id });
  }
  return res.status(500).json({ error: "Invalid route configuration." });
}

module.exports = { getRootQuestion, getQuestion, answer };
