import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/twofactorauthfeature_bloc.dart';

class OtpVerificationFormWidget extends StatefulWidget {
  final bool isLoading;
  const OtpVerificationFormWidget({super.key, required this.isLoading});

  @override
  State<OtpVerificationFormWidget> createState() =>
      _OtpVerificationFormWidgetState();
}

class _OtpVerificationFormWidgetState extends State<OtpVerificationFormWidget> {
  final _otpController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("التحقق بخطوتين"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Card(
              elevation: 10,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "يرجى إدخال البيانات للتحقق",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Email Field
                    TextField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        labelText: "البريد الإلكتروني",
                        prefixIcon: const Icon(Icons.email_outlined),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),

                    // Phone Field
                    TextField(
                      controller: _phoneController,
                      decoration: InputDecoration(
                        labelText: "رقم الهاتف",
                        prefixIcon: const Icon(Icons.phone_android),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 16),

                    // OTP Field
                    TextField(
                      controller: _otpController,
                      decoration: InputDecoration(
                        labelText: "رمز OTP",
                        prefixIcon: const Icon(Icons.lock_outline),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 30),

                    // Submit Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed:
                            widget.isLoading
                                ? null
                                : () {
                                  BlocProvider.of<TwofactorauthfeatureBloc>(
                                    context,
                                  ).add(
                                    VerifyOtpEvent(
                                      otp: _otpController.text,
                                      email: _emailController.text,
                                      phoneNumber: _phoneController.text,
                                    ),
                                  );
                                },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: Colors.teal,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.verified_user),
                        label: const Text(
                          "تحقق",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),

                    // Loading Indicator
                    if (widget.isLoading)
                      const Padding(
                        padding: EdgeInsets.only(top: 20.0),
                        child: CircularProgressIndicator(),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
