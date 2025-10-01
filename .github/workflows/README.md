# CI/CD Pipeline - RugbyPrep3

**Pipeline:** GitHub Actions  
**Principe:** #7 (Qualité du Code)  
**Date:** 2025-10-01

## 📋 Workflows

### `ci.yml` - Pipeline CI/CD Principal

Pipeline exécuté sur chaque push et pull request vers les branches principales.

**Déclencheurs:**

- Push vers: `main`, `master`, `develop`, `001-construire-rugbyprep3-une`
- Pull requests vers: `main`, `master`, `develop`

**Jobs:**

1. **🔍 Lint & Type Check** (~2-3 min)
   - ESLint sur tous les fichiers `.ts`, `.tsx`
   - TypeScript type check (`tsc --noEmit`)
   - Prettier format check
   - ❌ Bloquant si erreurs

2. **🧪 Unit Tests & Coverage** (~3-5 min)
   - Exécution tests Jest
   - Génération rapport de couverture
   - Upload vers Codecov (optionnel)
   - ❌ Bloquant si tests fail
   - ⚠️ Quality gate couverture <80% (désactivé Sprint 0, réactivation Sprint 1)

3. **🏗️ Build Check** (~5-10 min)
   - Setup Expo
   - Export app (toutes plateformes)
   - Vérification que l'app compile
   - ❌ Bloquant si build fail

4. **✅ Quality Gates Summary**
   - Agrégation résultats des 3 jobs
   - Message de succès/échec
   - ❌ Bloquant si un job échoue

## 🚫 Quality Gates (Bloquants)

Les Pull Requests sont **bloquées** si:

- ❌ ESLint détecte des erreurs
- ❌ TypeScript ne compile pas
- ❌ Prettier trouve des erreurs de formatage
- ❌ Tests Jest échouent
- ❌ Build Expo échoue
- ⚠️ Couverture < 80% (à réactiver Sprint 1)

## ✅ Processus de Validation

```mermaid
graph TD
    A[Push/PR] --> B{Lint}
    A --> C{Tests}
    A --> D{Build}
    B -->|✅| E[Quality Gates]
    B -->|❌| F[Bloqué]
    C -->|✅| E
    C -->|❌| F
    D -->|✅| E
    D -->|❌| F
    E -->|Tous ✅| G[Merge Autorisé]
    E -->|Un ❌| F
```

## 🔧 Configuration

### Variables d'Environnement Requises

À configurer dans GitHub Repository Settings → Secrets:

- `EXPO_TOKEN` (optionnel) - Token Expo pour builds
- `CODECOV_TOKEN` (optionnel) - Token Codecov pour coverage reports

### Modification du Workflow

**Fichier:** `.github/workflows/ci.yml`

**Ajouter un job:**

```yaml
new-job:
  name: My Custom Job
  runs-on: ubuntu-latest
  steps:
    - uses: actions/checkout@v4
    - run: echo "Custom step"
```

**Modifier Node version:**

```yaml
- uses: actions/setup-node@v4
  with:
    node-version: '22.x' # Changer version
```

## 📊 Temps d'Exécution Estimés

| Job       | Durée Estimée | Cache Hit | Cache Miss |
| --------- | ------------- | --------- | ---------- |
| Lint      | 2-3 min       | 1 min     | 3 min      |
| Test      | 3-5 min       | 2 min     | 5 min      |
| Build     | 5-10 min      | 3 min     | 10 min     |
| **Total** | **10-18 min** | **6 min** | **18 min** |

## 🐛 Troubleshooting

### Erreur: "npm ci failed"

**Cause:** `package-lock.json` désynchronisé

**Solution:**

```bash
# Localement
rm -rf node_modules package-lock.json
npm install
git add package-lock.json
git commit -m "fix: update package-lock.json"
```

### Erreur: "Tests timeout"

**Cause:** Tests trop lents ou bloqués

**Solution:** Augmenter timeout dans `ci.yml`:

```yaml
test:
  timeout-minutes: 20 # Au lieu de 15
```

### Erreur: "Expo Token required"

**Cause:** `EXPO_TOKEN` secret manquant

**Solution:**

1. Créer token Expo: https://expo.dev/accounts/[username]/settings/access-tokens
2. Ajouter dans GitHub: Settings → Secrets → Actions → `EXPO_TOKEN`

## 📈 Métriques CI/CD

**Cibles de performance:**

- ✅ Pipeline complet < 15 min
- ✅ Lint < 3 min
- ✅ Tests < 5 min
- ✅ Build < 10 min

**Taux de succès cible:** ≥ 95%

## 🔄 Améliorations Futures

**Sprint 1+:**

- [ ] Activer quality gate couverture <80%
- [ ] Ajouter tests E2E (Maestro)
- [ ] Ajouter security scan (npm audit, Snyk)
- [ ] Notifications Slack sur échecs
- [ ] Deploy automatique (EAS Update) sur merge main
- [ ] Performance benchmarks

---

_CI/CD conforme à la Constitution RugbyPrep3 v1.0.0_  
_Quality gates garantissent Principe #7 (Qualité du Code)_
