import 'package:flutter/cupertino.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class CallsScreen extends StatelessWidget {
  const CallsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.iosBackground,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: AppColors.navBarBackground,
        border: const Border(
          bottom: BorderSide(color: AppColors.iosSeparator, width: 0.4),
        ),
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () {},
          child: Text('Edit', style: AppTextStyles.navBarAction),
        ),
        middle: Text('Calls', style: AppTextStyles.navBarTitle),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () {},
          child: const Icon(
            CupertinoIcons.phone_fill,
            color: AppColors.whatsappGreen,
            size: 24,
          ),
        ),
      ),
      child: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Container(
                color: AppColors.iosBackground,
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 6),
                child: Text(
                  'RECENT',
                  style: AppTextStyles.sectionHeader,
                ),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => _CallTile(call: dummyCalls[index]),
                childCount: dummyCalls.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CallTile extends StatelessWidget {
  final CallItem call;

  const _CallTile({required this.call});

  @override
  Widget build(BuildContext context) {
    final isMissed = call.direction == CallDirection.missed;

    return GestureDetector(
      onTap: () {},
      behavior: HitTestBehavior.opaque,
      child: Container(
        color: CupertinoColors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            // Avatar
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: call.avatarColor,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  call.avatarInitials,
                  style: const TextStyle(
                    fontFamily: '.SF Pro Text',
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: CupertinoColors.white,
                  ),
                ),
              ),
            ),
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
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            call.name,
                            style: AppTextStyles.callName.copyWith(
                              color: isMissed
                                  ? AppColors.missedCall
                                  : AppColors.iosLabel,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              _DirectionArrow(call: call),
                              const SizedBox(width: 4),
                              Text(call.time, style: AppTextStyles.callDetail),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // Call-back icon
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {},
                      child: Icon(
                        call.type == CallType.video
                            ? CupertinoIcons.video_camera_solid
                            : CupertinoIcons.phone_fill,
                        color: AppColors.whatsappGreen,
                        size: 22,
                      ),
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

class _DirectionArrow extends StatelessWidget {
  final CallItem call;

  const _DirectionArrow({required this.call});

  @override
  Widget build(BuildContext context) {
    final isMissed = call.direction == CallDirection.missed;
    final isIncoming = call.direction == CallDirection.incoming;

    final IconData icon;
    final Color color;

    if (isMissed) {
      icon = CupertinoIcons.arrow_down_left;
      color = AppColors.missedCall;
    } else if (isIncoming) {
      icon = CupertinoIcons.arrow_down_left;
      color = AppColors.incomingCall;
    } else {
      icon = CupertinoIcons.arrow_up_right;
      color = AppColors.outgoingCall;
    }

    return Icon(icon, size: 13, color: color);
  }
}
