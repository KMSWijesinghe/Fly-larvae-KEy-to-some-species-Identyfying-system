
const express = require("express");
const router = express.Router();

const { createUploader } = require("../middleware/upload");
const { getPool } = require("../db");
const admin = require("../controllers/adminController");

const uploadQ = createUploader("questions");
const uploadC = createUploader("choices");
const uploadS = createUploader("species");

/* Lists */
router.get("/questions", admin.listQuestions);
router.get("/species", admin.listSpecies);
router.get("/questions/:id/choices", admin.listChoicesForQuestion);

/* Create */
router.post("/species", admin.createSpecies);
router.post("/questions", admin.createQuestion);
router.post("/choices", admin.createChoice);
router.post("/routes", admin.createRoute);

/* Upload images */
router.post("/questions/:id/images", uploadQ.single("image"), async (req, res) => {
  const qid = Number(req.params.id);
  if (!Number.isFinite(qid)) return res.status(400).json({ error: "Invalid question id." });
  if (!req.file) return res.status(400).json({ error: "Image file is required." });

  const caption = req.body && req.body.caption ? String(req.body.caption) : null;
  const imageUrl = "/uploads/questions/" + req.file.filename;

  const pool = getPool();
  await pool.query(
    "INSERT INTO question_images (question_id, image_url, caption) VALUES (?,?,?)",
    [qid, imageUrl, caption]
  );
  res.json({ ok: true, imageUrl });
});

router.post("/choices/:id/images", uploadC.single("image"), async (req, res) => {
  const cid = Number(req.params.id);
  if (!Number.isFinite(cid)) return res.status(400).json({ error: "Invalid choice id." });
  if (!req.file) return res.status(400).json({ error: "Image file is required." });

  const caption = req.body && req.body.caption ? String(req.body.caption) : null;
  const imageUrl = "/uploads/choices/" + req.file.filename;

  const pool = getPool();
  await pool.query(
    "INSERT INTO choice_images (choice_id, image_url, caption) VALUES (?,?,?)",
    [cid, imageUrl, caption]
  );
  res.json({ ok: true, imageUrl });
});

router.post("/species/:id/images", uploadS.single("image"), async (req, res) => {
  const sid = Number(req.params.id);
  if (!Number.isFinite(sid)) return res.status(400).json({ error: "Invalid species id." });
  if (!req.file) return res.status(400).json({ error: "Image file is required." });

  const caption = req.body && req.body.caption ? String(req.body.caption) : null;
  const imageUrl = "/uploads/species/" + req.file.filename;

  const pool = getPool();
  await pool.query(
    "INSERT INTO species_images (species_id, image_url, caption) VALUES (?,?,?)",
    [sid, imageUrl, caption]
  );
  res.json({ ok: true, imageUrl });
});

module.exports = router;
