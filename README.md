# Plateforme Evenementielle — GLSI3 2026

Projet Java EE de gestion d'evenements avec vente de billets en ligne.

---

## Stack technique

| Composant        | Technologie                          |
|------------------|--------------------------------------|
| Serveur          | GlassFish 5.1                        |
| Persistance      | JPA 2.1 / EclipseLink 2.7.4          |
| Interface        | JSF 2.3 (Mojarra) + PrimeFaces 5.3   |
| Base de donnees  | MySQL                                |
| Build            | Apache Ant                           |
| JNDI datasource  | `jdnipooa3306`                       |
| Persistence unit | `pooaPU`                             |

---

## Architecture

```
com.ksoft.parametre
├── entities/         Entites JPA (Personne, Organisateur, Client, Gerant, Evenement, Billet)
├── services/         Interfaces EJB locales
│   └── impl/         Implementations EJB Stateless
├── managedbeans/     Managed Beans JSF (LoginMBean, EvenementMBean, ...)
└── converters/       Convertisseurs JSF (OrganisateurConverter)

com.ksoft.servicegeneric
└── impl/             BaseServiceBean<T, K> — CRUD generique

web/
├── login.xhtml       Page de connexion
├── index.xhtml       Redirection vers login
└── admin/
    ├── evenement.xhtml
    ├── organisateur.xhtml
    └── client.xhtml
```

---

## Modele metier

- **Gerant** : administrateur unique de la plateforme, cree via script SQL
- **Organisateur** : cree et gere ses evenements
- **Client** : achete des billets
- **Evenement** : publie par un organisateur, genere des billets a la publication
- **Billet** : lie a un evenement, achete par un client (relation "Acheter")

Heritage JPA : strategie `SINGLE_TABLE` sur la table `personne` avec colonne discriminante `DTYPE`.

---

## Installation

### Prerequis

- JDK 8+
- GlassFish 5.1
- MySQL 8+
- Apache Ant

### Base de donnees

```sql
CREATE DATABASE poo_a CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

Puis executer le script d'initialisation :

```bash
mysql -u root -p poo_a < init_test_data.sql
```

### Datasource GlassFish

Creer un pool de connexion JDBC MySQL et une ressource JNDI nommee `jdnipooa3306` pointant vers la base `poo_a`.

### Build et deploiement

```bash
ant clean build deploy
```

L'application est accessible sur : `http://localhost:8080/poo_glsi3_b`

---

## Comptes de test

| Role         | Email                        | Mot de passe |
|--------------|------------------------------|--------------|
| Gerant       | admin@plateforme.com         | admin123     |
| Organisateur | jean.orga@plateforme.com     | orga123      |
| Client       | marie.client@plateforme.com  | client123    |

---

## Notes techniques

- Les mots de passe sont hasches en SHA-256 uppercase via `MarketUtils.codeCrypter()`
- `createNativeQuery` est utilise pour les requetes sur l'heritage SINGLE_TABLE (contournement EclipseLink 2.7)
- Pas de `TypedQuery` : compatibilite JPA 1.0 imposee par le `BaseServiceBean` existant
- Context path : `/poo_glsi3_b`