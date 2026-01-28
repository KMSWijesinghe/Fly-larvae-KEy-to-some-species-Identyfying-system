
const path = require("path");
const { getPool } = require("../db");

async function createSubmission(req, res) {
  const { speciesId, userName, userEmail, notes } = req.body || {};
  const sid = Number(speciesId);
  if (!Number.isFinite(sid)) return res.status(400).json({ error: "speciesId is required." });

  const pool = getPool();

  // Ensure species exists
  const [[sp]] = await pool.query("SELECT id FROM species WHERE id=?", [sid]);
  if (!sp) return res.status(400).json({ error: "Invalid speciesId." });

  const [result] = await pool.query(
    "INSERT INTO user_submissions (species_id, user_name, user_email, notes) VALUES (?,?,?,?)",
    [sid, userName || null, userEmail || null, notes || null]
  );
  res.json({ submissionId: result.insertId });
}

async function addSubmissionImage(req, res) {
  const subId = Number(req.params.id);
  if (!Number.isFinite(subId)) return res.status(400).json({ error: "Invalid submission id." });

  if (!req.file) return res.status(400).json({ error: "Image file is required." });

  const caption = (req.body && req.body.caption) ? String(req.body.caption) : null;

  const pool = getPool();

  const [[sub]] = await pool.query("SELECT id FROM user_submissions WHERE id=?", [subId]);
  if (!sub) return res.status(404).json({ error: "Submission not found." });

  const imageUrl = "/uploads/submissions/" + req.file.filename;

  await pool.query(
    "INSERT INTO submission_images (submission_id, image_url, caption) VALUES (?,?,?)",
    [subId, imageUrl, caption]
  );

  res.json({ ok: true, imageUrl });
}

module.exports = { createSubmission, addSubmissionImage };
