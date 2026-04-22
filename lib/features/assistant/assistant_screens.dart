import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/constants/ui_constants.dart';

// ==================== MODELS ====================

/// Chat Message Model
class ChatMessageModel {
  final String id;
  final String content;
  final bool isUser;
  final DateTime timestamp;
  final String? category;

  ChatMessageModel({
    required this.id,
    required this.content,
    required this.isUser,
    required this.timestamp,
    this.category,
  });
}

/// Quick Suggestion Model
class QuickSuggestionModel {
  final String id;
  final String title;
  final String icon;
  final Color color;

  QuickSuggestionModel({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
  });
}

// ==================== MOCK DATA ====================

class _MockChatData {
  static final suggestions = [
    QuickSuggestionModel(
      id: '1',
      title: 'Investment Tips',
      icon: '💡',
      color: Colors.blue,
    ),
    QuickSuggestionModel(
      id: '2',
      title: 'Budget Planning',
      icon: '📊',
      color: Colors.green,
    ),
    QuickSuggestionModel(
      id: '3',
      title: 'Tax Advice',
      icon: '📋',
      color: Colors.orange,
    ),
    QuickSuggestionModel(
      id: '4',
      title: 'Savings Goals',
      icon: '🎯',
      color: Colors.purple,
    ),
  ];

  static final initialMessages = [
    ChatMessageModel(
      id: '1',
      content:
          'Hello! 👋 I\'m your Wealth Guardian AI Assistant. I\'m here to help you with investment advice, financial planning, and answering any questions about your account.',
      isUser: false,
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      category: 'greeting',
    ),
    ChatMessageModel(
      id: '2',
      content: 'What would you like to know today?',
      isUser: false,
      timestamp: DateTime.now().subtract(const Duration(minutes: 4)),
      category: 'greeting',
    ),
  ];
}

// ==================== REUSABLE WIDGETS ====================

/// Chat Bubble Widget
class ChatBubbleWidget extends StatelessWidget {
  final ChatMessageModel message;

  const ChatBubbleWidget({required this.message});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.only(
          bottom: UIConstants.spacing12,
          left: message.isUser ? 48 : UIConstants.spacing4,
          right: message.isUser ? UIConstants.spacing4 : 48,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: UIConstants.spacing12,
          vertical: UIConstants.spacing12,
        ),
        decoration: BoxDecoration(
          color: message.isUser ? AppTheme.primaryColor : AppTheme.grey100,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(UIConstants.radiusMedium),
            topRight: Radius.circular(UIConstants.radiusMedium),
            bottomLeft: Radius.circular(
              message.isUser
                  ? UIConstants.radiusMedium
                  : UIConstants.radiusSmall,
            ),
            bottomRight: Radius.circular(
              message.isUser
                  ? UIConstants.radiusSmall
                  : UIConstants.radiusMedium,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message.content,
              style: TextStyle(
                fontSize: 12,
                color: message.isUser ? Colors.white : Colors.black87,
                height: 1.5,
              ),
            ),
            const SizedBox(height: UIConstants.spacing8),
            Text(
              _formatTime(message.timestamp),
              style: TextStyle(
                fontSize: 9,
                color: message.isUser ? Colors.white70 : AppTheme.grey600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inMinutes < 1) {
      return 'now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }
}

/// Loading Indicator Widget
class ChatLoadingIndicatorWidget extends StatelessWidget {
  const ChatLoadingIndicatorWidget();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(
          bottom: UIConstants.spacing12,
          left: UIConstants.spacing4,
          right: 48,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: UIConstants.spacing12,
          vertical: UIConstants.spacing12,
        ),
        decoration: BoxDecoration(
          color: AppTheme.grey100,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(UIConstants.radiusMedium),
            topRight: Radius.circular(UIConstants.radiusMedium),
            bottomLeft: Radius.circular(UIConstants.radiusSmall),
            bottomRight: Radius.circular(UIConstants.radiusMedium),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 24,
              height: 16,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  3,
                  (index) => ScaleTransition(
                    scale: Tween<double>(begin: 0.5, end: 1.0).animate(
                      CurvedAnimation(
                        parent: AlwaysStoppedAnimation((index * 0.33) % 1.0),
                        curve: Curves.easeInOut,
                      ),
                    ),
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: UIConstants.spacing8),
            const Text(
              'Thinking...',
              style: TextStyle(fontSize: 11, color: AppTheme.grey600),
            ),
          ],
        ),
      ),
    );
  }
}

/// Suggestion Chip Widget
class SuggestionChipWidget extends StatelessWidget {
  final QuickSuggestionModel suggestion;
  final VoidCallback onTap;

  const SuggestionChipWidget({required this.suggestion, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: UIConstants.spacing12,
          vertical: UIConstants.spacing8,
        ),
        decoration: BoxDecoration(
          color: suggestion.color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
          border: Border.all(color: suggestion.color.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(suggestion.icon, style: const TextStyle(fontSize: 16)),
            const SizedBox(width: UIConstants.spacing8),
            Text(
              suggestion.title,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: suggestion.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== AGENTIC SCREEN ====================

class AgenticScreen extends StatelessWidget {
  const AgenticScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Agentic AI'),
        backgroundColor: AppTheme.grey50,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.smart_toy_outlined, size: 48, color: AppTheme.primaryColor),
            ),
            const SizedBox(height: 20),
            const Text(
              'Agentic AI',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppTheme.grey900),
            ),
            const SizedBox(height: 8),
            const Text(
              'Autonomous AI agent that takes actions\non your behalf to manage your finances.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: AppTheme.grey600, height: 1.5),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.play_arrow_rounded),
              label: const Text('Start Agent'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== RAG SCREEN ====================

class RagScreen extends StatelessWidget {
  const RagScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('RAG Search'),
        backgroundColor: AppTheme.grey50,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.indigo.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.manage_search_rounded, size: 48, color: Colors.indigo),
            ),
            const SizedBox(height: 20),
            const Text(
              'RAG Search',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppTheme.grey900),
            ),
            const SizedBox(height: 8),
            const Text(
              'Retrieval-Augmented Generation to search\nyour financial documents and history.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: AppTheme.grey600, height: 1.5),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.search_rounded),
              label: const Text('Search Documents'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== CHAT SCREEN ====================

class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen();

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  late TextEditingController _messageController;
  late ScrollController _scrollController;
  final List<ChatMessageModel> messages = [];
  bool _isLoading = false;
  bool _showInitialSuggestions = true;

  @override
  void initState() {
    super.initState();
    _messageController = TextEditingController();
    _scrollController = ScrollController();
    messages.addAll(_MockChatData.initialMessages);
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;

    setState(() {
      // Add user message
      messages.add(
        ChatMessageModel(
          id: DateTime.now().toString(),
          content: text,
          isUser: true,
          timestamp: DateTime.now(),
        ),
      );
      _messageController.clear();
      _showInitialSuggestions = false;
      _isLoading = true;
    });

    _scrollToBottom();

    // Simulate AI response delay
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          messages.add(
            ChatMessageModel(
              id: DateTime.now().toString(),
              content: _getAiResponse(text),
              isUser: false,
              timestamp: DateTime.now(),
              category: 'response',
            ),
          );
          _isLoading = false;
        });
        _scrollToBottom();
      }
    });
  }

  String _getAiResponse(String userMessage) {
    final lowerCase = userMessage.toLowerCase();

    if (lowerCase.contains('invest')) {
      return 'Great question! To help you build a strong investment portfolio:\n\n💡 Diversify across stocks, bonds, and mutual funds\n📊 Start with SIPs for long-term growth\n🎯 Set clear investment goals\n⏰ Review your portfolio quarterly\n\nWould you like specific investment recommendations?';
    } else if (lowerCase.contains('budget') || lowerCase.contains('spending')) {
      return 'Let\'s optimize your budget! 📊\n\n💰 Track your monthly expenses\n🎯 Use the 50-30-20 rule (needs, wants, savings)\n📈 Set spending limits per category\n🔄 Review quarterly to adjust\n\nYour current monthly savings rate is 28%. Keep it up! 🚀';
    } else if (lowerCase.contains('tax') || lowerCase.contains('tax')) {
      return 'Tax planning is crucial! 📋\n\n💡 Maximize tax-saving investments\n📘 Use 80C deductions (up to ₹1.5L annually)\n💼 Consider NPS for additional tax benefits\n📊 Review your tax bracket\n\nWould you like help with tax-efficient investing?';
    } else if (lowerCase.contains('goal') || lowerCase.contains('save')) {
      return 'Setting goals is the first step to wealth! 🎯\n\n📌 Define clear financial goals\n💵 Calculate required monthly savings\n📈 Use FDs for safety, stocks for growth\n⏰ Review progress monthly\n\nYour current goal completion: 68% 🎉';
    } else {
      return 'That\'s a great question! 🤔\n\nBased on your portfolio and financial goals, here\'s what I recommend:\n\n✅ Maintain emergency fund (6 months)\n✅ Invest in diversified portfolio\n✅ Review quarterly\n✅ Stay disciplined with your plan\n\nWould you like more specific advice?';
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.grey50,
      appBar: AppBar(
        title: const Text('Wealth Guardian AI'),
        elevation: 0,
        backgroundColor: AppTheme.grey50,
        foregroundColor: Colors.black,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'AI Assistant powered by advanced financial analytics',
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Chat Messages Area
          Expanded(
            child: messages.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(UIConstants.spacing16),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.smart_toy,
                            size: 40,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                        const SizedBox(height: UIConstants.spacing16),
                        const Text(
                          'Start Your Financial Journey',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: UIConstants.spacing8),
                        const Text(
                          'Ask me anything about your finances',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.grey600,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(UIConstants.spacing16),
                    itemCount: messages.length + (_isLoading ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (_isLoading && index == messages.length) {
                        return const ChatLoadingIndicatorWidget();
                      }
                      return ChatBubbleWidget(message: messages[index]);
                    },
                  ),
          ),

          // Suggestions Area
          if (_showInitialSuggestions && !_isLoading)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: UIConstants.spacing16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Quick Topics',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: UIConstants.spacing12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _MockChatData.suggestions
                          .map(
                            (suggestion) => Padding(
                              padding: const EdgeInsets.only(
                                right: UIConstants.spacing8,
                              ),
                              child: SuggestionChipWidget(
                                suggestion: suggestion,
                                onTap: () => _sendMessage(suggestion.title),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                  const SizedBox(height: UIConstants.spacing16),
                ],
              ),
            ),

          // Input Area
          Container(
            padding: const EdgeInsets.all(UIConstants.spacing16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: AppTheme.grey200)),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        enabled: !_isLoading,
                        decoration: InputDecoration(
                          hintText: 'Ask me anything...',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              UIConstants.radiusMedium,
                            ),
                            borderSide: const BorderSide(
                              color: AppTheme.grey200,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              UIConstants.radiusMedium,
                            ),
                            borderSide: const BorderSide(
                              color: AppTheme.grey200,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              UIConstants.radiusMedium,
                            ),
                            borderSide: const BorderSide(
                              color: AppTheme.primaryColor,
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: UIConstants.spacing12,
                            vertical: UIConstants.spacing12,
                          ),
                          suffixIcon: _messageController.text.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear),
                                  onPressed: () {
                                    _messageController.clear();
                                    setState(() {});
                                  },
                                )
                              : null,
                        ),
                        maxLines: null,
                        onChanged: (value) => setState(() {}),
                        onSubmitted: (value) {
                          if (!_isLoading) {
                            _sendMessage(value);
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: UIConstants.spacing12),
                    Container(
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor,
                        borderRadius: BorderRadius.circular(
                          UIConstants.radiusMedium,
                        ),
                      ),
                      child: IconButton(
                        icon: _isLoading
                            ? SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Colors.white,
                                  ),
                                ),
                              )
                            : const Icon(Icons.send, color: Colors.white),
                        onPressed: _isLoading
                            ? null
                            : () => _sendMessage(_messageController.text),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: UIConstants.spacing8),
                Row(
                  children: [
                    Icon(Icons.verified, size: 14, color: Colors.green),
                    const SizedBox(width: UIConstants.spacing4),
                    const Expanded(
                      child: Text(
                        'Encrypted • Your data is secure and private',
                        style: TextStyle(fontSize: 9, color: AppTheme.grey600),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
