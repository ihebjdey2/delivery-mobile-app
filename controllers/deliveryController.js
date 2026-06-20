// controllers/deliveryController.js
const Delivery = require('../models/deliveryModel');
const Order = require('../models/orderModel'); // Ensure this model exists

// Get all delivery statuses
exports.getAllDeliveryStatuses = async (req, res) => {
  try {
    const deliveries = await Delivery.find().populate('orderId');
    res.status(200).json(deliveries);
  } catch (error) {
    console.error('Error retrieving delivery statuses:', error);
    res.status(500).json({
      message: 'Error retrieving delivery statuses',
      error: error.message,
    });
  }
};

// Get delivery status for an order
exports.getDeliveryStatus = async (req, res) => {
  const { orderId } = req.params;

  try {
    const delivery = await Delivery.findOne({ orderId }).populate('orderId');
    if (!delivery) return res.status(404).json({ message: 'Delivery not found' });
    res.json(delivery);
  } catch (err) {
    console.error('Error retrieving delivery status:', err);
    res.status(500).json({ message: 'Error retrieving delivery status', error: err.message });
  }
};

// Update delivery status
exports.updateDeliveryStatus = async (req, res) => {
  const { orderId, status } = req.body;

  // Validate required fields
  if (!orderId || !status) {
    return res.status(400).json({ message: 'orderId and status are required' });
  }

  // Validate status against allowed enums
  const allowedStatuses = ['preparing', 'on the way', 'delivered'];
  if (!allowedStatuses.includes(status.toLowerCase())) {
    return res.status(400).json({ message: `Invalid status. Allowed statuses are: ${allowedStatuses.join(', ')}` });
  }

  try {
    const delivery = await Delivery.findOneAndUpdate(
      { orderId },
      { status: status.toLowerCase() },
      { new: true }
    ).populate('orderId');

    if (!delivery) return res.status(404).json({ message: 'Delivery not found' });
    res.json(delivery);
  } catch (err) {
    console.error('Error updating delivery status:', err);
    res.status(500).json({ message: 'Error updating delivery status', error: err.message });
  }
};

// Add a new delivery
exports.addDelivery = async (req, res) => {
  const { orderId, address, status, deliveryDate } = req.body;

  // Validate required fields
  if (!orderId || !address || !status) {
    return res.status(400).json({ message: 'orderId, address, and status are required' });
  }

  // Validate status against allowed enums
  const allowedStatuses = ['preparing', 'on the way', 'delivered'];
  if (!allowedStatuses.includes(status.toLowerCase())) {
    return res.status(400).json({ message: `Invalid status. Allowed statuses are: ${allowedStatuses.join(', ')}` });
  }

  try {
    // Check if the order exists
    const orderExists = await Order.findById(orderId);
    if (!orderExists) {
      return res.status(404).json({ message: 'Order not found' });
    }

    // Check if a delivery already exists for this order
    const existingDelivery = await Delivery.findOne({ orderId });
    if (existingDelivery) {
      return res.status(409).json({ message: 'Delivery for this order already exists' });
    }

    // Create a new delivery
    const newDelivery = new Delivery({
      orderId,
      address,
      status: status.toLowerCase(),
      deliveryDate: deliveryDate ? new Date(deliveryDate) : undefined,
    });

    // Save to the database
    const savedDelivery = await newDelivery.save();

    // Populate the order details (Mongoose 6.x syntax)
    await savedDelivery.populate('orderId');

    res.status(201).json({
      message: 'Delivery added successfully',
      delivery: savedDelivery,
    });
  } catch (err) {
    console.error('Error adding delivery:', err);
    res.status(500).json({
      message: 'Error adding delivery',
      error: err.message,
    });
  }
};
