# STAGE 1 : CONSTRUCTION (Utilise Temurin pour le build)
# Temurin est une distribution OpenJDK très stable.
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app

# Copier le fichier de configuration (pour profiter du cache)
COPY pom.xml .

# Télécharger les dépendances
# Ceci met en cache les dépendances avant de compiler le code
RUN mvn dependency:go-offline

# Copier tout le code et compiler
COPY src /app/src
RUN mvn package -DskipTests

# STAGE 2 : EXÉCUTION (Utilise Temurin JRE pour l'exécution minimale)
# L'image JRE est beaucoup plus petite pour la production finale.
FROM eclipse-temurin:21-jre-jammy
WORKDIR /app

# Copier le JAR compilé depuis le stage 'build'
COPY --from=build /app/target/*.jar /app/app.jar

# Exposer le port par défaut de Spring Boot
EXPOSE 8080

# Commande de démarrage
ENTRYPOINT ["java", "-jar", "/app/app.jar"]