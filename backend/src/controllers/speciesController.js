
const { getPool } = require("../db");

async function getSpecies(req, res) {
  const sid = Number(req.params.id);
  if (!Number.isFinite(sid)) return res.status(400).json({ error: "Invalid species id." });

  const pool = getPool();

  const [[sp]] = await pool.query(
    "SELECT id, scientific_name, common_name, description FROM species WHERE id=?",
    [sid]
  );
  if (!sp) return res.status(404).json({ error: "Species not found." });

  const [imgs] = await pool.query(
    "SELECT id, image_url, caption FROM species_images WHERE species_id=? ORDER BY id ASC",
    [sid]
  );

  res.json({
    species: {
      id: sp.id,
      scientificName: sp.scientific_name,
      commonName: sp.common_name,
      description: sp.description,
      images: imgs.map(i => ({ id: i.id, imageUrl: i.image_url, caption: i.caption })),
    }
  });
}

module.exports = { getSpecies };
