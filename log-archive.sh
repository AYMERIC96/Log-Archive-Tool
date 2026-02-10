#!/bin/bash

# Vérification de l'argument
# On vérifie si l'utilisateur a bien donné un répertoire en paramètre
if [ -z "$1" ]; then
    echo "Usage: $0 <log-directory>"
    exit 1
fi

LOG_DIR=$1
ARCHIVE_DIR="archived_logs"
TIMESTAMP=$(date "+%Y%m%d_%H%M%S")
ARCHIVE_NAME="logs_archive_${TIMESTAMP}.tar.gz"

# Vérification de l'existence du répertoire source
if [ ! -d "$LOG_DIR" ]; then
    echo "Erreur : Le répertoire '$LOG_DIR' n'existe pas."
    exit 1
fi

# Création du dossier de stockage des archives
mkdir -p "$ARCHIVE_DIR"

# Compression des logs dans archive_name

tar -czf "$ARCHIVE_DIR/$ARCHIVE_NAME" "$LOG_DIR"


# On écrit la date, l'heure et le nom de l'archive créée dans un fichier texte
echo "[$(date "+%Y-%m-%d %H:%M:%S")] Archive créée : $ARCHIVE_NAME pour le dossier $LOG_DIR" >> archive_log.txt

echo "Succès ! Les logs de '$LOG_DIR' ont été archivés dans $ARCHIVE_DIR/$ARCHIVE_NAME"
