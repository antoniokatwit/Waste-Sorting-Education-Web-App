-- Sort It Right — Waste Sorting Database
-- COF Center for Sustainability & the Environment
-- Wentworth Institute of Technology, 2026

CREATE TABLE IF NOT EXISTS categories (
    id   INTEGER PRIMARY KEY AUTOINCREMENT,
    slug TEXT    NOT NULL UNIQUE,
    name TEXT    NOT NULL,
    icon TEXT    NOT NULL,
    color_bg   TEXT NOT NULL,
    color_text TEXT NOT NULL,
    color_border TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS items (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    name        TEXT    NOT NULL,
    icon        TEXT    NOT NULL,
    category    TEXT    NOT NULL REFERENCES categories(slug),
    tip         TEXT    NOT NULL,
    campus_note TEXT
);

-- ── CATEGORIES ──────────────────────────────────────────────
INSERT OR IGNORE INTO categories (slug, name, icon, color_bg, color_text, color_border) VALUES
    ('recycle', 'Recycling', '♻️', '#e8f5e3', '#1e4d1a', '#4caf50'),
    ('compost',  'Compost',   '🌱', '#fff3d6', '#7a4800', '#f5a623'),
    ('landfill', 'Landfill',  '🗑️', '#f0f0ed', '#374151', '#9ca3af'),
    ('hazard',   'Hazardous', '⚠️', '#ffeaea', '#7a1010', '#e05252');

-- ── ITEMS ────────────────────────────────────────────────────
INSERT OR IGNORE INTO items (name, icon, category, tip, campus_note) VALUES
    ('Cardboard box',          '📦', 'recycle',  'Break it flat and keep it dry. Wet cardboard goes to compost.',                           'Flatten boxes near the Ruggles Ave loading dock bins.'),
    ('Glass bottle or jar',    '🍾', 'recycle',  'Rinse it out. Lids can usually stay on.',                                                 NULL),
    ('Aluminum can',           '🥫', 'recycle',  'One of the most valuable recyclables — always recycle aluminum.',                         NULL),
    ('Plastic bottle (#1/#2)', '🧴', 'recycle',  'Empty and rinse. Leave the cap on.',                                                      NULL),
    ('Newspaper',              '📰', 'recycle',  'Keep dry — wet newspaper goes to compost instead.',                                        NULL),
    ('Yogurt container',       '🥛', 'recycle',  'Rinse clean. Check the recycling number on the bottom.',                                   NULL),
    ('Steel / tin can',        '🥫', 'recycle',  'Rinse and recycle. No need to remove the label.',                                         NULL),
    ('Paper bag',              '🛍️', 'recycle',  'Dry only. Handles can stay on.',                                                          NULL),
    ('Clean tin foil',         '✨', 'recycle',  'Ball it up so it does not get lost in sorting machinery.',                                 NULL),
    ('Aerosol can (empty)',    '🫙', 'recycle',  'Make sure it is completely empty before recycling.',                                       NULL),
    ('Cardboard egg carton',   '🥚', 'recycle',  'Recyclable when clean and dry — compost if soiled.',                                      NULL),

    ('Coffee grounds',         '☕', 'compost',  'Coffee grounds and the paper filter both go in compost.',                                  'Kennedy Café compost bins accept coffee grounds.'),
    ('Fruit scraps',           '🍎', 'compost',  'All fruit scraps are perfect compost material.',                                          NULL),
    ('Banana peel',            '🍌', 'compost',  'Perfect compost material — full of potassium.',                                            NULL),
    ('Veggie scraps',          '🥦', 'compost',  'All vegetable scraps are ideal compost material.',                                        NULL),
    ('Apple core',             '🍏', 'compost',  'All food scraps belong in compost. Rich in nitrogen.',                                    NULL),
    ('Shredded paper',         '📄', 'compost',  'Too small for recycling sorters — they fall through the screens.',                        NULL),
    ('Wet / soiled cardboard', '📦', 'compost',  'Once wet or soiled, compost is better than recycling.',                                   NULL),
    ('Egg shells',             '🥚', 'compost',  'Great for compost — adds calcium to the soil.',                                           NULL),
    ('Paper napkins / towels', '🧻', 'compost',  'Soiled paper products cannot be recycled — compost them instead.',                        NULL),

    ('Pizza box (greasy)',     '🍕', 'landfill', 'Grease soaks into fibers and contaminates whole batches of recycling.',                   'One of the most commonly mis-sorted items at Kennedy Café.'),
    ('Plastic bag',            '🛍️', 'landfill', 'Never in curbside bin — jams sorting machinery. Check for store drop-off.',              'Returned to Stop & Shop film-plastic drop-off.'),
    ('Styrofoam cup',          '🧊', 'landfill', 'Not accepted in most recycling programs. Takes centuries to break down.',                  NULL),
    ('Paper coffee cup',       '🥤', 'landfill', 'The plastic lining inside prevents recycling or composting.',                             'Most campus café cups have this lining — always landfill.'),
    ('Plastic straw',          '🥤', 'landfill', 'Too small for sorting machinery — falls through the screens.',                            NULL),
    ('Bubble wrap',            '📦', 'landfill', 'Soft plastic — not curbside recyclable. Check for store drop-off programs.',              NULL),
    ('Wax paper',              '📄', 'landfill', 'Wax coating prevents both recycling and composting.',                                      NULL),
    ('Chip bag',               '🍟', 'landfill', 'Multi-layer metallic film cannot be separated for recycling.',                            NULL),
    ('Prescription bottle',    '💊', 'landfill', 'Remove labels. Check local take-back programs for medications.',                          NULL),
    ('Juice box / Tetra Pak',  '🧃', 'landfill', 'Multi-layer packaging is very hard to recycle in most facilities.',                       NULL),
    ('Broken wine glass',      '🍷', 'landfill', 'Different glass than bottles — can injure sorting workers. Wrap and landfill.',           NULL),
    ('Foam egg carton',        '🥚', 'landfill', 'Foam is not accepted in recycling programs.',                                              NULL),
    ('Dirty tin foil',         '✨', 'landfill', 'Food residue contaminates recycling — landfill if it cannot be cleaned.',                 NULL),
    ('Plastic cutlery',        '🍴', 'landfill', 'Too small and lightweight for sorting machinery.',                                        NULL),

    ('AA / AAA Battery',       '🔋', 'hazard',   'Contains heavy metals. Drop off at hardware stores or campus collection bins.',           'Collection bin near the Wentworth Facilities office.'),
    ('Old phone / laptop',     '📱', 'hazard',   'E-waste contains heavy metals — e-waste drop-off only, never trash.',                    'Bring to Wentworth IT drop-off or Best Buy e-waste.'),
    ('CFL light bulb',         '💡', 'hazard',   'Contains mercury — handle with care. Special drop-off required.',                        NULL),
    ('Used cooking oil',       '🍳', 'hazard',   'Never pour down the drain. Collect for special campus drop-off.',                        NULL),
    ('Paint can',              '🪣', 'hazard',   'Hazardous waste collection only. Check campus drop-off events.',                         NULL),
    ('Aerosol can (partial)',   '🫙', 'hazard',   'Partially full aerosol cans are pressurized hazardous waste.',                           NULL),
    ('Cleaning chemicals',     '🧴', 'hazard',   'Never pour down drains. Check the label — most need special disposal.',                  NULL);
