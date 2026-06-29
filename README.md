# Classification de Vêtements - Fashion MNIST IA 

Ce projet est une application web interactive développée avec **Streamlit** permettant de classifier des vêtements en temps réel à l'aide d'un modèle de Deep Learning (réseau de neurones convolutif - CNN) entraîné sur le dataset **Fashion-MNIST**.

## Fonctionnalités
* Chargement d'une image de vêtement (depuis l'ordinateur).
* Prétraitement automatique de l'image (redimensionnement en 28x28 et conversion en niveaux de gris).
* Prédiction instantanée de la catégorie par l'IA (T-shirt, Trouser, Pullover, Dress, Coat, Sandal, Shirt, Sneaker, Bag, Ankle boot).

## Installation et Lancement en Local

1. Installez les dépendances requises :
pip install -r requirements.txt
1. Lancer l'application :
streamlit run main.py