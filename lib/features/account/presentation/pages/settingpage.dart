import 'package:bankapp3/features/account/presentation/pages/account-page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bankapp3/features/account/presentation/bloc/accountuser_bloc.dart';
import 'package:bankapp3/features/account/presentation/widgets/useraccountInfowidget.dart';
import 'package:get_it/get_it.dart';
import 'package:bankapp3/features/auth/data/datasources/auth_local_datasource.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authLocalDataSource = GetIt.instance<AuthLocalDataSource>();
    final accountuserBloc = context.read<AccountuserBloc>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'إعدادات الحساب',
          style: TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1E3A8A), Color(0xFF6B7280)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: FutureBuilder<String?>(
            future: authLocalDataSource.getUserId(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                );
              }

              if (!snapshot.hasData || snapshot.data == null) {
                return const Center(
                  child: Text(
                    'معرف المستخدم غير متاح',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      color: Colors.red,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                );
              }

              return BlocConsumer<AccountuserBloc, AccountuserState>(
                listener: (context, state) {
                  if (state is AccountUpdated || state is AccountError) {
                    final message =
                        state is AccountUpdated
                            ? state.message
                            : (state as AccountError).message;
                    final color =
                        state is AccountUpdated ? Colors.green : Colors.red;

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          message,
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            color: Colors.white,
                            fontSize: 16,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        backgroundColor: color,
                        duration: const Duration(seconds: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );

                    if (state is AccountUpdated) {
                      Future.delayed(const Duration(seconds: 2), () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AccountPage(),
                          ),
                        );
                      });
                    }
                  }
                },
                builder: (context, state) {
                  if (state is AccountLoading) {
                    return const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    );
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      buildSettingsButton(
                        context,
                        icon: Icons.person,
                        label: 'تغيير الاسم',
                        onPressed:
                            () =>
                                showChangeNameDialog(context, accountuserBloc),
                      ),
                      const SizedBox(height: 16),
                      buildSettingsButton(
                        context,
                        icon: Icons.email,
                        label: 'تغيير الإيميل',
                        onPressed:
                            () =>
                                showChangeEmailDialog(context, accountuserBloc),
                      ),
                      const SizedBox(height: 16),
                      buildSettingsButton(
                        context,
                        icon: Icons.phone,
                        label: 'تغيير رقم الهاتف',
                        onPressed:
                            () =>
                                showChangePhoneDialog(context, accountuserBloc),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
