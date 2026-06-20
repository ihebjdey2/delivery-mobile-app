# flirt

Frontend Flutter pour une application de livraison et e-commerce.

## Vue d'ensemble

Cette application Flutter consomme une API REST locale pour afficher des produits, gerer un panier, une wishlist, les commandes et le suivi de livraison.

## Fonctionnalites

- Catalogue produits depuis l'API
- Fiche detail produit
- Ajout / suppression dans le panier
- Gestion de wishlist
- Creation et consultation des commandes
- Consultation et mise a jour du statut de livraison
- Gestion d'etat avec `provider`

## Backend attendu

L'application pointe vers `http://localhost:3000/api` pour les endpoints produits, panier, commandes, wishlist et livraison.

## Demarrage

1. Installer les dependances Flutter.
2. Lancer le backend sur `localhost:3000`.
3. Demarrer l'application avec `flutter run`.
