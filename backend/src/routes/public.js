
const express = require("express");
const router = express.Router();

const { getRootQuestion, getQuestion, answer } = require("../controllers/keyController");
const { getSpecies } = require("../controllers/speciesController");
const { createSubmission, addSubmissionImage } = require("../controllers/submissionController");
const { createUploader } = require("../middleware/upload");

const uploadSubmission = createUploader("submissions");

router.get("/start", getRootQuestion);
router.get("/questions/:id", getQuestion);
router.post("/answer", answer);

router.get("/species/:id", getSpecies);

router.post("/submissions", createSubmission);
router.post("/submissions/:id/images", uploadSubmission.single("image"), addSubmissionImage);

module.exports = router;
