# 🚀 GUIDE DE DÉPLOIEMENT COMPLET

## ⭐ ÉTAPE 1: Créer un compte GitHub

1. Allez sur https://github.com/signup
2. Entrez vos informations:
   - Email
   - Mot de passe
   - Nom d'utilisateur (ex: `godwin-fibro`)
3. Cliquez "Create account"
4. Confirmez votre email

## ⭐ ÉTAPE 2: Créer un nouveau Repository

1. Une fois connecté, cliquez l'icône "+" en haut à droite
2. Sélectionnez "New repository"
3. Remplissez les champs:
   - **Repository name**: `audit-fibro-com` (ou un autre nom)
   - **Description**: "Formulaire d'audit communication interne FibroCom"
   - **Visibility**: Sélectionnez **Public**
   - ✅ Cochez "Initialize this repository with a README"
4. Cliquez "Create repository"

## ⭐ ÉTAPE 3: Uploader les fichiers

### Option A: Via l'interface web (Plus facile)

1. Dans votre repo, cliquez "Add file" → "Upload files"
2. Uploadez ces fichiers:
   - `index.html` (votre formulaire)
   - `.gitignore`
   - `netlify.toml`
   - `vercel.json`
3. Dans le message de commit, écrivez: `Initial commit - Formulaire audit`
4. Cliquez "Commit changes"

### Option B: Avec Git (Recommandé pour les mises à jour)

```bash
# 1. Installer Git: https://git-scm.com/download/win

# 2. Cloner le repo (remplacez username et repo)
git clone https://github.com/username/audit-fibro-com.git
cd audit-fibro-com

# 3. Copier vos fichiers dans ce dossier
# (index.html, .gitignore, netlify.toml, vercel.json)

# 4. Ajouter et committer
git add .
git commit -m "Initial commit - Formulaire audit"

# 5. Pousser vers GitHub
git push -u origin main
```

## ⭐ ÉTAPE 4: Activer GitHub Pages

1. Dans votre repo, allez dans **Settings**
2. Dans le menu de gauche, cliquez **Pages**
3. Sous "Source", sélectionnez:
   - Branch: `main`
   - Folder: `/ (root)`
4. Cliquez **Save**
5. Attendez 1-2 minutes ⏳

## ⭐ ÉTAPE 5: Accéder à votre formulaire

Votre site sera accessible à:
```
https://username.github.io/audit-fibro-com/
```

Exemple:
```
https://godwin-fibro.github.io/audit-fibro-com/
```

## 🔗 ÉTAPE 6: Partager le lien

Envoyez ce lien à vos collaborateurs:
```
https://votreusername.github.io/audit-fibro-com/
```

Ils peuvent remplir le formulaire directement dans leur navigateur! 📱

---

## 🌐 OPTION: Utiliser un domaine personnalisé

### Ajouter un domaine personnalisé sur GitHub Pages

1. **Acheter un domaine** (15€/an minimum):
   - Namecheap.com
   - Godaddy.com
   - OVH.com

2. **Configurer le DNS**:
   - Aller dans les paramètres DNS de votre registrar
   - Ajouter un record `CNAME`:
     - Nom: `audit` (ou `www`)
     - Valeur: `username.github.io`

3. **Ajouter sur GitHub Pages**:
   - Settings > Pages > Custom domain
   - Entrez: `audit.example.com`
   - Cliquez "Save"

Votre formulaire sera accessible à: `https://audit.example.com/`

---

## 🚨 ALTERNATIVES À GITHUB PAGES

### Netlify (Même processus, plus facile)

1. Allez sur https://app.netlify.com
2. S'inscrire avec GitHub
3. Cliquer "New site from Git"
4. Sélectionner votre repo
5. Deploy! 🚀

### Vercel (Performance optimale)

1. Allez sur https://vercel.com
2. S'inscrire avec GitHub
3. Importer votre repo
4. Deploy automatique! 🚀

---

## 📊 VÉRIFIER LES DONNÉES

Une fois que les utilisateurs envoient des formulaires:

1. Allez dans votre dashboard Supabase
2. Cliquez sur "audit_communication" (table)
3. Vous verrez toutes les réponses avec:
   - Email (si récupéré)
   - IP address
   - Device info (navigateur, timezone, etc.)
   - Toutes les réponses du formulaire

### Récupérer les emails

```sql
SELECT DISTINCT email_utilisateur 
FROM audit_communication 
WHERE email_utilisateur IS NOT NULL
ORDER BY created_at DESC;
```

---

## ✅ CHECKLIST DE DÉPLOIEMENT

- [ ] Compte GitHub créé
- [ ] Repository créé (Public)
- [ ] Fichiers uploadés (index.html + config)
- [ ] GitHub Pages activé (Settings > Pages)
- [ ] Site accessible (attendez 1-2 min)
- [ ] Lien partagé avec les collaborateurs
- [ ] Test: Remplir le formulaire
- [ ] Vérifier les données dans Supabase

---

## 🆘 PROBLÈMES COURANTS

### Le site n'apparaît pas après 5 minutes
- Attendez plus longtemps (parfois 15-20 min)
- Actualisez la page (Ctrl+F5)
- Vérifiez que votre repo est Public

### Le formulaire ne sauvegarde pas les données
- Vérifiez vos identifiants Supabase dans `index.html`
- Assurez-vous que la table `audit_communication` existe
- Vérifiez les permissions RLS (Row Level Security)

### Le lien est trop long
- Utilisez un raccourcisseur: bit.ly, tinyurl.com
- Ou achetez un domaine personnalisé

---

## 📞 BESOIN D'AIDE?

- GitHub Help: https://help.github.com
- Supabase Docs: https://supabase.com/docs
- Stack Overflow: https://stackoverflow.com

---

**🎉 Vous êtes prêt à déployer!** 🚀
