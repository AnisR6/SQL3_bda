-- List the farms and their plots.


SELECT 
    DEREF(p.Parcelle_Exploitation).id_exploitation AS id_exploitation,
    DEREF(p.Parcelle_Exploitation).nom_exploitation AS nom_exploitation,
    p.id_parcelle,
    p.nom_parcelle
FROM Parcelle p
ORDER BY DEREF(p.Parcelle_Exploitation).id_exploitation, p.id_parcelle;


-- Calculate the disease rate for each plot and campaign.

SELECT p.nom_parcelle, c.annee, 
COUNT(d.id_detection) / (SELECT COUNT(*) FROM DetectionMaladie) * 100 AS taux_maladies
FROM Parcelle p
JOIN TABLE(p.Parcelle_Detection) d
JOIN DetectionMaladie dm ON dm.id_detection = d.id_detection
JOIN CampagneAgricole c ON dm.Detection_Campagne = REF(c)
GROUP BY p.nom_parcelle, c.annee;


-- Get the drones available for a surveillance mission.


SELECT d.id_drone, d.modele, deref(value(m)).id_mission
from drone d, table(d.drone_mission) m 
where d.statut_drone = 'Disponible' and deref(value(m)).type_mission = 'surveillance';


-- Find the year with the most detected diseases.

select d.date_detection, d.id_detection, COUNT(d.date_detection) AS nb_detections
from DetectionMaladie d
group by d.date_detection, d.id_detection
having count(d.date_detection) = (
    select max(count(d.date_detection))
    from DetectionMaladie d
    group by d.date_detection
)
order by d.date_detection;


-- History of crops sown by plot and farm.
SELECT e.id_exploitation,
       DEREF(VALUE(p)).id_parcelle,
       DEREF(VALUE(s)).Semi_Culture.nom_culture,
       DEREF(VALUE(s)).date_semis,
       DEREF(VALUE(s)).quantite_semis
  FROM Exploitation e,
       TABLE(e.Exploitation_Parcelle) p,
       TABLE(DEREF(VALUE(p)).Parcelle_Semi) s;


-- List the drone treatment missions.

SELECT m.id_mission, m.date_mission, m.resultats
FROM MissionDrone m
WHERE m.type_mission = 'traitement';