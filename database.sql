-- ============================================================
-- MicroBank Manager — Script de création de la base de données
-- ============================================================

-- Table des utilisateurs (agents / administrateurs)
CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    login VARCHAR(50) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL CHECK (role IN ('AGENT', 'ADMIN')),
    actif BOOLEAN NOT NULL DEFAULT TRUE
);

-- Table des clients
CREATE TABLE clients (
    id BIGSERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    date_naissance DATE,
    telephone VARCHAR(30) NOT NULL,
    email VARCHAR(150),
    adresse VARCHAR(255),
    numero_piece VARCHAR(50),
    date_creation DATE NOT NULL DEFAULT CURRENT_DATE,
    statut VARCHAR(20) NOT NULL DEFAULT 'ACTIF' CHECK (statut IN ('ACTIF', 'INACTIF'))
);

-- Table des comptes bancaires
CREATE TABLE accounts (
    id BIGSERIAL PRIMARY KEY,
    numero_compte VARCHAR(30) NOT NULL UNIQUE,
    type VARCHAR(20) NOT NULL CHECK (type IN ('COURANT', 'EPARGNE')),
    solde NUMERIC(15, 2) NOT NULL DEFAULT 0,
    date_ouverture DATE NOT NULL DEFAULT CURRENT_DATE,
    statut VARCHAR(20) NOT NULL DEFAULT 'ACTIF' CHECK (statut IN ('ACTIF', 'BLOQUE', 'CLOTURE')),
    client_id BIGINT NOT NULL,
    CONSTRAINT fk_account_client FOREIGN KEY (client_id) REFERENCES clients(id)
);

-- Table des opérations bancaires
CREATE TABLE operations (
    id BIGSERIAL PRIMARY KEY,
    reference VARCHAR(50) NOT NULL UNIQUE,
    type VARCHAR(20) NOT NULL CHECK (type IN ('DEPOT', 'RETRAIT', 'VIREMENT_EMIS', 'VIREMENT_RECU')),
    montant NUMERIC(15, 2) NOT NULL CHECK (montant > 0),
    date_operation TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    description VARCHAR(255),
    compte_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    CONSTRAINT fk_operation_compte FOREIGN KEY (compte_id) REFERENCES accounts(id),
    CONSTRAINT fk_operation_user FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Index utiles pour la recherche et la pagination
CREATE INDEX idx_clients_nom_prenom ON clients(nom, prenom);
CREATE INDEX idx_clients_telephone ON clients(telephone);
CREATE INDEX idx_clients_numero_piece ON clients(numero_piece);
CREATE INDEX idx_accounts_client_id ON accounts(client_id);
CREATE INDEX idx_operations_compte_id ON operations(compte_id);
CREATE INDEX idx_operations_date ON operations(date_operation);

-- ============================================================
-- Données de test
-- ============================================================

INSERT INTO users (nom, prenom, login, mot_de_passe, role, actif)
VALUES ('GAYE', 'Abdoulaye', 'admin', 'admin123', 'ADMIN', TRUE);

INSERT INTO users (nom, prenom, login, mot_de_passe, role, actif)
VALUES ('DIOP', 'Awa', 'agent', 'agent123', 'AGENT', TRUE);

INSERT INTO clients (nom, prenom, date_naissance, telephone, email, adresse, numero_piece)
VALUES ('SOUMARE', 'Amy', '2000-05-12', '771234567', 'amy.soumare@example.com', 'Dakar', 'CNI001');

INSERT INTO clients (nom, prenom, date_naissance, telephone, email, adresse, numero_piece)
VALUES ('NDIAYE', 'Fatou', '1995-03-20', '761234567', 'fatou.ndiaye@example.com', 'Pikine', 'CNI002');

INSERT INTO accounts (numero_compte, type, solde, client_id)
VALUES ('100001', 'COURANT', 100000, 1);

INSERT INTO accounts (numero_compte, type, solde, client_id)
VALUES ('100002', 'EPARGNE', 50000, 2);