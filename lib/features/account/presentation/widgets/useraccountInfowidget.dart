import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bankapp3/features/account/presentation/bloc/accountuser_bloc.dart';

Widget buildSettingsButton(
  BuildContext context, {
  required IconData icon,
  required String label,
  required VoidCallback onPressed,
}) {
  return ElevatedButton.icon(
    onPressed: onPressed,
    icon: Icon(icon, color: Colors.white),
    label: Text(
      label,
      style: const TextStyle(
        fontFamily: 'Cairo',
        fontSize: 16,
        color: Colors.white,
      ),
    ),
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF1E3A8A),
      padding: const EdgeInsets.symmetric(vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
  );
}

void showChangeNameDialog(BuildContext context, AccountuserBloc bloc) {
  final TextEditingController controller = TextEditingController();
  showDialog(
    context: context,
    builder:
        (dialogContext) => BlocProvider.value(
          value: bloc,
          child: AlertDialog(
            title: const Text(
              'تغيير الاسم',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            content: TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'الاسم الجديد',
                labelStyle: TextStyle(
                  fontFamily: 'Cairo',
                  color: Colors.black54,
                ),
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person, color: Colors.black54),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text(
                  'إلغاء',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: Color(0xFF1E3A8A),
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  if (controller.text.isNotEmpty) {
                    bloc.add(
                      ChangeNameEvent(newName: controller.text),
                    ); // استخدام bloc مباشرة
                    Navigator.pop(dialogContext);
                  } else {
                    ScaffoldMessenger.of(dialogContext).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'يرجى إدخال الاسم الجديد',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        backgroundColor: Colors.red,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  }
                },
                child: const Text(
                  'تأكيد',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: Color(0xFF1E3A8A),
                  ),
                ),
              ),
            ],
          ),
        ),
  );
}

void showChangeEmailDialog(BuildContext context, AccountuserBloc bloc) {
  final TextEditingController controller = TextEditingController();
  showDialog(
    context: context,
    builder:
        (dialogContext) => BlocProvider.value(
          value: bloc,
          child: AlertDialog(
            title: const Text(
              'تغيير الإيميل',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            content: TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'الإيميل الجديد',
                labelStyle: TextStyle(
                  fontFamily: 'Cairo',
                  color: Colors.black54,
                ),
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email, color: Colors.black54),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text(
                  'إلغاء',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: Color(0xFF1E3A8A),
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  if (controller.text.isNotEmpty) {
                    bloc.add(
                      ChangeEmailEvent(newEmail: controller.text),
                    ); // استخدام bloc مباشرة
                    Navigator.pop(dialogContext);
                  } else {
                    ScaffoldMessenger.of(dialogContext).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'يرجى إدخال الإيميل الجديد',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        backgroundColor: Colors.red,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  }
                },
                child: const Text(
                  'تأكيد',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: Color(0xFF1E3A8A),
                  ),
                ),
              ),
            ],
          ),
        ),
  );
}

void showChangePhoneDialog(BuildContext context, AccountuserBloc bloc) {
  final TextEditingController controller = TextEditingController();
  showDialog(
    context: context,
    builder:
        (dialogContext) => BlocProvider.value(
          value: bloc,
          child: AlertDialog(
            title: const Text(
              'تغيير رقم الهاتف',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            content: TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'رقم الهاتف الجديد',
                labelStyle: TextStyle(
                  fontFamily: 'Cairo',
                  color: Colors.black54,
                ),
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone, color: Colors.black54),
              ),
              keyboardType: TextInputType.phone,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text(
                  'إلغاء',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: Color(0xFF1E3A8A),
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  if (controller.text.isNotEmpty) {
                    bloc.add(
                      ChangeNumberEvent(newNumber: controller.text),
                    ); // استخدام bloc مباشرة
                    Navigator.pop(dialogContext);
                  } else {
                    ScaffoldMessenger.of(dialogContext).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'يرجى إدخال رقم الهاتف الجديد',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        backgroundColor: Colors.red,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  }
                },
                child: const Text(
                  'تأكيد',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: Color(0xFF1E3A8A),
                  ),
                ),
              ),
            ],
          ),
        ),
  );
}
