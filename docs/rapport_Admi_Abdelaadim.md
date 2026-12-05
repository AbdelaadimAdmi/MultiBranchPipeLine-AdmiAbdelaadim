# Rapport de TP - Jenkins Multibranch Pipeline

**Étudiant :** Nom Prénom  
**Dépôt :** `MultiBranchPipeLine-NomPrenom`  
**Date :** à compléter

## Objectif

Mettre en place un pipeline Jenkins Multibranch qui découvre les branches d’un dépôt GitHub, lit le `Jenkinsfile` présent dans chaque branche et exécute automatiquement les étapes de validation.

## Application

L’application d’exemple est un programme Java sans dépendance externe. La compilation et les tests s’effectuent au moyen du script `mvnw` fourni dans le dépôt. Le test vérifie le résultat produit par l’application.

## Pipeline

Le `Jenkinsfile` utilise `checkout scm`, puis exécute successivement les étapes de compilation et de test. Les rapports de test sont publiés par Jenkins même lorsque les tests échouent. Le nom de la branche et le numéro du build sont visibles dans les logs.

## Configuration Multibranch

Dans Jenkins, créer un élément **Multibranch Pipeline**, ajouter le dépôt comme source GitHub et conserver la découverte des branches. Le scan initial crée un job par branche contenant un `Jenkinsfile`. Les branches `main` et `develop` servent à démontrer cette découverte.

Pour déclencher les builds à chaque push, configurer le plugin GitHub dans Jenkins et un webhook GitHub vers `/github-webhook/` à travers une URL HTTPS accessible. Vérifier la réception des événements dans le journal système Jenkins.

## Résultats

À compléter après exécution réelle dans Jenkins : indiquer les branches détectées, le numéro du build, le résultat de compilation et celui des tests. Ajouter les captures du scan Multibranch et d’un build réussi dans `captures/`, puis les intégrer au README.

## Conclusion

Le Pipeline Multibranch automatise la validation de chaque branche à partir du même `Jenkinsfile` versionné avec le code. Les tests et captures doivent être complétés à partir de l’instance Jenkins utilisée pour le TP.
