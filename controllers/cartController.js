// controllers/cartController.js
const Cart = require('../models/cartModel');
const Product = require('../models/productModel');

// Add product to cart
exports.addToCart = async (req, res) => {
  const { productId, quantity } = req.body;

  try {
    const product = await Product.findById(productId);
    if (!product) return res.status(404).json({ message: 'Product not found' });

    // Find or create a cart
    let cart = await Cart.findOne();
    if (!cart) {
      // If no cart exists, create one with the first product
      cart = new Cart({ products: [{ productId, quantity }] });
      await cart.save();
    } else {
      // If cart exists, check if product is already in cart
      const existingProduct = cart.products.find(p => p.productId.toString() === productId);
      if (existingProduct) {
        // If the product is in the cart, update the quantity
        existingProduct.quantity += quantity;
      } else {
        // Otherwise, add the new product to the cart
        cart.products.push({ productId, quantity });
      }
      await cart.save();
    }

    res.status(200).json({ message: 'Product added to cart', cart });
  } catch (err) {
    res.status(500).json({ message: 'Error adding to cart', error: err });
  }
};

// Get cart
exports.getCart = async (req, res) => {
  try {
    const cart = await Cart.findOne().populate('products.productId');
    if (!cart) return res.status(404).json({ message: 'Cart not found' });
    res.json(cart);
  } catch (err) {
    res.status(500).json({ message: 'Error retrieving cart', error: err });
  }
};

// Remove product from cart
exports.removeFromCart = async (req, res) => {
  const { productId } = req.body;

  try {
    // Find the cart
    const cart = await Cart.findOne();
    if (!cart) return res.status(404).json({ message: 'Cart not found' });

    // Find the product in the cart
    const productIndex = cart.products.findIndex(p => p.productId.toString() === productId);
    if (productIndex === -1) return res.status(404).json({ message: 'Product not in cart' });

    // Remove the product from the cart
    cart.products.splice(productIndex, 1);
    await cart.save();

    res.status(200).json({ message: 'Product removed from cart', cart });
  } catch (err) {
    res.status(500).json({ message: 'Error removing from cart', error: err });
  }
};
