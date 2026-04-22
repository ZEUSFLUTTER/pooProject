-- ============================================================
--  PLATEFORME ÉVÉNEMENTIELLE — Script SQL Complet
--  MySQL 8.0 | Utilisateur : amudev | Base : eventplatform_db
--  Contenu : Schéma + Données de test + Requêtes CRUD
-- ============================================================

-- ============================================================
--  0. SETUP — Créer l'utilisateur et la base de données
-- ============================================================

-- Exécuter en tant que root MySQL
CREATE USER IF NOT EXISTS 'amudev'@'localhost' IDENTIFIED BY 'michel';

CREATE DATABASE IF NOT EXISTS eventplatform_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

GRANT ALL PRIVILEGES ON eventplatform_db.* TO 'amudev'@'localhost';
FLUSH PRIVILEGES;

-- Sélectionner la base de travail
USE eventplatform_db;

-- ============================================================
--  1. SUPPRESSION DES TABLES (ordre inversé pour FK)
-- ============================================================
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS paiements;
DROP TABLE IF EXISTS tickets;
DROP TABLE IF EXISTS type_billets;
DROP TABLE IF EXISTS events;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS user_roles;    -- Table JAAS pour GlassFish
SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================
--  2. CRÉATION DES TABLES
-- ============================================================

-- 2.1 Table USERS
CREATE TABLE users (
    id               BIGINT         NOT NULL AUTO_INCREMENT,
    nom              VARCHAR(80)    NOT NULL,
    prenom           VARCHAR(80)    NOT NULL,
    email            VARCHAR(150)   NOT NULL UNIQUE,
    mot_de_passe     VARCHAR(256)   NOT NULL COMMENT 'SHA-256 + sel',
    sel              VARCHAR(64)    NOT NULL COMMENT 'Sel aléatoire pour le hash',
    role             ENUM('ADMIN','ORGANISATEUR','PARTICIPANT') NOT NULL DEFAULT 'PARTICIPANT',
    date_inscription DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actif            TINYINT(1)     NOT NULL DEFAULT 1,
    telephone        VARCHAR(20),
    avatar_url       VARCHAR(300),
    PRIMARY KEY (id),
    INDEX idx_users_email (email),
    INDEX idx_users_role  (role)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2.2 Table USER_ROLES — Requise par le JDBC Realm de GlassFish (JAAS)
-- GlassFish lit cette table pour attribuer les groupes/rôles
CREATE TABLE user_roles (
    user_email  VARCHAR(150) NOT NULL,
    role_name   VARCHAR(50)  NOT NULL,
    PRIMARY KEY (user_email, role_name),
    FOREIGN KEY (user_email) REFERENCES users(email)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2.3 Table CATEGORIES
CREATE TABLE categories (
    id          INT         NOT NULL AUTO_INCREMENT,
    libelle     VARCHAR(80) NOT NULL UNIQUE,
    description VARCHAR(300),
    icone       VARCHAR(50) COMMENT 'Classe icône Bootstrap/FontAwesome',
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2.4 Table EVENTS
CREATE TABLE events (
    id            BIGINT       NOT NULL AUTO_INCREMENT,
    titre         VARCHAR(200) NOT NULL,
    description   TEXT,
    date_debut    DATETIME     NOT NULL,
    date_fin      DATETIME     NOT NULL,
    lieu          VARCHAR(200) NOT NULL,
    adresse       VARCHAR(300),
    ville         VARCHAR(100),
    capacite_max  INT          NOT NULL DEFAULT 100,
    statut        ENUM('BROUILLON','PUBLIE','ANNULE','TERMINE') NOT NULL DEFAULT 'BROUILLON',
    image_url     VARCHAR(300),
    organisateur_id BIGINT     NOT NULL,
    categorie_id  INT,
    date_creation DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    date_modif    DATETIME     ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    FOREIGN KEY (organisateur_id) REFERENCES users(id) ON DELETE RESTRICT,
    FOREIGN KEY (categorie_id)    REFERENCES categories(id) ON DELETE SET NULL,
    INDEX idx_events_statut      (statut),
    INDEX idx_events_date_debut  (date_debut),
    INDEX idx_events_organisateur(organisateur_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2.5 Table TYPE_BILLETS
CREATE TABLE type_billets (
    id               BIGINT         NOT NULL AUTO_INCREMENT,
    libelle          VARCHAR(100)   NOT NULL,
    description      VARCHAR(300),
    prix             DECIMAL(10,2)  NOT NULL DEFAULT 0.00,
    quantite_totale  INT            NOT NULL,
    places_restantes INT            NOT NULL,
    event_id         BIGINT         NOT NULL,
    actif            TINYINT(1)     NOT NULL DEFAULT 1,
    PRIMARY KEY (id),
    FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE,
    INDEX idx_typebillet_event (event_id),
    CONSTRAINT chk_places CHECK (places_restantes >= 0),
    CONSTRAINT chk_quantite CHECK (quantite_totale >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2.6 Table TICKETS
CREATE TABLE tickets (
    id               BIGINT       NOT NULL AUTO_INCREMENT,
    code_unique      VARCHAR(100) NOT NULL UNIQUE COMMENT 'UUID v4',
    qr_code_data     MEDIUMBLOB   COMMENT 'Image PNG du QR code',
    statut           ENUM('VALIDE','UTILISE','ANNULE') NOT NULL DEFAULT 'VALIDE',
    date_achat       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    date_utilisation DATETIME     COMMENT 'Horodatage du scan à l\'entrée',
    proprietaire_id  BIGINT       NOT NULL,
    type_billet_id   BIGINT       NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (proprietaire_id) REFERENCES users(id) ON DELETE RESTRICT,
    FOREIGN KEY (type_billet_id)  REFERENCES type_billets(id) ON DELETE RESTRICT,
    INDEX idx_tickets_code       (code_unique),
    INDEX idx_tickets_proprietaire(proprietaire_id),
    INDEX idx_tickets_statut     (statut)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2.7 Table PAIEMENTS
CREATE TABLE paiements (
    id               BIGINT          NOT NULL AUTO_INCREMENT,
    reference        VARCHAR(100)    NOT NULL UNIQUE COMMENT 'Référence passerelle de paiement',
    montant          DECIMAL(10,2)   NOT NULL,
    devise           VARCHAR(10)     NOT NULL DEFAULT 'XOF',
    statut           ENUM('EN_ATTENTE','CONFIRME','REMBOURSE','ECHOUE') NOT NULL DEFAULT 'EN_ATTENTE',
    methode          VARCHAR(50)     COMMENT 'MOBILE_MONEY, CARTE, VIREMENT',
    ticket_id        BIGINT          NOT NULL,
    date_paiement    DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP,
    date_confirmation DATETIME,
    PRIMARY KEY (id),
    FOREIGN KEY (ticket_id) REFERENCES tickets(id) ON DELETE RESTRICT,
    INDEX idx_paiements_statut  (statut),
    INDEX idx_paiements_ticket  (ticket_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- ============================================================
--  3. DONNÉES DE TEST — INSERT
-- ============================================================

-- ---- 3.1 Catégories ----
INSERT INTO categories (libelle, description, icone) VALUES
('Concert & Musique',  'Concerts, festivals musicaux, spectacles',       'bi-music-note-beamed'),
('Conférence',         'Conférences professionnelles, séminaires, TED',  'bi-mic-fill'),
('Sport & Fitness',    'Compétitions sportives, marathons, tournois',    'bi-trophy-fill'),
('Formation & Atelier','Ateliers pratiques, workshops, formations',      'bi-journal-code'),
('Culture & Art',      'Expositions, théâtre, cinéma, littérature',      'bi-palette-fill'),
('Gastronomie',        'Dîners-spectacles, festivals culinaires',        'bi-cup-hot-fill');

-- ---- 3.2 Utilisateurs (mot de passe fictif SHA-256 pour les tests) ----
-- Note : en production, le sel + hash sont générés par PasswordHasher.java
-- Mot de passe réel pour tous : "Test1234!"
INSERT INTO users (nom, prenom, email, mot_de_passe, sel, role, actif) VALUES
('Dupont',   'Alice',   'alice.dupont@mail.com',   'b3c4f1a2...SHA256_ALICE',   'sel_alice',   'ADMIN',        1),
('Martin',   'Bernard', 'bmartin@mail.com',        'c4d5e2b3...SHA256_BERNARD', 'sel_bernard', 'ORGANISATEUR', 1),
('Kofi',     'Abena',   'abena.kofi@mail.com',     'd5e6f3c4...SHA256_ABENA',   'sel_abena',   'ORGANISATEUR', 1),
('Mensah',   'Kwame',   'kwame.mensah@mail.com',   'e6f7a4d5...SHA256_KWAME',   'sel_kwame',   'PARTICIPANT',  1),
('Agboton',  'Fatouma', 'fatouma.a@mail.com',      'f7a8b5e6...SHA256_FATOUMA', 'sel_fatouma', 'PARTICIPANT',  1),
('Diallo',   'Ibrahima','ibrahima.d@mail.com',     'a8b9c6f7...SHA256_IBRA',    'sel_ibra',    'PARTICIPANT',  1),
('Nkrumah',  'Grace',   'grace.nkrumah@mail.com',  'b9c0d7a8...SHA256_GRACE',   'sel_grace',   'PARTICIPANT',  1),
('Touré',    'Moussa',  'moussa.toure@mail.com',   'c0d1e8b9...SHA256_MOUSSA',  'sel_moussa',  'ORGANISATEUR', 1);

-- ---- 3.3 Rôles JAAS (table user_roles) ----
INSERT INTO user_roles (user_email, role_name) VALUES
('alice.dupont@mail.com',   'ADMIN'),
('alice.dupont@mail.com',   'ORGANISATEUR'),
('bmartin@mail.com',        'ORGANISATEUR'),
('abena.kofi@mail.com',     'ORGANISATEUR'),
('moussa.toure@mail.com',   'ORGANISATEUR'),
('kwame.mensah@mail.com',   'PARTICIPANT'),
('fatouma.a@mail.com',      'PARTICIPANT'),
('ibrahima.d@mail.com',     'PARTICIPANT'),
('grace.nkrumah@mail.com',  'PARTICIPANT');

-- ---- 3.4 Événements ----
INSERT INTO events (titre, description, date_debut, date_fin, lieu, adresse, ville,
                    capacite_max, statut, organisateur_id, categorie_id) VALUES
('Festival Jazz de Lomé 2025',
 'Le plus grand festival de jazz d\'Afrique de l\'Ouest. 3 scènes, 20 artistes internationaux.',
 '2025-08-15 18:00:00', '2025-08-15 23:59:00',
 'Place de l\'Indépendance', 'Bd du 13 Janvier', 'Lomé',
 500, 'PUBLIE', 2, 1),

('Conférence Tech Africa 2025',
 'Conférence dédiée aux innovations technologiques en Afrique. IA, Blockchain, Fintech.',
 '2025-09-05 08:00:00', '2025-09-05 18:00:00',
 'Hôtel Sarakawa', 'Route d\'Aného', 'Lomé',
 200, 'PUBLIE', 3, 2),

('Marathon de Lomé',
 'Course à pied internationale. Distances : 5km, 10km, 21km, 42km.',
 '2025-10-12 06:00:00', '2025-10-12 14:00:00',
 'Stade Municipal de Lomé', 'Rue des Sports', 'Lomé',
 1000, 'PUBLIE', 8, 3),

('Workshop Développement Web',
 'Atelier pratique : créez votre première application web en Java EE en 1 journée.',
 '2025-07-20 09:00:00', '2025-07-20 17:00:00',
 'Université de Lomé — Salle Informatique B14', 'Campus Universitaire', 'Lomé',
 40, 'PUBLIE', 3, 4),

('Nuit de la Gastronomie Togolaise',
 'Découvrez les saveurs du Togo avec les meilleurs chefs du pays. Dîner 5 services.',
 '2025-08-30 19:00:00', '2025-08-30 23:00:00',
 'Restaurant Le Lagon', 'Bvd de la Marina', 'Lomé',
 80, 'PUBLIE', 2, 6),

('Exposition Artistes Contemporains',
 'Vernissage et exposition de 15 artistes contemporains togolais. Peinture et sculpture.',
 '2025-09-20 10:00:00', '2025-09-27 18:00:00',
 'Galerie d\'Art Moderne de Lomé', 'Rue du Commerce', 'Lomé',
 300, 'BROUILLON', 2, 5);

-- ---- 3.5 Types de billets ----
INSERT INTO type_billets (libelle, description, prix, quantite_totale, places_restantes, event_id) VALUES
-- Festival Jazz (event 1)
('VIP',        'Accès zones VIP, boissons offertes, meet & greet artistes', 25000.00, 50,  48, 1),
('Standard',   'Accès pelouse principale',                                  8000.00,  400, 392, 1),
('Étudiant',   'Tarif réduit sur présentation de la carte étudiante',       5000.00,  50,  45, 1),

-- Conférence Tech Africa (event 2)
('Pass Complet','Accès toutes sessions + déjeuner + documentation',        15000.00, 150, 143, 2),
('Pass Demi-J', 'Accès matin ou après-midi seulement',                     8000.00,  50,  48, 2),

-- Marathon (event 3)
('42 km',      'Marathon complet. Médaille finisher garantie.',             10000.00, 200, 195, 3),
('21 km',      'Semi-marathon',                                             7000.00,  300, 289, 3),
('10 km',      'Course populaire 10 km',                                    5000.00,  300, 276, 3),
('5 km',       'Course fun 5 km. Ouverte à tous.',                          3000.00,  200, 187, 3),

-- Workshop Dev Web (event 4)
('Participant', 'Accès complet avec ordinateur fourni. Repas inclus.',     20000.00, 40,  34, 4),

-- Nuit Gastronomie (event 5)
('Table Solo',  'Place individuelle au dîner',                             35000.00, 60,  57, 5),
('Table Duo',   'Deux places côte à côte',                                 65000.00, 20,  19, 5);

-- ---- 3.6 Tickets (billets achetés avec codes simulés) ----
INSERT INTO tickets (code_unique, statut, date_achat, proprietaire_id, type_billet_id) VALUES
-- Kwame a acheté un billet Jazz VIP
('a1b2c3d4-0001-4aaa-8bbb-000000000001', 'VALIDE',   '2025-06-10 14:23:00', 4, 1),
-- Fatouma a acheté un billet Jazz Standard
('a1b2c3d4-0002-4aaa-8bbb-000000000002', 'VALIDE',   '2025-06-11 09:12:00', 5, 2),
-- Ibrahima a acheté un billet Jazz Étudiant — déjà utilisé (test fraude)
('a1b2c3d4-0003-4aaa-8bbb-000000000003', 'UTILISE',  '2025-06-12 11:00:00', 6, 3),
-- Grace a acheté Pass Complet Conférence
('a1b2c3d4-0004-4aaa-8bbb-000000000004', 'VALIDE',   '2025-06-15 16:44:00', 7, 4),
-- Kwame a aussi acheté Marathon 10km
('a1b2c3d4-0005-4aaa-8bbb-000000000005', 'VALIDE',   '2025-06-18 08:30:00', 4, 8),
-- Fatouma — Workshop Dev Web
('a1b2c3d4-0006-4aaa-8bbb-000000000006', 'VALIDE',   '2025-06-20 10:15:00', 5, 10),
-- Ibrahima — Marathon 21km
('a1b2c3d4-0007-4aaa-8bbb-000000000007', 'VALIDE',   '2025-06-22 14:00:00', 6, 7),
-- Grace — Marathon 5km
('a1b2c3d4-0008-4aaa-8bbb-000000000008', 'ANNULE',   '2025-06-23 09:00:00', 7, 9);

-- ---- 3.7 Paiements ----
INSERT INTO paiements (reference, montant, devise, statut, methode, ticket_id, date_confirmation) VALUES
('PAY-2025-001', 25000.00, 'XOF', 'CONFIRME', 'MOBILE_MONEY', 1, '2025-06-10 14:25:00'),
('PAY-2025-002',  8000.00, 'XOF', 'CONFIRME', 'MOBILE_MONEY', 2, '2025-06-11 09:15:00'),
('PAY-2025-003',  5000.00, 'XOF', 'CONFIRME', 'CARTE',        3, '2025-06-12 11:05:00'),
('PAY-2025-004', 15000.00, 'XOF', 'CONFIRME', 'VIREMENT',     4, '2025-06-15 16:50:00'),
('PAY-2025-005',  5000.00, 'XOF', 'CONFIRME', 'MOBILE_MONEY', 5, '2025-06-18 08:35:00'),
('PAY-2025-006', 20000.00, 'XOF', 'CONFIRME', 'MOBILE_MONEY', 6, '2025-06-20 10:20:00'),
('PAY-2025-007',  7000.00, 'XOF', 'CONFIRME', 'MOBILE_MONEY', 7, '2025-06-22 14:05:00'),
('PAY-2025-008',  3000.00, 'XOF', 'REMBOURSE', 'MOBILE_MONEY', 8, NULL);


-- ============================================================
--  4. REQUÊTES CRUD — LECTURE (SELECT)
-- ============================================================

-- 4.1 Tous les événements publiés (page d'accueil)
SELECT
    e.id, e.titre, e.date_debut, e.lieu, e.ville, e.statut,
    c.libelle   AS categorie,
    u.prenom    AS organisateur_prenom,
    u.nom       AS organisateur_nom,
    (SELECT COALESCE(SUM(tb.quantite_totale - tb.places_restantes), 0)
     FROM type_billets tb WHERE tb.event_id = e.id) AS billets_vendus,
    (SELECT COALESCE(SUM(tb.places_restantes), 0)
     FROM type_billets tb WHERE tb.event_id = e.id) AS places_dispo
FROM events e
JOIN users      u ON u.id = e.organisateur_id
LEFT JOIN categories c ON c.id = e.categorie_id
WHERE e.statut = 'PUBLIE'
ORDER BY e.date_debut ASC;

-- 4.2 Recherche d'événements par mot-clé et/ou catégorie
SELECT e.id, e.titre, e.date_debut, e.lieu, c.libelle AS categorie
FROM events e
LEFT JOIN categories c ON c.id = e.categorie_id
WHERE e.statut = 'PUBLIE'
  AND e.titre LIKE '%Jazz%'          -- Paramètre de recherche
  AND c.libelle = 'Concert & Musique' -- Filtre catégorie (optionnel)
ORDER BY e.date_debut;

-- 4.3 Détail d'un événement avec tous ses types de billets
SELECT
    e.id, e.titre, e.description, e.date_debut, e.date_fin,
    e.lieu, e.adresse, e.ville, e.capacite_max,
    tb.id           AS type_id,
    tb.libelle      AS type_libelle,
    tb.prix,
    tb.places_restantes,
    tb.quantite_totale
FROM events e
JOIN type_billets tb ON tb.event_id = e.id AND tb.actif = 1
WHERE e.id = 1
ORDER BY tb.prix ASC;

-- 4.4 Billets d'un participant (espace personnel)
SELECT
    t.id, t.code_unique, t.statut, t.date_achat,
    tb.libelle      AS type_billet,
    tb.prix,
    e.titre         AS evenement,
    e.date_debut,
    e.lieu
FROM tickets t
JOIN type_billets tb ON tb.id = t.type_billet_id
JOIN events      e  ON e.id  = tb.event_id
WHERE t.proprietaire_id = 4   -- Paramètre : userId
ORDER BY t.date_achat DESC;

-- 4.5 Tableau de bord organisateur — statistiques d'un événement
SELECT
    e.titre,
    COUNT(t.id)                                     AS total_billets_vendus,
    COUNT(CASE WHEN t.statut = 'VALIDE'  THEN 1 END) AS billets_valides,
    COUNT(CASE WHEN t.statut = 'UTILISE' THEN 1 END) AS billets_utilises,
    COUNT(CASE WHEN t.statut = 'ANNULE'  THEN 1 END) AS billets_annules,
    COALESCE(SUM(p.montant) FILTER (WHERE p.statut = 'CONFIRME'), 0) AS revenus_total
FROM events e
LEFT JOIN type_billets tb ON tb.event_id = e.id
LEFT JOIN tickets      t  ON t.type_billet_id = tb.id
LEFT JOIN paiements    p  ON p.ticket_id = t.id
WHERE e.organisateur_id = 2   -- Paramètre : organisateurId
GROUP BY e.id, e.titre
ORDER BY revenus_total DESC;

-- Note : Si FILTER n'est pas supporté (MySQL < 8.0.1), utiliser :
SELECT
    e.titre,
    COUNT(t.id) AS total_billets_vendus,
    SUM(CASE WHEN p.statut='CONFIRME' THEN p.montant ELSE 0 END) AS revenus_total
FROM events e
LEFT JOIN type_billets tb ON tb.event_id = e.id
LEFT JOIN tickets      t  ON t.type_billet_id = tb.id
LEFT JOIN paiements    p  ON p.ticket_id = t.id
WHERE e.organisateur_id = 2
GROUP BY e.id, e.titre;

-- 4.6 Validation d'un QR code (appelé par l'API REST)
SELECT
    t.id, t.code_unique, t.statut, t.date_utilisation,
    u.nom, u.prenom, u.email,
    e.titre AS evenement, e.id AS event_id,
    tb.libelle AS type_billet
FROM tickets t
JOIN users       u  ON u.id  = t.proprietaire_id
JOIN type_billets tb ON tb.id = t.type_billet_id
JOIN events      e  ON e.id  = tb.event_id
WHERE t.code_unique = 'a1b2c3d4-0001-4aaa-8bbb-000000000001'  -- Paramètre : codeUnique
  AND e.id = 1;                                                 -- Paramètre : eventId

-- 4.7 Statistiques globales (Admin)
SELECT
    (SELECT COUNT(*) FROM users WHERE role = 'PARTICIPANT')   AS total_participants,
    (SELECT COUNT(*) FROM users WHERE role = 'ORGANISATEUR')  AS total_organisateurs,
    (SELECT COUNT(*) FROM events WHERE statut = 'PUBLIE')     AS evenements_actifs,
    (SELECT COUNT(*) FROM tickets WHERE statut = 'VALIDE')    AS billets_actifs,
    (SELECT COALESCE(SUM(montant),0) FROM paiements
     WHERE statut = 'CONFIRME')                               AS revenus_plateforme;


-- ============================================================
--  5. REQUÊTES CRUD — CRÉATION (INSERT)
-- ============================================================

-- 5.1 Créer un nouvel utilisateur (appelé par UserService.java)
INSERT INTO users (nom, prenom, email, mot_de_passe, sel, role)
VALUES ('Atchade', 'Sonia', 'sonia.atchade@mail.com',
        'HASH_SHA256_ICI', 'SEL_ALEATOIRE_ICI', 'PARTICIPANT');

-- Synchroniser avec user_roles pour JAAS
INSERT INTO user_roles (user_email, role_name)
VALUES ('sonia.atchade@mail.com', 'PARTICIPANT');

-- 5.2 Créer un événement (appelé par EventService.java)
INSERT INTO events (titre, description, date_debut, date_fin, lieu, adresse, ville,
                    capacite_max, statut, organisateur_id, categorie_id)
VALUES ('Festival Afrobeat Lomé 2025',
        'Un festival célébrant les rythmes afrobeats avec les meilleurs artistes du continent.',
        '2025-11-01 17:00:00', '2025-11-01 23:00:00',
        'Stade de Kégué', 'Route de Kégué', 'Lomé',
        3000, 'BROUILLON', 2, 1);

-- 5.3 Ajouter des types de billets à un événement
INSERT INTO type_billets (libelle, prix, quantite_totale, places_restantes, event_id)
VALUES
    ('VVIP',     50000.00, 100, 100, LAST_INSERT_ID()),
    ('VIP',      25000.00, 500, 500, LAST_INSERT_ID()),
    ('Standard', 10000.00, 2400, 2400, LAST_INSERT_ID());

-- 5.4 Acheter un billet (appelé par TicketService.java — dans une transaction)
-- Étape A : Vérifier et décrémenter le stock
UPDATE type_billets
SET places_restantes = places_restantes - 1
WHERE id = 1 AND places_restantes > 0;  -- Condition atomique anti-double achat

-- Étape B : Créer le ticket si la mise à jour a réussi (ROW_COUNT() > 0)
INSERT INTO tickets (code_unique, statut, date_achat, proprietaire_id, type_billet_id)
VALUES ('NEW-UUID-v4-ICI', 'VALIDE', NOW(), 5, 1);

-- Étape C : Enregistrer le paiement
INSERT INTO paiements (reference, montant, devise, statut, methode, ticket_id)
VALUES ('PAY-2025-NEW', 25000.00, 'XOF', 'EN_ATTENTE', 'MOBILE_MONEY', LAST_INSERT_ID());


-- ============================================================
--  6. REQUÊTES CRUD — MODIFICATION (UPDATE)
-- ============================================================

-- 6.1 Publier un événement
UPDATE events
SET statut = 'PUBLIE', date_modif = NOW()
WHERE id = 6 AND organisateur_id = 2;  -- Vérification de propriété

-- 6.2 Annuler un événement
UPDATE events
SET statut = 'ANNULE', date_modif = NOW()
WHERE id = 6;

-- Annuler tous les billets associés
UPDATE tickets t
JOIN type_billets tb ON tb.id = t.type_billet_id
SET t.statut = 'ANNULE'
WHERE tb.event_id = 6 AND t.statut = 'VALIDE';

-- 6.3 Valider un billet (scan QR à l'entrée — appelé par TicketService.validerBillet)
UPDATE tickets
SET statut = 'UTILISE', date_utilisation = NOW()
WHERE code_unique = 'a1b2c3d4-0001-4aaa-8bbb-000000000001'
  AND statut = 'VALIDE';   -- Condition : seulement si encore VALIDE

-- 6.4 Confirmer un paiement (callback passerelle)
UPDATE paiements
SET statut = 'CONFIRME', date_confirmation = NOW()
WHERE reference = 'PAY-2025-NEW';

-- 6.5 Mettre à jour le profil d'un utilisateur
UPDATE users
SET nom = 'Dupont-Martin', telephone = '+228 90 12 34 56'
WHERE id = 4;

-- 6.6 Désactiver un utilisateur (Admin)
UPDATE users SET actif = 0 WHERE id = 6;
UPDATE user_roles SET role_name = 'SUSPENDU' WHERE user_email = 'ibrahima.d@mail.com';

-- 6.7 Modifier les informations d'un événement (avant publication)
UPDATE events
SET titre        = 'Festival Jazz de Lomé — Édition Spéciale 2025',
    capacite_max = 600,
    description  = 'Édition spéciale 20e anniversaire du festival.',
    date_modif   = NOW()
WHERE id = 1 AND statut = 'BROUILLON';

-- 6.8 Rembourser un paiement
UPDATE paiements SET statut = 'REMBOURSE' WHERE reference = 'PAY-2025-008';


-- ============================================================
--  7. REQUÊTES CRUD — SUPPRESSION (DELETE)
-- ============================================================

-- 7.1 Supprimer un événement brouillon (pas encore publié)
DELETE FROM events
WHERE id = 6 AND statut = 'BROUILLON' AND organisateur_id = 2;

-- 7.2 Supprimer un type de billet (désactivation logique recommandée)
-- Suppression physique (si aucun ticket vendu)
DELETE FROM type_billets
WHERE id = 12 AND places_restantes = quantite_totale;  -- Aucune vente

-- Désactivation logique (préférable en production)
UPDATE type_billets SET actif = 0 WHERE id = 12;

-- 7.3 Annuler (supprimer) un ticket non encore payé
DELETE FROM tickets
WHERE id = 8 AND statut = 'VALIDE'
  AND id NOT IN (SELECT ticket_id FROM paiements WHERE statut = 'CONFIRME');

-- 7.4 Supprimer un compte utilisateur (RGPD — droit à l'oubli)
-- Anonymiser plutôt que supprimer (respecte l'intégrité référentielle)
UPDATE users
SET nom = 'Anonyme', prenom = 'Utilisateur',
    email = CONCAT('deleted_', id, '@anonyme.com'),
    telephone = NULL, avatar_url = NULL, actif = 0
WHERE id = 9;

-- Mettre à jour user_roles
DELETE FROM user_roles WHERE user_email = 'grace.nkrumah@mail.com';


-- ============================================================
--  8. VUES UTILES (facultatif — simplifient les requêtes JPA)
-- ============================================================

-- 8.1 Vue : événements avec statistiques rapides
CREATE OR REPLACE VIEW v_events_stats AS
SELECT
    e.id, e.titre, e.date_debut, e.statut, e.ville,
    u.nom AS organisateur,
    COALESCE(SUM(tb.quantite_totale - tb.places_restantes), 0) AS billets_vendus,
    COALESCE(SUM(tb.places_restantes), 0)                      AS places_dispo,
    COALESCE(SUM(p.montant), 0)                                AS revenus
FROM events e
JOIN users u ON u.id = e.organisateur_id
LEFT JOIN type_billets tb ON tb.event_id = e.id
LEFT JOIN tickets t       ON t.type_billet_id = tb.id
LEFT JOIN paiements p     ON p.ticket_id = t.id AND p.statut = 'CONFIRME'
GROUP BY e.id, e.titre, e.date_debut, e.statut, e.ville, u.nom;

-- 8.2 Vue : tickets avec toutes les infos d'affichage
CREATE OR REPLACE VIEW v_tickets_details AS
SELECT
    t.id, t.code_unique, t.statut, t.date_achat, t.date_utilisation,
    u.nom, u.prenom, u.email,
    tb.libelle AS type_billet, tb.prix,
    e.titre AS evenement, e.date_debut, e.lieu, e.ville
FROM tickets t
JOIN users        u  ON u.id  = t.proprietaire_id
JOIN type_billets tb ON tb.id = t.type_billet_id
JOIN events       e  ON e.id  = tb.event_id;


-- ============================================================
--  9. CONFIGURATION JDBC REALM GLASSFISH
--     (référence pour Admin Console — port 4848)
-- ============================================================
-- Dans GlassFish Admin Console :
-- Configs > server-config > Security > Realms > New
--   Realm Name    : eventplatformRealm
--   Class Name    : com.sun.enterprise.security.auth.realm.jdbc.JDBCRealm
--
-- Properties :
--   jaas-context     : jdbcRealm
--   datasource-jndi  : jdbc/eventplatformDS
--   user-table       : users
--   user-name-column : email
--   password-column  : mot_de_passe
--   group-table      : user_roles
--   group-name-column: role_name
--   group-table-user-name-column : user_email
--   digest-algorithm : SHA-256
--   encoding         : Hex
--   charset          : UTF-8

-- ============================================================
--  FIN DU SCRIPT SQL
-- ============================================================
SELECT 'Script SQL exécuté avec succès !' AS message;
