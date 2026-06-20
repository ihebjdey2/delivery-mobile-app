// controllers/wishlistController.js
const Wishlist = require('../models/wishlistModel');
const Product = require('../models/productModel');

// Add product to wishlist
exports.addToWishlist = async (req, res) => {
  const { productId } = req.body;

  try {
    const product = await Product.findById(productId);
    if (!product) return res.status(404).json({ message: 'Product not found' });

    // Find or create a wishlist
    let wishlist = await Wishlist.findOne();
    if (!wishlist) {
      // If no wishlist exists, create one with the first product
      wishlist = new Wishlist({ products: [productId] });
      await wishlist.save();
    } else {
      // If wishlist exists, check if product is already in wishlist
      if (!wishlist.products.includes(productId)) {
        wishlist.products.push(productId);
        await wishlist.save();
      } else {
        return res.status(400).json({ message: 'Product already in wishlist' });
      }
    }

    res.status(200).json({ message: 'Product added to wishlist', wishlist });
  } catch (err) {
    res.status(500).json({ message: 'Error adding to wishlist', error: err });
  }
};

// Get wishlist
exports.getWishlist = async (req, res) => {
  try {
    const wishlist = await Wishlist.findOne().populate('products');
    if (!wishlist) return res.status(404).json({ message: 'Wishlist not found' });
    res.json(wishlist);
  } catch (err) {
    res.status(500).json({ message: 'Error retrieving wishlist', error: err });
  }
};

// Remove product from wishlist
exports.removeFromWishlist = async (req, res) => {
  const { productId } = req.body;

  try {
    // Find the wishlist
    const wishlist = await Wishlist.findOne();
    if (!wishlist) return res.status(404).json({ message: 'Wishlist not found' });

    // Find the product in the wishlist
    const productIndex = wishlist.products.indexOf(productId);
    if (productIndex === -1) return res.status(404).json({ message: 'Product not in wishlist' });

    // Remove the product from the wishlist
    wishlist.products.splice(productIndex, 1);
    await wishlist.save();

    res.status(200).json({ message: 'Product removed from wishlist', wishlist });
  } catch (err) {
    res.status(500).json({ message: 'Error removing from wishlist', error: err });
  }
};
