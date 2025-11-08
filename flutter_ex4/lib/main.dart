import 'package:flutter/material.dart';

void main() {
  runApp(BudgetCalculatorApp());
}

class BudgetCalculatorApp extends StatelessWidget {
  const BudgetCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Budget Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: BudgetCalculatorScreen(),
    );
  }
}

class BudgetCalculatorScreen extends StatefulWidget {
  const BudgetCalculatorScreen({super.key});

  @override
  _BudgetCalculatorScreenState createState() => _BudgetCalculatorScreenState();
}

class _BudgetCalculatorScreenState extends State<BudgetCalculatorScreen> {
  final TextEditingController _incomeController = TextEditingController();
  final TextEditingController _rentController = TextEditingController();
  final TextEditingController _foodController = TextEditingController();
  final TextEditingController _transportController = TextEditingController();
  final TextEditingController _otherController = TextEditingController();

  double _remainingBalance = 0.0;
  String _message = '';
  Color _messageColor = Colors.black;

  void _calculateBalance() {
    setState(() {
      double income = double.tryParse(_incomeController.text) ?? 0;
      double rent = double.tryParse(_rentController.text) ?? 0;
      double food = double.tryParse(_foodController.text) ?? 0;
      double transport = double.tryParse(_transportController.text) ?? 0;
      double other = double.tryParse(_otherController.text) ?? 0;

      double totalExpenses = rent + food + transport + other;
      _remainingBalance = income - totalExpenses;

      if (_remainingBalance > 0) {
        _message = 'You have saved ₹${_remainingBalance.toStringAsFixed(2)} 🎉';
        _messageColor = Colors.green;
      } else if (_remainingBalance == 0) {
        _message = 'Your budget is perfectly balanced!';
        _messageColor = Colors.blue;
      } else {
        _message =
            'You are over budget by ₹${_remainingBalance.abs().toStringAsFixed(2)} 💸';
        _messageColor = Colors.red;
      }
    });
  }

  void _clearFields() {
    _incomeController.clear();
    _rentController.clear();
    _foodController.clear();
    _transportController.clear();
    _otherController.clear();

    setState(() {
      _remainingBalance = 0.0;
      _message = '';
      _messageColor = Colors.black;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Budget Calculator'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Enter Your Monthly Details',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              _buildTextField('Monthly Income', _incomeController),
              _buildTextField('Rent', _rentController),
              _buildTextField('Food', _foodController),
              _buildTextField('Transport', _transportController),
              _buildTextField('Other Expenses', _otherController),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: _calculateBalance,
                    child: Text('Calculate'),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                    ),
                    onPressed: _clearFields,
                    child: Text('Clear'),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Center(
                child: Text(
                  _message,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: _messageColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget for text fields
  Widget _buildTextField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}
