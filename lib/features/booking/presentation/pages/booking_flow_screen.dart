import 'package:flutter/material.dart';
import 'package:trinetra_lpg/core/theme/app_theme.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:trinetra_lpg/features/auth/domain/repositories/auth_repository.dart';

class BookingFlowScreen extends StatefulWidget {
  const BookingFlowScreen({Key? key}) : super(key: key);

  @override
  State<BookingFlowScreen> createState() => _BookingFlowScreenState();
}

class _BookingFlowScreenState extends State<BookingFlowScreen> {
  int _currentStep = 0;
  String _userType = 'Personal';
  int _numberOfCylinders = 1;

  @override
  void initState() {
    super.initState();
    _fetchUserData();
  }

  Future<void> _fetchUserData() async {
    try {
      final user = AuthRepository().getCurrentUser();
      if (user != null) {
        final doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
        if (doc.exists && mounted) {
          setState(() {
            _userType = doc.data()?['userType'] ?? 'Personal';
          });
        }
      }
    } catch (e) {
      debugPrint("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.glassBackgroundGradient),
      child: SafeArea(
        child: Theme(
          data: Theme.of(context).copyWith(
            canvasColor: Colors.transparent,
            colorScheme: const ColorScheme.dark(primary: AppTheme.pastelGreen),
          ),
          child: Stepper(
            type: StepperType.vertical,
            currentStep: _currentStep,
            onStepContinue: () {
              if (_currentStep < 3) setState(() => _currentStep += 1);
            },
            onStepCancel: () {
              if (_currentStep > 0) setState(() => _currentStep -= 1);
            },
            controlsBuilder: (context, details) {
              return Padding(
                padding: const EdgeInsets.only(top: 20.0),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: details.onStepContinue,
                        style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryBlue),
                        child: Text(_currentStep == 3 ? 'PAY NOW' : 'NEXT', style: const TextStyle(color: Colors.white)),
                      ),
                    ),
                    const SizedBox(width: 15),
                    if (_currentStep > 0)
                      Expanded(
                        child: TextButton(
                          onPressed: details.onStepCancel,
                          child: const Text('BACK', style: TextStyle(color: Colors.white70)),
                        ),
                      ),
                  ],
                ),
              );
            },
            steps: [
              Step(
                title: const Text('Order Details', style: TextStyle(color: Colors.white, fontSize: 18)),
                content: _buildStepCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Account Type: $_userType', style: const TextStyle(color: Colors.white, fontSize: 16)),
                      if (_userType == 'Commercial') ...[
                        const SizedBox(height: 15),
                        const Text('Number of Cylinders to Book', style: TextStyle(color: Colors.white70)),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove_circle_outline, color: AppTheme.pastelOrange),
                              onPressed: () {
                                if (_numberOfCylinders > 1) setState(() => _numberOfCylinders--);
                              },
                            ),
                            Text('$_numberOfCylinders', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                            IconButton(
                              icon: const Icon(Icons.add_circle_outline, color: AppTheme.pastelGreen),
                              onPressed: () {
                                setState(() => _numberOfCylinders++);
                              },
                            ),
                          ],
                        ),
                      ]
                    ],
                  ),
                ),
                isActive: _currentStep >= 0,
              ),
              Step(
                title: Text(_userType == 'Personal' ? 'Verify PPP' : 'Verify FCCAI', style: const TextStyle(color: Colors.white, fontSize: 18)),
                content: _buildStepCard(
                  child: Text(_userType == 'Personal' ? 'PPP ID verified successfully.' : 'FCCAI License verified successfully.', style: const TextStyle(color: Colors.white70)),
                ),
                isActive: _currentStep >= 1,
              ),
              Step(
                title: const Text('Select Distributor', style: TextStyle(color: Colors.white, fontSize: 18)),
                content: _buildStepCard(
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(border: OutlineInputBorder()),
                    items: const [DropdownMenuItem(value: '1', child: Text('Shiv Gas Agency (1.2 km)'))],
                    onChanged: (val) {},
                    initialValue: '1',
                  ),
                ),
                isActive: _currentStep >= 2,
              ),
              Step(
                title: const Text('Payment', style: TextStyle(color: Colors.white, fontSize: 18)),
                content: _buildStepCard(
                  child: const Column(
                    children: [
                      ListTile(leading: Icon(Icons.payment, color: Colors.white), title: Text('UPI / Credit Card', style: TextStyle(color: Colors.white))),
                      ListTile(leading: Icon(Icons.money, color: Colors.white), title: Text('Cash on Delivery', style: TextStyle(color: Colors.white))),
                    ],
                  ),
                ),
                isActive: _currentStep >= 3,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: child,
    );
  }
}
