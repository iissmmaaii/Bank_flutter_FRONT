import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bankapp3/features/alert/presentation/bloc/bloc/notification_bloc.dart';
import 'package:bankapp3/features/alert/presentation/bloc/alert_bloc.dart';
import 'package:bankapp3/injection_container.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<NotificationBloc>().add(LoadNotifications());
    });
  }

  void _showSnackBar(BuildContext context, String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: color,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الإشعارات'),
        backgroundColor: Colors.indigo,
        centerTitle: true,
        elevation: 2,
      ),
      body: MultiBlocProvider(
        providers: [BlocProvider(create: (_) => sl<AlertBloc>())],
        child: BlocBuilder<NotificationBloc, NotificationState>(
          builder: (context, state) {
            if (state is NotificationLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is NotificationLoaded) {
              if (state.notifications.isEmpty) {
                return const Center(
                  child: Text(
                    'لا توجد إشعارات حالياً',
                    style: TextStyle(fontSize: 18),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: state.notifications.length,
                itemBuilder: (context, index) {
                  final notif = state.notifications[index];

                  return Card(
                    elevation: 4,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      title: Text(
                        notif.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 6.0),
                        child: Text(
                          notif.body,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                      trailing:
                          notif.isAccepted == null
                              ? Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                      Icons.check_circle,
                                      color: Colors.green,
                                    ),
                                    tooltip: 'موافقة',
                                    onPressed: () {
                                      context.read<NotificationBloc>().add(
                                        MarkNotification(notif.id, true),
                                      );
                                      context.read<AlertBloc>().add(
                                        PaymentApproved(
                                          notif.userId,
                                          notif.amount,
                                          notif.cardNumber,
                                        ),
                                      );
                                      _showSnackBar(
                                        context,
                                        "تمت الموافقة على العملية",
                                        Colors.green,
                                      );
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.cancel,
                                      color: Colors.red,
                                    ),
                                    tooltip: 'رفض',
                                    onPressed: () {
                                      context.read<NotificationBloc>().add(
                                        MarkNotification(notif.id, false),
                                      );
                                      context.read<AlertBloc>().add(
                                        PaymentRejected(
                                          notif.userId,
                                          notif.amount,
                                          notif.cardNumber,
                                        ),
                                      );
                                      _showSnackBar(
                                        context,
                                        "تم رفض العملية",
                                        Colors.red,
                                      );
                                    },
                                  ),
                                ],
                              )
                              : Icon(
                                notif.isAccepted!
                                    ? Icons.check_circle
                                    : Icons.cancel,
                                color:
                                    notif.isAccepted!
                                        ? Colors.green
                                        : Colors.red,
                                size: 28,
                              ),
                    ),
                  );
                },
              );
            }

            return const Center(
              child: Text('لا توجد بيانات', style: TextStyle(fontSize: 18)),
            );
          },
        ),
      ),
    );
  }
}
