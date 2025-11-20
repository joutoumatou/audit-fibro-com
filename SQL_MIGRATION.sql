-- ============================================
-- MIGRATION DE L'ANCIENNE TABLE
-- ============================================

-- Ajouter les colonnes manquantes à la table existante
ALTER TABLE audit_communication ADD COLUMN IF NOT EXISTS ip_address TEXT;
ALTER TABLE audit_communication ADD COLUMN IF NOT EXISTS device_info JSONB;

-- ============================================
-- CRÉER LES VUES POUR L'ANALYSE
-- ============================================

-- VUE: Tous les emails récupérés
DROP VIEW IF EXISTS emails_participants;
CREATE VIEW emails_participants AS
SELECT DISTINCT
    email_utilisateur,
    ip_address,
    COUNT(*) as nombre_soumissions,
    MAX(created_at) as derniere_soumission,
    (device_info ->> 'timezone') as timezone,
    (device_info ->> 'language') as langue,
    (device_info ->> 'platform') as plateforme
FROM audit_communication
WHERE email_utilisateur IS NOT NULL
GROUP BY email_utilisateur, ip_address, device_info
ORDER BY derniere_soumission DESC;

-- VUE: Participants anonymes
DROP VIEW IF EXISTS participants_anonymes;
CREATE VIEW participants_anonymes AS
SELECT 
    id,
    ip_address,
    device_info,
    created_at as soumis_le,
    (device_info ->> 'user_agent') as navigateur,
    (device_info ->> 'screen_resolution') as resolution_ecran
FROM audit_communication
WHERE email_utilisateur IS NULL
ORDER BY created_at DESC;

-- VUE: Récapitulatif avec emails
DROP VIEW IF EXISTS audit_recap_emails;
CREATE VIEW audit_recap_emails AS
SELECT 
    id,
    email_utilisateur,
    ip_address,
    q0_fonction,
    q1_canaux,
    q2_acces_info,
    q3_quantite_info,
    created_at,
    CASE 
        WHEN email_utilisateur IS NOT NULL THEN 'Email récupéré'
        WHEN ip_address IS NOT NULL THEN 'IP: ' || ip_address
        ELSE 'Anonyme'
    END as source_identification
FROM audit_communication
ORDER BY created_at DESC;

-- ============================================
-- REQUÊTES POUR RÉCUPÉRER LES EMAILS
-- ============================================

-- Tous les emails uniques
-- SELECT DISTINCT email_utilisateur FROM audit_communication WHERE email_utilisateur IS NOT NULL;

-- Tous les emails avec stats
-- SELECT 
--     email_utilisateur,
--     ip_address,
--     COUNT(*) as nombre_reponses,
--     MAX(created_at) as derniere_reponse
-- FROM audit_communication
-- WHERE email_utilisateur IS NOT NULL
-- GROUP BY email_utilisateur, ip_address
-- ORDER BY COUNT(*) DESC;

-- Participants anonymes avec IP
-- SELECT 
--     id,
--     ip_address,
--     created_at,
--     device_info
-- FROM audit_communication
-- WHERE email_utilisateur IS NULL
-- ORDER BY created_at DESC;
