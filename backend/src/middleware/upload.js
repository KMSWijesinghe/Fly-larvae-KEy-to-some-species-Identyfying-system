
const path = require("path");
const fs = require("fs");
const multer = require("multer");

/**
 * Creates a multer uploader for a fixed subfolder under /uploads.
 * subfolder: "questions" | "choices" | "species" | "submissions"
 */
function createUploader(subfolder) {
  const uploadsRoot = path.join(__dirname, "..", "..", "uploads");
  const dest = path.join(uploadsRoot, subfolder);

  if (!fs.existsSync(dest)) fs.mkdirSync(dest, { recursive: true });

  const storage = multer.diskStorage({
    destination: (req, file, cb) => cb(null, dest),
    filename: (req, file, cb) => {
      const safe = file.originalname.replace(/[^\w.\-]+/g, "_");
      const unique = Date.now() + "_" + Math.round(Math.random() * 1e9);
      cb(null, unique + "_" + safe);
    },
  });

  const fileFilter = (req, file, cb) => {
    const ok = ["image/jpeg", "image/png", "image/webp", "image/gif"].includes(file.mimetype);
    if (!ok) return cb(new Error("Only image files are allowed (jpg/png/webp/gif)."));
    cb(null, true);
  };

  return multer({
    storage,
    fileFilter,
    limits: { fileSize: 12 * 1024 * 1024 }, // 12MB
  });
}

module.exports = { createUploader };
