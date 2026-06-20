const Product = require('../models/productModel');

// Controller function to get all products (GET)
const getAllProducts = async (req, res) => {
  try {
    const products = await Product.find();
    res.status(200).json(products);
  } catch (error) {
    console.error(error);
    res.status(500).json({ message: 'Failed to retrieve products' });
  }
};

// Controller function to add a new product (POST)
const addProduct = async (req, res) => {
  try {
    const { name, description, price, category, stock, imageUrl } = req.body;

    // Create a new product instance
    const product = new Product({
      name,
      description,
      price,
      category,
      stock,
      imageUrl,  // Optional, image may not be required
    });

    // Save product to the database
    await product.save();

    // Send back the saved product as response
    res.status(201).json(product);
  } catch (error) {
    console.error(error);
    res.status(500).json({ message: 'Failed to add product' });
  }
};

module.exports = { addProduct, getAllProducts };
