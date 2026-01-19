import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:task_codeedex/features/home_screen/view/home_screen.dart';
import 'package:task_codeedex/features/login/controller/auth_controller.dart';

class OtpScreen extends StatefulWidget {
  final String phoneNumber;
  const OtpScreen({super.key, required this.phoneNumber});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController _pinController = TextEditingController();

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Verify OTP")),
      body: Consumer<AuthController>(
        builder: (context, auth, child) {
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Code sent to ${widget.phoneNumber}"),
                const SizedBox(height: 20),

                Pinput(
                  length: 6,
                  controller: _pinController,
                  onCompleted: (pin) async {
                    final success = await auth.verifyOtp(
                      widget.phoneNumber,
                      pin,
                    );
                    if (success || mounted) {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => HomePage(mobile: widget.phoneNumber),
                        ),
                        (_) => false,
                      );
                    }
                  },
                ),

                if (auth.errorMessage.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      auth.errorMessage,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),

                const SizedBox(height: 20),
                if (auth.isLoading) const CircularProgressIndicator(),
              ],
            ),
          );
        },
      ),
    );
  }
}
