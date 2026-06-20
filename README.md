# back

Backend Node.js pour une application de livraison et e-commerce.

## Vue d'ensemble

Cette API Express expose les ressources nécessaires au frontend Flutter: produits, panier, wishlist, commandes et suivi de livraison.

## Fonctionnalites

- Gestion des produits avec MongoDB/Mongoose
- Gestion du panier
- Gestion de la wishlist
- Creation et consultation des commandes
- Suivi et mise a jour du statut de livraison
- Endpoint de health check

## Stack

- Node.js
- Express
- MongoDB
- Mongoose
- CORS

## Lancement

1. Installer les dependances avec `npm install`
2. Demarrer MongoDB localement sur `mongodb://127.0.0.1:27017/delivery`
3. Lancer le serveur avec `npm start`

## Endpoints principaux

- `GET /api/health`
- `GET /api/products`
- `POST /api/products/add`
- `GET /api/cart`
- `POST /api/cart/add`
- `DELETE /api/cart/remove`
- `GET /api/wishlist`
- `POST /api/wishlist/add`
- `DELETE /api/wishlist/remove`
- `GET /api/orders`
- `POST /api/orders/create`
- `GET /api/delivery/:orderId`
- `PUT /api/delivery/update`
