-- Tablespace pour stocker les données
CREATE TABLESPACE gestion_equipements_data
DATAFILE 'gestion_equipements_data.dbf'
SIZE 100M
AUTOEXTEND ON
NEXT 50M MAXSIZE 2G
EXTENT MANAGEMENT LOCAL;

-- Tablespace pour les index
CREATE TABLESPACE gestion_equipements_idx
DATAFILE 'gestion_equipements_idx1.dbf'
SIZE 50M
AUTOEXTEND ON
NEXT 25M MAXSIZE 1G
EXTENT MANAGEMENT LOCAL;

CREATE USER gestion_user
IDENTIFIED BY Gestion123
DEFAULT TABLESPACE gestion_equipements_data
TEMPORARY TABLESPACE TEMP;

-- Quotas illimités sur les tablespaces principaux
ALTER USER gestion_user QUOTA UNLIMITED ON gestion_equipements_data;
ALTER USER gestion_user QUOTA UNLIMITED ON gestion_equipements_idx;

-- Attribution des privilèges
GRANT CONNECT, RESOURCE TO gestion_user;
GRANT CREATE SESSION, CREATE TABLE, CREATE SEQUENCE, CREATE VIEW, CREATE TRIGGER TO gestion_user;

--gestion_equipements_dataCREATE SEQUENCE seq_departement START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_type_equipement START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_fournisseur START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_equipement START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_incident START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_maintenance START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_departement START WITH 1 INCREMENT BY 1;
-- Création d’index pour optimiser les recherches
CREATE INDEX idx_equipement_type ON equipement(id_type) TABLESPACE gestion_equipements_idx;
CREATE INDEX idx_equipement_departement ON equipement(id_departement) TABLESPACE gestion_equipements_idx;
CREATE INDEX idx_equipement_fournisseur ON equipement(id_fournisseur) TABLESPACE gestion_equipements_idx;
CREATE INDEX idx_incident_equipement ON incident(id_equipement) TABLESPACE gestion_equipements_idx;
CREATE INDEX idx_maintenance_equipement ON maintenance(id_equipement) TABLESPACE gestion_equipements_idx;

-- Triggers pour auto-incrémenter les ID
CREATE OR REPLACE TRIGGER trg_departement_id
BEFORE INSERT ON departement
FOR EACH ROW
BEGIN
    :NEW.id_departement := seq_departement.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER trg_type_equipement_id
BEFORE INSERT ON type_equipement
FOR EACH ROW
BEGIN
    :NEW.id_type := seq_type_equipement.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER trg_fournisseur_id
BEFORE INSERT ON fournisseur
FOR EACH ROW
BEGIN
    :NEW.id_fournisseur := seq_fournisseur.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER trg_equipement_id
BEFORE INSERT ON equipement
FOR EACH ROW
BEGIN
    :NEW.id_equipement := seq_equipement.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER trg_incident_id
BEFORE INSERT ON incident
FOR EACH ROW
BEGIN
    :NEW.id_incident := seq_incident.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER trg_maintenance_id
BEFORE INSERT ON maintenance
FOR EACH ROW
BEGIN
    :NEW.id_maintenance := seq_maintenance.NEXTVAL;
END;
/

---- Création de vues utiles
-- Vue des équipements avec leurs types, départements et fournisseurs
CREATE OR REPLACE VIEW v_equipements_details AS
SELECT e.id_equipement, e.reference, e.marque, e.date_achat, e.etat,
       t.libelle AS type_equipement,
       d.nom AS departement,
       f.nom AS fournisseur
FROM equipement e
JOIN type_equipement t ON e.id_type = t.id_type
JOIN departement d ON e.id_departement = d.id_departement
JOIN fournisseur f ON e.id_fournisseur = f.id_fournisseur;

-- Vue des incidents récents
CREATE OR REPLACE VIEW v_incidents_recents AS
SELECT i.id_incident, i.date_incident, i.description, i.priorite, i.statut,
       e.reference AS equipement
FROM incident i
JOIN equipement e ON i.id_equipement = e.id_equipement
WHERE i.date_incident > SYSDATE - 30;

CREATE TABLE departement (
    id_departement INT PRIMARY KEY,
    nom VARCHAR2(100) NOT NULL,
    description VARCHAR2(255)
) TABLESPACE gestion_equipements_data;

CREATE TABLE type_equipement (
    id_type INT PRIMARY KEY,
    libelle VARCHAR2(50) NOT NULL
) TABLESPACE gestion_equipements_data;

CREATE TABLE fournisseur (
    id_fournisseur INT PRIMARY KEY,
    nom VARCHAR2(100) NOT NULL,
    telephone VARCHAR2(20),
    email VARCHAR2(100)
) TABLESPACE gestion_equipements_data;

CREATE TABLE equipement (
    id_equipement INT PRIMARY KEY,
    reference VARCHAR2(100) NOT NULL,
    marque VARCHAR2(50),
    date_achat DATE,
    etat VARCHAR2(30),
    id_type INT,
    id_departement INT,
    id_fournisseur INT,
    FOREIGN KEY (id_type) REFERENCES type_equipement(id_type),
    FOREIGN KEY (id_departement) REFERENCES departement(id_departement),
    FOREIGN KEY (id_fournisseur) REFERENCES fournisseur(id_fournisseur)
) TABLESPACE gestion_equipements_data;

CREATE TABLE incident (
    id_incident INT PRIMARY KEY,
    date_incident DATE NOT NULL,
    description VARCHAR2(255),
    priorite VARCHAR2(20),
    statut VARCHAR2(30),
    id_equipement INT,
    FOREIGN KEY (id_equipement) REFERENCES equipement(id_equipement)
) TABLESPACE gestion_equipements_data;

CREATE TABLE maintenance (
    id_maintenance INT PRIMARY KEY,
    date_maintenance DATE,
    type_maintenance VARCHAR2(50),
    commentaire VARCHAR2(255),
    id_equipement INT,
    FOREIGN KEY (id_equipement) REFERENCES equipement(id_equipement)
) TABLESPACE gestion_equipements_data;

----insertion
--Insertion dans departement
INSERT INTO departement (nom, description) VALUES ('Informatique', 'Gestion du parc informatique');
INSERT INTO departement (nom, description) VALUES ('Ressources Humaines', 'Gestion du personnel');
INSERT INTO departement (nom, description) VALUES ('Finance', 'Gestion financière et comptable');
-- nsertion dans type_equipement
INSERT INTO type_equipement (libelle) VALUES ('Ordinateur');
INSERT INTO type_equipement (libelle) VALUES ('Imprimante');
INSERT INTO type_equipement (libelle) VALUES ('Serveur');
INSERT INTO type_equipement (libelle) VALUES ('Routeur');
-- Insertion dans fournisseur
INSERT INTO fournisseur (nom, telephone, email)
VALUES ('Dell Maroc', '0522000000', 'contact@dell.ma');
INSERT INTO fournisseur (nom, telephone, email)
VALUES ('HP Maroc', '0522111111', 'support@hp.ma');
INSERT INTO fournisseur (nom, telephone, email)
VALUES ('Cisco Partner', '0522333333', 'sales@cisco.ma');
-- Insertion dans equipement
INSERT INTO equipement (reference, marque, date_achat, etat, id_type, id_departement, id_fournisseur)
VALUES ('PC-DEL-001', 'Dell', DATE '2023-05-10', 'En service', 1, 1, 1);
INSERT INTO equipement (reference, marque, date_achat, etat, id_type, id_departement, id_fournisseur)
VALUES ('IMP-HP-002', 'HP', DATE '2022-11-20', 'En service', 2, 2, 2);
INSERT INTO equipement (reference, marque, date_achat, etat, id_type, id_departement, id_fournisseur)
VALUES ('SRV-DEL-003', 'Dell', DATE '2021-01-15', 'En maintenance', 3, 1, 1);
INSERT INTO equipement (reference, marque, date_achat, etat, id_type, id_departement, id_fournisseur)
VALUES ('RTR-CIS-004', 'Cisco', DATE '2020-09-01', 'En service', 4, 1, 3);
-- Insertion dans incident
INSERT INTO incident (date_incident, description, priorite, statut, id_equipement)
VALUES (DATE '2024-12-01', 'Panne système au démarrage', 'Haute', 'Ouvert', 13);
INSERT INTO incident (date_incident, description, priorite, statut, id_equipement)
VALUES (DATE '2024-12-05', 'Problème de connexion réseau', 'Moyenne', 'En cours', 15);
INSERT INTO incident (date_incident, description, priorite, statut, id_equipement)
VALUES (DATE '2024-11-20', 'Erreur impression papier', 'Basse', 'Résolu', 14);
-- Insertion dans maintenance
INSERT INTO maintenance (date_maintenance, type_maintenance, commentaire, id_equipement)
VALUES (DATE '2024-12-10', 'Préventive', 'Nettoyage et mise à jour système', 14);
INSERT INTO maintenance (date_maintenance, type_maintenance, commentaire, id_equipement)
VALUES (DATE '2024-12-12', 'Corrective', 'Remplacement disque dur', 13);
INSERT INTO maintenance (date_maintenance, type_maintenance, commentaire, id_equipement)
VALUES (DATE '2024-12-15', 'Préventive', 'Mise à jour firmware', 14);

-- Validation des insertions
COMMIT;

--Vérification (requêtes de contrôle)
SELECT * FROM departement;
SELECT * FROM type_equipement;
SELECT * FROM fournisseur;
SELECT * FROM equipement;
SELECT * FROM incident;
SELECT * FROM maintenance;
SELECT * FROM v_equipements_details;
SELECT * FROM v_incidents_recents;




