import 'package:get/get.dart';

import 'package:vibe_chat/data/models/call_model.dart';

class CallsController extends GetxController {
  final RxList<CallModel> calls = <CallModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxInt selectedTab = 0.obs; // 0 = All, 1 = Missed

  List<CallModel> get filteredCalls {
    if (selectedTab.value == 0) return calls;
    return calls.where((call) => call.type == CallType.missed).toList();
  }

  @override
  void onInit() {
    super.onInit();
    _loadCalls();
  }

  Future<void> _loadCalls() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 500));

    // Mock data
    calls.value = [
      CallModel(
        id: '1',
        contactName: 'Sarah Johnson',
        contactAvatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Sarah',
        type: CallType.incoming,
        duration: const Duration(minutes: 5, seconds: 32),
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      CallModel(
        id: '2',
        contactName: 'Mike Chen',
        contactAvatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Mike',
        type: CallType.outgoing,
        duration: const Duration(minutes: 12, seconds: 15),
        timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      ),
      CallModel(
        id: '3',
        contactName: 'Emma Wilson',
        contactAvatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Emma',
        type: CallType.missed,
        duration: Duration.zero,
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
      ),
      CallModel(
        id: '4',
        contactName: 'Family Group',
        contactAvatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Family',
        type: CallType.outgoing,
        duration: const Duration(minutes: 45, seconds: 0),
        timestamp: DateTime.now().subtract(const Duration(days: 2)),
      ),
      CallModel(
        id: '5',
        contactName: 'Alex Rivera',
        contactAvatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Alex',
        type: CallType.missed,
        duration: Duration.zero,
        timestamp: DateTime.now().subtract(const Duration(days: 3)),
      ),
    ];
    isLoading.value = false;
  }

  void onTabChanged(int index) {
    selectedTab.value = index;
  }

  void onCallTap(CallModel call) {
    // TODO: Navigate to call detail or initiate call
  }

  void onVideoCallTap(CallModel call) {
    // TODO: Initiate video call
  }

  void onVoiceCallTap(CallModel call) {
    // TODO: Initiate voice call
  }

  void clearCallHistory() {
    // TODO: Clear call history
  }
}
