# Étape 1 : Utiliser une image de base PHP-FPM
# C'est une image officielle qui inclut PHP et le gestionnaire de processus FastCGI (FPM).
# C'est ce qui permet à PHP de s'exécuter.
FROM php:8.1-fpm

# Étape 2 : Installer les extensions PHP nécessaires
# Les extensions courantes sont installées pour un bon fonctionnement.
# Nous utilisons "apt-get" pour installer ces paquets.
RUN apt-get update && apt-get install -y \
    nginx \
    curl \
    git \
    unzip \
    && rm -rf /var/lib/apt/lists/*

# Étape 3 : Copier la configuration de Nginx
# Cette étape remplace la configuration par défaut de Nginx par la nôtre.
# Le fichier "nginx.conf" devra être créé dans votre dossier.
COPY ./nginx.conf /etc/nginx/sites-available/default

# Étape 4 : Copier le code de votre application
# Votre code PHP est copié dans le dossier de travail du conteneur.
# Le dossier par défaut pour les sites web sous Nginx est "/var/www/html".
COPY . /var/www/html

# Étape 5 : Exposer le port du serveur web
# Le conteneur écoutera sur le port 80 pour les requêtes HTTP.
EXPOSE 80

# Étape 6 : Lancer le serveur Nginx et PHP-FPM
# Cette commande lance Nginx au premier plan et le processus PHP-FPM pour exécuter votre code.
# Le conteneur restera actif tant que ces processus sont en cours.
CMD ["/bin/bash", "-c", "nginx -g 'daemon off;' & php-fpm"]