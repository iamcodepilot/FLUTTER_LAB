import 'package:flutter/material.dart';
import 'loan_calculator.dart';

class ResultScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    final name = args['name'];
    final age = args['age'];
    final salary = args['salary'];
    final debt = args['debt'];
    final loan = args['loan'];

    final eligibility = LoanCalculator.checkEligibility(
      age: age,
      salary: salary,
      debt: debt,
      loan: loan,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text("Eligibility Result"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          elevation: 8,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: ListView(
              children: [
                Text(
                  "Customer Details",
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo),
                  textAlign: TextAlign.center,
                ),
                Divider(thickness: 1.2),
                _buildDetail("Name", "$name"),
                _buildDetail("Age", "$age"),
                _buildDetail("Monthly Salary", "₹$salary"),
                _buildDetail("Existing Debts", "₹$debt"),
                _buildDetail("Loan Requested", "₹$loan"),
                SizedBox(height: 20),
                Text(
                  "Eligibility Result",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87),
                ),
                SizedBox(height: 10),
                if (eligibility['eligible'])
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "✅ Congratulations! You are eligible.\n"
                      "Estimated EMI: ₹${eligibility['emi']}/month",
                      style: TextStyle(
                          fontSize: 16, color: Colors.green.shade800),
                    ),
                  )
                else
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "❌ Not Eligible\nReason: ${eligibility['reason']}",
                      style: TextStyle(
                          fontSize: 16, color: Colors.red.shade800),
                    ),
                  ),
                SizedBox(height: 25),
                ElevatedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.arrow_back),
                  label: Text("Go Back"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
          Text(value, style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
