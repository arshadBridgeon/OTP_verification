import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:task_codeedex/constants/colors.dart';
import '../controller/auth_controller.dart';
import 'otp_screen.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.appBarbg,
        title: Text(
          "Login",
          style: GoogleFonts.poppins(color: AppColors.textcolor),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: "Mobile Number",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            auth.isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.appBarbg,
                      foregroundColor: AppColors.textcolor,
                    ),
                    onPressed: () async {
                      final mobile = _phoneController.text.trim();
                      if (mobile.length == 10) {
                        final navigator = Navigator.of(context);

                        final success = await auth.sendOtp(
                          mobile,
                          "dfdsfdsfsdfdffd",
                        );

                        if (success || mounted) {
                          navigator.push(
                            MaterialPageRoute(
                              builder: (context) =>
                                  OtpScreen(phoneNumber: mobile),
                            ),
                          );
                        }
                      }
                    },

                    child: const Text("Get OTP"),
                  ),

            if (auth.errorMessage.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(
                  auth.errorMessage,
                  style: const TextStyle(color: AppColors.errorMessage),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
