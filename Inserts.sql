INSERT INTO Exploitation VALUES (
  t_Exploitation(3, 'Domaine El-Kheir', 300, 'Oran', 4, tset_Parcelle())
);

INSERT INTO Exploitation VALUES (
  t_Exploitation(4, 'Agro-Sud', 180, 'Ghardaïa', 2, tset_Parcelle())
);

INSERT INTO Exploitation VALUES (
  t_Exploitation(5, 'Bio Champs', 120, 'Tlemcen', 2, tset_Parcelle())
);

INSERT INTO Exploitation VALUES (
  t_Exploitation(6, 'Ferme Saharienne', 250, 'Adrar', 3, tset_Parcelle())
);

INSERT INTO Exploitation VALUES (
  t_Exploitation(7, 'Jardins du Tell', 100, 'Blida', 1, tset_Parcelle())
);

INSERT INTO Exploitation VALUES (
  t_Exploitation(8, 'Coopérative El-Feth', 220, 'Constantine', 3, tset_Parcelle())
);

INSERT INTO Exploitation VALUES (
  t_Exploitation(9, 'Les Vergers', 190, 'Médéa', 2, tset_Parcelle())
);

INSERT INTO Exploitation VALUES (
  t_Exploitation(10, 'TerraNova', 170, 'Skikda', 2, tset_Parcelle())
);


INSERT INTO Parcelle VALUES (t_Parcelle(1, 'Nord-1', 50, 'argileux', 
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 1), 
    tset_Semi(), tset_DetectionMaladie(), tset_MissionDrone()));
    
INSERT INTO Parcelle VALUES (
  t_Parcelle(
    2,
    'Sud-2',
    40,
    'calcaire',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 1),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    3,
    'Est-3',
    60,
    'sableux',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 1),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    4,
    'Ouest-1',
    90,
    'humifère',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 2),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    5,
    'Central',
    110,
    'argileux',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 2),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    6,
    'Verger-1',
    70,
    'limoneux',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 3),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    7,
    'Verger-2',
    80,
    'sableux',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 3),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    8,
    'Plaine',
    85,
    'calcaire',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 3),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    9,
    'Hauteur',
    65,
    'humifère',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 3),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    10,
    'Test-1',
    100,
    'tourbeux',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 4),
    зай

    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    11,
    'Oasis',
    80,
    'sableux',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 4),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    12,
    'Bio-Est',
    60,
    'argileux',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 5),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    13,
    'Bio-Ouest',
    60,
    'humifère',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 5),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    14,
    'Sahara-1',
    90,
    'calcaire',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 6),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    15,
    'Sahara-2',
    80,
    'sableux',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 6),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    16,
    'Palmeraie',
    80,
    'tourbeux',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 6),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    17,
    'Montagne',
    100,
    'limoneux',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 7),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    18,
    'El-Feth-1',
    80,
    'argileux',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 8),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    19,
    'El-Feth-2',
    70,
    'humifère',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 8),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    20,
    'El-Feth-3',
    70,
    'sableux',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 8),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    21,
    'Vergers-Nord',
    100,
    'limoneux',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 9),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    22,
    'Vergers-Sud',
    90,
    'tourbeux',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 9),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    23,
    'Terra-1',
    90,
    'calcaire',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 10),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

INSERT INTO Parcelle VALUES (
  t_Parcelle(
    24,
    'Terra-2',
    80,
    'humifère',
    (SELECT REF(e) FROM Exploitation e WHERE e.id_exploitation = 10),
    tset_Semi(),
    tset_DetectionMaladie(),
    tset_MissionDrone()
  )
);

-- Mettre à jour la collection Exploitation_Parcelle

BEGIN
    UPDATE Exploitation e
    SET e.Exploitation_Parcelle = tset_Parcelle(
        (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 4),
        (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 5)
    )
    WHERE e.id_exploitation = 2;

    UPDATE Exploitation e
    SET e.Exploitation_Parcelle = tset_Parcelle(
        (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 6),
        (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 7),
        (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 8),
        (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 9)
    )
    WHERE e.id_exploitation = 3;

    UPDATE Exploitation e
    SET e.Exploitation_Parcelle = tset_Parcelle(
        (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 10),
        (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 11)
    )
    WHERE e.id_exploitation = 4;

    UPDATE Exploitation e
    SET e.Exploitation_Parcelle = tset_Parcelle(
        (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 12),
        (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 13)
    )
    WHERE e.id_exploitation = 5;

    UPDATE Exploitation e
    SET e.Exploitation_Parcelle = tset_Parcelle(
        (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 14),
        (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 15),
        (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 16)
    )
    WHERE e.id_exploitation = 6;

    UPDATE Exploitation e
    SET e.Exploitation_Parcelle = tset_Parcelle(
        (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 17)
    )
    WHERE e.id_exploitation = 7;

    UPDATE Exploitation e
    SET e.Exploitation_Parcelle = tset_Parcelle(
        (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 18),
        (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 19),
        (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 20)
    )
    WHERE e.id_exploitation = 8;

    UPDATE Exploitation e
    SET e.Exploitation_Parcelle = tset_Parcelle(
        (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 21),
        (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 22)
    )
    WHERE e.id_exploitation = 9;

    UPDATE Exploitation e
    SET e.Exploitation_Parcelle = tset_Parcelle(
        (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 23),
        (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 24)
    )
    WHERE e.id_exploitation = 10;
END;
/

INSERT INTO Culture VALUES (t_Culture(1, 'Blé', 'Blé dur', tset_Semi()));
INSERT INTO Culture VALUES (t_Culture(2, 'Orge', 'Orge d hiver', tset_Semi()));
INSERT INTO Culture VALUES (t_Culture(3, 'Tomate', 'Roma', tset_Semi()));
INSERT INTO Culture VALUES (t_Culture(4, 'Pomme de terre', 'Spunta', tset_Semi()));
INSERT INTO Culture VALUES (t_Culture(5, 'Ail', 'Violet de Provence', tset_Semi()));
INSERT INTO Culture VALUES (t_Culture(6, 'Carotte', 'Nantaise', tset_Semi()));
INSERT INTO Culture VALUES (t_Culture(7, 'Olive', 'Chemlal', tset_Semi()));
INSERT INTO Culture VALUES (t_Culture(8, 'Dattier', 'Deglet Nour', tset_Semi()));
INSERT INTO Culture VALUES (t_Culture(9, 'Laitue', 'Batavia', tset_Semi()));
INSERT INTO Culture VALUES (t_Culture(10, 'Pois chiche', 'Kabuli', tset_Semi()));


INSERT INTO CampagneAgricole VALUES (t_CampagneAgricole(2022, 2022, TO_DATE('2022-01-01', 'YYYY-MM-DD'), TO_DATE('2022-12-31', 'YYYY-MM-DD'), 
    tset_DetectionMaladie(), tset_Semi(), tset_MissionDrone()));
INSERT INTO CampagneAgricole VALUES (t_CampagneAgricole(2023, 2023, TO_DATE('2023-01-01', 'YYYY-MM-DD'), TO_DATE('2023-12-31', 'YYYY-MM-DD'), 
    tset_DetectionMaladie(), tset_Semi(), tset_MissionDrone()));
INSERT INTO CampagneAgricole VALUES (t_CampagneAgricole(2024, 2024, TO_DATE('2024-01-01', 'YYYY-MM-DD'), TO_DATE('2024-12-31', 'YYYY-MM-DD'), 
    tset_DetectionMaladie(), tset_Semi(), tset_MissionDrone()));

INSERT INTO Semis VALUES (t_Semi(
    1,
    TO_DATE('2023-02-15', 'YYYY-MM-DD'),
    120,
    (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2023),
    (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 1),
    (SELECT REF(c) FROM Culture c WHERE c.id_culture = 1)
));

INSERT INTO Semis VALUES (t_Semi(
  2,
  TO_DATE('2023-02-18', 'YYYY-MM-DD'),
  100,
  (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2023),
  (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 2),
  (SELECT REF(c) FROM Culture c WHERE c.id_culture = 2)
));

INSERT INTO Semis VALUES (t_Semi(
  3,
  TO_DATE('2023-03-05', 'YYYY-MM-DD'),
  80,
  (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2023),
  (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 4),
  (SELECT REF(c) FROM Culture c WHERE c.id_culture = 3)
));

INSERT INTO Semis VALUES (t_Semi(
  4,
  TO_DATE('2023-02-25', 'YYYY-MM-DD'),
  90,
  (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2023),
  (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 6),
  (SELECT REF(c) FROM Culture c WHERE c.id_culture = 7)
));

INSERT INTO Semis VALUES (t_Semi(
  5,
  TO_DATE('2024-02-10', 'YYYY-MM-DD'),
  110,
  (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024),
  (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 5),
  (SELECT REF(c) FROM Culture c WHERE c.id_culture = 4)
));

INSERT INTO Semis VALUES (t_Semi(
  6,
  TO_DATE('2024-02-20', 'YYYY-MM-DD'),
  130,
  (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024),
  (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 7),
  (SELECT REF(c) FROM Culture c WHERE c.id_culture = 1)
));

INSERT INTO Semis VALUES (t_Semi(
  7,
  TO_DATE('2024-03-01', 'YYYY-MM-DD'),
  95,
  (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024),
  (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 10),
  (SELECT REF(c) FROM Culture c WHERE c.id_culture = 6)
));

INSERT INTO Semis VALUES (t_Semi(
  8,
  TO_DATE('2024-03-10', 'YYYY-MM-DD'),
  70,
  (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024),
  (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 12),
  (SELECT REF(c) FROM Culture c WHERE c.id_culture = 5)
));

INSERT INTO Semis VALUES (t_Semi(
  9,
  TO_DATE('2024-03-15', 'YYYY-MM-DD'),
  85,
  (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024),
  (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 13),
  (SELECT REF(c) FROM Culture c WHERE c.id_culture = 8)
));

INSERT INTO Semis VALUES (t_Semi(
  10,
  TO_DATE('2024-03-20', 'YYYY-MM-DD'),
  90,
  (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024),
  (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 14),
  (SELECT REF(c) FROM Culture c WHERE c.id_culture = 9)
));

INSERT INTO Semis VALUES (t_Semi(
  11,
  TO_DATE('2024-03-22', 'YYYY-MM-DD'),
  75,
  (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024),
  (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 15),
  (SELECT REF(c) FROM Culture c WHERE c.id_culture = 10)
));

INSERT INTO Semis VALUES (t_Semi(
  12,
  TO_DATE('2024-03-25', 'YYYY-MM-DD'),
  95,
  (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024),
  (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 16),
  (SELECT REF(c) FROM Culture c WHERE c.id_culture = 3)
));

-- Mettre à jour les collections Parcelle_Semi, Culture_Semi, Campagne_Semi

UPDATE Drone d
SET d.Drone_Mission = d.Drone_Mission MULTISET UNION ALL
    tset_MissionDrone(
        (SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 1)
    )
WHERE d.id_drone = 1;

UPDATE Parcelle p
SET p.Parcelle_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 2)
)
WHERE p.id_parcelle = 2;

UPDATE Parcelle p
SET p.Parcelle_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 3)
)
WHERE p.id_parcelle = 4;

UPDATE Parcelle p
SET p.Parcelle_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 4)
)
WHERE p.id_parcelle = 6;

UPDATE Parcelle p
SET p.Parcelle_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 5)
)
WHERE p.id_parcelle = 5;

UPDATE Parcelle p
SET p.Parcelle_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 6)
)
WHERE p.id_parcelle = 7;

UPDATE Parcelle p
SET p.Parcelle_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 7)
)
WHERE p.id_parcelle = 10;

UPDATE Parcelle p
SET p.Parcelle_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 8)
)
WHERE p.id_parcelle = 12;

UPDATE Parcelle p
SET p.Parcelle_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 9)
)
WHERE p.id_parcelle = 13;

UPDATE Parcelle p
SET p.Parcelle_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 10)
)
WHERE p.id_parcelle = 14;

UPDATE Parcelle p
SET p.Parcelle_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 11)
)
WHERE p.id_parcelle = 15;

UPDATE Parcelle p
SET p.Parcelle_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 12)
)
WHERE p.id_parcelle = 16;




UPDATE Culture c
SET c.Culture_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 1),
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 6)
)
WHERE c.id_culture = 1;

UPDATE Culture c
SET c.Culture_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 2)
)
WHERE c.id_culture = 2;

UPDATE Culture c
SET c.Culture_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 3),
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 12)
)
WHERE c.id_culture = 3;

UPDATE Culture c
SET c.Culture_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 5)
)
WHERE c.id_culture = 4;

UPDATE Culture c
SET c.Culture_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 8)
)
WHERE c.id_culture = 5;

UPDATE Culture c
SET c.Culture_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 7)
)
WHERE c.id_culture = 6;

UPDATE Culture c
SET c.Culture_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 4)
)
WHERE c.id_culture = 7;

UPDATE Culture c
SET c.Culture_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 9)
)
WHERE c.id_culture = 8;

UPDATE Culture c
SET c.Culture_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 10)
)
WHERE c.id_culture = 9;

UPDATE Culture c
SET c.Culture_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 11)
)
WHERE c.id_culture = 10;


UPDATE CampagneAgricole ca
SET ca.Campagne_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 1),
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 2),
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 3),
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 4)
)
WHERE ca.id_campagne = 2023;


UPDATE CampagneAgricole ca
SET ca.Campagne_Semi = tset_Semi(
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 5),
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 6),
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 7),
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 8),
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 9),
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 10),
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 11),
    (SELECT REF(s) FROM Semis s WHERE s.id_semis = 12)
)
WHERE ca.id_campagne = 2024;

INSERT INTO Maladie VALUES (t_Maladie(1, 'Mildiou', 'fongique', tset_MissionDrone(), tset_DetectionMaladie()));
INSERT INTO Maladie VALUES (t_Maladie(2, 'Rouille', 'fongique', tset_MissionDrone(), tset_DetectionMaladie()));
INSERT INTO Maladie VALUES (t_Maladie(3, 'Bactériose', 'bactérienne', tset_MissionDrone(), tset_DetectionMaladie()));
INSERT INTO Maladie VALUES (t_Maladie(4, 'Virus de la mosaïque', 'virale', tset_MissionDrone(), tset_DetectionMaladie()));
INSERT INTO Maladie VALUES (t_Maladie(5, 'Nématodes', 'parasitique', tset_MissionDrone(), tset_DetectionMaladie()));
INSERT INTO Maladie VALUES (t_Maladie(6, 'Carence azotée', 'physiologique', tset_MissionDrone(), tset_DetectionMaladie()));
INSERT INTO Maladie VALUES (t_Maladie(7, 'Tache brune', 'fongique', tset_MissionDrone(), tset_DetectionMaladie()));
INSERT INTO Maladie VALUES (t_Maladie(8, 'Flétrissement bactérien', 'bactérienne', tset_MissionDrone(), tset_DetectionMaladie()));
INSERT INTO Maladie VALUES (t_Maladie(9, 'Virus Y de la pomme de terre', 'virale', tset_MissionDrone(), tset_DetectionMaladie()));
INSERT INTO Maladie VALUES (t_Maladie(10, 'Chenille mineuse', 'parasitique', tset_MissionDrone(), tset_DetectionMaladie()));
INSERT INTO Maladie VALUES (t_Maladie(11, 'Stress hydrique', 'physiologique', tset_MissionDrone(), tset_DetectionMaladie()));


INSERT INTO DetectionMaladie VALUES (t_DetectionMaladie(1, TO_DATE('2024-04-05', 'YYYY-MM-DD'), 'forte', 
    (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 1), 
    (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024), 
    (SELECT REF(m) FROM Maladie m WHERE m.id_maladie = 1)));
INSERT INTO DetectionMaladie VALUES (t_DetectionMaladie(2, TO_DATE('2024-04-06', 'YYYY-MM-DD'), 'moyenne', 
    (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 2), 
    (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024), 
    (SELECT REF(m) FROM Maladie m WHERE m.id_maladie = 3)));
INSERT INTO DetectionMaladie VALUES (t_DetectionMaladie(3, TO_DATE('2024-04-07', 'YYYY-MM-DD'), 'faible', 
    (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 5), 
    (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024), 
    (SELECT REF(m) FROM Maladie m WHERE m.id_maladie = 4)));
INSERT INTO DetectionMaladie VALUES (t_DetectionMaladie(4, TO_DATE('2024-04-08', 'YYYY-MM-DD'), 'forte', 
    (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 10), 
    (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024), 
    (SELECT REF(m) FROM Maladie m WHERE m.id_maladie = 6)));
INSERT INTO DetectionMaladie VALUES (t_DetectionMaladie(5, TO_DATE('2024-04-09', 'YYYY-MM-DD'), 'moyenne', 
    (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 14), 
    (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024), 
    (SELECT REF(m) FROM Maladie m WHERE m.id_maladie = 7)));
INSERT INTO DetectionMaladie VALUES (t_DetectionMaladie(6, TO_DATE('2024-04-10', 'YYYY-MM-DD'), 'forte', 
    (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 15), 
    (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024), 
    (SELECT REF(m) FROM Maladie m WHERE m.id_maladie = 10)));
INSERT INTO DetectionMaladie VALUES (t_DetectionMaladie(7, TO_DATE('2024-04-11', 'YYYY-MM-DD'), 'faible', 
    (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 16), 
    (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024), 
    (SELECT REF(m) FROM Maladie m WHERE m.id_maladie = 11)));

-- Mettre à jour les collections Parcelle_Detection, Campagne_Detection, Maladie_Detection


UPDATE Parcelle p
SET p.Parcelle_Detection = tset_DetectionMaladie(
    (SELECT REF(d) FROM DetectionMaladie d WHERE d.id_detection = 1)
)
WHERE p.id_parcelle = 1;

UPDATE Parcelle p
SET p.Parcelle_Detection = tset_DetectionMaladie(
    (SELECT REF(d) FROM DetectionMaladie d WHERE d.id_detection = 2)
)
WHERE p.id_parcelle = 2;

UPDATE Parcelle p
SET p.Parcelle_Detection = tset_DetectionMaladie(
    (SELECT REF(d) FROM DetectionMaladie d WHERE d.id_detection = 3)
)
WHERE p.id_parcelle = 5;

UPDATE Parcelle p
SET p.Parcelle_Detection = tset_DetectionMaladie(
    (SELECT REF(d) FROM DetectionMaladie d WHERE d.id_detection = 4)
)
WHERE p.id_parcelle = 10;

UPDATE Parcelle p
SET p.Parcelle_Detection = tset_DetectionMaladie(
    (SELECT REF(d) FROM DetectionMaladie d WHERE d.id_detection = 5)
)
WHERE p.id_parcelle = 14;

UPDATE Parcelle p
SET p.Parcelle_Detection = tset_DetectionMaladie(
    (SELECT REF(d) FROM DetectionMaladie d WHERE d.id_detection = 6)
)
WHERE p.id_parcelle = 15;

UPDATE Parcelle p
SET p.Parcelle_Detection = tset_DetectionMaladie(
    (SELECT REF(d) FROM DetectionMaladie d WHERE d.id_detection = 7)
)
WHERE p.id_parcelle = 16;

UPDATE CampagneAgricole ca
SET ca.Campagne_Detection = tset_DetectionMaladie(
    (SELECT REF(d) FROM DetectionMaladie d WHERE d.id_detection = 1),
    (SELECT REF(d) FROM DetectionMaladie d WHERE d.id_detection = 2),
    (SELECT REF(d) FROM DetectionMaladie d WHERE d.id_detection = 3),
    (SELECT REF(d) FROM DetectionMaladie d WHERE d.id_detection = 4),
    (SELECT REF(d) FROM DetectionMaladie d WHERE d.id_detection = 5),
    (SELECT REF(d) FROM DetectionMaladie d WHERE d.id_detection = 6),
    (SELECT REF(d) FROM DetectionMaladie d WHERE d.id_detection = 7)
)
WHERE ca.id_campagne = 2024;

UPDATE Maladie m
SET m.Maladie_Detection = tset_DetectionMaladie(
(SELECT REF(d) FROM DetectionMaladie d WHERE d.id_detection = 1))
WHERE m.id_maladie = 1;

UPDATE Maladie m
SET m.Maladie_Detection = tset_DetectionMaladie((SELECT REF(d) FROM DetectionMaladie d WHERE d.id_detection = 2))
WHERE m.id_maladie = 3;

UPDATE Maladie m
SET m.Maladie_Detection = tset_DetectionMaladie((SELECT REF(d) FROM DetectionMaladie d WHERE d.id_detection = 3))
WHERE m.id_maladie = 4;

UPDATE Maladie m
SET m.Maladie_Detection = tset_DetectionMaladie((SELECT REF(d) FROM DetectionMaladie d WHERE d.id_detection = 4))
WHERE m.id_maladie = 6;

UPDATE Maladie m
SET m.Maladie_Detection = tset_DetectionMaladie((SELECT REF(d) FROM DetectionMaladie d WHERE d.id_detection = 5))
WHERE m.id_maladie = 7;

UPDATE Maladie m
SET m.Maladie_Detection = tset_DetectionMaladie((SELECT REF(d) FROM DetectionMaladie d WHERE d.id_detection = 6))
WHERE m.id_maladie = 10;

UPDATE Maladie m
SET m.Maladie_Detection = tset_DetectionMaladie((SELECT REF(d) FROM DetectionMaladie d WHERE d.id_detection = 7))
WHERE m.id_maladie = 11;

INSERT INTO Drone VALUES (t_Drone(1, 'DJI Agras T30', 'multirotor', 10000, 'Disponible', tset_MissionDrone()));
INSERT INTO Drone VALUES (t_Drone(2, 'Parrot Bluegrass', 'ailes fixes', 8000, 'En Maintenance', tset_MissionDrone()));
INSERT INTO Drone VALUES (t_Drone(3, 'XAG P100', 'hybride', 12000, 'En Mission', tset_MissionDrone()));
INSERT INTO Drone VALUES (t_Drone(4, 'eBee SQ', 'ailes fixes', 9000, 'Disponible', tset_MissionDrone()));
INSERT INTO Drone VALUES (t_Drone(5, 'Matrice 300 RTK', 'multirotor', 11000, 'Disponible', tset_MissionDrone()));
INSERT INTO Drone VALUES (t_Drone(6, 'SenseFly eorryBee X', 'ailes fixes', 9500, 'En Mission', tset_MissionDrone()));


INSERT INTO MissionDrone VALUES (t_MissionDrone(1, TO_DATE('2024-04-06', 'YYYY-MM-DD'), 'surveillance', 'Aucune anomalie détectée', 
    (SELECT REF(d) FROM Drone d WHERE d.id_drone = 1), 
    (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 1), 
    (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024), 
    NULL));
INSERT INTO MissionDrone VALUES (t_MissionDrone(2, TO_DATE('2024-04-07', 'YYYY-MM-DD'), 'traitement', 'Traitement antifongique appliqué', 
    (SELECT REF(d) FROM Drone d WHERE d.id_drone = 3), 
    (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 1), 
    (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024), 
    (SELECT REF(m) FROM Maladie m WHERE m.id_maladie = 1)));
INSERT INTO MissionDrone VALUES (t_MissionDrone(3, TO_DATE('2024-04-08', 'YYYY-MM-DD'), 'cartographie', 'Carte NDVI générée', 
    (SELECT REF(d) FROM Drone d WHERE d.id_drone = 4), 
    (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 5), 
    (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024), 
    NULL));
INSERT INTO MissionDrone VALUES (t_MissionDrone(4, TO_DATE('2024-04-09', 'YYYY-MM-DD'), 'analyse thermique', 'Zones de stress thermique détectées', 
    (SELECT REF(d) FROM Drone d WHERE d.id_drone = 2), 
    (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 10), 
    (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024), 
    NULL));
INSERT INTO MissionDrone VALUES (t_MissionDrone(5, TO_DATE('2024-04-10', 'YYYY-MM-DD'), 'surveillance', 'Zones suspectes observées', 
    (SELECT REF(d) FROM Drone d WHERE d.id_drone = 5), 
    (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 14), 
    (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024), 
    NULL));
INSERT INTO MissionDrone VALUES (t_MissionDrone(6, TO_DATE('2024-04-11', 'YYYY-MM-DD'), 'traitement', 'Insecticide appliqué', 
    (SELECT REF(d) FROM Drone d WHERE d.id_drone = 3), 
    (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 15), 
    (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024), 
    (SELECT REF(m) FROM Maladie m WHERE m.id_maladie = 10)));
INSERT INTO MissionDrone VALUES (t_MissionDrone(7, TO_DATE('2024-04-12', 'YYYY-MM-DD'), 'cartographie', 'Carte d’irrigation générée', 
    (SELECT REF(d) FROM Drone d WHERE d.id_drone = 6), 
    (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 16), 
    (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024), 
    NULL));
INSERT INTO MissionDrone VALUES (t_MissionDrone(8, TO_DATE('2024-04-13', 'YYYY-MM-DD'), 'analyse thermique', 'Température élevée détectée', 
    (SELECT REF(d) FROM Drone d WHERE d.id_drone = 5), 
    (SELECT REF(p) FROM Parcelle p WHERE p.id_parcelle = 13), 
    (SELECT REF(ca) FROM CampagneAgricole ca WHERE ca.id_campagne = 2024), 
    NULL));

-- Updating collections Drone_Mission, Parcelle_Mission, Campagne_Mission, Maladie_Mission

UPDATE Drone d
SET d.Drone_Mission = tset_MissionDrone(
    (SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 1)
)
WHERE d.id_drone = 1;

UPDATE Drone d
SET d.Drone_Mission = tset_MissionDrone(
	  (SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 4))
WHERE d.id_drone = 2;

UPDATE Drone d
SET d.Drone_Mission = tset_MissionDrone(
    (SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 2),
    (SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 6)
)
WHERE d.id_drone = 3;

UPDATE Drone d
SET d.Drone_Mission = tset_MissionDrone(
(SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 3))
WHERE d.id_drone = 4;

UPDATE Drone d
SET d.Drone_Mission = tset_MissionDrone(
    (SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 5),
    (SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 8)
)
WHERE d.id_drone = 5;

UPDATE Drone d
SET d.Drone_Mission = tset_MissionDrone(
(SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 7))
WHERE d.id_drone = 6;

UPDATE Parcelle p
SET p.Parcelle_MissionDrone = tset_MissionDrone(
    (SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 1),
    (SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 2)
)
WHERE p.id_parcelle = 1;





UPDATE Parcelle p
SET p.Parcelle_Mission = tset_MissionDrone(
(SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 3))
WHERE p.id_parcelle = 5;

UPDATE Parcelle p
SET p.Parcelle_Mission = tset_MissionDrone(
(SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 4))
WHERE p.id_parcelle = 10;

UPDATE Parcelle p
SET p.Parcelle_Mission = tset_MissionDrone(
(SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 5))
WHERE p.id_parcelle = 14;

UPDATE Parcelle p
SET p.Parcelle_Mission = tset_MissionDrone(
(SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 6))
WHERE p.id_parcelle = 15;

UPDATE Parcelle p
SET p.Parcelle_Mission = tset_MissionDrone(
(SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 7))
WHERE p.id_parcelle = 16;

UPDATE Parcelle p
SET p.Parcelle_Mission = tset_MissionDrone(
(SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 8))
WHERE p.id_parcelle = 13;




UPDATE CampagneAgricole ca
SET ca.Campagne_Mission = tset_MissionDrone(
    (SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 1),
    (SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 2),
    (SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 3),
    (SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 4),
    (SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 5),
    (SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 6),
    (SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 7),
    (SELECT REF(m) FROM MissionDrone m WHERE m.id_mission = 8)
)
WHERE ca.id_campagne = 2024;

UPDATE Maladie m
SET m.Maladie_Mission = tset_MissionDrone(
(SELECT REF(md) FROM MissionDrone md WHERE md.id_mission = 2))
WHERE m.id_maladie = 1;

UPDATE Maladie m
SET m.Maladie_Mission = tset_MissionDrone(
    (SELECT REF(md) FROM MissionDrone md WHERE md.id_mission = 6)
)
WHERE m.id_maladie = 10;