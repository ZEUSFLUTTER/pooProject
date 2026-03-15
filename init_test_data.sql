-- =============================================================================
-- SCRIPT D'INITIALISATION DES DONNEES DE TEST
-- Plateforme Evenementielle - GLSI3 2026
--
-- A EXECUTER UNE SEULE FOIS après le premier déploiement sur GlassFish.
-- JPA crée les tables automatiquement au démarrage (schema-generation=create).
-- Ce script insère ensuite les données de test.
--
-- Base de données : poo_a (définie dans glassfish-resources.xml)
-- =============================================================================

USE
    poo_a;

-- Nettoyage pour repartir de zéro si besoin
SET
    FOREIGN_KEY_CHECKS = 0;
DELETE
FROM billet;
DELETE
FROM evenement;
DELETE
FROM gerant;
DELETE
FROM organisateur;
DELETE
FROM client;
DELETE
FROM personne;
SET
    FOREIGN_KEY_CHECKS = 1;
ALTER TABLE personne
    AUTO_INCREMENT = 1;

-- =============================================================================
-- GERANT  |  mot de passe : admin123
--
-- DTYPE   : discriminateur JPA obligatoire (InheritanceType.JOINED)
-- password_hash : stocké sur personne (champ commun à tous les types)
-- =============================================================================
INSERT INTO personne (id, DTYPE, firstname, lastname, email, telephone, password_hash)
VALUES (1, 'Gerant', 'Admin', 'Gerant', 'admin@plateforme.com', '00228-90000001',
        '240BE518FABD2724DDB6F04EEB1DA5967448D7E831C08C8FA822809F74C720A9');

INSERT INTO gerant (id)
VALUES (1);

-- =============================================================================
-- ORGANISATEUR  |  mot de passe : orga123
-- =============================================================================
INSERT INTO personne (id, DTYPE, firstname, lastname, email, telephone, password_hash)
VALUES (2, 'Organisateur', 'Jean', 'Organisateur', 'jean.orga@plateforme.com', '00228-90000002',
        '914BC19989C5F5A646D67D8F4F1C92AFA33AC116D0814103662DC0C33E347C1A');

INSERT INTO organisateur (id)
VALUES (2);

-- =============================================================================
-- CLIENT  |  mot de passe : client123
-- =============================================================================
INSERT INTO personne (id, DTYPE, firstname, lastname, email, telephone, password_hash)
VALUES (3, 'Client', 'Marie', 'Client', 'marie.client@plateforme.com', '00228-90000003',
        '186474C1F2C2F735A54C2CF82EE8E87F2A5CD30940E280029363FECEDFC5328C');

INSERT INTO client (id)
VALUES (3);

-- =============================================================================
-- VERIFICATION
-- =============================================================================
SELECT p.id,
       p.DTYPE,
       p.firstname,
       p.lastname,
       p.email,
       CASE WHEN p.password_hash IS NOT NULL THEN 'OUI' ELSE 'NON' END AS a_un_mdp
FROM personne p
ORDER BY p.id;