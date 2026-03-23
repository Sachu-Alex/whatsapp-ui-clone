import 'package:flutter/cupertino.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final myStatus = dummyStatuses.first;
    final recentStatuses =
        dummyStatuses.skip(1).where((s) => !s.isViewed).toList();
    final viewedStatuses =
        dummyStatuses.skip(1).where((s) => s.isViewed).toList();

    return CupertinoPageScaffold(
      backgroundColor: AppColors.iosBackground,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: AppColors.navBarBackground,
        border: const Border(
          bottom: BorderSide(color: AppColors.iosSeparator, width: 0.4),
        ),
        middle: Text('Status', style: AppTextStyles.navBarTitle),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () {},
          child: const Icon(
            CupertinoIcons.pencil_circle_fill,
            color: AppColors.whatsappGreen,
            size: 28,
          ),
        ),
      ),
      child: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // My Status
            SliverToBoxAdapter(
              child: _MyStatusTile(status: myStatus),
            ),
            // Recent Updates header
            if (recentStatuses.isNotEmpty) ...[
              SliverToBoxAdapter(
                child: _SectionHeader(title: 'Recent Updates'),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) =>
                      _StatusTile(status: recentStatuses[index]),
                  childCount: recentStatuses.length,
                ),
              ),
            ],
            // Viewed Updates header
            if (viewedStatuses.isNotEmpty) ...[
              SliverToBoxAdapter(
                child: _SectionHeader(title: 'Viewed Updates'),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) =>
                      _StatusTile(status: viewedStatuses[index]),
                  childCount: viewedStatuses.length,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.iosBackground,
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 6),
      child: Text(title.toUpperCase(), style: AppTextStyles.sectionHeader),
    );
  }
}

class _MyStatusTile extends StatelessWidget {
  final StatusItem status;

  const _MyStatusTile({required this.status});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      behavior: HitTestBehavior.opaque,
      child: Container(
        color: CupertinoColors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Stack(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: status.avatarColor,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      status.avatarInitials,
                      style: const TextStyle(
                        fontFamily: '.SF Pro Text',
                        fontSize: 19,
                        fontWeight: FontWeight.w600,
                        color: CupertinoColors.white,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      color: AppColors.whatsappGreen,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: CupertinoColors.white,
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      CupertinoIcons.plus,
                      size: 10,
                      color: CupertinoColors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('My Status', style: AppTextStyles.chatName),
                  const SizedBox(height: 2),
                  Text(status.time, style: AppTextStyles.lastMessage),
                ],
              ),
            ),
            Row(
              children: [
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {},
                  child: const Icon(
                    CupertinoIcons.camera_fill,
                    color: AppColors.whatsappGreen,
                    size: 22,
                  ),
                ),
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {},
                  child: const Icon(
                    CupertinoIcons.pencil,
                    color: AppColors.whatsappGreen,
                    size: 22,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusTile extends StatelessWidget {
  final StatusItem status;

  const _StatusTile({required this.status});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      behavior: HitTestBehavior.opaque,
      child: Container(
        color: CupertinoColors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            _StatusAvatar(status: status),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(status.name, style: AppTextStyles.chatName),
                    const SizedBox(height: 2),
                    Text(status.time, style: AppTextStyles.lastMessage),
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

class _StatusAvatar extends StatelessWidget {
  final StatusItem status;

  const _StatusAvatar({required this.status});

  @override
  Widget build(BuildContext context) {
    // Ring indicator: green = unviewed, grey = viewed
    final ringColor =
        status.isViewed ? AppColors.iosSystemGrey4 : AppColors.whatsappGreen;

    return Container(
      width: 54,
      height: 54,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: ringColor, width: 2.5),
      ),
      padding: const EdgeInsets.all(2),
      child: Container(
        decoration: BoxDecoration(
          color: status.avatarColor,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Text(
            status.avatarInitials,
            style: const TextStyle(
              fontFamily: '.SF Pro Text',
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: CupertinoColors.white,
            ),
          ),
        ),
      ),
    );
  }
}
