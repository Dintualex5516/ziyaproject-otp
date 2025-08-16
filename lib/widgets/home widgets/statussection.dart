import 'package:flutter/material.dart';

class InternshipStatusCard extends StatelessWidget {
  final int tasksCompleted;
  final String validationStatus;
  final double validBalance;  
  final int totalCredits;
  final VoidCallback onWalletTap;
  final VoidCallback onEarningsTap;

  const InternshipStatusCard({
    Key? key,
    required this.tasksCompleted,
    required this.validationStatus,
    required this.validBalance,
    required this.totalCredits,
    required this.onWalletTap,
    required this.onEarningsTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Card(
        color: Colors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
          
              Row(
                children: [
                  const Text('✅ Task Completed:', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(width: 8),
                  Text('$tasksCompleted tasks'),
                ],
              ),
              const SizedBox(height: 12),

          
              Row(
                children: [
                  const Text('🟢  Status:', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(width: 8),
                  Text(validationStatus),
                ],
              ),
              const SizedBox(height: 12),

            
              Row(
                children: [
                  const Text('💰 Balance:', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(width: 8),
                  Text('₹${validBalance.toStringAsFixed(2)}'),
                ],
              ),
              const SizedBox(height: 12),

              
              Row(
                children: [
                  const Text('🪙 Total Credits Earned:', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(width: 8),
                  Text('$totalCredits'),
                ],
              ),
              const SizedBox(height: 20),

        
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    onPressed: onWalletTap,
                    child: const Text('Wallet',style:TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[700],
                    ),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: onEarningsTap,
                    child: const Text('Earnings',style:TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[700],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
