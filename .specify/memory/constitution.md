<!--
Sync Impact Report - Constitution Update
═══════════════════════════════════════════════════════════════
Version: N/A → 1.0.0
Bump Rationale: Initial constitution creation for RugbyPrep3

Modified Principles: N/A (initial creation)
Added Sections:
  - All 7 core principles
  - Governance framework
  - Amendment procedure

Removed Sections: N/A

Templates Status:
  ✅ .specify/templates/plan-template.md (created)
  ✅ .specify/templates/spec-template.md (created)
  ✅ .specify/templates/tasks-template.md (created)
  ✅ .specify/templates/commands/constitution.md (to be created)

Follow-up TODOs: None
═══════════════════════════════════════════════════════════════
-->

# Constitution du Projet RugbyPrep3

**Version:** 1.0.0  
**Date de Ratification:** 2025-10-01  
**Dernière Modification:** 2025-10-01

## Préambule

Cette constitution établit les principes fondamentaux qui gouvernent le développement, l'architecture et l'évolution de RugbyPrep3, une application de préparation physique personnalisée pour joueurs de rugby intégrant un système de gamification RPG.

Ces principes sont **non-négociables** et doivent guider toutes les décisions techniques, de design et de produit. Tout code, fonctionnalité ou décision d'architecture qui viole ces principes DOIT être rejeté ou modifié.

---

## Principes Fondamentaux

### Principe 1 : Excellence de la Personnalisation

**Énoncé:**  
Les programmes d'entraînement générés DOIVENT être scientifiquement valides et réellement différenciés selon le profil complet du joueur. Chaque critère de personnalisation (niveau de ligue Régional/National, poste, expérience en musculation, historique de blessures) DOIT avoir un impact mesurable et vérifiable sur le programme généré.

**Règles Obligatoires:**
- La personnalisation ne DOIT JAMAIS être superficielle ou cosmétique
- Chaque variable du profil utilisateur DOIT influencer au moins un aspect du programme (sélection d'exercices, volume, intensité, fréquence ou périodisation)
- Les algorithmes de génération DOIVENT être auditables et leurs décisions traçables
- Les différences entre programmes pour profils distincts DOIVENT être quantifiables et justifiées scientifiquement

**Rationale:**  
La valeur principale de RugbyPrep3 réside dans sa capacité à fournir des programmes réellement adaptés. Une personnalisation factice éroderait la confiance des utilisateurs et compromettrait l'efficacité de leur préparation physique.

---

### Principe 2 : Gamification Engageante et Cohérente

**Énoncé:**  
Le système RPG (avatar évolutif, statistiques détaillées, progression visuelle) DOIT renforcer la motivation intrinsèque sans jamais compromettre la qualité ou la validité scientifique des programmes d'entraînement. L'évolution du personnage DOIT refléter fidèlement les capacités physiques réelles développées par l'utilisateur.

**Règles Obligatoires:**
- Les attributs RPG (force, vitesse, endurance, etc.) DOIVENT être calculés à partir de métriques de performance réelles
- L'évolution de l'avatar DOIT être cohérente avec la progression physiologique attendue
- Les récompenses et déblocages DOIVENT encourager l'adhésion au programme sans inciter à la surentraînement
- Le système de gamification NE DOIT PAS permettre de "tricher" (valider des séances non effectuées sans conséquence)

**Rationale:**  
La gamification est un outil de motivation puissant qui peut transformer l'adhésion à l'entraînement, mais elle doit rester un moyen et non une fin. Un système RPG déconnecté de la réalité physique nuirait à la crédibilité du produit.

---

### Principe 3 : Fiabilité et Sécurité Physiologique

**Énoncé:**  
Les programmes générés DOIVENT respecter les principes scientifiques établis de périodisation, de progressive overload, et de gestion des blessures. Aucun algorithme NE DOIT générer de séances dangereuses ou contre-productives. La gestion des blessures DOIT adapter simultanément le programme ET la représentation visuelle de l'avatar.

**Règles Obligatoires:**
- La progression des charges DOIT respecter les taux d'augmentation recommandés (≤10% par semaine en général)
- Les périodes de récupération DOIVENT être intégrées selon les principes de périodisation
- Les exercices contre-indiqués pour un type de blessure DOIVENT être automatiquement exclus
- Un système d'alertes DOIT prévenir l'utilisateur en cas de signes de surentraînement ou de programmation incohérente
- Les adaptations pour blessures DOIVENT être validées par des références scientifiques ou médicales

**Rationale:**  
La sécurité de l'utilisateur est prioritaire. Un programme mal conçu peut causer des blessures graves et engager la responsabilité du produit. La confiance repose sur la fiabilité absolue des recommandations.

---

### Principe 4 : Expérience Mobile-First Intuitive

**Énoncé:**  
L'interface utilisateur DOIT être optimisée prioritairement pour mobile avec une hiérarchisation claire des nombreuses informations (programmes, statistiques RPG, progression). L'accessibilité (minimum WCAG 2.1 niveau AA) et la lisibilité DOIVENT être garanties sur tous les écrans.

**Règles Obligatoires:**
- Le design DOIT être conçu d'abord pour mobile (320px+), puis adapté aux écrans plus larges
- Les informations critiques (prochaine séance, exercices du jour) DOIVENT être accessibles en moins de 2 taps depuis l'écran d'accueil
- Les ratios de contraste DOIVENT respecter WCAG 2.1 AA (4.5:1 pour texte normal, 3:1 pour texte large)
- La navigation DOIT être possible au clavier et avec les lecteurs d'écran
- Les temps de chargement sur connexion 3G DOIVENT rester acceptables (<5s pour l'écran principal)

**Rationale:**  
Les utilisateurs consultent principalement l'application en salle de sport depuis leur smartphone. Une interface complexe ou inaccessible constituerait un obstacle majeur à l'utilisation régulière.

---

### Principe 5 : Architecture Évolutive et Modulaire

**Énoncé:**  
L'architecture du code DOIT permettre l'ajout facile de nouveaux exercices, critères de personnalisation, attributs RPG et niveaux de ligue. La base d'exercices DOIT être facilement éditable par le créateur de contenu sans intervention technique.

**Règles Obligatoires:**
- La base d'exercices DOIT être séparée du code logique (format JSON, YAML ou base de données)
- Les critères de personnalisation DOIVENT être configurables sans modification du code core
- Les modules (génération de programme, calcul RPG, UI) DOIVENT avoir des interfaces clairement définies
- L'ajout d'un nouveau poste ou niveau de ligue DOIT nécessiter uniquement des modifications de configuration
- Un système de validation DOIT garantir l'intégrité des données d'exercices ajoutées

**Rationale:**  
Le contenu d'entraînement doit pouvoir évoluer rapidement selon les retours utilisateurs et les nouvelles recherches scientifiques, sans nécessiter de cycles de développement longs.

---

### Principe 6 : Performance et Réactivité

**Énoncé:**  
La génération des programmes DOIT être quasi-instantanée (< 2 secondes). L'application DOIT fonctionner fluidement même avec des bases d'exercices volumineuses (500+ exercices) et des profils utilisateurs complexes.

**Règles Obligatoires:**
- Les algorithmes de génération DOIVENT avoir une complexité temporelle maîtrisée (O(n log n) maximum)
- Les requêtes à la base de données DOIVENT être optimisées et indexées
- Les ressources lourdes (images, vidéos) DOIVENT être chargées en lazy loading
- Les calculs RPG répétitifs DOIVENT être mis en cache
- Les performances DOIVENT être testées avec des jeux de données réalistes (profils multiples, historiques longs)

**Rationale:**  
Une application lente frustre l'utilisateur et brise l'engagement. La génération rapide de programmes de qualité est un avantage concurrentiel majeur.

---

### Principe 7 : Qualité du Code et Maintenabilité

**Énoncé:**  
La logique critique (génération de programmes, calculs RPG, périodisation) DOIT être couverte par des tests automatisés. Les algorithmes métier DOIVENT être documentés de manière claire. Le code DOIT utiliser TypeScript strict avec des interfaces bien définies.

**Règles Obligatoires:**
- La couverture de tests DOIT être ≥ 80% pour la logique métier critique
- Tous les algorithmes de personnalisation DOIVENT avoir une documentation expliquant leur fonctionnement et leurs sources scientifiques
- TypeScript strict mode DOIT être activé (`strict: true` dans tsconfig.json)
- Les interfaces pour les types de données critiques (Programme, Exercice, ProfilUtilisateur, StatistiquesRPG) DOIVENT être explicitement typées
- Les Pull Requests DOIVENT passer les tests et le linting avant merge

**Rationale:**  
La maintenabilité du code garantit la pérennité du projet et facilite l'onboarding de nouveaux contributeurs. Les tests préviennent les régressions sur la logique complexe de personnalisation.

---

## Gouvernance

### Procédure d'Amendement

Cette constitution peut être amendée selon le processus suivant:

1. **Proposition:** Toute modification doit être proposée par écrit avec justification
2. **Évaluation:** Analyse de l'impact sur les principes existants et sur la codebase
3. **Validation:** Approbation requise du mainteneur principal du projet
4. **Versioning:** Incrément de version selon semver (MAJOR pour changements incompatibles, MINOR pour ajouts, PATCH pour clarifications)
5. **Propagation:** Mise à jour des templates et documentation associés

### Politique de Versioning

- **MAJOR (X.0.0):** Suppression ou redéfinition incompatible d'un principe
- **MINOR (x.Y.0):** Ajout d'un nouveau principe ou expansion matérielle d'un principe existant
- **PATCH (x.y.Z):** Clarifications, corrections typographiques, raffinements non-sémantiques

### Révision de Conformité

Une révision de conformité avec cette constitution DOIT être effectuée:
- Avant chaque release majeure
- Lorsqu'une fonctionnalité complexe est ajoutée
- En cas de doute sur l'alignement d'une décision technique

---

## Application

Tous les contributeurs, développeurs et décideurs du projet RugbyPrep3 sont tenus de connaître et respecter ces principes. En cas de conflit entre une demande fonctionnelle et un principe constitutionnel, le principe prévaut.

Cette constitution est un document vivant qui évoluera avec le projet, mais ses amendements doivent rester exceptionnels et profondément réfléchis.

---

*Document ratifié le 2025-10-01*  
*Version actuelle: 1.0.0*
