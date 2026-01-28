
/* Seed data for Fly Larvae Key (from PDF key provided).
   This is a working starter dataset. You can edit/add via admin.html later.
*/

SET FOREIGN_KEY_CHECKS=0;
TRUNCATE TABLE submission_images;
TRUNCATE TABLE user_submissions;
TRUNCATE TABLE species_images;
TRUNCATE TABLE routes;
TRUNCATE TABLE choice_images;
TRUNCATE TABLE choices;
TRUNCATE TABLE question_images;
TRUNCATE TABLE questions;
TRUNCATE TABLE species;
SET FOREIGN_KEY_CHECKS=1;

/* Species */
INSERT INTO species (scientific_name, common_name) VALUES
('Hermetia illucens', 'Soldier fly'),
('Psychoda spp. & allies', 'Filter flies'),
('Fannia scalaris', 'Latrine fly'),
('Fannia canicularis', 'Lesser house fly'),
('Drosophila spp.', 'Vinegar flies'),
('Piophila casei', 'Cheese skipper'),
('Eristalis tenax', 'Rat-tailed maggot'),
('Ophyra spp.', 'Dump fly'),
('Calliphora vicina', 'Blue bottle fly'),
('Cynomopsis cadaverina', 'Blue bottle fly'),
('Phaenicia caeruleiviridis', 'Green bottle fly'),
('Phaenicia sericata', 'Green bottle fly'),
('Phaenicia cuprina', 'Bronze bottle fly'),
('Sarcophaga clitellivora or S. bullata', 'Flesh fly'),
('Sarcophaga haemorrhoidalis', 'Flesh fly'),
('Wohlfahrtia opaca', 'Flesh fly'),
('Wohlfahrtia vigil', 'Flesh fly'),
('Phormia regina', 'Black blow fly'),
('Cochliomyia hominivorax', 'Primary screwworm'),
('Cochliomyia macellaria', 'Secondary screwworm'),
('Musca domestica', 'House fly'),
('Haematobia irritans', 'Horn fly'),
('Stomoxys calcitrans', 'Stable fly'),
('Musca autumnalis', 'Face fly'),
('Muscina spp.', 'False stable fly'),
('Dermatobia spp.', 'Human bot fly'),
('Gasterophilus spp.', 'Horse bot fly'),
('Cuterebra spp.', 'Rabbit and rodent bot fly'),
('Oestrus ovis', 'Sheep bot fly'),
('Hypoderma bovis', 'Northern cattle grub'),
('Hypoderma lineatum', 'Cattle grub');

-- Helper: get species IDs quickly by scientific name
-- (We'll use subqueries in routes inserts below.)

/* Questions (Q1 is root) */
INSERT INTO questions (code, title, prompt, where_to_look, what_to_look_for, is_root) VALUES
('Q1', 'Head capsule', 'Does the larva have a hard, distinct head capsule?', 'Look at the front (head end).', 'A clearly defined hard/dark head plate vs a soft tapered front.', 1),
('Q2', 'Body type with hard head', 'Which description matches best?', 'Look at the whole body and the rear end.', 'Flattened body vs cylindrical with a rear air-tube.', 0),
('Q3', 'Long lateral processes', 'Does each segment have long spine-like side processes?', 'Look along the sides of body segments.', 'Obvious long lateral/dorsal processes (spikes) vs smooth body.', 0),
('Q4', 'Process branching', 'Are the long processes branched/feathery or simple spines?', 'Examine side processes under magnification.', 'Feathery/branched vs unbranched spikes.', 0),
('Q5', 'Spiracles on pegs', 'Are the posterior spiracles raised on peg-like tubercles or cones?', 'Look at the rear end.', 'Spiracles on short posts/cones vs not on pegs.', 0),
('Q6', 'Tubercles length', 'Are the spiracles on long tubercles or short cones (with finger-like processes)?', 'Look at the rear end.', 'Long posts vs short cones; last segment finger-like projections for Piophila.', 0),
('Q7', 'Rat-tail', 'Is the rear end extended into a long tail-like breathing tube?', 'Look at the rear end.', 'A distinct long siphon (“tail”).', 0),
('Q8', 'Three slits', 'Do the posterior spiracles show a ring (peritreme) with three distinct slits?', 'Look at the rear spiracles under magnification.', 'A rim/ring around the spiracular plate with 3 slits.', 0),
('Q9', 'Slit shape', 'Are the three slits mostly straight or strongly wavy (sinuous)?', 'Look at the 3 slits in the posterior spiracles.', 'Straight lines vs S-shaped/wavy.', 0),
('Q10', 'Cephaloskeleton arms', 'Are dorsal and ventral arms of the cephaloskeleton almost equal?', 'Mouth-skeleton (advanced) or use as a confirmatory step.', 'Arms equal vs dorsal longer.', 0),
('Q11', 'Peritreme ring', 'Is the peritreme a complete closed ring around the spiracles?', 'Rear spiracles.', 'Complete closed ring vs incomplete (gap).', 0),
('Q12', 'Sclerotization', 'Is the spiracular plate/button heavily darkened AND is an accessory oral sclerite present?', 'Rear spiracles and mouth-skeleton (advanced).', 'Heavily sclerotized plate/button + accessory oral sclerite.', 0),
('Q13', 'Mandibular tooth length', 'Is the mandibular tooth longer than the basal width, or about equal?', 'Mouth-skeleton (advanced).', 'Tooth longer vs equal to basal width.', 0),
('Q14', 'Peritreme projections', 'Is the peritreme thick with inward projections toward the slits, or thin with little/no projections?', 'Rear spiracles.', 'Inward projections vs thin rim.', 0),
('Q15', 'Prothoracic spiracle count', 'Does at least one prothoracic spiracle have 8 or more openings, or 6 or fewer?', 'Prothoracic spiracle near the front.', 'Count openings on the prothoracic spiracle.', 0),
('Q16', 'Slits point to opening', 'Do the spiracular slits point toward the opening/gap in the peritreme?', 'Rear spiracles.', 'Direction of slits relative to the peritreme opening.', 0),
('Q17', 'Size Sarcophaga', 'Is the larva about 20 mm long or about 10 mm long?', 'Measure length.', 'Large (~20mm) vs smaller (~10mm).', 0),
('Q18', 'Prothoracic openings 9 vs 10+', 'Does at least one prothoracic spiracle have 9 or fewer openings, or 10 or more?', 'Prothoracic spiracle near the front.', 'Count openings (approx ok).', 0),
('Q19', 'Wohlfahrtia tooth', 'Is the mandibular tooth longer than basal width, or about equal?', 'Mouth-skeleton (advanced).', 'Tooth longer vs equal.', 0),
('Q20', 'Button and swellings', 'Is the button present AND are slit walls without lateral swellings?', 'Rear spiracles.', 'Button visible and slit walls smooth vs button absent/indistinct with swellings.', 0),
('Q21', 'Tracheal pigmentation', 'Are the tracheal trunks pigmented (dark) or not pigmented?', 'Look through the body under strong light.', 'Tracheal trunks dark vs clear.', 0),
('Q22', 'Peritreme thickness', 'Is the peritreme thick or thin?', 'Rear spiracle rim.', 'Thick/bold vs thin/delicate.', 0),
('Q23', 'Small vs robust', 'Is the larva small/slender (<13mm) or large/robust (>15mm) with stout spines?', 'Whole body.', 'Size + stout spines for robust larvae.', 0),
('Q24', 'Button central', 'Is the spiracular button centrally located?', 'Rear spiracles.', 'Button centered vs off-center.', 0),
('Q25', 'Wavy slits', 'Are the spiracular slits strongly wavy (sinuous)?', 'Rear spiracles.', 'Strongly wavy vs not strongly wavy.', 0),
('Q26', 'Bot/grub branch', 'Do the posterior spiracles lack a clear 3-slit pattern?', 'Rear spiracles.', 'No clear 3-slit pattern; bot/grub-like spiracles.', 0),
('Q27', 'Deep cavity', 'Are the spiracular slits straight and sunk deep in a cavity?', 'Rear spiracles.', 'Deep pit/cavity with straight slits.', 0),
('Q28', 'Shallow cavity vs plates', 'Which best matches: curved slits in shallow cavity OR spiracles divided into plates?', 'Rear spiracles.', 'Curved slits/shallow cavity vs multiple plates.', 0),
('Q29', 'Bot pattern button central', 'Is the button centrally located (bot-fly spiracle pattern)?', 'Rear spiracles.', 'Button centered in the bot-fly/grub pattern.', 0),
('Q30', 'Opening toward button', 'Is the opening toward the button narrow or wide?', 'Rear spiracles.', 'Narrow vs wide opening toward button.', 0);

-- Create choices + routes.
-- Utility: create A/B/NotSure for each question; NotSure loops to itself.

-- Q1
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Yes (hard head capsule present)','Use magnification: look for a distinct hard/dark head plate.',1 FROM questions q WHERE q.code='Q1';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','No (no hard head capsule)','If the front is soft and tapered without a hard plate, choose No.',2 FROM questions q WHERE q.code='Q1';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','Check with magnification; compare to reference images.',3 FROM questions q WHERE q.code='Q1';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id, (SELECT id FROM questions WHERE code='Q2'), NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q1' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id, (SELECT id FROM questions WHERE code='Q3'), NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q1' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id, (SELECT id FROM questions WHERE code='Q1'), NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q1' AND c.label='NotSure';

-- Q2
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Flattened body (about 12–20mm)','Flattened looks wide/squashed rather than round.',1 FROM questions q WHERE q.code='Q2';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','Cylindrical body with rear air-tube','Look for a tubular posterior breathing structure.',2 FROM questions q WHERE q.code='Q2';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','Compare flattened vs cylindrical in the photos.',3 FROM questions q WHERE q.code='Q2';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id, NULL, (SELECT id FROM species WHERE scientific_name='Hermetia illucens') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q2' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id, NULL, (SELECT id FROM species WHERE scientific_name='Psychoda spp. & allies') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q2' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id, (SELECT id FROM questions WHERE code='Q2'), NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q2' AND c.label='NotSure';

-- Q3
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Yes, long side processes/spines','If the larva looks very spiky with side projections, choose Yes.',1 FROM questions q WHERE q.code='Q3';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','No, no long side processes','Body smooth or with short spines only.',2 FROM questions q WHERE q.code='Q3';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','Look at the side of each segment; long processes are obvious.',3 FROM questions q WHERE q.code='Q3';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q4'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q3' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q5'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q3' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q3'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q3' AND c.label='NotSure';

-- Q4
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Branched/feathery processes','Feathery looks like tiny fern/feather branches.',1 FROM questions q WHERE q.code='Q4';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','Unbranched spiny processes','Single spikes without branches.',2 FROM questions q WHERE q.code='Q4';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','Zoom in on the processes; branches are clear.',3 FROM questions q WHERE q.code='Q4';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Fannia scalaris') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q4' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Fannia canicularis') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q4' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q4'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q4' AND c.label='NotSure';

-- Q5
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Yes, spiracles on peg-like tubercles/cones','Look for “chimneys” or posts carrying the spiracles.',1 FROM questions q WHERE q.code='Q5';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','No, spiracles not on pegs','Spiracles not raised on obvious pegs.',2 FROM questions q WHERE q.code='Q5';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','If you see short posts/cones at the rear, choose Yes.',3 FROM questions q WHERE q.code='Q5';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q6'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q5' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q7'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q5' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q5'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q5' AND c.label='NotSure';

-- Q6
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Long tubercles (spiracles at ends of long posts)','Long posts are extended and obvious.',1 FROM questions q WHERE q.code='Q6';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','Short cones + finger-like processes on last segment','Short cones; last segment shows small finger-like lobes.',2 FROM questions q WHERE q.code='Q6';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','Compare long posts vs short cones in images.',3 FROM questions q WHERE q.code='Q6';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Drosophila spp.') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q6' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Piophila casei') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q6' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q6'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q6' AND c.label='NotSure';

-- Q7
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Yes, a long tail-like breathing tube is present','The “rat-tail” siphon is very distinct.',1 FROM questions q WHERE q.code='Q7';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','No tail-like tube','Rear may be swollen or tapered but no long tube.',2 FROM questions q WHERE q.code='Q7';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','If there is a long thin extension, choose Yes.',3 FROM questions q WHERE q.code='Q7';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Eristalis tenax') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q7' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q8'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q7' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q7'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q7' AND c.label='NotSure';

-- Q8
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Yes, ring (peritreme) with 3 distinct slits','You can count 3 slits inside the rim.',1 FROM questions q WHERE q.code='Q8';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','No, not a clear 3-slit peritreme','No clear 3-slit pattern.',2 FROM questions q WHERE q.code='Q8';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','Use magnification on rear spiracles; count slits.',3 FROM questions q WHERE q.code='Q8';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q9'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q8' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q23'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q8' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q8'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q8' AND c.label='NotSure';

-- Q9
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Mostly straight slits','Slits look line-like.',1 FROM questions q WHERE q.code='Q9';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','Strongly wavy/sinuous slits','Slits are S-shaped/wavy.',2 FROM questions q WHERE q.code='Q9';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','If slits look clearly wavy, choose wavy; otherwise straight.',3 FROM questions q WHERE q.code='Q9';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q10'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q9' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q22'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q9' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q9'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q9' AND c.label='NotSure';

-- Q22 (House vs Horn)
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Peritreme thick','Rim looks bold/heavy.',1 FROM questions q WHERE q.code='Q22';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','Peritreme thin','Rim looks narrow/delicate.',2 FROM questions q WHERE q.code='Q22';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','Compare rim thickness to reference images.',3 FROM questions q WHERE q.code='Q22';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Musca domestica') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q22' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Haematobia irritans') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q22' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q22'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q22' AND c.label='NotSure';

-- Q10
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Yes, arms almost equal','If mouth-skeleton arms look similar length.',1 FROM questions q WHERE q.code='Q10';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','No, dorsal arm longer','Dorsal arm clearly longer.',2 FROM questions q WHERE q.code='Q10';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','If unsure, choose “No” and continue with lower confidence.',3 FROM questions q WHERE q.code='Q10';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Ophyra spp.') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q10' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q11'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q10' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q10'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q10' AND c.label='NotSure';

-- Q11
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Peritreme complete (closed ring)','Ring fully surrounds the spiracular plate.',1 FROM questions q WHERE q.code='Q11';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','Peritreme incomplete (gap)','Ring does not fully enclose the button.',2 FROM questions q WHERE q.code='Q11';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','If you can see a full circle, choose complete.',3 FROM questions q WHERE q.code='Q11';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q12'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q11' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q16'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q11' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q11'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q11' AND c.label='NotSure';

-- Q12
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Yes, heavily darkened + accessory oral sclerite present','If plate/button looks very dark/heavy and oral sclerite present.',1 FROM questions q WHERE q.code='Q12';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','No, not heavily darkened / no accessory oral sclerite','Plate/button not heavily sclerotized.',2 FROM questions q WHERE q.code='Q12';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','If unsure, choose No and continue.',3 FROM questions q WHERE q.code='Q12';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q13'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q12' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q14'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q12' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q12'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q12' AND c.label='NotSure';

-- Q13
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Tooth longer than basal width','Tooth clearly longer than base is wide.',1 FROM questions q WHERE q.code='Q13';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','Tooth about equal to basal width','Tooth length about same as base width.',2 FROM questions q WHERE q.code='Q13';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','If unsure, use photos or treat as both candidates.',3 FROM questions q WHERE q.code='Q13';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Calliphora vicina') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q13' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Cynomopsis cadaverina') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q13' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q13'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q13' AND c.label='NotSure';

-- Q14
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Thick peritreme with inward projections','Rim has inward-pointing projections toward slits.',1 FROM questions q WHERE q.code='Q14';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','Thin peritreme (no/very slight projections)','Rim thin; projections absent or minimal.',2 FROM questions q WHERE q.code='Q14';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','If you see inward “teeth”, choose thick+projections.',3 FROM questions q WHERE q.code='Q14';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Phaenicia caeruleiviridis') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q14' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q15'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q14' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q14'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q14' AND c.label='NotSure';

-- Q15
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','8 or more openings','Count openings on prothoracic spiracle (approx ok).',1 FROM questions q WHERE q.code='Q15';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','6 or fewer openings','Count openings (approx ok).',2 FROM questions q WHERE q.code='Q15';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','Use a closer photo of the prothoracic spiracle.',3 FROM questions q WHERE q.code='Q15';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Phaenicia sericata') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q15' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Phaenicia cuprina') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q15' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q15'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q15' AND c.label='NotSure';

-- Q16
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','No, slits do NOT point toward the opening','Slits not aimed at the gap in the peritreme.',1 FROM questions q WHERE q.code='Q16';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','Yes, slits point toward the opening','Slits aim toward the peritreme opening.',2 FROM questions q WHERE q.code='Q16';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','Look at the direction of slits relative to the gap.',3 FROM questions q WHERE q.code='Q16';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q17'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q16' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q18'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q16' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q16'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q16' AND c.label='NotSure';

-- Q17
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','About 20mm (very large)','Large flesh fly larva (~20mm).',1 FROM questions q WHERE q.code='Q17';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','About 10mm (smaller)','Smaller flesh fly larva (~10mm).',2 FROM questions q WHERE q.code='Q17';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','Measure length; choose closest.',3 FROM questions q WHERE q.code='Q17';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Sarcophaga clitellivora or S. bullata') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q17' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Sarcophaga haemorrhoidalis') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q17' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q17'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q17' AND c.label='NotSure';

-- Q18
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','9 or fewer openings','Count openings (approx ok).',1 FROM questions q WHERE q.code='Q18';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','10 or more openings','Count openings (approx ok).',2 FROM questions q WHERE q.code='Q18';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','Use a clearer photo; approximate count is acceptable.',3 FROM questions q WHERE q.code='Q18';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q19'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q18' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q20'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q18' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q18'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q18' AND c.label='NotSure';

-- Q19
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Tooth longer than basal width','Tooth clearly longer than base width.',1 FROM questions q WHERE q.code='Q19';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','Tooth about equal to basal width','Tooth length about equal to base width.',2 FROM questions q WHERE q.code='Q19';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','Use mouth-hook photos if available.',3 FROM questions q WHERE q.code='Q19';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Wohlfahrtia opaca') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q19' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Wohlfahrtia vigil') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q19' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q19'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q19' AND c.label='NotSure';

-- Q20
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Yes, button present AND no lateral swellings','Button visible; slit walls smooth.',1 FROM questions q WHERE q.code='Q20';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','No (button absent/indistinct OR swellings present)','Button not clear and slit walls show bulges.',2 FROM questions q WHERE q.code='Q20';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','If you see bulges along slit edges, choose No.',3 FROM questions q WHERE q.code='Q20';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Phormia regina') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q20' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q21'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q20' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q20'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q20' AND c.label='NotSure';

-- Q21
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Tracheal trunks pigmented (dark)','Tracheae look dark.',1 FROM questions q WHERE q.code='Q21';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','Tracheal trunks not pigmented','Tracheae not dark.',2 FROM questions q WHERE q.code='Q21';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','Use strong backlight; if still unclear, choose Not sure.',3 FROM questions q WHERE q.code='Q21';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Cochliomyia hominivorax') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q21' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Cochliomyia macellaria') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q21' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q21'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q21' AND c.label='NotSure';

-- Q23
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Small/slender (<13mm) tapering anteriorly','Small, slender, tapered front.',1 FROM questions q WHERE q.code='Q23';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','Large/robust (>15mm) with stout spines','Large, thick body with very stout spines.',2 FROM questions q WHERE q.code='Q23';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','If very stout spines and robust body, choose large/robust.',3 FROM questions q WHERE q.code='Q23';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q24'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q23' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q26'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q23' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q23'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q23' AND c.label='NotSure';

-- Q24
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Yes, button centrally located','Button appears centered.',1 FROM questions q WHERE q.code='Q24';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','No, button not central','Button off-center.',2 FROM questions q WHERE q.code='Q24';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','If you can’t find the button, choose Not sure.',3 FROM questions q WHERE q.code='Q24';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Stomoxys calcitrans') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q24' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q25'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q24' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q24'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q24' AND c.label='NotSure';

-- Q25
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Yes, strongly wavy slits','Slits clearly S-shaped.',1 FROM questions q WHERE q.code='Q25';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','No, not strongly wavy','Slits not strongly sinuous.',2 FROM questions q WHERE q.code='Q25';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','If uncertain, choose Not sure.',3 FROM questions q WHERE q.code='Q25';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Musca autumnalis') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q25' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Muscina spp.') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q25' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q25'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q25' AND c.label='NotSure';

-- Q26
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Proceed (no clear 3-slit pattern)','Continue to bot/grub identification steps.',1 FROM questions q WHERE q.code='Q26';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','If larva is robust and spiny and no clear 3 slits, proceed.',2 FROM questions q WHERE q.code='Q26';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q27'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q26' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q26'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q26' AND c.label='NotSure';

-- Q27
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Yes, straight slits deep in a cavity','Spiracles sit in a deep pit; slits straight.',1 FROM questions q WHERE q.code='Q27';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','No, not deep straight-slit cavity','Not that pattern.',2 FROM questions q WHERE q.code='Q27';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','If clearly deep pit, choose Yes.',3 FROM questions q WHERE q.code='Q27';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Dermatobia spp.') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q27' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q28'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q27' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q27'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q27' AND c.label='NotSure';

-- Q28
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Curved slits in shallow cavity','Slits curved; cavity shallow.',1 FROM questions q WHERE q.code='Q28';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','Spiracles divided into several plates','Each spiracle looks like multiple plates/segments.',2 FROM questions q WHERE q.code='Q28';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','If you see plate-like segments, choose plates.',3 FROM questions q WHERE q.code='Q28';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Gasterophilus spp.') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q28' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Cuterebra spp.') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q28' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q28'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q28' AND c.label='NotSure';

-- Q29
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Yes, button centrally located','Button centered in pattern.',1 FROM questions q WHERE q.code='Q29';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','No / not sure','Proceed to next check if you are in Hypoderma group.',2 FROM questions q WHERE q.code='Q29';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Oestrus ovis') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q29' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q30'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q29' AND c.label='B';

-- Q30
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'A','Opening toward button narrow','Narrow opening toward button.',1 FROM questions q WHERE q.code='Q30';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'B','Opening toward button wide','Wide opening toward button.',2 FROM questions q WHERE q.code='Q30';
INSERT INTO choices (question_id,label,choice_text,help_text,sort_order)
SELECT q.id,'NotSure','Not sure','If uncertain, upload a close photo for later review.',3 FROM questions q WHERE q.code='Q30';

INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Hypoderma bovis') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q30' AND c.label='A';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,NULL,(SELECT id FROM species WHERE scientific_name='Hypoderma lineatum') FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q30' AND c.label='B';
INSERT INTO routes (choice_id,next_question_id,result_species_id)
SELECT c.id,(SELECT id FROM questions WHERE code='Q30'),NULL FROM choices c JOIN questions q ON q.id=c.question_id WHERE q.code='Q30' AND c.label='NotSure';

-- NOTE: Some questions (Q18-Q21 etc.) are reachable through the straight-slit/incomplete-peritreme branch.
-- This seed is intended as a practical starter; you can add/adjust routes and images via admin UI.
