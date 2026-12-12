import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/agri_chat_message.dart';
import '../widgets/chat_input_bar.dart';
import '../widgets/chat_message_bubble.dart';
import '../widgets/suggested_questions_list.dart';

/// Ask AgriAI frontend demo chatbot screen (UI reference page 8).
class AskAgriAiScreen extends StatefulWidget {
  const AskAgriAiScreen({super.key, this.embeddedInShell = false});

  final bool embeddedInShell;

  @override
  State<AskAgriAiScreen> createState() => _AskAgriAiScreenState();
}

class _AskAgriAiScreenState extends State<AskAgriAiScreen> {
  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<AgriChatMessage> _messages = [];

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  String _formattedNow() {
    final now = TimeOfDay.now();
    final hour = now.hourOfPeriod == 0 ? 12 : now.hourOfPeriod;
    final minute = now.minute.toString().padLeft(2, '0');
    final period = now.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  void _sendQuestion(String rawText) {
    final text = rawText.trim();
    if (text.isEmpty) return;

    final l10n = AppLocalizations.of(context);
    final timestamp = _formattedNow();
    final reply = AgriDemoResponder.replyFor(text, l10n);

    setState(() {
      _messages.add(
        AgriChatMessage(text: text, isUser: true, timestamp: timestamp),
      );
      _messages.add(
        AgriChatMessage(text: reply, isUser: false, timestamp: timestamp),
      );
      _inputController.clear();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _showComingSoon() {
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.featureComingSoon)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final welcomeMessage = AgriChatMessage(
      text: l10n.agriAiWelcomeMessage,
      isUser: false,
      timestamp: '9:41 AM',
      isWelcome: true,
    );

    final body = Column(
      children: [
        Expanded(
          child: ListView(
            controller: _scrollController,
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.md,
            ),
            children: [
              ChatMessageBubble(message: welcomeMessage),
              const SizedBox(height: AppSpacing.lg),
              SuggestedQuestionsList(onSelectQuestion: _sendQuestion),
              if (_messages.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.md),
                for (final msg in _messages) ...[
                  ChatMessageBubble(message: msg),
                  const SizedBox(height: AppSpacing.md),
                ],
              ],
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.xs,
            AppSpacing.lg,
            AppSpacing.md,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _ContextChip(
                      icon: Icons.wb_sunny_outlined,
                      label: l10n.contextWeatherChip,
                      highlighted: false,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    _ContextChip(
                      icon: Icons.eco_outlined,
                      label: l10n.contextSeasonChip,
                      highlighted: true,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    _ContextChip(
                      icon: Icons.water_drop_outlined,
                      label: l10n.contextMoistureChip,
                      highlighted: false,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              ChatInputBar(
                controller: _inputController,
                onSend: () => _sendQuestion(_inputController.text),
                onMicTap: _showComingSoon,
                onCameraTap: _showComingSoon,
              ),
            ],
          ),
        ),
      ],
    );

    if (widget.embeddedInShell) {
      return body;
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _ChatTopBar(title: l10n.askAgriAiTitle),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }
}

class _ChatTopBar extends StatelessWidget {
  const _ChatTopBar({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.sm,
      ),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.cardBorder)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: AppColors.textPrimary,
            ),
          ),
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.localized(
                context,
                size: 16,
                weight: FontWeight.w800,
                height: 1.4,
              ),
            ),
          ),
          const CircleAvatar(
            radius: 17,
            backgroundColor: AppColors.softGreen,
            backgroundImage: AssetImage('assets/images/login_hero.jpg'),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
    );
  }
}

class _ContextChip extends StatelessWidget {
  const _ContextChip({
    required this.icon,
    required this.label,
    required this.highlighted,
  });

  final IconData icon;
  final String label;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: highlighted ? AppColors.softGreen : AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(
          color: highlighted ? AppColors.softMint : AppColors.cardBorder,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: AppColors.primaryDark),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTypography.localized(
              context,
              size: 12,
              weight: FontWeight.w600,
              color: highlighted
                  ? AppColors.primaryDark
                  : AppColors.textPrimary,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}
