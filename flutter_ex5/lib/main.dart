import 'package:flutter/material.dart';
import 'result.dart';

void main() {
  runApp(LoanEligibilityApp());
}

class LoanEligibilityApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Loan Eligibility Checker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: InputScreen(),
      routes: {
        '/result': (context) => ResultScreen(),
      },
    );
  }
}

class InputScreen extends StatefulWidget {
  @override
  _InputScreenState createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _salaryController = TextEditingController();
  final _debtController = TextEditingController();
  final _loanController = TextEditingController();

  void _checkEligibility() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushNamed(
        context,
        '/result',
        arguments: {
          'name': _nameController.text,
          'age': int.parse(_ageController.text),
          'salary': double.parse(_salaryController.text),
          'debt': double.parse(_debtController.text),
          'loan': double.parse(_loanController.text),
        },
      );
    }
  }

  void _resetForm() {
    _formKey.currentState?.reset();
    _nameController.clear();
    _ageController.clear();
    _salaryController.clear();
    _debtController.clear();
    _loanController.clear();
  }

  Widget _buildTextField(
      TextEditingController controller, String label, bool isNumber) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        keyboardType:
            isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Please enter $label";
          }
          if (isNumber && double.tryParse(value) == null) {
            return "Enter a valid number";
          }
          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Loan Eligibility Form"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Card(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15)),
          elevation: 8,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  Text(
                    "Enter Customer Details",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20),
                  _buildTextField(_nameController, "Name", false),
                  _buildTextField(_ageController, "Age", true),
                  _buildTextField(_salaryController, "Monthly Salary", true),
                  _buildTextField(_debtController, "Existing EMI/Debts", true),
                  _buildTextField(
                      _loanController, "Loan Amount Requested", true),
                  SizedBox(height: 25),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12))),
                    onPressed: _checkEligibility,
                    child:
                        Text("Check Eligibility", style: TextStyle(fontSize: 16)),
                  ),
                  SizedBox(height: 10),
                  OutlinedButton(
                    onPressed: _resetForm,
                    child: Text("Reset"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
