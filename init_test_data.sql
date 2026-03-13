-- =============================================================================
-- SCRIPT D'INITIALISATION DES DONNEES DE TEST
-- Plateforme Evenementielle - GLSI3 2026
--
-- A EXECUTER APRES le premier démarrage de GlassFish.
-- GlassFish/JPA crée les tables automatiquement au démarrage (schema-generation=create).
-- Ce script insère ensuite les données de test.
--
-- Base de données : poo_a (définie dans glassfish-resources.xml)
-- =============================================================================

USE poo_a;

-- =============================================================================
-- NETTOYAGE (optionnel, à utiliser si tu veux repartir de zéro)
-- Décommenter si besoin de réinitialiser les données.
-- =============================================================================
-- SET FOREIGN_KEY_CHECKS = 0;
-- DELETE FROM billet;
-- DELETE FROM evenement;
-- DELETE FROM gerant;
-- DELETE FROM organisateur;
-- DELETE FROM client;
-- DELETE FROM personne;
-- SET FOREIGN_KEY_CHECKS = 1;
-- ALTER TABLE personne AUTO_INCREMENT = 1;


-- =============================================================================
-- 1. TABLE PERSONNE (données communes à tous les types)
--
-- La stratégie JOINED insère d'abord dans personne, puis dans la table du sous-type.
-- On insère manuellement dans le même ordre.
-- =============================================================================

INSERT INTO personne (id, firstname, lastname, email, telephone)
VALUES
    (1, 'Admin',    'Gerant',       'admin@plateforme.com',       '00228-90000001'),
    (2, 'Jean',     'Organisateur', 'jean.orga@plateforme.com',   '00228-90000002'),
    (3, 'Marie',    'Client',       'marie.client@plateforme.com','00228-90000003');


-- =============================================================================
-- 2. TABLE GERANT
--
-- Mot de passe : admin123
-- Hash SHA-256 (via MarketUtils.codeCrypter) :
--   240BE518FABD2724DDB6F04EEB1DA5967448D7E831C08C8FA822809F74C720A9
-- =============================================================================

INSERT INTO gerant (id, password_hash)
VALUES
    (1, '240BE518FABD2724DDB6F04EEB1DA5967448D7E831C08C8FA822809F74C720A9');


-- =============================================================================
-- 3. TABLE ORGANISATEUR
--
-- Pas de champ supplémentaire dans notre modèle actuel,
-- juste la clé étrangère vers personne.
-- =============================================================================

INSERT INTO organisateur (id)
VALUES
    (2);


-- =============================================================================
-- 4. TABLE CLIENT
-- =============================================================================

INSERT INTO client (id)
VALUES
    (3);

UPDATE personne SET DTYPE = 'Gerant' WHERE id = 1;
UPDATE personne SET DTYPE = 'Organisateur' WHERE id = 2;
UPDATE personne SET DTYPE = 'Client' WHERE id = 3;
-- =============================================================================
-- VERIFICATION : affiche les données insérées
-- =============================================================================

SELECT
    p.id,
    p.firstname,
    p.lastname,
    p.email,
    CASE
        WHEN g.id IS NOT NULL THEN 'Gerant'
        WHEN o.id IS NOT NULL THEN 'Organisateur'
        WHEN c.id IS NOT NULL THEN 'Client'
        ELSE 'Inconnu'
        END AS type_utilisateur
FROM personne p
         LEFT JOIN gerant       g ON g.id = p.id
         LEFT JOIN organisateur o ON o.id = p.id
         LEFT JOIN client       c ON c.id = p.id
ORDER BY p.id;