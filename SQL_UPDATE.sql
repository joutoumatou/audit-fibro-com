-- ============================================
-- MISE À JOUR TABLE AUDIT_COMMUNICATION
-- ============================================

-- Ajouter les colonnes pour récupération discrète d'email
ALTER TABLE audit_communication ADD COLUMN ip_address TEXT;
ALTER TABLE audit_communication ADD COLUMN device_info JSONB;

-- Ou si vous créez une nouvelle table, utiliser ce script:
CREATE TABLE IF NOT EXISTS audit_communication (
    id BIGSERIAL PRIMARY KEY,
    email_utilisateur TEXT,
    ip_address TEXT,
    device_info JSONB,
    q0_fonction TEXT,
    q1_canaux TEXT,
    q2_acces_info INTEGER,
    q3_quantite_info TEXT,
    q4_strategie TEXT,
    q5_transparence INTEGER,
    q6_manager_transmission TEXT,
    q7_aisance_manager TEXT,
    q8_contact_idees TEXT,
    q9_comm_services TEXT,
    q10_changement TEXT,
    q11_suggestions TEXT,
    q12_remarque_libre TEXT,
    soumis_le TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- VUE POUR RÉCUPÉRER TOUS LES EMAILS
-- ============================================
CREATE VIEW emails_participants AS
SELECT DISTINCT
    email_utilisateur,
    ip_address,
    COUNT(*) as nombre_soumissions,
    MAX(soumis_le) as derniere_soumission,
    (device_info ->> 'timezone') as timezone,
    (device_info ->> 'language') as langue,
    (device_info ->> 'platform') as plateforme
FROM audit_communication
WHERE email_utilisateur IS NOT NULL
GROUP BY email_utilisateur, ip_address, device_info
ORDER BY derniere_soumission DESC;

-- ============================================
-- VUE POUR LES EMAILS ANONYMES (À IDENTIFIER)
-- ============================================
CREATE VIEW participants_anonymes AS
SELECT 
    id,
    ip_address,
    device_info,
    soumis_le,
    (device_info ->> 'user_agent') as navigateur,
    (device_info ->> 'screen_resolution') as resolution_ecran
FROM audit_communication
WHERE email_utilisateur IS NULL
ORDER BY soumis_le DESC;

-- ============================================
-- FONCTION POUR RÉCUPÉRER LES EMAILS
-- ============================================
CREATE OR REPLACE FUNCTION get_participants_emails() 
RETURNS TABLE (
    email TEXT,
    ip TEXT,
    nb_reponses BIGINT,
    date_derniere_reponse TIMESTAMP WITH TIME ZONE,
    timezone TEXT,
    language TEXT
) AS $$
BEGIN
    RETURN QUERY
    SELECT DISTINCT
        ac.email_utilisateur,
        ac.ip_address,
        COUNT(*) as nombre_soumissions,
        MAX(ac.soumis_le),
        (ac.device_info ->> 'timezone'),
        (ac.device_info ->> 'language')
    FROM audit_communication ac
    WHERE ac.email_utilisateur IS NOT NULL
    GROUP BY ac.email_utilisateur, ac.ip_address, ac.device_info
    ORDER BY MAX(ac.soumis_le) DESC;
END;
$$ LANGUAGE plpgsql;

-- Utilisation: SELECT * FROM get_participants_emails();

-- ============================================
-- EXPORT DES EMAILS AU FORMAT CSV
-- ============================================
-- Utiliser dans pgAdmin ou avec psql:
-- \copy (SELECT DISTINCT email_utilisateur, ip_address FROM audit_communication WHERE email_utilisateur IS NOT NULL) TO 'emails.csv' CSV HEADER;
