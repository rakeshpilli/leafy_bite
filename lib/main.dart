// lib/main.dart
import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:async';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  // Ensure Flutter binding is initialized for assets and packages
  WidgetsFlutterBinding.ensureInitialized();
  runApp(LeafyBiteApp());
}

class LeafyBiteApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Leafy Bite',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFAEE6A3),
          foregroundColor: Colors.black87,
        ),
      ),
      // App starts at LoadingPage to check login status
      home: LoadingPage(),
    );
  }
}

// --------------------------- NEW: LOADING PAGE (Handles One-Time Login) ---------------------------

class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  // Checks local storage to see if the user is already logged in
  void _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final userName = prefs.getString('userName');

    // Simulate a brief loading time
    await Future.delayed(const Duration(milliseconds: 1000));

    if (!mounted) return;

    if (userName != null && userName.isNotEmpty) {
      // User is logged in, go directly to Home Page
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage(userName: userName)),
      );
    } else {
      // User is NOT logged in, go to Login Page
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo.png',
                height: 120,
                errorBuilder: (_, __, ___) => const Icon(Icons.shopping_bag,
                    size: 80, color: Colors.green)),
            const SizedBox(height: 20),
            const Text('Leafy Bite',
                style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.green)),
            const SizedBox(height: 40),
            const CircularProgressIndicator(color: Colors.green),
          ],
        ),
      ),
    );
  }
}

// --------------------------- PRODUCT DATA ---------------------------
final List<Map<String, dynamic>> paanItems = [
  {
    "name": "Chocolate Paan",
    "price": 49,
    "mrp": 60,
    "image": "assets/images/chocolate_paan.png"
  },
  {
    "name": "Dryfruit Paan",
    "price": 59,
    "mrp": 75,
    "image": "assets/images/dryfruit_paan.png"
  },
  {
    "name": "Meeta Paan",
    "price": 39,
    "mrp": 45,
    "image": "assets/images/meeta_paan.png"
  },
  {
    "name": "Fire Paan",
    "price": 79,
    "mrp": 85,
    "image": "assets/images/fire_paan.png"
  },
  {
    "name": "Sadha Paan",
    "price": 19,
    "mrp": 25,
    "image": "assets/images/sadha_paan.png"
  },
  {
    "name": "Axe Paan",
    "price": 35,
    "mrp": 40,
    "image": "assets/images/axe_paan.png"
  },
  {
    "name": "Zarda Paan",
    "price": 20,
    "mrp": 20,
    "image": "assets/images/zarda_paan.png"
  },
  {
    "name": "Butterscotch Paan",
    "price": 39,
    "mrp": 45,
    "image": "assets/images/butterscotch_paan.png"
  },
];

final List<Map<String, dynamic>> cigaretteItems = [
  {
    "name": "Classic Connect",
    "price": 299,
    "mrp": 310,
    "image": "assets/images/classic_connect.png"
  },
  {
    "name": "Classic Iceburst",
    "price": 339,
    "mrp": 350,
    "image": "assets/images/classic_iceburst.png"
  },
  {
    "name": "Kings",
    "price": 170,
    "mrp": 180,
    "image": "assets/images/kings.png"
  },
  {
    "name": "Lights",
    "price": 170,
    "mrp": 180,
    "image": "assets/images/lights.png"
  },
  {
    "name": "Mini Advance",
    "price": 99,
    "mrp": 105,
    "image": "assets/images/mini_advance.png"
  },
  {
    "name": "Advance",
    "price": 339,
    "mrp": 350,
    "image": "assets/images/advance.png"
  },
  {
    "name": "Indie Mint",
    "price": 99,
    "mrp": 105,
    "image": "assets/images/indie_mint.png"
  },
  {
    "name": "Black Filter",
    "price": 169,
    "mrp": 175,
    "image": "assets/images/black_filter.png"
  },
  {
    "name": "Shift",
    "price": 199,
    "mrp": 205,
    "image": "assets/images/shift.png"
  },
  {"name": "Silk", "price": 225, "mrp": 230, "image": "assets/images/silk.png"},
  {
    "name": "Red Wills",
    "price": 95,
    "mrp": 100,
    "image": "assets/images/red_wills.png"
  },
  {
    "name": "Bristol",
    "price": 69,
    "mrp": 75,
    "image": "assets/images/bristol.png"
  },
  {
    "name": "Charms",
    "price": 69,
    "mrp": 75,
    "image": "assets/images/charms.png"
  },
  {
    "name": "Chota Gold",
    "price": 99,
    "mrp": 100,
    "image": "assets/images/chota_gold.png"
  },
];

final List<Map<String, dynamic>> softDrinks = [
  {
    "name": "Coca Cola",
    "price": 35,
    "mrp": 40,
    "image": "assets/images/coca_cola.png"
  },
  {"name": "Pepsi", "price": 35, "mrp": 40, "image": "assets/images/pepsi.png"},
  {"name": "Fanta", "price": 30, "mrp": 40, "image": "assets/images/fanta.png"},
  {"name": "7 Up", "price": 30, "mrp": 40, "image": "assets/images/7 up.png"},
  {
    "name": "Sprite",
    "price": 35,
    "mrp": 40,
    "image": "assets/images/sprite.png"
  },
  {"name": "Limca", "price": 20, "mrp": 19, "image": "assets/images/limca.png"},
  {
    "name": "Mountain Dew",
    "price": 19,
    "mrp": 20,
    "image": "assets/images/mountain_dew.png"
  },
  {"name": "Sting", "price": 19, "mrp": 20, "image": "assets/images/sting.png"},
  {
    "name": "Red Bull",
    "price": 115,
    "mrp": 125,
    "image": "assets/images/redbull.png"
  },
  {
    "name": "Diet Coke",
    "price": 40,
    "mrp": 50,
    "image": "assets/images/diet_coke.png"
  },
  {
    "name": "Thumbs Up",
    "price": 19,
    "mrp": 20,
    "image": "assets/images/thumbs_up.png"
  },
  {"name": "Mazza", "price": 19, "mrp": 20, "image": "assets/images/mazza.png"},
];

final List<Map<String, dynamic>> mouthFresheners = [
  {
    "name": "Center Fresh",
    "price": 1,
    "mrp": 1,
    "image": "assets/images/center_fresh.png"
  },
  {
    "name": "Doublemint",
    "price": 10,
    "mrp": 15,
    "image": "assets/images/doublemint.png"
  },
  {"name": "Orbit", "price": 10, "mrp": 15, "image": "assets/images/orbit.png"},
  {
    "name": "Pass Pass",
    "price": 20,
    "mrp": 25,
    "image": "assets/images/pass_pass.png"
  },
  {"name": "Pearls", "price": 1, "mrp": 1, "image": "assets/images/pearls.png"},
  {
    "name": "Rajnigandha",
    "price": 24,
    "mrp": 25,
    "image": "assets/images/rajnigandha.png"
  },
  {
    "name": "Mentos",
    "price": 9,
    "mrp": 10,
    "image": "assets/images/mentos.png"
  },
  {
    "name": "Tic Tac",
    "price": 15,
    "mrp": 20,
    "image": "assets/images/tic_tac.png"
  },
  {
    "name": "snickers",
    "price": 45,
    "mrp": 50,
    "image": "assets/images/snickers.png"
  },
];

Map<String, Map<String, dynamic>> buildMasterLookup() {
  final Map<String, Map<String, dynamic>> m = {};
  for (var it in [
    ...paanItems,
    ...cigaretteItems,
    ...softDrinks,
    ...mouthFresheners
  ]) {
    final String key = (it['name'] ?? '').toString();
    if (key.isNotEmpty) {
      m[key] = {
        'name': key,
        'price': (it['price'] is int) ? it['price'] as int : 0,
        'mrp': (it['mrp'] is int) ? it['mrp'] as int : (it['price'] ?? 0),
        'image': (it['image'] ?? 'null').toString(),
      };
    }
  }
  return m;
}

// --------------------------- LOGIN PAGE ---------------------------

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();

  bool _showPhone = false;
  bool _showOtp = false;
  bool _isSending = false;
  String _generatedOtp = '';
  String _enteredPhone = '';

  void _continueWithName() {
    if (_nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enter your name')));
      return;
    }
    setState(() => _showPhone = true);
  }

  Future<void> _generateOtp() async {
    final phone = _phoneController.text.trim();
    if (!RegExp(r'^\d{10}$').hasMatch(phone)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Enter a valid 10-digit mobile number')));
      return;
    }
    setState(() {
      _isSending = true;
      _enteredPhone = phone;
    });
    await Future.delayed(const Duration(milliseconds: 800));
    _generatedOtp = (1000 + Random().nextInt(9000)).toString();
    setState(() {
      _isSending = false;
      _showOtp = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('OTP sent to $phone (Test: $_generatedOtp)')));
  }

  void _verifyOtpAndContinue() async {
    if (_otpController.text.trim() != _generatedOtp) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Invalid OTP')));
      return;
    }

    // SAVE LOGIN STATE
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userName', _nameController.text.trim());

    // Successfully verified, now navigate and clear state
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
          builder: (_) => HomePage(userName: _nameController.text.trim())),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  // Text field style using UnderlineInputBorder
  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    TextInputType keyboard = TextInputType.text,
    bool obscure = false,
    int? maxLength,
    bool readOnly = false,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboard,
      obscureText: obscure,
      maxLength: maxLength,
      readOnly: readOnly,
      style: const TextStyle(color: Colors.black87),
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        counterText: '',
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        // Using UnderlineInputBorder
        border: UnderlineInputBorder(
            borderRadius: BorderRadius.circular(0),
            borderSide: const BorderSide(color: Colors.black45)),
        enabledBorder: UnderlineInputBorder(
            borderRadius: BorderRadius.circular(0),
            borderSide: const BorderSide(color: Colors.black45)),
        focusedBorder: UnderlineInputBorder(
            borderRadius: BorderRadius.circular(0),
            borderSide: const BorderSide(color: Colors.green, width: 2.0)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Determine if fields should be read-only based on OTP visibility
    final isReadOnly = _showOtp;

    return Scaffold(
      // full-screen leaf background
      body: Container(
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/images/login_bg.png'),
                fit: BoxFit.cover)),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              // logo
              Image.asset('assets/images/logo.png',
                  height: 95,
                  errorBuilder: (_, __, ___) => const SizedBox(height: 88)),
              const SizedBox(height: 12),
              const Text('Welcome to Leafy Bite',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),

              // Name field (always visible, read-only if OTP is active)
              _buildTextField(
                  controller: _nameController,
                  hint: 'Enter your name',
                  readOnly: isReadOnly),
              const SizedBox(height: 12),

              // Continue Button
              if (!_showPhone && !_showOtp)
                Align(
                  alignment: Alignment.center, // Centered
                  child: TextButton(
                    onPressed: _continueWithName,
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.black,
                      backgroundColor: const Color(0xFFBDECB6).withOpacity(0.7),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4)),
                    ),
                    child: const Text('Continue',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),

              // Phone field
              if (_showPhone || _showOtp) ...[
                _buildTextField(
                    controller: _phoneController,
                    hint: 'Enter your 10-digit mobile number',
                    keyboard: TextInputType.phone,
                    maxLength: 10,
                    readOnly: isReadOnly),
                const SizedBox(height: 8),

                // Generate OTP Button
                if (!_showOtp)
                  Align(
                    alignment: Alignment.center, // Centered
                    child: TextButton(
                      onPressed: _isSending ? null : _generateOtp,
                      style: TextButton.styleFrom(
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4)),
                      child: Text(
                        _isSending ? 'Sending...' : 'Generate OTP',
                        style: TextStyle(
                            color: _isSending ? Colors.grey : Colors.black,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  )
                else
                  const SizedBox(height: 12),
              ],

              // OTP field and Verify button (PERSISTENT until login)
              if (_showOtp) ...[
                _buildTextField(
                    controller: _otpController,
                    hint: 'Enter 4-digit OTP',
                    keyboard: TextInputType.number,
                    maxLength: 4),
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text('Test OTP: $_generatedOtp',
                      style:
                          const TextStyle(fontSize: 14, color: Colors.green)),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _verifyOtpAndContinue,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFCCF0C2),
                        foregroundColor: Colors.black),
                    child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        child: Text('Verify & Continue')),
                  ),
                )
              ],
            ]),
          ),
        ),
      ),
    );
  }
}

// --------------------------- PRODUCT DETAIL PAGE ---------------------------

class ProductDetailPage extends StatelessWidget {
  final Map<String, dynamic> item;
  final String heroTag;
  final String emoji;
  final void Function(String name, int delta) onAddToCart;

  ProductDetailPage({
    super.key,
    required this.item,
    required this.heroTag,
    required this.emoji,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    final name = item['name'] as String;
    final price = item['price'] as int;
    final mrp = item['mrp'] as int;
    final image = item['image'] as String;

    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Animation for Image
            Center(
              child: Hero(
                tag: heroTag,
                child: Container(
                  height: 250,
                  width: 250,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 2,
                        blurRadius: 5,
                      ),
                    ],
                  ),
                  child: (image != 'null')
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.asset(image,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => Center(
                                  child: Text(emoji,
                                      style: const TextStyle(fontSize: 80)))),
                        )
                      : Center(
                          child: Text(emoji,
                              style: const TextStyle(fontSize: 80))),
                ),
              ),
            ),
            const SizedBox(height: 24),

            Text(name,
                style:
                    const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),

            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text('₹$price',
                    style: const TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.w800,
                        fontSize: 28)),
                if (mrp > price) const SizedBox(width: 12),
                if (mrp > price)
                  Text('₹$mrp',
                      style: const TextStyle(
                          color: Colors.grey,
                          decoration: TextDecoration.lineThrough,
                          fontSize: 18)),
              ],
            ),
            const SizedBox(height: 20),

            // Description Placeholder
            const Text(
              'A delightful and premium offering from Leafy Bite. Experience the authentic taste and fine ingredients. Perfect for refreshing your mood!',
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
            const SizedBox(height: 40),

            // Add to Cart Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  onAddToCart(name, 1);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$name added to cart!')),
                  );
                  Navigator.pop(context); // Go back to Home Page
                },
                icon: const Icon(Icons.shopping_cart_outlined),
                label: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14.0),
                  child: Text('Add to Cart', style: TextStyle(fontSize: 18)),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --------------------------- HOME PAGE ---------------------------

class HomePage extends StatefulWidget {
  final String userName;
  HomePage({super.key, required this.userName});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Map<String, int> _cart = {};
  late Map<String, Map<String, dynamic>> _master;
  String _search = '';
  // Note: Order status will track cancellation. 0 = Placed, 1 = Cancelled
  final List<Map<String, dynamic>> _orderHistory = [];

  @override
  void initState() {
    super.initState();
    _master = buildMasterLookup();
  }

  void _changeQty(String name, int delta) {
    setState(() {
      final newQ = (_cart[name] ?? 0) + delta;
      if (newQ <= 0)
        _cart.remove(name);
      else
        _cart[name] = newQ;
    });
  }

  int _getTotal() {
    int total = 0;
    _cart.forEach((name, qty) {
      final p = _master[name]?['price'] ?? 0;
      if (p is int) total += p * qty;
    });
    return total;
  }

  void _openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CartPage(
          cart: _cart,
          master: _master,
          onOrderPlaced: (order) {
            setState(() {
              _orderHistory.add(order);
              _cart.clear();
            });
          },
        ),
      ),
    );
  }

  void _openOrderHistory() {
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (_) => OrderHistoryPage(_orderHistory, _setOrderStatus)));
  }

  // Function passed to OrderHistoryPage to update an order status
  void _setOrderStatus(int index, int status) {
    if (index >= 0 && index < _orderHistory.length) {
      setState(() {
        _orderHistory[index]['status'] = status;
      });
    }
  }

  List<Map<String, dynamic>> _filter(List<Map<String, dynamic>> items) {
    if (_search.trim().isEmpty) return items;
    final q = _search.toLowerCase();
    return items
        .where((it) => (it['name'] as String).toLowerCase().contains(q))
        .toList();
  }

  Widget _productCard(Map<String, dynamic> item, String emoji) {
    final name = item['name'] as String;
    final price = _master[name]?['price'] ?? 0;
    final mrp = _master[name]?['mrp'] ?? price;
    final image = _master[name]?['image'] ?? 'null';
    final qty = _cart[name] ?? 0;
    final heroTag = 'product-$name'; // Unique tag for Hero animation

    return GestureDetector(
      onTap: () {
        // Navigate to Product Detail Page with Hero animation
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProductDetailPage(
                item: {
                  'name': name,
                  'price': price,
                  'mrp': mrp,
                  'image': image
                },
                heroTag: heroTag,
                emoji: emoji,
                onAddToCart: _changeQty,
              ),
            ));
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Column(children: [
            Expanded(
              // Hero Widget for smooth transition
              child: Hero(
                tag: heroTag,
                child: (image != 'null')
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(image,
                            // FIX: Use BoxFit.contain for all to ensure the whole image is visible
                            fit: BoxFit.contain,
                            width: double.infinity,
                            errorBuilder: (_, __, ___) => Center(
                                child: Text(emoji,
                                    style: const TextStyle(fontSize: 30)))),
                      )
                    : Center(
                        child:
                            Text(emoji, style: const TextStyle(fontSize: 30))),
              ),
            ),
            const SizedBox(height: 6),
            Text(name,
                textAlign: TextAlign.center,
                style:
                    const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text('₹$price',
                  style: const TextStyle(
                      color: Colors.green, fontWeight: FontWeight.bold)),
              if (mrp > price) const SizedBox(width: 6),
              if (mrp > price)
                Text('₹$mrp',
                    style: const TextStyle(
                        color: Colors.grey,
                        decoration: TextDecoration.lineThrough,
                        fontSize: 12)),
            ]),
            const SizedBox(height: 6),
            // Changed this to a simplified "Add" button group
            SizedBox(
              height: 30,
              child: OutlinedButton(
                onPressed: () => _changeQty(name, 1),
                style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(60, 30),
                    backgroundColor: Colors.green.shade50),
                child: Text(
                  qty > 0 ? 'ADD ($qty)' : 'ADD',
                  style: TextStyle(color: Colors.green.shade700, fontSize: 12),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _section(
      String title, List<Map<String, dynamic>> items, String emoji) {
    final filtered = _filter(items);
    if (filtered.isEmpty && _search.isNotEmpty) return const SizedBox();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (_search.isEmpty)
          Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold))),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: filtered.length,
          // FIX: Slightly increased aspect ratio (0.75) to give images more vertical space
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 0.75,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8),
          itemBuilder: (_, i) => _productCard(filtered[i], emoji),
        ),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalItems = _cart.values.fold<int>(0, (a, b) => a + b);

    return Scaffold(
      appBar: AppBar(
        title:
            const Text('Leafy Bite', style: TextStyle(color: Colors.black87)),
        actions: [
          IconButton(
              icon: const Icon(Icons.history, color: Colors.black87),
              onPressed: _openOrderHistory),
          Stack(children: [
            IconButton(
                icon: const Icon(Icons.shopping_cart, color: Colors.black87),
                onPressed: _openCart),
            if (totalItems > 0)
              Positioned(
                right: 6,
                top: 6,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10)),
                  constraints:
                      const BoxConstraints(minWidth: 18, minHeight: 18),
                  child: Text(totalItems.toString(),
                      textAlign: TextAlign.center,
                      style:
                          const TextStyle(color: Colors.white, fontSize: 11)),
                ),
              )
          ]),
        ],
      ),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            onChanged: (v) => setState(() => _search = v),
            decoration: InputDecoration(
                hintText: 'Search items...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20))),
          ),
        ),
        Expanded(
          child: ListView(children: [
            _section('Paan Items 🍃', paanItems, '🍃'),
            const Divider(height: 3),
            _section('Cigarettes 🚬', cigaretteItems, '🚬'),
            const Divider(height: 1),
            _section('Soft Drinks 🥤', softDrinks, '🥤'),
            const Divider(height: 2),
            _section('Mouth Fresheners 🍬', mouthFresheners, '🍬'),
            const SizedBox(height: 12),
          ]),
        ),
        Container(
          color: const Color(0xFFE8F6E9),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(children: [
            Expanded(child: Text('Items: $totalItems')),
            Text('Total: ₹${_getTotal()}'),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: totalItems == 0 ? null : _openCart,
              style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8FD39B)),
              child:
                  const Text('Checkout', style: TextStyle(color: Colors.black)),
            ),
          ]),
        ),
      ]),
    );
  }
}

// --------------------------- CART PAGE ---------------------------

class CartPage extends StatefulWidget {
  final Map<String, int> cart;
  final Map<String, Map<String, dynamic>> master;
  final void Function(Map<String, dynamic>) onOrderPlaced;

  CartPage(
      {super.key,
      required this.cart,
      required this.master,
      required this.onOrderPlaced});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  String _selectedPayment = 'COD';

  int _getTotal() {
    int total = 0;
    widget.cart.forEach((name, qty) {
      final p = widget.master[name]?['price'] ?? 0;
      if (p is int) total += p * qty;
    });
    return total;
  }

  void _changeQty(String name, int delta) {
    setState(() {
      final newQ = (widget.cart[name] ?? 0) + delta;
      if (newQ <= 0)
        widget.cart.remove(name);
      else
        widget.cart[name] = newQ;
    });
  }

  void _confirmOrder() {
    if (widget.cart.isEmpty) return;
    final order = {
      'items': Map<String, int>.from(widget.cart),
      'total': _getTotal(),
      'payment': _selectedPayment,
      'timestamp': DateTime.now().toString(),
      'status': 0, // 0 = Placed
    };

    // notify parent (Home)
    widget.onOrderPlaced(order);

    // navigate to simple OrderConfirmedPage
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (_) => const OrderConfirmedPage()));
  }

  @override
  Widget build(BuildContext context) {
    final entries = widget.cart.entries.toList();
    final isCartEmpty = entries.isEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text('Your Cart')),
      body: isCartEmpty
          ? const Center(child: Text('🛒 Your cart is empty'))
          : Column(children: [
              Expanded(
                child: ListView.builder(
                  itemCount: entries.length,
                  itemBuilder: (_, i) {
                    final name = entries[i].key;
                    final qty = entries[i].value;
                    final item = widget.master[name] ?? {};
                    final image = (item['image'] ?? 'null').toString();
                    final price = (item['price'] ?? 0) as int;
                    String emoji = '❓';
                    if (paanItems.any((e) => e['name'] == name)) emoji = '🍃';
                    if (cigaretteItems.any((e) => e['name'] == name))
                      emoji = '🚬';
                    if (softDrinks.any((e) => e['name'] == name)) emoji = '🥤';
                    if (mouthFresheners.any((e) => e['name'] == name))
                      emoji = '🍬';

                    return Card(
                      child: ListTile(
                        leading: (image != 'null')
                            ? Image.asset(image,
                                width: 56,
                                height: 56,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Text(emoji,
                                    style: const TextStyle(fontSize: 26)))
                            : Text(emoji, style: const TextStyle(fontSize: 26)),
                        title: Text(name),
                        subtitle: Text('₹$price x $qty = ₹${price * qty}'),
                        trailing:
                            Row(mainAxisSize: MainAxisSize.min, children: [
                          IconButton(
                              icon: const Icon(Icons.remove_circle_outline),
                              onPressed: () => _changeQty(name, -1)),
                          Text('$qty'),
                          IconButton(
                              icon: const Icon(Icons.add_circle_outline),
                              onPressed: () => _changeQty(name, 1)),
                        ]),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(children: [
                  const Text('Payment: '),
                  const SizedBox(width: 8),
                  DropdownButton<String>(
                    value: _selectedPayment,
                    items: ['COD', 'PhonePe', 'Paytm', 'GPay']
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) =>
                        setState(() => _selectedPayment = v ?? 'COD'),
                  ),
                  const Spacer(),
                  Text('Total: ₹${_getTotal()}',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ]),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    bottom: 12.0, left: 16.0, right: 16.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: isCartEmpty ? null : _confirmOrder,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF67B96A),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 28, vertical: 14)),
                    child: const Text('Confirm Order'),
                  ),
                ),
              ),
            ]),
    );
  }
}

// --------------------------- ORDER CONFIRMED PAGE (Simple) ---------------------------

class OrderConfirmedPage extends StatelessWidget {
  const OrderConfirmedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Order Status')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.check_circle_outline,
                size: 84, color: Colors.green),
            const SizedBox(height: 12),
            const Text('Order Placed Successfully!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text(
                'You can check your order history for details and tracking.',
                style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 22),
            ElevatedButton(
              onPressed: () {
                // go back to app home
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8FD39B)),
              child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 24),
                  child: Text('OK', style: TextStyle(color: Colors.black))),
            ),
          ]),
        ),
      ),
    );
  }
}

// --------------------------- INLINE ORDER TRACKER WIDGET ---------------------------

// The widget that runs the animated progress bar simulation
class OrderTrackerCardContent extends StatefulWidget {
  const OrderTrackerCardContent({super.key});

  @override
  _OrderTrackerCardContentState createState() =>
      _OrderTrackerCardContentState();
}

class _OrderTrackerCardContentState extends State<OrderTrackerCardContent> {
  int currentStep = 0;
  late Timer timer;

  final List<String> steps = [
    "Your order is being prepared 🍳",
    "Delivery partner is on the way 🚴‍♂️",
    "Arriving soon 🏠"
  ];

  @override
  void initState() {
    super.initState();

    // Automatically move to next step every 6 seconds
    timer = Timer.periodic(const Duration(seconds: 6), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (currentStep < steps.length - 1) {
        setState(() {
          currentStep++;
        });
      } else {
        timer.cancel(); // stop when final step is reached
      }
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // We use a fixed width for the progress bar animation inside the card content
    final trackWidth = MediaQuery.of(context).size.width -
        2 * 16 -
        2 * 8; // Card padding + list padding

    double positionFactor = (currentStep + 1) / steps.length;
    double iconPosition = (trackWidth - 48) * positionFactor -
        16; // Adjusted calculation for visibility

    // Clamp the position to ensure the icon stays within bounds
    iconPosition = iconPosition.clamp(0.0, trackWidth - 32);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            steps[currentStep],
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.green.shade900,
            ),
          ),
          const SizedBox(height: 20),

          // Progress bar with delivery boy icon
          SizedBox(
            width: double.infinity,
            height: 35,
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                Container(
                  height: 8,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeOut,
                  height: 8,
                  width: trackWidth * positionFactor,
                  decoration: BoxDecoration(
                    color: Colors.green.shade700,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                // Moving delivery icon
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeOut,
                  left: iconPosition,
                  child: const Icon(
                    Icons.delivery_dining,
                    color: Colors.orange,
                    size: 32,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

// --------------------------- ORDER HISTORY PAGE ---------------------------

class OrderHistoryPage extends StatelessWidget {
  final List<Map<String, dynamic>> orders;
  final Function(int index, int status) onSetStatus; // To update order status

  const OrderHistoryPage(this.orders, this.onSetStatus, {super.key});

  // Function to handle order cancellation from history
  Future<void> _cancelOrder(BuildContext context, int originalIndex) async {
    final confirmed = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Confirm Cancellation'),
            content: const Text(
                'Are you sure you want to cancel this order? This action cannot be undone.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('No'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Yes, Cancel',
                    style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
        ) ??
        false;

    if (confirmed) {
      onSetStatus(originalIndex, 1); // 1 = Cancelled
      Navigator.pop(context); // Pop the dialog
      // Use pushReplacement to update the OrderHistoryPage immediately
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (_) => OrderHistoryPage(orders, onSetStatus)));
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(
              'Order #${orders.length - originalIndex} has been cancelled.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    // Reverse the list so the newest order is at the top.
    final reversedOrders = orders.reversed.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order History 📜'),
      ),
      body: reversedOrders.isEmpty
          ? const Center(
              child:
                  Text('No orders yet. Place an order from the home screen!'))
          : ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: reversedOrders.length,
              itemBuilder: (context, index) {
                final reversedIndex = index;
                final originalIndex = orders.length - 1 - reversedIndex;

                final order = reversedOrders[reversedIndex];
                final total = order['total'] as int;
                final payment = order['payment'] as String;
                final status =
                    order['status'] as int? ?? 0; // Default to 0 (Placed)
                final isCancelled = status == 1;

                final timestamp = DateTime.parse(order['timestamp'] as String);
                final formattedTime =
                    DateFormat('MMM d, h:mm a').format(timestamp);
                final items = order['items'] as Map<String, int>;

                final showTrackContent = !isCancelled;
                final showCancelButton = (reversedIndex == 0 && !isCancelled);

                return Card(
                  color: isCancelled ? Colors.red.shade50 : Colors.white,
                  margin: const EdgeInsets.symmetric(vertical: 8.0),
                  elevation: 2,
                  child: ExpansionTile(
                    tilePadding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    title: Text(
                      'Order #${orders.length - reversedIndex} ${isCancelled ? '(Cancelled)' : ''}',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isCancelled ? Colors.red : Colors.black),
                    ),
                    subtitle: Text(
                      'Total: ₹$total | Paid with: $payment',
                    ),
                    trailing: Text(formattedTime,
                        style: const TextStyle(fontSize: 12)),
                    children: [
                      // --- INLINE ORDER TRACKER ---
                      if (showTrackContent) const OrderTrackerCardContent(),

                      // List of items in the order
                      ...items.entries.map((e) => Padding(
                            padding: const EdgeInsets.fromLTRB(20, 4, 16, 4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('${e.key} x${e.value}',
                                    style:
                                        const TextStyle(color: Colors.black87)),
                                // Since we don't have the item price here, we just show the item details
                              ],
                            ),
                          )),
                      const Divider(height: 1),

                      // Action buttons
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            if (showCancelButton)
                              TextButton(
                                onPressed: () =>
                                    _cancelOrder(context, originalIndex),
                                child: const Text('Cancel Order',
                                    style: TextStyle(color: Colors.red)),
                              ),
                            if (showCancelButton && showTrackContent)
                              const SizedBox(width: 12),
                            if (showTrackContent)
                              OutlinedButton.icon(
                                icon: const Icon(Icons.location_on),
                                label: const Text('Full Tracker'),
                                onPressed: () {
                                  // Navigate to the full, separate tracker page (old behavior)
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) =>
                                              const TrackOrderPage()));
                                },
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

// --------------------------- SEPARATE TRACK ORDER PAGE (Kept for Full View) ---------------------------

class TrackOrderPage extends StatefulWidget {
  const TrackOrderPage({super.key});
  @override
  _TrackOrderPageState createState() => _TrackOrderPageState();
}

class _TrackOrderPageState extends State<TrackOrderPage>
    with SingleTickerProviderStateMixin {
  int currentStep = 0;
  late Timer timer;

  final List<String> steps = [
    "Your order is being prepared 🍳",
    "Delivery partner is on the way 🚴‍♂️",
    "Arriving soon 🏠"
  ];

  @override
  void initState() {
    super.initState();

    // Automatically move to next step every 6 seconds
    timer = Timer.periodic(const Duration(seconds: 6), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (currentStep < steps.length - 1) {
        setState(() {
          currentStep++;
        });
      } else {
        timer.cancel(); // stop when final step is reached
      }
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // The total available width for the animation track, excluding padding.
    final trackWidth = MediaQuery.of(context).size.width - 2 * 24;

    double positionFactor = (currentStep + 1) / steps.length;
    double iconPosition = (trackWidth - 48) * positionFactor - 16;

    iconPosition = iconPosition.clamp(0.0, trackWidth - 32);

    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        title: const Text(
          "Track Your Order 🚚",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const SizedBox(height: 40),
            // Current step message
            Text(
              steps[currentStep],
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade900,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),

            // Progress bar with delivery boy icon
            SizedBox(
              width: double.infinity,
              height: 35,
              child: Stack(
                alignment: Alignment.centerLeft,
                children: [
                  Container(
                    height: 8,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeOut,
                    height: 8,
                    width: trackWidth * positionFactor,
                    decoration: BoxDecoration(
                      color: Colors.green.shade700,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  // Moving delivery icon
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeOut,
                    left: iconPosition,
                    child: const Icon(
                      Icons.delivery_dining,
                      color: Colors.orange,
                      size: 32,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 50),

            // Steps list
            Column(
              children: List.generate(steps.length, (index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  child: Row(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 600),
                        height: 35,
                        width: 35,
                        decoration: BoxDecoration(
                          color: index <= currentStep
                              ? Colors.green.shade700
                              : Colors.grey.shade400,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          index == 0
                              ? Icons.restaurant
                              : index == 1
                                  ? Icons.delivery_dining
                                  : Icons.home,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          steps[index],
                          style: TextStyle(
                            fontSize: 18,
                            color: index <= currentStep
                                ? Colors.green.shade900
                                : Colors.grey.shade500,
                            fontWeight: index <= currentStep
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),

            const Spacer(),
            Text(
              "Thanks for ordering with Leafy Bite 🌿",
              style: TextStyle(
                fontStyle: FontStyle.italic,
                fontSize: 16,
                color: Colors.green.shade800,
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
