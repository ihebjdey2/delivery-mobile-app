// routes/cartRoutes.js
const express = require('express');
const router = express.Router();
const cartController = require('../controllers/cartController');

// Add to cart
router.post('/add', cartController.addToCart);

// Get cart
router.get('/', cartController.getCart);

// Remove product from cart
router.delete('/remove', cartController.removeFromCart);

module.exports = router;
