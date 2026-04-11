


ALTER TYPE t_Exploitation
ADD MEMBER FUNCTION surface_totale_parcelles RETURN FLOAT CASCADE;

CREATE OR REPLACE TYPE BODY t_Exploitation AS
  MEMBER FUNCTION surface_totale_parcelles RETURN FLOAT IS
    total FLOAT := 0;
    parcelle_obj t_Parcelle;
  BEGIN
    IF Exploitation_Parcelle IS NOT NULL THEN
      FOR i IN 1 .. Exploitation_Parcelle.COUNT LOOP
        SELECT DEREF(Exploitation_Parcelle(i))
        INTO parcelle_obj
        FROM DUAL;
        
        total := total + parcelle_obj.surface_parcelle;
      END LOOP;
    END IF;
    RETURN total;
  END;
END;
/

-- calling func

SELECT e.surface_totale_parcelles()
FROM Exploitation e
WHERE e.id_exploitation = 3;


------------------------------------------

ALTER TYPE t_Exploitation
ADD MEMBER FUNCTION Cultures_Par_Campagne(p_id_campagne INTEGER)
RETURN Culture_Semi CASCADE;

CREATE OR REPLACE TYPE BODY t_Exploitation AS
  MEMBER FUNCTION Cultures_Par_Campagne(p_id_campagne INTEGER) RETURN Culture_Semi IS
    cultures Culture_Semi := cultures_semees();
    parcelle T_Parcelle;
    semis T_Semi;
    culture T_Culture;
    campagne T_CampagneAgricole;
    result_idx INTEGER := 0;
  BEGIN
    IF Exploitation_Parcelle IS NOT NULL THEN
      FOR i IN 1 .. Exploitation_Parcelle.COUNT LOOP
        BEGIN
          SELECT DEREF(Exploitation_Parcelle(i)) INTO parcelle FROM DUAL;
          
          IF parcelle.Parcelle_Semi IS NOT NULL THEN
            FOR j IN 1 .. parcelle.Parcelle_Semi.COUNT LOOP
              BEGIN
                SELECT DEREF(parcelle.Parcelle_Semi(j)) INTO semis FROM DUAL;
                SELECT DEREF(semis.Semi_CampagneAgricole) INTO campagne FROM DUAL;
                
                IF campagne.id_campagne = p_id_campagne THEN
                  SELECT DEREF(semis.Semi_Culture) INTO culture FROM DUAL;
                  
                  IF culture IS NOT NULL THEN
                    result_idx := result_idx + 1;
                    cultures.EXTEND;
                    cultures(result_idx) := Tculture_info(
                      parcelle.id_parcelle,
                      parcelle.nom_parcelle,
                      culture.id_culture,
                      culture.nom_culture,
                      culture.variete_culture,
                      semis.date_semis,
                      semis.quantite_semis
                    );
                  END IF;
                END IF;
              EXCEPTION
                WHEN OTHERS THEN
                  NULL; 
              END;
            END LOOP;
          END IF;
        EXCEPTION
          WHEN OTHERS THEN
            NULL; 
        END;
      END LOOP;
    END IF;
    RETURN cultures;
  END;
END;
/

-------------------------------------------------------


create or replace type BODY t_Parcelle as
MEMBER FUNCTION getCulturesCampagne(p_id_campagne VARCHAR2) return tcultures_parcelle is
    cultures Tcultures_parcelle := Tcultures_parcelle();
    semis t_Semi;
    culture t_Culture;
    campagne t_CampagneAgricole;
    idx integer := 0;
  begin
    if Parcelle_Semi is not NULL then
      for i in 1..Parcelle_Semi.COUNT loop
        select deref(parcelle_semi(i)) into semis from DUAL;

        select deref(Semi.semi_CampagneAgricole) into Campagne from DUAL;

        if Campagne.id_campagne = p_id_campagne then
          select deref(Semi.Semi_Culture) into culture from DUAL;
          if(culture is not NULL) then
            idx := idx + 1;
            cultures.EXTEND;
            cultures(idx) := Tculture_parcelle(
              culture.id_culture,
              culture.nom_culture,
              culture.variete_culture,
              semi.date_semis,
              semi.quantite_semis
            );
          END if;
        END if;
      END loop;
    END if;
    return cultures;
  END;
  /



  ------------------------------------------------------------------------------



  ALTER TYPE t_Parcelle
ADD MEMBER FUNCTION getMaladiesGraves RETURN SYS.ODCIVARCHAR2LIST CASCADE;
/


CREATE OR REPLACE TYPE BODY t_Parcelle AS
  MEMBER FUNCTION getMaladiesGraves RETURN SYS.ODCIVARCHAR2LIST IS
    result SYS.ODCIVARCHAR2LIST := SYS.ODCIVARCHAR2LIST();
    detection_ref REF t_DetectionMaladie;
    detection_obj t_DetectionMaladie;
    maladie_obj t_Maladie;
    idx INTEGER := 1;
  BEGIN
    IF Parcelle_Detection IS NOT NULL THEN
      FOR i IN 1 .. Parcelle_Detection.COUNT LOOP
        detection_ref := Parcelle_Detection(i);
        SELECT DEREF(detection_ref) INTO detection_obj FROM DUAL;
        
        IF detection_obj.gravite = 'forte' THEN
          SELECT DEREF(detection_obj.Detection_Maladie) INTO maladie_obj FROM DUAL;
          
          result.EXTEND;
          result(idx) := maladie_obj.nom_maladie;
          idx := idx + 1;
        END IF;
      END LOOP;
    END IF;
    RETURN result;
  END getMaladiesGraves;
END;
/



  ------------------------------------------------------------------------------


ALTER TYPE t_Drone
ADD MEMBER FUNCTION missions_par_type(type_recherche IN VARCHAR2)
RETURN SYS.ODCIVARCHAR2LIST CASCADE;


CREATE OR REPLACE TYPE BODY t_Drone AS
  MEMBER FUNCTION missions_par_type(type_recherche IN VARCHAR2)
  RETURN SYS.ODCIVARCHAR2LIST IS
    result SYS.ODCIVARCHAR2LIST := SYS.ODCIVARCHAR2LIST();
    mission_ref REF t_MissionDrone;
    mission_obj t_MissionDrone;
    idx INTEGER := 1;
  BEGIN
    FOR i IN 1 .. Drone_Mission.COUNT LOOP
      mission_ref := Drone_Mission(i);
      SELECT DEREF(mission_ref) INTO mission_obj FROM DUAL;
      IF mission_obj.type_mission = type_recherche THEN
        result.EXTEND;
        result(idx) := 'Mission ' || 
        mission_obj.id_mission || 
        ' - ' || TO_CHAR(mission_obj.date_mission);
        idx := idx + 1;
      END IF;
    END LOOP;
    RETURN result;
  END;
END;
/


/
SELECT d.id_drone, m.COLUMN_VALUE AS mission_description
FROM Drone d,TABLE(VALUE(d).missions_par_type('traitement')) m;




  ------------------------------------------------------------------------------




