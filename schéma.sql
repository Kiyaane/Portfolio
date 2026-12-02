CREATE TABLE IF NOT EXISTS FORMATION (
    id_formation SERIAL PRIMARY KEY,
    diplome VARCHAR(150),
    etablissement VARCHAR(150),
    logo_etablissement VARCHAR(255),
    date_debut SMALLINT,
    date_fin SMALLINT,
    description TEXT
);

CREATE TABLE IF NOT EXISTS LOISIR (
    id_loisir SERIAL PRIMARY KEY,
    nom VARCHAR(100),
    description TEXT,
    image VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS PERSONNE (
    id_personne SERIAL PRIMARY KEY,
    nom VARCHAR(100),
    prenom VARCHAR(100),
    presentation TEXT,
    localisation VARCHAR(100),
    photo VARCHAR(255),
    cv VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS ENTREPRISE (
    id_entreprise SERIAL PRIMARY KEY,
    nom VARCHAR(150) NOT NULL,
    presentation TEXT,
    logo VARCHAR(255),
    site_web VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS SEMESTRE (
    id_semestre SERIAL PRIMARY KEY,
    id_formation INT NOT NULL,
    annee_formation INT NOT NULL,
    numero_semestre INT NOT NULL,
    FOREIGN KEY (id_formation) REFERENCES FORMATION(id_formation)
);

CREATE TABLE IF NOT EXISTS COMPETENCE (
    id_competence CHAR(2) PRIMARY KEY,
    intitule TEXT NOT NULL,
    description TEXT
);

CREATE TABLE IF NOT EXISTS AC (
    id_ac VARCHAR(12) PRIMARY KEY,
    intitule TEXT NOT NULL,
    annee_but INT NOT NULL,
    id_competence CHAR(2) NOT NULL,
    FOREIGN KEY (id_competence) REFERENCES COMPETENCE(id_competence)
);

CREATE TABLE IF NOT EXISTS TECHNOLOGIE (
    id_technologie SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    type_technologie VARCHAR(50),
    logo VARCHAR(255),
    niveau_maitrise VARCHAR(50),
    description TEXT
);

CREATE TABLE IF NOT EXISTS EXPERIENCE (
    id_experience SERIAL PRIMARY KEY,
    id_entreprise INT,
    id_formation INT,
    poste VARCHAR(150),
    type_experience VARCHAR(80),
    date_debut DATE,
    date_fin DATE,
    description TEXT,
    FOREIGN KEY (id_entreprise) REFERENCES ENTREPRISE(id_entreprise),
    FOREIGN KEY (id_formation) REFERENCES FORMATION(id_formation)
);

CREATE TABLE IF NOT EXISTS PROJET (
    id_projet SERIAL PRIMARY KEY,
    code_sae VARCHAR(20) UNIQUE,
    nom_sae VARCHAR(200) NOT NULL,
    id_semestre INT NOT NULL,
    sujet TEXT,
    livrable TEXT,
    nombre_personnes INT,
    noms_equipe TEXT,
    organisation TEXT,
    heures_passees INT,
    travaux_realises TEXT,
    resume TEXT,
    FOREIGN KEY (id_semestre) REFERENCES SEMESTRE(id_semestre)
);

CREATE TABLE IF NOT EXISTS ACTIVITE_PEDAGOGIQUE (
    id_activite SERIAL PRIMARY KEY,
    id_semestre INT NOT NULL,
    id_competence CHAR(2),
    nom TEXT NOT NULL,
    nombre_heures INT,
    FOREIGN KEY (id_semestre) REFERENCES SEMESTRE(id_semestre),
    FOREIGN KEY (id_competence) REFERENCES COMPETENCE(id_competence)
);

CREATE TABLE IF NOT EXISTS MISSION (
    id_mission SERIAL PRIMARY KEY,
    id_experience INT NOT NULL,
    intitule VARCHAR(150) NOT NULL,
    description TEXT,
    FOREIGN KEY (id_experience) REFERENCES EXPERIENCE(id_experience)
);

CREATE TABLE IF NOT EXISTS MOYENNE_COMPETENCE (
    id_semestre INT NOT NULL,
    id_competence CHAR(2) NOT NULL,
    moyenne NUMERIC(4, 2),
    PRIMARY KEY (id_semestre, id_competence),
    FOREIGN KEY (id_semestre) REFERENCES SEMESTRE(id_semestre),
    FOREIGN KEY (id_competence) REFERENCES COMPETENCE(id_competence)
);

CREATE TABLE IF NOT EXISTS PROJET_COMPETENCE (
    id_projet INT NOT NULL,
    id_competence CHAR(2) NOT NULL,
    PRIMARY KEY (id_projet, id_competence),
    FOREIGN KEY (id_projet) REFERENCES PROJET(id_projet),
    FOREIGN KEY (id_competence) REFERENCES COMPETENCE(id_competence)
);

CREATE TABLE IF NOT EXISTS PROJET_AC (
    id_projet INT NOT NULL,
    id_ac VARCHAR(12) NOT NULL,
    PRIMARY KEY (id_projet, id_ac),
    FOREIGN KEY (id_projet) REFERENCES PROJET(id_projet),
    FOREIGN KEY (id_ac) REFERENCES AC(id_ac)
);

CREATE TABLE IF NOT EXISTS ACTIVITE_AC (
    id_activite INT NOT NULL,
    id_ac VARCHAR(12) NOT NULL,
    PRIMARY KEY (id_activite, id_ac),
    FOREIGN KEY (id_activite) REFERENCES ACTIVITE_PEDAGOGIQUE(id_activite),
    FOREIGN KEY (id_ac) REFERENCES AC(id_ac)
);

CREATE TABLE IF NOT EXISTS PROJET_TECHNOLOGIE (
    id_projet INT NOT NULL,
    id_technologie INT NOT NULL,
    PRIMARY KEY (id_projet, id_technologie),
    FOREIGN KEY (id_projet) REFERENCES PROJET(id_projet),
    FOREIGN KEY (id_technologie) REFERENCES TECHNOLOGIE(id_technologie)
);

CREATE TABLE IF NOT EXISTS MISSION_TECHNOLOGIE (
    id_mission INT NOT NULL,
    id_technologie INT NOT NULL,
    PRIMARY KEY (id_mission, id_technologie),
    FOREIGN KEY (id_mission) REFERENCES MISSION(id_mission),
    FOREIGN KEY (id_technologie) REFERENCES TECHNOLOGIE(id_technologie)
);

CREATE TABLE IF NOT EXISTS PREUVE (
    id_preuve SERIAL PRIMARY KEY,
    id_projet INT,
    id_ac VARCHAR(12) NOT NULL,
    nom VARCHAR(150),
    description TEXT,
    fichier VARCHAR(500) NOT NULL,
    FOREIGN KEY (id_projet) REFERENCES PROJET(id_projet),
    FOREIGN KEY (id_ac) REFERENCES AC(id_ac)
);

CREATE TABLE IF NOT EXISTS NIVEAU_COMPETENCE (
    id_competence CHAR(2) NOT NULL,
    annee_but INT NOT NULL,
    intitule TEXT NOT NULL,
    PRIMARY KEY (id_competence, annee_but),
    FOREIGN KEY (id_competence) REFERENCES COMPETENCE(id_competence)
);

-- COMPÉTENCES
INSERT INTO COMPETENCE (id_competence, intitule, description)
VALUES
('C1', 'Traiter des données à des fins décisionnelles', NULL),
('C2', 'Analyser statistiquement les données', NULL),
('C3', 'Valoriser une production dans un contexte professionnel', NULL),
('C4', 'Développer un outil décisionnel', NULL);


-- AC DE LA COMPÉTENCE C1
INSERT INTO AC (id_ac, intitule, annee_but, id_competence)
VALUES
('AC11.01', 'Correctement interpréter et prendre en compte le besoin du commanditaire ou du client', 1, 'C1'),
('AC11.02', 'Respecter les formalismes de notation', 1, 'C1'),
('AC11.03', 'Connaître la syntaxe des langages et savoir l’utiliser', 1, 'C1'),
('AC11.04', 'Mesurer l’importance de maîtriser la structure des données à exploiter', 1, 'C1'),
('AC11.05', 'Comprendre les structures algorithmiques de base et leur contexte d’usage', 1, 'C1'),
('AC11.06', 'Prendre conscience de l’intérêt de la programmation', 1, 'C1'),

('AC21.01', 'Comprendre l’organisation des données de l’entreprise', 2, 'C1'),
('AC21.02', 'Réaliser le rôle central et spécifique de l’entrepôt de données dans la chaîne décisionnelle', 2, 'C1'),
('AC21.03', 'Identifier et résoudre les problèmes d’intégration de sources complémentaires et hétérogènes', 2, 'C1'),
('AC21.04', 'Comprendre la nécessité de tester, corriger et documenter un programme', 2, 'C1'),
('AC21.05', 'Apprécier l’intérêt de briques logicielles existantes et savoir les utiliser', 2, 'C1'),

('AC31.01', 'Identifier les solutions technologiques permettant la collecte et la diffusion de données', 3, 'C1'),
('AC31.02', 'Comprendre les spécificités des données complexes et de leur exploitation', 3, 'C1'),
('AC31.03', 'Savoir mener une veille technologique', 3, 'C1');

-- AC DE LA COMPÉTENCE C2
INSERT INTO AC (id_ac, intitule, annee_but, id_competence)
VALUES
('AC12.01', 'Réaliser que les sources de données ont des caractéristiques propres à considérer (variation, précision, mise à jour...)', 1, 'C2'),
('AC12.02', 'Comprendre qu’une analyse correcte ne peut émaner que de données propres et préparées', 1, 'C2'),
('AC12.03', 'Comprendre l’intérêt des synthèses numériques et graphiques pour décrire une variable statistique', 1, 'C2'),
('AC12.04', 'Comprendre l’intérêt des synthèses numériques et graphiques pour mettre en évidence des liaisons entre variables', 1, 'C2'),
('AC12.05', 'Comprendre l’intérêt de l’utilisation d’un modèle probabiliste', 1, 'C2'),
('AC12.06', 'Appréhender la notion de fluctuation d’échantillonnage, notamment à l’aide de simulations probabilistes', 1, 'C2'),

('AC22.01', 'Prendre conscience de la différence entre modélisation statistique et analyse exploratoire', 2, 'C2'),
('AC22.02', 'Saisir la spécificité de l’analyse des données temporelles', 2, 'C2'),
('AC22.03', 'Comprendre l’intérêt des analyses multivariées pour synthétiser et résumer l’information portée par plusieurs variables', 2, 'C2'),
('AC22.04', 'Appréhender l’idée de confronter une hypothèse avec la réalité pour prendre une décision', 2, 'C2'),
('AC22.05', 'Apprécier les limites de validité et les conditions d’application d’une analyse', 2, 'C2'),

('AC32.01', 'Prendre conscience des différences entre des outils statistiques pour choisir le plus adapté', 3, 'C2'),
('AC32.02', 'Saisir l’importance de mettre en œuvre des méthodes adaptées aux domaines et aux données spécifiques', 3, 'C2'),
('AC32.03', 'Prendre conscience des limites des méthodes classiques pour l’analyse de données complexes', 3, 'C2'),
('AC32.04', 'Comprendre les mécanismes de base de l’intelligence artificielle', 3, 'C2');

-- AC DE LA COMPÉTENCE C3
INSERT INTO AC (id_ac, intitule, annee_but, id_competence)
VALUES
('AC13.01', 'Prendre connaissance des biais rencontrés dans la mise en place d’une enquête', 1, 'C3'),
('AC13.02', 'Identifier l’importance de contextualiser ses données', 1, 'C3'),
('AC13.03', 'Mesurer l’importance de mettre en évidence des résultats clés par des indicateurs pertinents', 1, 'C3'),
('AC13.04', 'Lors de la restitution des résultats, mesurer l’importance d’expliciter également la démarche suivie', 1, 'C3'),
('AC13.05', 'Comprendre les intérêts de la datavisualisation et de l’infographie', 1, 'C3'),
('AC13.06', 'Mesurer l’importance d’une expression précise et nuancée pour communiquer les résultats en français et dans une langue étrangère', 1, 'C3'),

('AC23.01', 'Saisir l’intérêt de mobiliser des ressources métiers liées à l’environnement, notamment économique et international', 2, 'C3'),
('AC23.02', 'Savoir défendre ses choix d’analyses', 2, 'C3'),
('AC23.03', 'Saisir la nécessité de choisir des indicateurs pertinents pour communiquer sur les résultats', 2, 'C3'),
('AC23.04', 'Prendre conscience de la rigueur requise dans ses productions et dans leur communication', 2, 'C3'),
('AC23.05', 'Comprendre les enjeux des relations professionnelles adaptées à l’interlocuteur et à sa culture', 2, 'C3'),

('AC33.01', 'Savoir transformer la donnée pour la mettre en conformité avec des normes', 3, 'C3'),
('AC33.02', 'Mesurer l’impact du respect de la législation sur le droit des données', 3, 'C3'),
('AC33.03', 'Identifier les clés d’une bonne communication', 3, 'C3'),
('AC33.04', 'Mesurer l’importance de comprendre et de répondre à l’ensemble des problématiques posées', 3, 'C3'),
('AC33.05', 'Être force de proposition', 3, 'C3'),
('AC33.06', 'Prendre en compte la vision de l’interlocuteur, son contexte et son niveau d’expertise', 3, 'C3');

-- AC DE LA COMPÉTENCE C4
INSERT INTO AC (id_ac, intitule, annee_but, id_competence)
VALUES
('AC24.01VCOD', 'Comprendre le rôle de l’analyse des besoins et de l’existant dans un projet décisionnel', 2, 'C4'),
('AC24.02VCOD', 'Percevoir les enjeux de l’automatisation et de l’interopérabilité des tâches', 2, 'C4'),
('AC24.03VCOD', 'Choisir les outils, logiciels ou langages adaptés', 2, 'C4'),
('AC24.04VCOD', 'Comprendre le cycle de vie d’un projet informatique', 2, 'C4'),

('AC34.01VCOD', 'Prendre conscience des moyens spécifiques nécessaires pour exploiter les Big Data ou les flux de données', 3, 'C4'),
('AC34.02VCOD', 'Défendre ses choix de solution par un argumentaire éclairé', 3, 'C4'),
('AC34.03VCOD', 'Comprendre l’intérêt d’appliquer des méthodes de développement dans un projet informatique', 3, 'C4'),
('AC34.04VCOD', 'Apprécier l’intérêt d’un gestionnaire de versions de code', 3, 'C4');

-- NIVEAUX DES COMPÉTENCES PAR ANNÉE
INSERT INTO NIVEAU_COMPETENCE (id_competence, annee_but, intitule)
VALUES
('C1', 1, 'Traiter des données structurées'),
('C2', 1, 'Mettre en œuvre une analyse descriptive'),
('C3', 1, 'Contextualiser et présenter les données'),

('C1', 2, 'Automatiser le traitement de données multidimensionnelles'),
('C2', 2, 'Mettre en œuvre une analyse exploratoire'),
('C3', 2, 'Restituer et argumenter ses résultats'),
('C4', 2, 'Développer un composant d’une solution décisionnelle'),

('C1', 3, 'Intégrer le traitement de données complexes'),
('C2', 3, 'Mettre en œuvre une analyse exploratoire de données complexes'),
('C3', 3, 'Intégrer et valoriser sa production dans l’écosystème de l’entreprise'),
('C4', 3, 'Participer au déploiement d’une solution décisionnelle');
