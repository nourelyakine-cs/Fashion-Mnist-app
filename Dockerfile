# 1. On prend une image Python officielle, légère et stable
FROM python:3.11-slim

# 2. On crée un dossier appelé /app à l'intérieur du conteneur
WORKDIR /app

# 3. On installe les outils système indispensables pour que TensorFlow ne plante pas
RUN apt-get update && apt-get install -y \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# 4. On copie ton fichier de liste de courses (requirements.txt) dans le conteneur
COPY requirements.txt .

# 5. On demande à Python d'installer toutes les bibliothèques du fichier
RUN pip install --no-cache-dir -r requirements.txt

# 6. On copie tout le reste de ton dossier actuel (main.py, ton modèle .h5, etc.) dans /app
COPY . .

# 7. On informe Docker que notre application Streamlit va utiliser le port réseau 8501
EXPOSE 8501

# 8. La commande finale pour lancer l'application dès que le conteneur démarre
CMD ["streamlit", "run", "main.py", "--server.port=8501", "--server.address=0.0.0.0"]