-- ============================================================
-- Base de données : Suivi des instruments métrologique
-- Source          : suivie_des_instrument.ods (🔬_Instruments)
-- Généré le       : 2026-05-19
-- ============================================================

CREATE TABLE IF NOT EXISTS instruments (
    id                       INTEGER PRIMARY KEY AUTOINCREMENT,
    code                     VARCHAR(20)  NOT NULL UNIQUE,
    designation              VARCHAR(100) NOT NULL,
    localisation             VARCHAR(100),
    date_dernier_etalonnage  DATE,
    date_prochain_etalonnage DATE,
    statut_metrologique      VARCHAR(20),
    num_certificat           VARCHAR(30),
    organisme                VARCHAR(50),
    vi_requise               CHAR(3) CHECK (vi_requise IN ('OUI', 'NON'))
);

INSERT INTO instruments (code, designation, localisation, date_dernier_etalonnage, date_prochain_etalonnage, statut_metrologique, num_certificat, organisme, vi_requise) VALUES
  ('COD 1052', 'Balance analytique RADWAG AS220', 'Salle pesée', '2025-07-23', '2026-07-22', 'conforme', 'B004-A051-25', 'QualiPlus', 'OUI'),
  ('COD 0999', 'pH-mètre P611', 'Salle PC 01', '2025-07-23', '2026-07-22', 'conforme', 'pH001-A051-25', 'QualiPlus', 'OUI'),
  ('COD 0741', 'Conductivimètre S30 Seven Easy', 'Salle PC 01', '2025-07-23', '2026-07-22', 'conforme', 'COND001-A051-25', 'QualiPlus', 'OUI'),
  ('COD 0757/PE', 'porteur echantillon HPLC 2050C', 'Salle PC 02', '2025-08-04', '2026-08-03', 'conforme', 'T010-A051-25', 'QualiPlus', 'NON'),
  ('COD 0889', 'chaine temperature colonne HPLC 2050C', 'Salle PC 02', '2025-08-04', '2026-08-03', 'conforme', 'T011-A051-25', 'QualiPlus', 'NON'),
  ('COD 1049', 'Thermohygromètre salle stabilité', 'Salle stabilité', '2025-08-05', '2026-08-04', 'conforme', 'TH017-A051-25', 'QualiPlus', 'NON'),
  ('COD 1057', 'Thermohygromètre ', 'Échantillothèque PF', '2025-08-05', '2026-08-04', 'conforme', 'TH064-A051-25', 'QualiPlus', 'NON'),
  ('COD 1048', 'Thermohygromètre', 'Échantillothèque MP', '2025-08-05', '2026-08-04', 'conforme', 'TH014-A051-25', 'QualiPlus', 'NON'),
  ('COD 1046', 'Thermohygromètre ', 'Échantillothèque DEV', '2025-08-05', '2026-08-04', 'conforme', 'TH015-A051-25', 'QualiPlus', 'NON'),
  ('COD 0986', 'Sonde T° réfrigérateur', 'Échantillothèque DEV', '2025-08-04', '2026-08-03', 'conforme', 'T013-A051-25', 'QualiPlus', 'NON'),
  ('COD 1006-01', 'Thermohygromètre ', 'Salle PC 01', '2025-08-05', '2026-08-04', 'conforme', 'TH020-A051-25', 'QualiPlus', 'NON'),
  ('COD 0915-02', 'Thermohygromètre ', 'Stockage réactifs', '2025-08-05', '2026-08-04', 'conforme', 'TH023-A051-25', 'QualiPlus', 'NON'),
  ('COD 1002', 'Appareil point de fusion MPM-H3', 'Salle PC 02', '2025-08-04', '2026-08-03', 'conforme', 'T015-A051-25', 'QualiPlus', 'NON'),
  ('COD 0964', 'Chauffe colonne', 'Salle PC 02', '2025-08-04', '2026-08-03', 'conforme', 'T014-A051-25', 'QualiPlus', 'NON'),
  ('COD 0859', 'Enceinte climatique Memmert (TR)', 'Salle stabilité', NULL, NULL, 'conforme', NULL, 'QualiPlus', 'NON'),
  ('COD 0754', 'Enceinte climatique Memmert (TA)', 'Salle stabilité', '2026-08-05', '2026-08-04', 'conforme', 'TH003-A051-25', 'QualiPlus', 'NON'),
  ('COD 1045', 'Enceinte climatique temps réel', 'Salle stabilité', '2025-08-04', '2026-08-03', 'conforme', 'TH001-A051-25', 'QualiPlus', 'NON'),
  ('COD 1046', 'Enceinte climatique temps accélérée', 'Salle stabilité', '2025-08-04', '2026-08-03', 'conforme', 'TH002-A051-25', 'QualiPlus', 'NON'),
  ('COD 0885', 'Étuve de séchage Memmert', 'Salle PC 01', '2025-07-29', '2026-07-28', 'conforme', 'T002-A051-25', 'QualiPlus', 'NON'),
  ('COD 1001', 'Four à moufle ELF 1100', 'Salle PC 02', '2025-08-04', '2026-08-03', 'conforme', 'T012-A051-25', 'QualiPlus', 'NON'),
  ('COD 0911', 'Thermomètres ', 'Salle PC 01', '2025-08-05', '2026-08-04', 'conforme', 'T021-A051-25', 'QualiPlus', 'NON'),
  ('COD 0954', 'Pied à coulisse', 'Salle PC 01', '2025-08-04', '2026-08-03', 'conforme', 'D001-A051-25', 'QualiPlus', 'NON'),
  ('COD 0756', 'Hotte chimie PC01', 'Salle PC 01', '2025-08-06', '2026-08-05', 'conforme', 'QP/RQHACOD0756', 'QualiPlus', 'NON'),
  ('COD 1010', 'Hotte chimie (four à moufle)', 'Salle PC 02', '2025-08-06', '2026-08-05', 'conforme', 'QP/RQHACOD1010', 'QualiPlus', 'NON'),
  ('COD 0775-01', 'Poids étalon 50g (1)', 'Salle pesée', '2025-07-23', '2026-07-22', 'conforme', 'M001-A051-25', 'QualiPlus', 'NON'),
  ('COD 0775-02', 'Poids étalon 50g (2)', 'Salle pesée', '2025-07-23', '2026-07-22', 'conforme', 'M002-A051-25', 'QualiPlus', 'NON'),
  ('COD 0775-03', 'Poids étalon 1g', 'Salle pesée', '2025-07-23', '2026-07-22', 'conforme', 'M003-A051-25', 'QualiPlus', 'NON'),
  ('COD 0775-04', 'Poids étalon 100mg (1)', 'Salle pesée', '2025-07-23', '2026-07-22', 'conforme', 'M004-A051-25', 'QualiPlus', 'NON'),
  ('COD 0775-05', 'Poids étalon 100mg (2)', 'Salle pesée', '2025-07-23', '2026-07-22', 'conforme', 'M005-A051-25', 'QualiPlus', 'NON'),
  ('COD 1031', 'Thermohygromètre ', 'Salle PC 02', '2025-08-05', '2026-08-04', 'conforme', 'TH038-A051-25', 'QualiPlus', 'NON');

-- Vérification rapide
-- SELECT * FROM instruments ORDER BY code;