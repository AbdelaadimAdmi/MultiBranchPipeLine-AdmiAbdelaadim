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


#Rapport
Rapport est dans /docs

## Captures Jenkins

<img width="1328" height="101" alt="image" src="https://github.com/user-attachments/assets/fb9c7b0c-9284-42b4-8c14-c80fc0e15fd2" />

<img width="777" height="340" alt="image" src="https://github.com/user-attachments/assets/829d3947-eb3e-411d-9f98-1a472b1c65a7" />

<img width="781" height="520" alt="image" src="https://github.com/user-attachments/assets/b491dbce-a8c7-4a69-bae2-ac6d9d9eddf4" />


