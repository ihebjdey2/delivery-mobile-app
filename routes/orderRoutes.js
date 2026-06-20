// routes/orderRoutes.js
const express = require('express');
const router = express.Router();
const orderController = require('../controllers/orderController');

// Create order
router.post('/create', orderController.createOrder);

// Get orders
router.get('/', orderController.getOrders);

module.exports = router;
