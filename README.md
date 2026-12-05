# MultiBranchPipeLine-NomPrenom

Exemple Java autonome pour le TP Jenkins **Multibranch Pipeline**. Chaque branche découverte par Jenkins exécute son propre `Jenkinsfile`.

## Projet

- Java 17, sans dépendance externe
- Compilation et tests par `javac`/`java` via un script portable
- Jenkins découvre automatiquement `main` et `develop`
- Un webhook GitHub peut déclencher un nouveau scan/build

## Lancer localement

Prérequis : JDK 17 ou plus récent.

```bash
./mvnw test
```

Sous Windows :

```powershell
.\mvnw.cmd test
```

Le wrapper télécharge Maven au premier lancement si nécessaire. Variante sans Maven : `javac -d target/classes src/main/java/ma/tp/App.java` puis `java -cp target/classes ma.tp.App`.

## Jenkins Multibranch

1. Pousser ce dépôt sur GitHub avec les branches `main` et `develop`.
2. Dans Jenkins, créer **New Item → Multibranch Pipeline**.
3. Ajouter **Branch Source → GitHub**, choisir le dépôt et les identifiants si privé.
4. Laisser la découverte des branches activée et définir le chemin du script à `Jenkinsfile`.
5. Lancer **Scan Multibranch Pipeline Now**. Jenkins crée un job pour chaque branche contenant un Jenkinsfile.
6. Pour les builds à chaque push, exposer Jenkins via HTTPS (par exemple avec ngrok), puis configurer dans GitHub un webhook vers `https://<hote-jenkins>/github-webhook/`, événement **Just the push event**. Installer le plugin Jenkins **GitHub** et vérifier les logs système.

> Un webhook public nécessite une URL HTTPS joignable et une configuration de sécurité appropriée. Ne commitez jamais de token ngrok ni d’identifiants Jenkins.

## Rapport

Voir [docs/rapport.md](docs/rapport.md) pour l’objectif, la configuration et les résultats attendus.

## Captures Jenkins

<img width="1523" height="186" alt="image" src="https://github.com/user-attachments/assets/9be97197-ddcd-46cb-bab1-200b7edb4717" />


```markdown
![Build réussi sur main](captures/main-build.png)
![Découverte des branches](captures/branch-scan.png)
```

Les captures ne sont pas incluses tant que Jenkins n’a pas été exécuté.
