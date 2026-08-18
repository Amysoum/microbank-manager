# MicroBank Manager

Application web de gestion d'une institution de microfinance, developpee en Java Jakarta EE dans le cadre du module Developpement Web Java - Licence 3 IAGE, Institut Superieur d'Informatique (ISI), Dakar.

Enseignant : M. GAYE Abdoulaye

## Outils et technologies utilises

- **Langage** : Java 17
- **Framework web** : Jakarta EE (Servlets 6.0, JSP, JSTL)
- **Persistance** : JPA / Hibernate 6.4 (EntityManager, transactions)
- **Base de donnees** : PostgreSQL
- **Serveur d'application** : Apache Tomcat 10.1+
- **Gestion de projet / build** : Apache Maven
- **Generation de PDF** : bibliotheque iText 8
- **Frontend** : Bootstrap 5, Bootstrap Icons, CSS personnalise
- **Architecture** : MVC (Model-View-Controller), couche DAO pour l'acces aux donnees
- **Securite** : authentification via HttpSession, protection des pages via un Filter Jakarta EE
- **Versionnement** : Git / GitHub

## Prerequis pour executer le projet

- JDK 17 ou superieur
- Apache Maven 3.9+
- Apache Tomcat 10.1+ (Jakarta EE 10 - ne pas utiliser Tomcat 9 ou anterieur)
- PostgreSQL 14+ (ou version compatible)

## 1. Creation de la base de donnees

Creez une base PostgreSQL nommee microbank :

Ce script cree les 4 tables (users, clients, accounts, operations), leurs index, et insere des donnees de demonstration.

## 2. Configuration de persistence.xml

Le fichier de configuration JPA se trouve dans src/main/resources/META-INF/persistence.xml.

Adaptez les proprietes de connexion a votre environnement PostgreSQL local :

`hibernate.hbm2ddl.auto` est configure sur `update` : Hibernate maintient automatiquement le schema coherent avec les entites.

## 3. Compilation et lancement

### Compiler le projet

Cela genere le fichier target/microbank-manager.war.

### Deployer sur Tomcat

Copiez le fichier .war genere dans le dossier webapps de votre installation Tomcat, puis demarrez le serveur.

### Acceder a l'application

(adaptez le port si votre instance Tomcat utilise un port different du port par defaut 8080)

## 4. Compte de test

| Login   | Mot de passe | Role  |
|---------|---------------|-------|
| admin   | admin123      | ADMIN |
| agent   | agent123      | AGENT |

## 5. Fonctionnalites detaillees

### Authentification et securite
- Connexion par login/mot de passe, session geree via HttpSession
- Filter Jakarta EE (AuthFilter) protegeant toutes les pages necessitant une authentification
- Deux roles distincts : ADMIN et AGENT

### Gestion des clients
- Ajout, modification et suppression de clients
- Recherche par nom, prenom, telephone ou numero de piece
- Liste paginee des clients

### Gestion des comptes bancaires
- Ouverture d'un compte pour un client existant (avec depot initial optionnel), types COURANT ou EPARGNE
- Consultation du detail d'un compte (solde, statut, titulaire)
- Liste paginee de tous les comptes

### Operations bancaires
- Depot sur un compte
- Retrait sur un

## 5. Fonctionnalites detaillees

### Authentification et securite
- Connexion par login/mot de passe, session geree via HttpSession
- Filter Jakarta EE (AuthFilter) protegeant toutes les pages necessitant une authentification
- Deux roles distincts : ADMIN et AGENT

### Gestion des clients
- Ajout, modification et suppression de clients
- Recherche par nom, prenom, telephone ou numero de piece
- Liste paginee des clients

### Gestion des comptes bancaires
- Ouverture d'un compte pour un client existant (avec depot initial optionnel), types COURANT ou EPARGNE
- Consultation du detail d'un compte (solde, statut, titulaire)
- Liste paginee de tous les comptes

### Operations bancaires
- Depot sur un compte
- Retrait sur un compte (avec verification du solde disponible)
- Virement entre deux comptes distincts
- Chaque operation est executee dans une transaction JPA unique : en cas d'erreur (solde insuffisant, compte inactif, etc.), l'ensemble des modifications est annule (rollback automatique)
- Historique des operations d'un compte, filtrable par type, periode et montant, et pagine

### Documents et exports
- Generation d'un releve de compte au format PDF (bibliotheque iText), incluant la liste des operations et les totaux
- Export de l'historique des operations au format CSV (compatible Excel, encodage UTF-8 avec BOM)

### Tableau de bord
- Statistiques en temps reel : nombre total de clients, nombre total de comptes, nombre d'operations effectuees le jour meme, solde total de l'ensemble des comptes
- Acces rapide aux modules Clients, Comptes et Operations

## 6. Structure du projet

## Auteur

Amy Soumare - Licence 3 IAGE, Institut Superieur d'Informatique (ISI), Dakar