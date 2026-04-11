An agricultural cooperative groups several farms located in different regions. Each farm consists of plots of land where agricultural crops are cultivated. During each farming season, farmers record the sowing activities carried out. Diseases may affect the crops, and agricultural drones are used to monitor the plots or apply treatments.

The database relations are defined as follows (primary keys are in bold, foreign keys are in italics):

EXPLOITATION (id_exploitation, nom_exploitation, surface_exploitation, region, nbr_parcelles)
PARCELLE (id_parcelle, nom_parcelle, surface_parcelle, type_sol, id_exploitation)
CULTURE (id_culture, nom_culture, variete_culture)
CAMPAGNEAGRICOLE (id_campagne, annee, date_debut, date_fin)
SEMIS (id_semis, id_parcelle, id_culture, id_campagne, date_semis, quantite_semis)
MALADIE (id_maladie, nom_maladie, type_maladie)
DETECTIONMALADIE (id_detection, date_detection, gravite, id_parcelle, id_campagne, id_maladie)
DRONE (id_drone, modele, type_drone, capacite_batterie, statut_drone)
MISSIONDRONE (id_mission, date_mission, type_mission, resultats, id_drone, id_parcelle, id_campagne, id_maladie)
Domain constraints:
type_sol ∈ { 'clay', 'sandy', 'silty', 'calcareous', 'humus-rich', 'peaty' }
type_maladie ∈ { 'fungal', 'bacterial', 'viral', 'parasitic', 'physiological' }
gravite ∈ { 'low', 'medium', 'high' }
type_mission ∈ { 'monitoring', 'treatment', 'mapping', 'thermal analysis' }
type_drone ∈ { 'multirotor', 'fixed-wing', 'hybrid', 'rotary-wing', 'autonomous' }
statut_drone ∈ { 'Available', 'Under Maintenance', 'On Mission' }

