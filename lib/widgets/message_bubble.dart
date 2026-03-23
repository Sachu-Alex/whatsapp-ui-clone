import 'package:flutter/cupertino.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class MessageBubble extends StatelessWidget {
  final ChatMessage message;
  final bool isFirst;   // first in a consecutive group from same sender
  final bool isLast;    // last in a consecutive group from same sender

  const MessageBubble({
    super.key,
    required this.message,
    this.isFirst = true,
    this.isLast = true,
  });

  @override
  Widget build(BuildContext context) {
    final isSent = message.isSent;

    return Padding(
      // Tighter spacing between consecutive messages from same sender
      padding: EdgeInsets.only(
        top: isFirst ? 6 : 2,
        bottom: isLast ? 2 : 0,
        left: isSent ? 64 : 8,
        right: isSent ? 8 : 64,
      ),
      child: Align(
        alignment: isSent ? Alignment.centerRight : Alignment.centerLeft,
        child: _BubbleBody(
          message: message,
          isSent: isSent,
          isFirst: isFirst,
          isLast: isLast,
        ),
      ),
    );
  }
}

class _BubbleBody extends StatelessWidget {
  final ChatMessage message;
  final bool isSent;
  final bool isFirst;
  final bool isLast;

  const _BubbleBody({
    required this.message,
    required this.isSent,
    required this.isFirst,
    required this.isLast,
  });

  BorderRadius _buildRadius() {
    const double large = 18;
    const double small = 4;

    if (isSent) {
      return BorderRadius.only(
        topLeft: const Radius.circular(large),
        topRight: Radius.circular(isFirst ? large : small),
        bottomLeft: const Radius.circular(large),
        bottomRight: Radius.circular(isLast ? small : small),
      );
    } else {
      return BorderRadius.only(
        topLeft: Radius.circular(isFirst ? large : small),
        topRight: const Radius.circular(large),
        bottomLeft: Radius.circular(isLast ? small : small),
        bottomRight: const Radius.circular(large),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isSent ? AppColors.sentBubble : AppColors.receivedBubble,
        borderRadius: _buildRadius(),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withValues(alpha: 0.06),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: IntrinsicWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              message.text,
              style: isSent
                  ? AppTextStyles.messageSent
                  : AppTextStyles.messageReceived,
            ),
            const SizedBox(height: 2),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  message.time,
                  style: AppTextStyles.messageTime,
                ),
                if (isSent) ...[
                  const SizedBox(width: 3),
                  _StatusTicks(status: message.status),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusTicks extends StatelessWidget {
  final MessageStatus status;

  const _StatusTicks({required this.status});

  @override
  Widget build(BuildContext context) {
    switch (status) {
      case MessageStatus.sent:
        return const Icon(
          CupertinoIcons.checkmark,
          size: 13,
          color: AppColors.iosSecondaryLabel,
        );
      case MessageStatus.delivered:
        return const _DoubleTick(color: AppColors.iosSecondaryLabel);
      case MessageStatus.read:
        return const _DoubleTick(color: Color(0xFF34B7F1));
    }
  }
}

class _DoubleTick extends StatelessWidget {
  final Color color;

  const _DoubleTick({required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 16,
      height: 13,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            child: Icon(CupertinoIcons.checkmark, size: 13, color: color),
          ),
          Positioned(
            left: 5,
            child: Icon(CupertinoIcons.checkmark, size: 13, color: color),
          ),
        ],
      ),
    );
  }
}

/// Groups consecutive messages from same sender and builds bubbles.
class MessageList extends StatefulWidget {
  final List<ChatMessage> messages;

  const MessageList({super.key, required this.messages});

  @override
  State<MessageList> createState() => _MessageListState();
}

class _MessageListState extends State<MessageList> {
  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_controller.hasClients) {
        _controller.jumpTo(_controller.position.maxScrollExtent);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final msgs = widget.messages;
    return ListView.builder(
      controller: _controller,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: msgs.length,
      itemBuilder: (context, index) {
        final msg = msgs[index];
        final prevSame = index > 0 &&
            msgs[index - 1].isSent == msg.isSent;
        final nextSame = index < msgs.length - 1 &&
            msgs[index + 1].isSent == msg.isSent;

        return MessageBubble(
          message: msg,
          isFirst: !prevSame,
          isLast: !nextSame,
        );
      },
    );
  }
}
