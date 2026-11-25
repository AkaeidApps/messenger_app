import 'package:get/get.dart';

import 'package:vibe_chat/data/models/contact_model.dart';

class ContactsController extends GetxController {
  final RxList<ContactModel> contacts = <ContactModel>[].obs;
  final RxList<ContactModel> filteredContacts = <ContactModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadContacts();
  }

  Future<void> _loadContacts() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 500));

    // Mock data
    contacts.value = [
      ContactModel(
        id: '1',
        name: 'Sarah Johnson',
        phone: '+1 555-0123',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Sarah',
        isOnline: true,
      ),
      ContactModel(
        id: '2',
        name: 'Mike Chen',
        phone: '+1 555-0124',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Mike',
        isOnline: false,
      ),
      ContactModel(
        id: '3',
        name: 'Emma Wilson',
        phone: '+1 555-0125',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Emma',
        isOnline: true,
      ),
      ContactModel(
        id: '4',
        name: 'Alex Rivera',
        phone: '+1 555-0126',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Alex',
        isOnline: false,
      ),
      ContactModel(
        id: '5',
        name: 'Jordan Kim',
        phone: '+1 555-0127',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Jordan',
        isOnline: true,
      ),
      ContactModel(
        id: '6',
        name: 'Taylor Swift',
        phone: '+1 555-0128',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Taylor',
        isOnline: false,
      ),
      ContactModel(
        id: '7',
        name: 'Chris Brown',
        phone: '+1 555-0129',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Chris',
        isOnline: true,
      ),
      ContactModel(
        id: '8',
        name: 'Patricia Davis',
        phone: '+1 555-0130',
        avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Patricia',
        isOnline: false,
      ),
    ];
    _filterContacts('');
    isLoading.value = false;
  }

  void _filterContacts(String query) {
    if (query.isEmpty) {
      filteredContacts.value = contacts;
    } else {
      final lowerQuery = query.toLowerCase();
      filteredContacts.value = contacts
          .where(
            (contact) =>
                contact.name.toLowerCase().contains(lowerQuery) ||
                contact.phone.contains(query),
          )
          .toList();
    }
  }

  void onSearchChanged(String query) {
    searchQuery.value = query;
    _filterContacts(query);
  }

  void clearSearch() {
    searchQuery.value = '';
    _filterContacts('');
  }

  void onContactTap(ContactModel contact) {
    // TODO: Navigate to chat or profile
  }

  void onInviteTap() {
    // TODO: Navigate to invite screen
  }
}
