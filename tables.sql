- Table pour Exploitation

CREATE TABLE Exploitation OF t_Exploitation ( 
id_exploitation PRIMARY KEY, 
nom_exploitation NOT NULL, 
surface_exploitation NOT NULL, 
region NOT NULL, 
nbr_parcelles NOT NULL
) NESTED TABLE Exploitation_Parcelle STORE AS tab_Exploitation_Parcelle;



- Table pour Parcelle

CREATE TABLE Parcelle OF t_Parcelle (
  CONSTRAINT pk_parcelle PRIMARY KEY(id_parcelle),
  nom_parcelle NOT NULL,
  surface_parcelle NOT NULL,
  type_sol NOT NULL,
  CONSTRAINT chk_type_sol CHECK 
  (type_sol IN ('argileux', 'sableux', 'limoneux', 'calcaire', 'humifère', 'tourbeux')),
  CONSTRAINT fk_Exploitation FOREIGN KEY(Parcelle_Exploitation) REFERENCES Exploitation
) NESTED TABLE Parcelle_Semi STORE AS tab_parcelle_semi
  NESTED TABLE Parcelle_Detection STORE AS tab_parcelle_detection
  NESTED TABLE Parcelle_Mission STORE AS tab_parcelle_mission;



- Table pour DetectionMaladie
CREATE TABLE DetectionMaladie OF t_DetectionMaladie (
    CONSTRAINT pk_detection PRIMARY KEY(id_detection),
    date_detection NOT NULL,
    gravite NOT NULL,
    CONSTRAINT chk_gravite CHECK 
    (gravite IN ('faible', 'moyenne', 'forte')),
    CONSTRAINT fk_detection_parcelle FOREIGN KEY(Detection_Parcelle) REFERENCES Parcelle,
    CONSTRAINT fk_detection_campagne FOREIGN KEY(Detection_Campagne) REFERENCES CampagneAgricole,
    CONSTRAINT fk_detection_maladie FOREIGN KEY(Detection_Maladie) REFERENCES Maladie);


- Table pour Culture
CREATE TABLE Culture OF t_Culture (
  CONSTRAINT pk_culture PRIMARY KEY(id_culture),
  nom_culture NOT NULL,
  variete_culture NOT NULL
) NESTED TABLE Culture_Semi STORE AS tab_culture_semi;



CREATE TABLE CampagneAgricole OF t_CampagneAgricole (
  CONSTRAINT pk_campagne PRIMARY KEY(id_campagne),
  annee NOT NULL,
  date_debut NOT NULL,
  date_fin NOT NULL
) NESTED TABLE Campagne_Detection STORE AS tab_campagne_detection
  NESTED TABLE Campagne_Semi STORE AS tab_campagne_semi
  NESTED TABLE Campagne_Mission STORE AS tab_campagne_mission;


CREATE TABLE Maladie OF t_Maladie (
CONSTRAINT pk_maladie PRIMARY KEY(id_maladie),
nom_maladie NOT NULL,
type_maladie NOT NULL,
CONSTRAINT chk_type_maladie 
CHECK (type_maladie IN 
('fongique', 'bactérienne', 'virale', 'parasitique', 'physiologique'))
) NESTED TABLE Maladie_Mission STORE AS tab_maladie_mission
NESTED TABLE Maladie_Detection STORE AS tab_maladie_detection;



CREATE TABLE Drone OF t_Drone (
    CONSTRAINT pk_drone PRIMARY KEY(id_drone),
    modele NOT NULL,
    type_drone NOT NULL,
    capacite_batterie NOT NULL,
    statut_drone NOT NULL,
    CONSTRAINT chk_type_drone CHECK 
    (type_drone IN 
    ('multirotor', 'ailes fixes', 'hybride', 'à voilure tournante', 'autonome')),
    CONSTRAINT chk_statut_drone CHECK 
    (statut_drone IN ('Disponible', 'En Maintenance', 'En Mission'))
) NESTED TABLE Drone_Mission STORE AS tab_drone_mission;



CREATE TABLE MissionDrone OF t_MissionDrone (
    CONSTRAINT pk_mission PRIMARY KEY(id_mission),
    date_mission NOT NULL,
    type_mission NOT NULL,
    resultats NOT NULL,
    CONSTRAINT chk_type_mission CHECK 
    (type_mission IN ('surveillance', 'traitement', 'cartographie', 
                      'analyse thermique')),
    CONSTRAINT fk_mission_drone FOREIGN KEY(MissionDrone_Drone) 
    REFERENCES Drone,
    CONSTRAINT fk_mission_parcelle FOREIGN KEY(MissionDrone_Parcelle) 
    REFERENCES Parcelle,
    CONSTRAINT fk_mission_campagne FOREIGN KEY(MissionDrone_CampagneAgricole) 
    REFERENCES CampagneAgricole,
    CONSTRAINT fk_mission_maladie FOREIGN KEY(MissionDrone_Maladie) 
    REFERENCES Maladie
);



CREATE TABLE Semis OF t_Semi (
CONSTRAINT pk_semis PRIMARY KEY(id_semis),
date_semis NOT NULL,
quantite_semis NOT NULL,
CONSTRAINT fk_semi_campagne FOREIGN KEY(Semi_CampagneAgricole) 
REFERENCES CampagneAgricole,
CONSTRAINT fk_semi_parcelle FOREIGN KEY(Semi_Parcelle) REFERENCES Parcelle,
CONSTRAINT fk_semi_culture FOREIGN KEY(Semi_Culture) REFERENCES Culture
);




