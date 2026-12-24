/// Local reminders are scheduled from milestone M10. Interface only for now.
abstract class NotificationScheduler {
  Future<void> initialize();
}

class NoOpNotificationScheduler implements NotificationScheduler {
  @override
  Future<void> initialize() async {}
}
