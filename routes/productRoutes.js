const express = require('express');
const router = express.Router();
const { addProduct, getAllProducts } = require('../controllers/productController'); // Importing both functions

// Route to fetch all products (GET)
router.get('/', getAllProducts);  // This handles GET requests to /api/products

// Route to handle adding a product (POST)
router.post('/add', addProduct);  // This handles POST requests to /api/products/add

module.exports = router;
