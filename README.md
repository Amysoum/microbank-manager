# MicroBank Manager

Application web de gestion d'une institution de microfinance, developpee en Java Jakarta EE (Servlets, JSP, JSTL, JPA/Hibernate) dans le cadre du module Developpement Web Java - Licence 3 IAGE, ISI.

## Prerequis

- JDK 17 ou superieur
- Apache Maven 3.9+
- Apache Tomcat 10.1+ (Jakarta EE 10 - ne pas utiliser Tomcat 9 ou anterieur)
- PostgreSQL 14+ (ou version compatible)

## 1. Creation de la base de donnees

Creez une base PostgreSQL nommee microbank :

psql -U postgres -c "CREATE DATABASE microbank;"

Puis executez le script de creation des tables et des donnees de test, situe a la racine du projet :

psql -U postgres -d microbank -f database.sql

Ce script cree les 4 tables (users, clients, accounts, operations), leurs index, et insere quelques donnees de demonstration (2 utilisateurs, 2 clients, 2 comptes).

## 2. Configuration de persistence.xml

Le fichier de configuration JPA se trouve dans src/main/resources/META-INF/persistence.xml.

Adaptez les proprietes de connexion a votre environnement PostgreSQL local :

jakarta.persistence.jdbc.url = jdbc:postgresql://localhost:5432/microbank
jakarta.persistence.jdbc.user = postgres
jakarta.persistence.jdbc.password = VOTRE_MOT_DE_PASSE

hibernate.hbm2ddl.auto est configure sur update : Hibernate maintient automatiquement le schema coherent avec les entites si vous modifiez le modele par la suite.

## 3. Compilation et lancement

### Compiler le projet

Depuis la racine du projet :

mvn clean package

Cela genere le fichier target/microbank-manager.war.

### Deployer sur Tomcat

Copiez le fichier .war genere dans le dossier webapps de votre installation Tomcat, puis demarrez le serveur.

### Acceder a l'application

Ouvrez votre navigateur a l'adresse :

http://localhost:8080/microbank-manager/

(adaptez le port si votre instance Tomcat utilise un port different du port par defaut 8080)

## 4. Compte de test

Le script database.sql cree deux comptes utilisateurs pour la demonstration :

| Login   | Mot de passe | Role  |
|---------|---------------|-------|
| admin   | admin123      | ADMIN |
| agent   | agent123      | AGENT |

## 5. Structure du projet

src/main/java/sn/isi/microbank/
- controller/     Servlets (controleurs)
- dao/            Acces aux donnees (DAO, JPA)
- model/          Entites JPA
- filter/         Filtre de securite (protection des pages)

src/main/webapp/
- *.jsp           Vues
- css/            Feuille de style partagee
- WEB-INF/
  - fragments/    Fragments JSP reutilisables (sidebar)
  - web.xml

src/main/resources/META-INF/persistence.xml   Configuration JPA
database.sql                                   Script de creation de la base

## 6. Fonctionnalites principales

- Authentification avec HttpSession et protection des pages via Filter
- Gestion des clients (CRUD, recherche, pagination)
- Gestion des comptes bancaires (ouverture, consultation, liste)
- Operations bancaires : depot, retrait, virement - avec transactions JPA et rollback automatique en cas d'erreur
- Historique des operations filtre (type, periode, montant) et pagine
- Generation d'un releve de compte au format PDF (iText)
- Export de l'historique au format CSV
- Tableau de bord avec statistiques (nombre de clients, de comptes, operations du jour, solde total)

## Auteur

Amy Soumare - Licence 3 IAGE, Institut Superieur d'Informatique (ISI), Dakar
Enseignant : M. GAYE Abdoulaye