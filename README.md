# gestion_equipement
# Gestion des Équipements – Base de Données Oracle

## Description
Ce projet consiste en la conception et l’implémentation d’une **base de données Oracle** dédiée à la **gestion des équipements informatiques**, des **fournisseurs**, des **incidents** et des **opérations de maintenance**.

Il couvre :
- La gestion du stockage avec des **tablespaces dédiés**
- La création d’un **utilisateur Oracle sécurisé**
- La modélisation relationnelle (tables, clés primaires et étrangères)
- L’optimisation des performances (index)
- L’automatisation des identifiants (séquences + triggers)
- L’exploitation des données via des **vues**
- L’initialisation des données (INSERT)

---

## Architecture de la base

### Tablespaces
- **gestion_equipements_data** : stockage des tables et données
- **gestion_equipements_idx** : stockage des index

### Utilisateur
- Nom : `gestion_user`
- Tablespace par défaut : `gestion_equipements_data`
- Droits : création de tables, vues, séquences, triggers

---

## Contenu du projet

### Structures de stockage
- Création des tablespaces avec auto-extension
- Attribution des quotas illimités à l’utilisateur

### Schéma relationnel
Tables principales :
- `departement`
- `type_equipement`
- `fournisseur`
- `equipement`
- `incident`
- `maintenance`

Relations assurées par des **clés étrangères** pour garantir l’intégrité référentielle.

---

### Séquences et triggers
Chaque table possède :
- Une **séquence Oracle** pour la génération des identifiants
- Un **trigger BEFORE INSERT** pour l’auto-incrémentation

Cela respecte les bonnes pratiques Oracle (avant Oracle 12c).

---

###  Index
Des index sont créés sur les clés étrangères afin d’optimiser :
- Les jointures
- Les recherches fréquentes
- Les performances globales

---

###  Vues
- **v_equipements_details**  
  Vue consolidée des équipements avec leurs types, départements et fournisseurs.

- **v_incidents_recents**  
  Vue listant les incidents des 30 derniers jours.

---

###  Données de test
Le projet inclut :
- Des insertions cohérentes pour chaque table
- Des exemples réalistes d’équipements, incidents et maintenances
- Une validation finale avec des requêtes SELECT

---

## Exécution du script

1. Se connecter en tant qu’utilisateur SYS ou SYSDBA
2. Exécuter le script SQL dans l’ordre :
   - Tablespaces
   - Utilisateur et privilèges
   - Séquences
   - Tables
   - Index
   - Triggers
   - Vues
   - Insertions
3. Valider avec `COMMIT`

---

## Technologies utilisées
- Oracle Database (compatibilité Oracle 11g / 12c / 19c)
- SQL Developer
- SQL / PL/SQL

---

## Objectifs pédagogiques
- Comprendre l’architecture logique et physique d’Oracle
- Appliquer les bonnes pratiques de modélisation relationnelle
- Mettre en œuvre la sécurité et l’optimisation
- Préparer un projet prêt pour un contexte académique ou professionnel

---

## Auteur
**Ben Addi Rihab**

---

## Licence
Projet académique – utilisation libre à des fins pédagogiques.
