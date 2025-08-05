import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Money Transfer',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const TransferPage(),
    );
  }
}

class TransferPage extends StatefulWidget {
  const TransferPage({super.key});

  @override
  _TransferPageState createState() => _TransferPageState();
}

class _TransferPageState extends State<TransferPage> {
  int _currentPage = 0;
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _pinController = TextEditingController();
  String recipientName = '';
  String amount = '';
  bool isProcessing = false;

  @override
  void dispose() {
    // Clean up controllers when the widget is removed
    _searchController.dispose();
    _amountController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  // Navigate to the next page
  void _navigateToNextPage() {
    setState(() {
      if (_currentPage < 2) {
        _currentPage++;
      }
    });
  }

  // Navigate to the previous page
  void _navigateToPreviousPage() {
    setState(() {
      if (_currentPage > 0) {
        _currentPage--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade900,
      appBar: AppBar(
          backgroundColor: Colors.blue.shade900,
          elevation: 0,
          title: const Text(
            'Transfer Money',
            style: TextStyle(
                fontWeight: FontWeight.bold, fontSize: 22, color: Colors.white),
          ),
          centerTitle: true,
          leading: _currentPage > 0
              ? IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: _navigateToPreviousPage,
                )
              : null),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        child: _buildPage(_currentPage),
      ),
    );
  }

  // Build the appropriate page based on the index
  Widget _buildPage(int pageIndex) {
    switch (pageIndex) {
      case 0:
        return _buildSearchScreen();
      case 1:
        return _buildConfirmationScreen();
      case 2:
        return _buildSuccessScreen();
      default:
        return const Center(child: Text('Invalid page'));
    }
  }

  // First Screen: Search for recipient and enter amount
  Widget _buildSearchScreen() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Transfer money to',
            style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
          ),

          const SizedBox(height: 12),

          const Text(
            'Enter name, phone number, or account number',
            style: TextStyle(fontSize: 16, color: Colors.white70),
          ),

          const SizedBox(height: 20),

          // Recipient Input Field
          TextField(
            controller: _searchController, // Link to the search controller
            style: const TextStyle(color: Colors.white),
            decoration: _inputDecoration('Recipient Name / Phone / Account'),
          ),

          const SizedBox(height: 16),

          // Amount Input Field
          TextField(
            controller: _amountController, // Link to the amount controller
            keyboardType: TextInputType.number, // Show numeric keyboard
            style: const TextStyle(color: Colors.white),
            decoration: _inputDecoration('Enter Amount'),
          ),

          const SizedBox(height: 20),

          // Continue Button
          ElevatedButton(
            onPressed: () {
              if (_searchController.text.isEmpty ||
                  _amountController.text.isEmpty) {
                _showErrorSnackbar(
                    'Please fill all fields'); // Show error if fields are empty
              } else {
                setState(() {
                  recipientName = _searchController.text;
                  amount = '\$${_amountController.text}';
                });
                _navigateToNextPage();
              }
            },
            style: _buttonStyle(),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }

  // Second Screen: Confirm transfer and enter PIN
  Widget _buildConfirmationScreen() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Confirm Transfer',
            style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
          ),

          const SizedBox(height: 20),

          // Recipient Details
          ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.orangeAccent,
              child: Icon(Icons.person, color: Colors.white),
            ),
            title: Text(
              recipientName,
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
            subtitle: Text(
              'Amount: $amount',
              style: const TextStyle(fontSize: 16, color: Colors.white70),
            ),
          ),

          const SizedBox(height: 20),

          // PIN Input Field
          TextField(
            controller: _pinController,
            obscureText: true,
            keyboardType: TextInputType.number,
            style: const TextStyle(color: Colors.white),
            decoration: _inputDecoration('Enter PIN'),
          ),

          const SizedBox(height: 20),

          // Confirm Transfer Button
          ElevatedButton(
            onPressed: () {
              if (_pinController.text.length < 4) {
                _showErrorSnackbar('Invalid PIN');
              } else {
                _navigateToNextPage();
              }
            },
            style: _buttonStyle(),
            child: isProcessing
                ? const CircularProgressIndicator(color: Colors.white)
                : const Text('Confirm Transfer'),
          ),
        ],
      ),
    );
  }

  // Third Screen: Success Message
  Widget _buildSuccessScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.check_circle, color: Colors.greenAccent, size: 80),

          const SizedBox(height: 20),

          Text(
            'Success! $amount sent to $recipientName',
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
          ),

          const SizedBox(height: 30),

          // Done Button
          ElevatedButton(
            onPressed: () {
              setState(() {
                _currentPage = 0; // Reset to the first page
                _searchController.clear(); // Clear recipient input
                _amountController.clear(); // Clear amount input
                _pinController.clear(); // Clear PIN input
              });
            },
            style: _buttonStyle(),
            child: const Text('Done'),
          )
        ],
      ),
    );
  }

  // Custom Input Decoration
  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white70),
      filled: true,
      fillColor: Colors.blue.shade800,
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.orangeAccent),
      ),
    );
  }

  // Custom Button Style
  ButtonStyle _buttonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: Colors.orangeAccent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      padding: const EdgeInsets.symmetric(vertical: 14),
    );
  }

  // Show Error SnackBar
  void _showErrorSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text(message, style: const TextStyle(color: Colors.white)),
          backgroundColor: Colors.red),
    );
  }
}
