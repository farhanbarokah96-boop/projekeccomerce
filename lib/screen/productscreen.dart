import 'package:flutter/material.dart';

import '../chekcout/cartsservice.dart';



class ProductScreen extends StatefulWidget {
  final CartService cartService;

  const ProductScreen({required this.cartService, super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  String _selectedCategory = 'Semua';
  String _selectedSort = 'Terbaru';

  late final List<_Product> _allProducts = [
    _Product(
      id: '1',
      name: 'Arabika Sumatera',
      category: 'Arabika',
      price: 85000,
      rating: 4.8,
      reviews: 245,
      image: '☕',
    ),
    _Product(
      id: '2',
      name: 'Robusta Lampung',
      category: 'Robusta',
      price: 65000,
      rating: 4.5,
      reviews: 189,
      image: '☕',
    ),
    _Product(
      id: '3',
      name: 'Blend Espresso',
      category: 'Blend',
      price: 75000,
      rating: 4.7,
      reviews: 312,
      image: '☕',
    ),
    _Product(
      id: '4',
      name: 'Specialty Single Origin',
      category: 'Arabika',
      price: 95000,
      rating: 4.9,
      reviews: 156,
      image: '☕',
    ),
    _Product(
      id: '5',
      name: 'Robusta Strong',
      category: 'Robusta',
      price: 60000,
      rating: 4.3,
      reviews: 98,
      image: '☕',
    ),
    _Product(
      id: '6',
      name: 'Blend Premium',
      category: 'Blend',
      price: 85000,
      rating: 4.6,
      reviews: 203,
      image: '☕',
    ),
    _Product(
      id: '7',
      name: 'Arabika Java',
      category: 'Arabika',
      price: 78000,
      rating: 4.7,
      reviews: 167,
      image: '☕',
    ),
    _Product(
      id: '8',
      name: 'Robusta Blend',
      category: 'Blend',
      price: 70000,
      rating: 4.4,
      reviews: 145,
      image: '☕',
    ),
  ];

  List<_Product> get _filteredProducts {
    var products = _selectedCategory == 'Semua'
        ? _allProducts
        : _allProducts.where((p) => p.category == _selectedCategory).toList();

    // Sort
    if (_selectedSort == 'Harga Terendah') {
      products.sort((a, b) => a.price.compareTo(b.price));
    } else if (_selectedSort == 'Harga Tertinggi') {
      products.sort((a, b) => b.price.compareTo(a.price));
    } else if (_selectedSort == 'Rating') {
      products.sort((a, b) => b.rating.compareTo(a.rating));
    }

    return products;
  }

  void _showProductDialog({_Product? product}) {
    final nameController = TextEditingController(text: product?.name ?? '');
    final priceController =
        TextEditingController(text: product?.price.toString() ?? '');
    final ratingController =
        TextEditingController(text: product?.rating.toString() ?? '');
    final reviewsController =
        TextEditingController(text: product?.reviews.toString() ?? '');
    String selectedCategory = product?.category ?? 'Arabika';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(product == null ? 'Tambah Produk' : 'Edit Produk'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Nama Produk',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'Kategori',
                  border: OutlineInputBorder(),
                ),
                items: ['Arabika', 'Robusta', 'Blend']
                    .map((category) => DropdownMenuItem(
                          value: category,
                          child: Text(category),
                        ))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    selectedCategory = value;
                  }
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: priceController,
                decoration: const InputDecoration(
                  labelText: 'Harga',
                  border: OutlineInputBorder(),
                  prefixText: 'Rp ',
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: ratingController,
                decoration: const InputDecoration(
                  labelText: 'Rating (0-5)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: reviewsController,
                decoration: const InputDecoration(
                  labelText: 'Jumlah Review',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6F4E37),
            ),
            onPressed: () {
              if (nameController.text.isEmpty ||
                  priceController.text.isEmpty ||
                  ratingController.text.isEmpty ||
                  reviewsController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Semua field harus diisi')),
                );
                return;
              }

              if (product == null) {
                // CREATE
                final newProduct = _Product(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  name: nameController.text,
                  category: selectedCategory,
                  price: int.parse(priceController.text),
                  rating: double.parse(ratingController.text),
                  reviews: int.parse(reviewsController.text),
                  image: '☕',
                );
                setState(() => _allProducts.add(newProduct));
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Produk berhasil ditambahkan')),
                );
              } else {
                // UPDATE
                final index =
                    _allProducts.indexWhere((p) => p.id == product.id);
                if (index != -1) {
                  setState(() {
                    _allProducts[index] = _Product(
                      id: product.id,
                      name: nameController.text,
                      category: selectedCategory,
                      price: int.parse(priceController.text),
                      rating: double.parse(ratingController.text),
                      reviews: int.parse(reviewsController.text),
                      image: '☕',
                    );
                  });
                }
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Produk berhasil diperbarui')),
                );
              }
            },
            child: Text(product == null ? 'Tambah' : 'Perbarui'),
          ),
        ],
      ),
    );
  }

  void _deleteProduct(_Product product) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Produk'),
        content: Text('Apakah Anda yakin ingin menghapus "${product.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            onPressed: () {
              setState(() => _allProducts.removeWhere((p) => p.id == product.id));
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Produk berhasil dihapus')),
              );
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  void _addToCart(_Product product) {
    final cartItem = CartItem(
      id: product.id,
      name: product.name,
      category: product.category,
      price: product.price,
      image: product.image,
      quantity: 1,
    );

    widget.cartService.addItem(cartItem);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} ditambahkan ke keranjang'),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'Buka',
          onPressed: () {
            // Bisa dinavigasikan ke checkout screen jika diperlukan
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF9F6),
      appBar: AppBar(
        title: const Text('Produk Kopi'),
        backgroundColor: const Color(0xFF6F4E37),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Filter Section
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Kategori',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6F4E37),
                  ),
                ),
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _FilterChip(
                        label: 'Semua',
                        isSelected: _selectedCategory == 'Semua',
                        onTap: () {
                          setState(() => _selectedCategory = 'Semua');
                        },
                      ),
                      _FilterChip(
                        label: 'Arabika',
                        isSelected: _selectedCategory == 'Arabika',
                        onTap: () {
                          setState(() => _selectedCategory = 'Arabika');
                        },
                      ),
                      _FilterChip(
                        label: 'Robusta',
                        isSelected: _selectedCategory == 'Robusta',
                        onTap: () {
                          setState(() => _selectedCategory = 'Robusta');
                        },
                      ),
                      _FilterChip(
                        label: 'Blend',
                        isSelected: _selectedCategory == 'Blend',
                        onTap: () {
                          setState(() => _selectedCategory = 'Blend');
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Sort Dropdown
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Urutkan',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6F4E37),
                      ),
                    ),
                    DropdownButton<String>(
                      value: _selectedSort,
                      items: ['Terbaru', 'Harga Terendah', 'Harga Tertinggi', 'Rating']
                          .map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() => _selectedSort = newValue);
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Products Grid
          Expanded(
            child: _filteredProducts.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.coffee_outlined,
                          size: 64,
                          color: Colors.grey.shade300,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Produk tidak tersedia',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      childAspectRatio: 0.75,
                    ),
                    itemCount: _filteredProducts.length,
                    itemBuilder: (context, index) {
                      return _ProductCardLarge(
                        product: _filteredProducts[index],
                        onEdit: () => _showProductDialog(
                            product: _filteredProducts[index]),
                        onDelete: () => _deleteProduct(_filteredProducts[index]),
                        onAddToCart: () => _addToCart(_filteredProducts[index]),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF6F4E37),
        onPressed: () => _showProductDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF6F4E37) : Colors.white,
            border: Border.all(
              color: const Color(0xFF6F4E37),
              width: isSelected ? 0 : 1,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : const Color(0xFF6F4E37),
              fontWeight: FontWeight.w500,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }
}

class _Product {
  final String id;
  final String name;
  final String category;
  final int price;
  final double rating;
  final int reviews;
  final String image;

  _Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.rating,
    required this.reviews,
    required this.image,
  });
}

class _ProductCardLarge extends StatelessWidget {
  final _Product product;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onAddToCart;

  const _ProductCardLarge({
    required this.product,
    required this.onEdit,
    required this.onDelete,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onTap: () {},
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Image
                Container(
                  height: 120,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8DCC8),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                  ),
                  child: Stack(
                    children: [
                      Center(
                        child: Text(
                          product.image,
                          style: const TextStyle(fontSize: 60),
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.orange.shade400,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            product.category,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Product Info
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: Color(0xFF333333),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.star_rounded,
                              size: 14, color: Colors.amber),
                          const SizedBox(width: 2),
                          Text(
                            '${product.rating}',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF333333),
                            ),
                          ),
                          Text(
                            ' (${product.reviews})',
                            style: const TextStyle(
                              fontSize: 10,
                              color: Color(0xFF999999),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Rp ${product.price ~/ 1000}K',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: Color(0xFF6F4E37),
                            ),
                          ),
                          GestureDetector(
                            onTap: onAddToCart,
                            child: Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color: const Color(0xFF6F4E37),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Icon(
                                Icons.add,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        // Edit & Delete Buttons
        Positioned(
          top: 4,
          left: 4,
          child: Row(
            children: [
              GestureDetector(
                onTap: onEdit,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.blue.shade400,
                    borderRadius: BorderRadius.circular(6),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.edit,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              GestureDetector(
                onTap: onDelete,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.red.shade400,
                    borderRadius: BorderRadius.circular(6),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.delete,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}