// controllers/orderController.js
const Order = require('../models/orderModel');

// Create new order
exports.createOrder = async (req, res) => {
  const { products, totalAmount } = req.body;

  try {
    const order = new Order({ products, totalAmount });
    await order.save();
    res.status(201).json({ message: 'Order created successfully', order });
  } catch (err) {
    res.status(500).json({ message: 'Error creating order', error: err });
  }
};

// Get all orders
exports.getOrders = async (req, res) => {
  try {
    const orders = await Order.find();
    res.json(orders);
  } catch (err) {
    res.status(500).json({ message: 'Error retrieving orders', error: err });
  }
};
