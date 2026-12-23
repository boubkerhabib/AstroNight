
-- ============================================
-- AstroNight - Database Initialization
-- ============================================
CREATE TABLE IF NOT EXISTS utilisateurs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL,
    role ENUM('admin', 'visiteur') NOT NULL DEFAULT 'visiteur',
    est_actif BOOLEAN NOT NULL DEFAULT TRUE,
    date_inscription TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 1. Table des types
CREATE TABLE IF NOT EXISTS types (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Table des tags
CREATE TABLE IF NOT EXISTS tags (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Table des seances
CREATE TABLE IF NOT EXISTS seances (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(150) NOT NULL,
    description TEXT,
    date_seance DATETIME NOT NULL,
    duree INT NOT NULL DEFAULT 60,
    capacite INT NOT NULL,
    prix DECIMAL(8,2) NOT NULL DEFAULT 0,
    niveau VARCHAR(30) NOT NULL DEFAULT 'debutant',
    age_minimum INT NOT NULL DEFAULT 0,
    equipement TEXT,
    type_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_seances_types
        FOREIGN KEY (type_id)
        REFERENCES types(id)
);

-- 4. Table pivot seance_tags
CREATE TABLE IF NOT EXISTS seance_tags (
    seance_id INT NOT NULL,
    tag_id INT NOT NULL,

    PRIMARY KEY (seance_id, tag_id),

    FOREIGN KEY (seance_id)
        REFERENCES seances(id)
        ON DELETE CASCADE,

    FOREIGN KEY (tag_id)
        REFERENCES tags(id)
        ON DELETE CASCADE
);

-- ============================================
-- INSERTION DES TYPES
-- ============================================
INSERT INTO utilisateurs
(nom, email, mot_de_passe, role, est_actif)
VALUES
('Admin', 'admin@astronight.com', 'test123', 'admin', TRUE),
('Boubker', 'boubker@gmail.com', 'test123', 'visiteur', TRUE);

INSERT INTO types (nom, description) VALUES
('Observation', 'Observation astronomique avec télescope.'),
('Atelier', 'Ateliers pratiques pour les participants.'),
('Formation', 'Formation aux techniques astronomiques.');

-- ============================================
-- INSERTION DES TAGS
-- ============================================

INSERT INTO tags (nom) VALUES
('Lune'),
('Planètes'),
('Enfants'),
('Photographie'),
('Constellations');

-- ============================================
-- INSERTION DES SEANCES
-- ============================================

INSERT INTO seances (
    titre,
    description,
    date_seance,
    duree,
    capacite,
    prix,
    niveau,
    age_minimum,
    equipement,
    type_id
) VALUES
(
    'Découverte de la Lune',
    'Observation des cratères au télescope.',
    '2027-01-10 20:00:00',
    60,
    20,
    50.00,
    'debutant',
    6,
    'Télescope',
    1
),
(
    'Initiation à l''astrophotographie',
    'Photographier les planètes avec un reflex.',
    '2027-01-17 21:00:00',
    90,
    10,
    120.00,
    'intermediaire',
    12,
    'Appareil photo reflex',
    2
),
(
    'Soirée enfants : les constellations',
    'Atelier ludique et observation à l''œil nu.',
    '2027-01-24 19:00:00',
    60,
    25,
    30.00,
    'debutant',
    5,
    'Cartes du ciel',
    3
);

-- ============================================
-- ASSOCIATION DES SEANCES AUX TAGS
-- ============================================

INSERT INTO seance_tags (seance_id, tag_id) VALUES
(1, 1),
(1, 2),
(2, 4),
(2, 2),
(3, 3),
(3, 5);
