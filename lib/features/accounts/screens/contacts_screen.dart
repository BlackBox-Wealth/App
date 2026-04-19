import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';
import 'package:secure_wealth_guardian/core/constants/ui_constants.dart';
import 'package:secure_wealth_guardian/core/utils/animation_utils.dart';
import 'package:secure_wealth_guardian/core/utils/responsive_layout.dart';
import 'package:secure_wealth_guardian/core/utils/ui_utils.dart';

// ==================== CONTACT MODEL ====================

class ContactModel {
  final String id;
  final String name;
  final String accountNumber;
  final String? avatar;
  final String bankName;
  final bool isFrequent;

  ContactModel({
    required this.id,
    required this.name,
    required this.accountNumber,
    this.avatar,
    required this.bankName,
    this.isFrequent = false,
  });
}

// ==================== CONTACTS SCREEN ====================

class ContactsScreen extends ConsumerStatefulWidget {
  const ContactsScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends ConsumerState<ContactsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  final mockContacts = [
    ContactModel(
      id: '1',
      name: 'Johan Crafton',
      accountNumber: '0002 1111 5122',
      bankName: 'Bank',
      avatar: '👤',
      isFrequent: true,
    ),
    ContactModel(
      id: '2',
      name: 'Ariana Marnisa',
      accountNumber: '1102 1637 0230',
      bankName: 'Bank',
      avatar: '👩',
      isFrequent: true,
    ),
    ContactModel(
      id: '3',
      name: 'Sarah Anderson',
      accountNumber: '2003 2847 1945',
      bankName: 'Bank',
      avatar: '👱‍♀️',
      isFrequent: false,
    ),
    ContactModel(
      id: '4',
      name: 'Michael Smith',
      accountNumber: '1105 3027 8102',
      bankName: 'Bank',
      avatar: '👨',
      isFrequent: false,
    ),
    ContactModel(
      id: '5',
      name: 'Emma Watson',
      accountNumber: '3001 4156 2390',
      bankName: 'Bank',
      avatar: '👩‍🦰',
      isFrequent: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    ResponsiveUtils.init(context);

    final filteredContacts = mockContacts
        .where((contact) =>
            contact.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            contact.accountNumber.contains(_searchQuery))
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // Header
          _buildAppBar(context),

          // Search and Content
          SliverList(
            delegate: SliverChildListDelegate([
              ResponsiveContainer(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Search Bar
                    ScrollAnimatedWidget(
                      delay: const Duration(milliseconds: 100),
                      child: _buildSearchBar(),
                    ),

                    const SizedBox(height: 20),

                    // Recent Contact Section
                    ScrollAnimatedWidget(
                      delay: const Duration(milliseconds: 150),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Recent Contact',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ...(filteredContacts.isNotEmpty
                              ? filteredContacts.asMap().entries.map((entry) {
                                  final index = entry.key;
                                  final contact = entry.value;
                                  return ScrollAnimatedWidget(
                                    delay: Duration(
                                        milliseconds: 150 + (index * 100)),
                                    child: _buildContactItem(contact, index),
                                  );
                                }).toList()
                              : [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 32.0),
                                    child: Center(
                                      child: Text(
                                        'No contacts found',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: AppTheme.grey500,
                                        ),
                                      ),
                                    ),
                                  ),
                                ]),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }

  SliverAppBar _buildAppBar(BuildContext context) {
    return SliverAppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      toolbarHeight: 80,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16, top: 16),
          child: AnimatedInteractiveButton(
            onPressed: () {},
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.refresh,
                color: AppTheme.primaryColor,
                size: 20,
              ),
            ),
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          color: Colors.white,
          padding: EdgeInsets.fromLTRB(
            ResponsiveUtils.responsive(16.0, tablet: 20, desktop: 24),
            16,
            0,
            16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AnimatedInteractiveButton(
                    onPressed: () {},
                    child: const Icon(
                      Icons.arrow_back,
                      color: Colors.black,
                      size: 24,
                    ),
                  ),
                  const Text(
                    'Contact',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      controller: _searchController,
      onChanged: (value) {
        setState(() {
          _searchQuery = value;
        });
      },
      decoration: InputDecoration(
        hintText: 'Search contact',
        prefixIcon: Icon(
          Icons.search,
          color: AppTheme.grey400,
          size: 20,
        ),
        filled: true,
        fillColor: const Color(0xFFF3F4F6),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        hintStyle: TextStyle(
          color: AppTheme.grey400,
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _buildContactItem(ContactModel contact, int index) {
    return AnimatedInteractiveButton(
      onPressed: () {},
      padding: EdgeInsets.zero,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
          border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppTheme.primaryColor.withOpacity(0.1),
                    AppTheme.primaryColor.withOpacity(0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
              ),
              child: Center(
                child: Text(
                  contact.avatar ?? '👤',
                  style: const TextStyle(fontSize: 20),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    contact.name,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${contact.bankName} - ${contact.accountNumber}',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppTheme.grey600,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.send,
              color: AppTheme.primaryColor,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
