// models/deliveryModel.js
const mongoose = require('mongoose');

const deliverySchema = new mongoose.Schema({
  orderId: { type: mongoose.Schema.Types.ObjectId, ref: 'Order', required: true },
  address: { type: String, required: true },
  status: { type: String, enum: ['preparing', 'on the way', 'delivered'], default: 'preparing' },
  deliveryDate: { type: Date },
});

const Delivery = mongoose.model('Delivery', deliverySchema);

module.exports = Delivery;
