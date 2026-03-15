-- =============================================================================
-- SCRIPT DE MIGRATION + INITIALISATION
-- Plateforme Evenementielle - GLSI3 2026
--
-- IMPORTANT : Ce script efface et recrée les données car on passe de
-- InheritanceType.JOINED à InheritanceType.SINGLE_TABLE.
--
-- Avec SINGLE_TABLE, toutes les personnes sont dans une seule table "personne".
-- Les tables "gerant", "organisateur", "client" séparées n'existent plus.
-- JPA les supprimera au prochain redéploiement (schema-generation=create
-- ne supprime pas les anciennes tables — tu peux les supprimer manuellement).
-- =============================================================================

USE poo_a;

-- Nettoyage complet
SET FOREIGN_KEY_CHECKS = 0;
DELETE
FROM billet;
DELETE
FROM evenement;
DELETE
FROM personne;
SET FOREIGN_KEY_CHECKS = 1;
ALTER TABLE personne
    AUTO_INCREMENT = 1;

-- =============================================================================
-- Avec SINGLE_TABLE, tout est dans personne.
-- La colonne DTYPE distingue Gerant / Organisateur / Client.
-- =============================================================================

-- GERANT | mot de passe : admin123
INSERT INTO personne (DTYPE, firstname, lastname, email, telephone, password_hash)
VALUES ('Gerant', 'Admin', 'Gerant', 'admin@plateforme.com', '00228-90000001',
        '240BE518FABD2724DDB6F04EEB1DA5967448D7E831C08C8FA822809F74C720A9');

-- ORGANISATEUR | mot de passe : orga123
INSERT INTO personne (DTYPE, firstname, lastname, email, telephone, password_hash)
VALUES ('Organisateur', 'Jean', 'Organisateur', 'jean.orga@plateforme.com', '00228-90000002',
        '914BC19989C5F5A646D67D8F4F1C92AFA33AC116D0814103662DC0C33E347C1A');

-- CLIENT | mot de passe : client123
INSERT INTO personne (DTYPE, firstname, lastname, email, telephone, password_hash)
VALUES ('Client', 'Marie', 'Client', 'marie.client@plateforme.com', '00228-90000003',
        '186474C1F2C2F735A54C2CF82EE8E87F2A5CD30940E280029363FECEDFC5328C');

-- Verification
SELECT id, DTYPE, firstname, lastname, email
FROM personne
ORDER BY id;

