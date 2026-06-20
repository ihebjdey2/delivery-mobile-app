// routes/wishlistRoutes.js
const express = require('express');
const router = express.Router();
const wishlistController = require('../controllers/wishlistController');

// Add to wishlist
router.post('/add', wishlistController.addToWishlist);

// Get wishlist
router.get('/', wishlistController.getWishlist);

// Remove product from wishlist
router.delete('/remove', wishlistController.removeFromWishlist);

module.exports = router;
