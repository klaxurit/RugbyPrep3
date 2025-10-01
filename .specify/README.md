# Dossier .specify

Ce dossier contient les **documents de gouvernance et templates** du projet RugbyPrep3.

## Structure

```
.specify/
├── memory/
│   └── constitution.md              # Constitution du projet (principes fondamentaux)
├── templates/
│   ├── plan-template.md            # Template pour plans de développement
│   ├── spec-template.md            # Template pour spécifications techniques
│   ├── tasks-template.md           # Template pour gestion des tâches
│   └── commands/
│       └── constitution.md         # Documentation de la commande constitution
└── README.md                       # Ce fichier
```

## 📜 Constitution (memory/constitution.md)

La constitution est le **document le plus important** du projet. Elle définit les 7 principes non-négociables qui gouvernent toutes les décisions de développement.

**Version actuelle:** 1.0.0  
**Ratifiée le:** 2025-10-01

### Les 7 Principes

1. **Excellence de la Personnalisation** - Programmes réellement différenciés selon profil complet
2. **Gamification Engageante et Cohérente** - RPG motivant sans compromettre la qualité
3. **Fiabilité et Sécurité Physiologique** - Périodisation et gestion des blessures
4. **Expérience Mobile-First Intuitive** - UX optimisée mobile + accessibilité WCAG 2.1 AA
5. **Architecture Évolutive et Modulaire** - Extensibilité facile sans modifier le core
6. **Performance et Réactivité** - Génération < 2s, fluidité garantie
7. **Qualité du Code et Maintenabilité** - Tests automatisés + documentation claire

### Modification de la Constitution

La constitution peut être amendée selon la procédure définie dans le document. Les modifications suivent le **versioning sémantique**:

- **MAJOR (X.0.0):** Suppression ou redéfinition incompatible d'un principe
- **MINOR (x.Y.0):** Ajout d'un principe ou expansion matérielle
- **PATCH (x.y.Z):** Clarifications, corrections, raffinements

Utilisez la commande `/constitution` avec les détails des modifications souhaitées.

## 📋 Templates

### Plan Template (plan-template.md)

Utilisez ce template pour planifier toute nouvelle fonctionnalité ou initiative majeure.

**Contient:**
- Constitution Check (vérification de conformité aux 7 principes)
- Architecture technique
- Spécifications fonctionnelles
- Plan de tests
- Risques et mitigation

### Spec Template (spec-template.md)

Template pour rédiger des spécifications techniques détaillées de composants ou modules.

**Contient:**
- Interfaces TypeScript
- Algorithmes et logique métier
- Considérations spécifiques à chaque principe
- Cas d'usage et exemples
- Stratégie de tests

### Tasks Template (tasks-template.md)

Template pour organiser et suivre les tâches d'un sprint ou d'une initiative.

**Contient:**
- Tâches catégorisées par principe constitutionnel
- Métriques de sprint
- Vérification de conformité
- Rétrospective

## 🔧 Commandes

### Constitution Command

Voir `templates/commands/constitution.md` pour la documentation complète de la commande `/constitution`.

Cette commande permet de:
- Créer ou mettre à jour la constitution
- Gérer le versioning automatique
- Propager les changements aux templates dépendants
- Générer un rapport d'impact des modifications

## 📖 Bonnes Pratiques

1. **Lire la constitution** avant de commencer toute nouvelle tâche
2. **Utiliser les templates** pour maintenir la cohérence
3. **Faire un Constitution Check** avant chaque Pull Request majeure
4. **Documenter les décisions** qui ont un impact constitutionnel
5. **Réviser la conformité** régulièrement (avant chaque release majeure)

## ⚠️ Important

- **Ne pas supprimer** ce dossier ou son contenu
- **Ne pas modifier** la constitution sans suivre la procédure d'amendement
- **Versionner** tous les changements aux documents de gouvernance
- **Maintenir la cohérence** entre la constitution et les templates

## 🔗 Liens Utiles

- [Constitution complète](memory/constitution.md)
- [README principal](../README.md)
- [Historique Git de la constitution](https://github.com/[REPO]/commits/main/.specify/memory/constitution.md)

---

*Ce dossier fait partie intégrante du système de gouvernance de RugbyPrep3*

