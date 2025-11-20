# 📋 Audit Communication Interne - FibroCom

Formulaire d'audit de communication interne avec intégration Supabase.

## 🚀 Quick Start

1. Ouvrez `index.html` dans votre navigateur
2. Remplissez le formulaire
3. Vos réponses sont sauvegardées automatiquement dans Supabase

## 📊 Fonctionnalités

✅ Formulaire complet avec 12 questions  
✅ Intégration Supabase en temps réel  
✅ Récupération automatique de l'email (6 méthodes)  
✅ Capture d'IP et infos navigateur  
✅ Modal de succès après soumission  
✅ Responsive design (mobile-friendly)  
✅ Visibilité conditionnelle par rôle  

## 🌐 Hébergement

Ce projet est conçu pour GitHub Pages (gratuit et illimité).

### GitHub Pages
```bash
git clone <repo-url>
cd <repo-name>
# Settings > Pages > Deploy from main branch
```

### Netlify
[![Deploy to Netlify](https://www.netlify.com/img/deploy/button.svg)](https://app.netlify.com/start/deploy)

### Vercel
```bash
npm install -g vercel
vercel
```

## 🗄️ Base de Données

### Supabase (Gratuit)
- 500MB de stockage
- Illimité en requêtes
- SSL/TLS inclus

### Table: `audit_communication`
- `id` (UUID)
- `email_utilisateur` (TEXT)
- `ip_address` (TEXT)
- `device_info` (JSONB)
- Toutes les questions (12 colonnes)
- `created_at` (TIMESTAMP)

## 🔑 Configuration

Les identifiants Supabase sont dans `index.html`:
```javascript
const SUPABASE_URL = 'https://xeivjuyixndpktoxsstd.supabase.co';
const SUPABASE_ANON_KEY = 'your-key-here';
```

## 📝 Structure du Projet

```
.
├── index.html              # Formulaire principal
├── README.md               # Ce fichier
├── .gitignore              # Fichiers à ignorer
├── netlify.toml            # Config Netlify
├── vercel.json             # Config Vercel
├── GUIDE_DEPLOIEMENT.md    # Guide détaillé
└── SQL_MIGRATION.sql       # Scripts base de données
```

## 📱 Récupération d'Email

6 méthodes automatiques:
1. Supabase Auth
2. Paramètre URL (`?email=user@example.com`)
3. LocalStorage
4. Cookies
5. Active Directory (Windows)
6. IP Address

## 🔒 Sécurité

- HTTPS automatique sur GitHub Pages
- Row Level Security (RLS) sur Supabase
- Données anonymisées possible
- Clé anonyme uniquement (pas de clé service)

## 📞 Support

- GitHub Issues: Créez une issue
- Supabase Docs: https://supabase.com/docs
- GitHub Pages Help: https://pages.github.com

## 📄 Licence

MIT - Libre d'utilisation

## 👨‍💼 Auteur

FibroCom Technologies & Solutions
