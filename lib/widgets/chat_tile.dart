import 'package:flutter/cupertino.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class ChatTile extends StatelessWidget {
  final ChatContact contact;
  final VoidCallback onTap;

  const ChatTile({
    super.key,
    required this.contact,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        color: CupertinoColors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            _Avatar(contact: contact),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.iosSeparator,
                      width: 0.4,
                    ),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            contact.name,
                            style: AppTextStyles.chatName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              if (contact.isMuted) ...[
                                const Icon(
                                  CupertinoIcons.speaker_slash_fill,
                                  size: 13,
                                  color: AppColors.iosSecondaryLabel,
                                ),
                                const SizedBox(width: 3),
                              ],
                              Expanded(
                                child: Text(
                                  contact.lastMessage,
                                  style: AppTextStyles.lastMessage,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          contact.time,
                          style: contact.unreadCount > 0
                              ? AppTextStyles.timestamp.copyWith(
                                  color: contact.isMuted
                                      ? AppColors.iosSecondaryLabel
                                      : AppColors.whatsappGreen,
                                )
                              : AppTextStyles.timestamp,
                        ),
                        const SizedBox(height: 5),
                        if (contact.unreadCount > 0)
                          _UnreadBadge(
                            count: contact.unreadCount,
                            muted: contact.isMuted,
                          )
                        else
                          const SizedBox(height: 20),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final ChatContact contact;

  const _Avatar({required this.contact});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: contact.avatarColor,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              contact.avatarInitials,
              style: const TextStyle(
                fontFamily: '.SF Pro Text',
                fontSize: 19,
                fontWeight: FontWeight.w600,
                color: CupertinoColors.white,
                letterSpacing: -0.5,
              ),
            ),
          ),
        ),
        if (contact.isOnline)
          Positioned(
            right: 1,
            bottom: 1,
            child: Container(
              width: 13,
              height: 13,
              decoration: BoxDecoration(
                color: AppColors.whatsappGreen,
                shape: BoxShape.circle,
                border: Border.all(
                  color: CupertinoColors.white,
                  width: 2,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _UnreadBadge extends StatelessWidget {
  final int count;
  final bool muted;

  const _UnreadBadge({required this.count, required this.muted});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: muted ? AppColors.mutedBadge : AppColors.unreadBadge,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(
          count > 99 ? '99+' : count.toString(),
          style: AppTextStyles.unreadCount,
        ),
      ),
    );
  }
}
