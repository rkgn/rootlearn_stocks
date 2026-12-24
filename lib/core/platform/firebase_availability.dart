/// Runtime check used by bootstrap. The actual Firebase SDK lives in adapters.
class FirebaseAvailability {
  const new({required this.initialized});

  final bool initialized;
}
