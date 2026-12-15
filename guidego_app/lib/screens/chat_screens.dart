import 'package:flutter/material.dart';

import '../data/cantilan_data.dart';
import '../models/guidego_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class AiChatScreen extends StatefulWidget {
  const AiChatScreen({super.key, required this.controller});

  final GuideGoController controller;

  @override
  State<AiChatScreen> createState() => _AiChatScreenState();
}

class _AiChatScreenState extends State<AiChatScreen> {
  final _textController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _send([String? customText]) {
    final text = customText ?? _textController.text;
    if (text.trim().isEmpty) return;
    widget.controller.sendAiMessage(text);
    if (customText == null) {
      _textController.clear();
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final messages = widget.controller.aiMessages;
    return GuideScreenShell(
      current: AppScreen.ai,
      onNavigate: widget.controller.go,
      backgroundColor: AppColors.chatBg,
      child: Column(
        children: [
          _ChatHeader(
            onBack: () => widget.controller.goBack(AppScreen.home),
            avatar: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                gradient: AppColors.logoGradient,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.auto_awesome_rounded,
                color: AppColors.white,
                size: 20,
              ),
            ),
            title: 'GuideGo AI',
            onInfo: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'GuideGo AI simulates local Cantilan travel advice.',
                  ),
                ),
              );
            },
          ),
          Expanded(
            child: ListView(
              controller: _scrollController,
              padding: const EdgeInsets.fromLTRB(15, 14, 15, 20),
              children: [
                Center(
                  child: Text(
                    'TODAY',
                    style: AppText.eyebrow(
                      size: 9,
                      color: const Color(0xFF9AA7A9),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                for (final msg in messages) ...[
                  _ChatBubble(
                    message: msg,
                    showAiBadge: !msg.isUser,
                  ),
                  const SizedBox(height: 11),
                ],
                const SizedBox(height: 4),
                GestureDetector(
                  onTap: () =>
                      widget.controller.openDestinationById('ayoke-island'),
                  child: Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.line),
                      boxShadow: AppShadows.soft,
                    ),
                    child: Row(
                      children: [
                        GuideNetworkImage(
                          url: AppPhotos.palawan,
                          width: 68,
                          height: 68,
                          borderRadius: BorderRadius.circular(11),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'RECOMMENDED IN CANTILAN',
                                style: AppText.eyebrow(size: 8),
                              ),
                              const SizedBox(height: 2),
                              Text('Ayoke Island', style: AppText.heading(14)),
                              const SizedBox(height: 2),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.location_on_outlined,
                                    size: 12,
                                    color: AppColors.muted,
                                  ),
                                  const SizedBox(width: 2),
                                  Text(
                                    '8.4 km · ',
                                    style: AppText.body(
                                      10,
                                      color: AppColors.muted,
                                    ),
                                  ),
                                  const RatingBadge(value: '4.9', fontSize: 10),
                                ],
                              ),
                              const SizedBox(height: 6),
                              GuideButton(
                                minHeight: 28,
                                borderRadius: 9,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                onPressed: () => widget.controller
                                    .openDestinationById('ayoke-island'),
                                child: Text(
                                  'View Destination',
                                  style: AppText.body(
                                    10,
                                    color: AppColors.white,
                                    weight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right_rounded,
                          color: AppColors.muted,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'TRY ASKING',
                  style: AppText.eyebrow(
                    size: 9,
                    color: const Color(0xFF93A0A2),
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: aiPromptSuggestions.map((prompt) {
                    return ActionChip(
                      onPressed: () => _send(prompt),
                      backgroundColor: AppColors.white,
                      side: const BorderSide(color: AppColors.line),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      label: Text(
                        prompt,
                        style: AppText.body(
                          10.5,
                          color: AppColors.teal800,
                          weight: FontWeight.w600,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          _ChatComposer(
            controller: _textController,
            hintText: 'Ask me anything...',
            onSend: () => _send(),
            leadingActions: [
              IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Attachments are simulated in this prototype.'),
                    ),
                  );
                },
                icon: const Icon(
                  Icons.attach_file_rounded,
                  size: 20,
                  color: AppColors.muted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class GuideChatScreen extends StatefulWidget {
  const GuideChatScreen({super.key, required this.controller});

  final GuideGoController controller;

  @override
  State<GuideChatScreen> createState() => _GuideChatScreenState();
}

class _GuideChatScreenState extends State<GuideChatScreen> {
  final _textController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _send() {
    if (_textController.text.trim().isEmpty) return;
    widget.controller.sendGuideMessage(_textController.text);
    _textController.clear();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final guide = widget.controller.selectedGuide;
    final booking = widget.controller.latestBooking;
    final messages = widget.controller.guideMessages;

    return GuideScreenShell(
      current: AppScreen.guideChat,
      onNavigate: widget.controller.go,
      backgroundColor: AppColors.chatBg,
      child: Column(
        children: [
          _ChatHeader(
            onBack: () => widget.controller.goBack(AppScreen.confirmed),
            avatar: GuideAvatar(
              initials: guide.initials,
              palette: guide.palette,
              size: 40,
            ),
            title: guide.name,
            onInfo: () => widget.controller.openGuide(guide),
          ),
          Expanded(
            child: ListView(
              controller: _scrollController,
              padding: const EdgeInsets.fromLTRB(15, 14, 15, 20),
              children: [
                GestureDetector(
                  onTap: () => widget.controller.go(AppScreen.confirmed),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    margin: const EdgeInsets.only(bottom: 15),
                    decoration: BoxDecoration(
                      color: AppColors.teal100,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.calendar_today_outlined,
                          size: 18,
                          color: AppColors.teal900,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'UPCOMING TOUR',
                                style: AppText.eyebrow(
                                  size: 8,
                                  color: AppColors.teal900,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${booking.tourTitle} · ${booking.shortDate}, ${booking.time}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppText.body(
                                  11.5,
                                  color: AppColors.teal900,
                                  weight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right_rounded,
                          size: 20,
                          color: AppColors.teal900,
                        ),
                      ],
                    ),
                  ),
                ),
                Center(
                  child: Text(
                    'TODAY',
                    style: AppText.eyebrow(
                      size: 9,
                      color: const Color(0xFF9AA7A9),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                for (final msg in messages) ...[
                  _ChatBubble(message: msg, showAiBadge: false),
                  const SizedBox(height: 11),
                ],
              ],
            ),
          ),
          _ChatComposer(
            controller: _textController,
            hintText: 'Type a message...',
            onSend: _send,
            leadingActions: [
              IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Photo attachment simulated.'),
                    ),
                  );
                },
                icon: const Icon(
                  Icons.attach_file_rounded,
                  size: 20,
                  color: AppColors.muted,
                ),
              ),
              IconButton(
                onPressed: () {
                  widget.controller.sendGuideMessage(
                    'Shared meetup pin: Cantilan Public Port.',
                  );
                },
                icon: const Icon(
                  Icons.location_on_outlined,
                  size: 20,
                  color: AppColors.muted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ChatHeader extends StatelessWidget {
  const _ChatHeader({
    required this.onBack,
    required this.avatar,
    required this.title,
    required this.onInfo,
  });

  final VoidCallback onBack;
  final Widget avatar;
  final String title;
  final VoidCallback onInfo;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(bottom: BorderSide(color: AppColors.line)),
      ),
      child: Row(
        children: [
          GuideIconSquareButton(
            icon: Icons.arrow_back_rounded,
            showBorder: false,
            onTap: onBack,
            semanticLabel: 'Go back',
          ),
          const SizedBox(width: 6),
          avatar,
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.heading(15.5),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Container(
                      width: 7,
                      height: 7,
                      decoration: const BoxDecoration(
                        color: AppColors.onlineGreen,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      'Online',
                      style: AppText.body(11, color: AppColors.muted),
                    ),
                  ],
                ),
              ],
            ),
          ),
          GuideIconSquareButton(
            icon: Icons.info_outline_rounded,
            showBorder: false,
            onTap: onInfo,
            semanticLabel: 'Info',
          ),
        ],
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.message, required this.showAiBadge});

  final ChatMessage message;
  final bool showAiBadge;

  @override
  Widget build(BuildContext context) {
    final isUser = message.isUser;
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.80,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (showAiBadge) ...[
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: AppColors.teal800,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: const Icon(
                  Icons.auto_awesome_rounded,
                  size: 14,
                  color: AppColors.white,
                ),
              ),
              const SizedBox(width: 7),
            ],
            Flexible(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 11,
                ),
                decoration: BoxDecoration(
                  color: isUser ? AppColors.teal800 : AppColors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(16),
                    topRight: const Radius.circular(16),
                    bottomLeft: Radius.circular(isUser ? 16 : 4),
                    bottomRight: Radius.circular(isUser ? 4 : 16),
                  ),
                  boxShadow: AppShadows.soft,
                ),
                child: Text(
                  message.text,
                  style: AppText.body(
                    12.5,
                    color: isUser ? AppColors.white : AppColors.ink,
                    height: 1.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatComposer extends StatelessWidget {
  const _ChatComposer({
    required this.controller,
    required this.hintText,
    required this.onSend,
    this.leadingActions = const [],
  });

  final TextEditingController controller;
  final String hintText;
  final VoidCallback onSend;
  final List<Widget> leadingActions;

  @override
  Widget build(BuildContext context) {
    final bottomPad = MediaQuery.paddingOf(context).bottom;
    return Container(
      padding: EdgeInsets.fromLTRB(8, 9, 11, 12 + bottomPad),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: Row(
        children: [
          ...leadingActions,
          Expanded(
            child: Container(
              height: 43,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: AppColors.line),
              ),
              child: TextField(
                controller: controller,
                onSubmitted: (_) => onSend(),
                style: AppText.body(13),
                decoration: InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 13,
                    vertical: 11,
                  ),
                  hintText: hintText,
                  hintStyle: AppText.body(12.5, color: AppColors.placeholder),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Material(
            color: AppColors.teal800,
            borderRadius: BorderRadius.circular(13),
            child: InkWell(
              onTap: onSend,
              borderRadius: BorderRadius.circular(13),
              child: const SizedBox(
                width: 40,
                height: 40,
                child: Icon(
                  Icons.send_rounded,
                  size: 18,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
