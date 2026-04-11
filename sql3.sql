
-- Creation of types

CREATE TYPE t_Exploitation;
/
CREATE TYPE t_Parcelle;
/
CREATE TYPE t_Semi;
/
CREATE TYPE t_Drone;
/
CREATE TYPE t_MissionDrone;
/
CREATE TYPE t_DetectionMaladie;
/
CREATE TYPE t_Maladie;
/
CREATE TYPE t_CampagneAgricole;
/
CREATE TYPE t_Culture;
/
CREATE TYPE tset_Parcelle AS TABLE OF REF t_Parcelle;
/
CREATE TYPE tset_Semi AS TABLE OF REF t_Semi;
/
CREATE TYPE tset_DetectionMaladie AS TABLE OF REF t_DetectionMaladie;
/
CREATE TYPE tset_MissionDrone AS TABLE OF REF t_MissionDrone;
/

Type Exploitation
CREATE OR REPLACE TYPE t_Exploitation AS OBJECT ( 
id_exploitation INTEGER, 
nom_exploitation VARCHAR100, 
surface_exploitation FLOAT, 
region VARCHAR(50), 
nbr_parcelles INTEGER,
Exploitation_Parcelle tset_Parcelle
);
/

Type Semi
CREATE OR REPLACE TYPE t_Semi AS OBJECT ( 
id_semis INTEGER,
date_semis DATE, 
quantite_semis FLOAT,
Semi_CampagneAgricole REF t_CampagneAgricole,
Semi_Parcelle REF t_Parcelle, 
Semi_Culture REF t_Culture 
);
/

Type Parcelle
CREATE OR REPLACE TYPE t_Parcelle AS OBJECT ( 
id_parcelle INTEGER, 
nom_parcelle VARCHAR100, 
surface_parcelle FLOAT, 
type_sol VARCHAR20, 
Parcelle_Exploitation REF t_Exploitation,
Parcelle_Semi tset_Semi,
Parcelle_Detection tset_DetectionMaladie,
Parcelle_Mission tset_MissionDrone
);
/

Type Culture
CREATE OR REPLACE TYPE t_Culture AS OBJECT ( 
id_culture INTEGER, 
nom_culture VARCHAR100, 
variete_culture VARCHAR50,
Culture_Semi tset_Semi
);
/

Type CampagneAgricole
CREATE OR REPLACE TYPE t_CampagneAgricole AS OBJECT (
id_campagne INTEGER,
annee INTEGER, 
date_debut DATE, 
date_fin DATE,
Campagne_Detection tset_DetectionMaladie,
Campagne_Semi tset_Semi,
Campagne_Mission tset_MissionDrone
);
/

Type Maladie
CREATE OR REPLACE TYPE t_Maladie AS OBJECT ( 
id_maladie INTEGER, 
nom_maladie VARCHAR100, 
type_maladie VARCHAR20, 
Maladie_Mission tset_MissionDrone,
Maladie_Detection tset_DetectionMaladie
);
/

Type DetectionMaladie
CREATE OR REPLACE TYPE t_DetectionMaladie AS OBJECT ( 
id_detection INTEGER, 
date_detection DATE, 
gravite VARCHAR10, 
Detection_parcelle REF t_Parcelle, 
Detection_Campagne REF t_CampagneAgricole, 
Detection_Maladie REF t_Maladie
);
/

Type Drone
CREATE OR REPLACE TYPE t_Drone AS OBJECT (
id_drone INTEGER, 
modele VARCHAR50, 
type_drone VARCHAR20, 
capacite_batterie FLOAT, 
statut_drone VARCHAR20,
Drone_Mission tset_MissionDrone
);
/

Type MissionDrone
CREATE OR REPLACE TYPE t_MissionDrone AS OBJECT (
id_mission INTEGER, 
date_mission DATE, 
type_mission VARCHAR20, 
resultats VARCHAR200, 
MissionDrone_Drone REF t_Drone, 
MissionDrone_Parcelle REF t_Parcelle, 
MissionDrone_CampagneAgricole REF t_CampagneAgricole, 
MissionDrone_Maladie REF t_Maladie
);
/




-- Table space creation 

create tablespace SQL3_TBS  datafile 
'C\SQL3_TBS.dat' 
size 100M 
autoextend on 
MAXSIZE 400M;
create temporary tablespace SQL3_TempTBS tempfile 
'C\SQL3_TempTBS.dat' 
size 100M 
autoextend on 
MAXSIZE 400M;

/

-- USER Creation

CREATE USER SQL3
  IDENTIFIED BY 123 
  DEFAULT TABLESPACE SQL3_TBS
  TEMPORARY TABLESPACE SQL3_TempTBS
/

-- Grant privileges

GRANT ALL PRIVILEGES TO SQL3 WITH ADMIN OPTION;
/

--

-- Type Exploitation

CREATE OR REPLACE TYPE t_Exploitation AS OBJECT ( 
id_exploitation INTEGER, 
nom_exploitation VARCHAR(100), 
surface_exploitation FLOAT, 
region VARCHAR(50), 
nbr_parcelles INTEGER,
Exploitation_Parcelle tset_Parcelle
);
/

-- Type Semi

CREATE OR REPLACE TYPE t_Semi AS OBJECT ( 
id_semis INTEGER,
date_semis DATE, 
quantite_semis FLOAT,
Semi_CampagneAgricole REF t_CampagneAgricole,
Semi_Parcelle REF t_Parcelle, 
Semi_Culture REF t_Culture 
);
/

-- Type Parcelle

CREATE OR REPLACE TYPE t_Parcelle AS OBJECT ( 
id_parcelle INTEGER, 
nom_parcelle VARCHAR(100), 
surface_parcelle FLOAT, 
type_sol VARCHAR(20), 
Parcelle_Exploitation REF t_Exploitation,
Parcelle_Semi tset_Semi,
Parcelle_Detection tset_DetectionMaladie,
Parcelle_Mission tset_MissionDrone
);
/

-- Type Culture

CREATE OR REPLACE TYPE t_Culture AS OBJECT ( 
id_culture INTEGER, 
nom_culture VARCHAR(100), 
variete_culture VARCHAR(50),
Culture_Semi tset_Semi
);
/

-- Type CampagneAgricole

CREATE OR REPLACE TYPE t_CampagneAgricole AS OBJECT (
id_campagne INTEGER, 
annee INTEGER, 
date_debut DATE, 
date_fin DATE,
Campagne_Detection tset_DetectionMaladie,
Campagne_Semi tset_Semi,
Campagne_Mission tset_MissionDrone
);
/


-- Type Maladie

CREATE OR REPLACE TYPE t_Maladie AS OBJECT ( 
id_maladie INTEGER, 
nom_maladie VARCHAR(100), 
type_maladie VARCHAR(20), 
Maladie_Mission tset_MissionDrone,
Maladie_Detection tset_DetectionMaladie
);
/

-- Type DetectionMaladie

CREATE OR REPLACE TYPE t_DetectionMaladie AS OBJECT ( 
id_detection INTEGER, 
date_detection DATE, 
gravite VARCHAR(10), 
Detection_parcelle REF t_Parcelle, 
Detection_Campagne REF t_CampagneAgricole, 
Detection_Maladie REF t_Maladie
);
/

-- Type Drone

CREATE OR REPLACE TYPE t_Drone AS OBJECT ( 
id_drone INTEGER, 
modele VARCHAR(50), 
type_drone VARCHAR(20), 
capacite_batterie FLOAT, 
statut_drone VARCHAR(20),
Drone_Mission tset_MissionDrone
);
/

-- Type MissionDrone

CREATE OR REPLACE TYPE t_MissionDrone AS OBJECT ( 
id_mission INTEGER, 
date_mission DATE, 
type_mission VARCHAR(20), 
resultats VARCHAR(200), 
MissionDrone_Drone REF t_Drone, 
MissionDrone_Parcelle REF t_Parcelle, 
MissionDrone_CampagneAgricole REF t_CampagneAgricole, 
MissionDrone_Maladie REF t_Maladie
);
/

CREATE OR REPLACE TYPE BODY t_Exploitation AS
  MEMBER FUNCTION surface_totale_parcelles RETURN FLOAT IS
    total FLOAT := 0;
    parcelle_ref REF t_Parcelle;
    parcelle_obj t_Parcelle;
  BEGIN
    IF Exploitation_Parcelle IS NOT NULL THEN
      FOR i IN 1 .. Exploitation_Parcelle.COUNT LOOP
        parcelle_ref := Exploitation_Parcelle(i);
        FETCH VALUE(parcelle_ref) INTO parcelle_obj;
        total := total + parcelle_obj.surface_parcelle;
      END LOOP;
    END IF;
    RETURN total;
  END;
END;
/

