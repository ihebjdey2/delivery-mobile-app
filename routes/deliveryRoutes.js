// routes/deliveryRoutes.js
const express = require('express');
const router = express.Router();
const deliveryController = require('../controllers/deliveryController');

// Specific route to fetch all delivery statuses
router.get('/status', deliveryController.getAllDeliveryStatuses);

// Route to add a new delivery
router.post('/add', deliveryController.addDelivery);

// Get delivery status by orderId
router.get('/:orderId', deliveryController.getDeliveryStatus);

// Update delivery status
router.put('/update', deliveryController.updateDeliveryStatus);

module.exports = router;
