# Étape 1 : Construction de l'application (Build)
# On utilise l'image SDK (Software Development Kit) qui contient tous les outils pour compiler le code

FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
# On copie le fichier projet (.csproj) et on restaure les dépendances (NuGet)
# Cela permet de mettre en cache cette étape pour gagner du temps lors des prochains builds
COPY ["ExDocker.csproj", "./"]
RUN dotnet restore
# On copie tout le reste du code source et on compile l'application en mode "Release"
# Le résultat sera placé dans le dossier /app/publish
COPY . .
RUN dotnet publish -c Release -o /app/publish
# Étape 2 : Création de l'image finale (Runtime)
# On utilise une image beaucoup plus légère qui contient uniquement l'environnement d'exécution (ASP.NET)
FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
# On récupère uniquement les fichiers compilés de l'étape précédente (build)
# C'est ce qui rend l'image finale très petite et sécurisée
COPY --from=build /app/publish .
# On informe Docker que l'application écoute sur le port 8080
EXPOSE 8080
# Commande pour démarrer l'API lors du lancement du conteneur
ENTRYPOINT ["dotnet", "ExDocker.dll"]