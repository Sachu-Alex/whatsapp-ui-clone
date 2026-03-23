import 'package:flutter/cupertino.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/message_bubble.dart';
import '../widgets/input_bar.dart';

class ChatScreen extends StatefulWidget {
  final ChatContact contact;

  const ChatScreen({super.key, required this.contact});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late List<ChatMessage> _messages;

  @override
  void initState() {
    super.initState();
    _messages = List.from(
      dummyMessages[widget.contact.id] ??
          [
            ChatMessage(
              id: 'init',
              text: 'Hey! 👋',
              isSent: false,
              time: '10:00 AM',
            ),
          ],
    );
  }

  void _handleSend(String text) {
    final now = DateTime.now();
    final timeStr =
        '${now.hour % 12 == 0 ? 12 : now.hour % 12}:${now.minute.toString().padLeft(2, '0')} ${now.hour < 12 ? 'AM' : 'PM'}';
    setState(() {
      _messages.add(ChatMessage(
        id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
        text: text,
        isSent: true,
        time: timeStr,
        status: MessageStatus.sent,
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.chatBackground,
      navigationBar: _buildNavBar(context),
      child: Column(
        children: [
          Expanded(
            child: MessageList(messages: _messages),
          ),
          InputBar(onSend: _handleSend),
        ],
      ),
    );
  }

  ObstructingPreferredSizeWidget _buildNavBar(BuildContext context) {
    return CupertinoNavigationBar(
      backgroundColor: AppColors.navBarBackground,
      border: const Border(
        bottom: BorderSide(color: AppColors.iosSeparator, width: 0.4),
      ),
      leading: CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: () => Navigator.of(context).pop(),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              CupertinoIcons.chevron_left,
              color: AppColors.whatsappGreen,
              size: 20,
            ),
            const SizedBox(width: 2),
            Text(
              'Chats',
              style: AppTextStyles.navBarAction,
            ),
          ],
        ),
      ),
      middle: GestureDetector(
        onTap: () {},
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.contact.name,
              style: AppTextStyles.contactName,
            ),
            Text(
              widget.contact.isOnline ? 'online' : 'tap here for contact info',
              style: AppTextStyles.contactStatus,
            ),
          ],
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () {},
            child: const Icon(
              CupertinoIcons.video_camera_solid,
              color: AppColors.whatsappGreen,
              size: 24,
            ),
          ),
          CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () {},
            child: const Icon(
              CupertinoIcons.phone_fill,
              color: AppColors.whatsappGreen,
              size: 22,
            ),
          ),
        ],
      ),
    );
  }
}
