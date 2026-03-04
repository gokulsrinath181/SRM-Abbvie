part of '../page.dart';

class _AppBar extends StatelessWidget {
  const _AppBar();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: Row(
        children: <Widget>[
          const SizedBox(width: 50),
          // ✅ Logo aligned to the left
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 25),
            // child: Image.asset(
            //   'assets/icons/Abbvie2.webp',
            //   height: 280,
            //   fit: BoxFit.cover,
            //   filterQuality: FilterQuality.high, // optional: keeps edges crisp
            // ),
          ),

          // 👇 Push remaining items to the right
          const Spacer(),

          const _BellIcon(hasNotifications: true),
          const SizedBox(width: 34),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 25),
            child: SvgPicture.asset(
              'assets/icons/profile.svg',
              height: 30,
              width: 80,
              // colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn), // if color needs to be overridden
            ),
          ),
          // const CircleAvatar(
          //   backgroundColor: Colors.green,
          //   radius: 23,
          // ),
          const SizedBox(width: 40),
        ],
      ),
    );
  }
}

class _BellIcon extends StatelessWidget {
  const _BellIcon({required this.hasNotifications});

  final bool hasNotifications;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topRight,
      children: <Widget>[
        ProjectAssets.icons.bell.svg(
          width: 20,
          height: 20,
          colorFilter: Palette.black.toColorFilter,
        ),
        if (hasNotifications)
          Container(
            margin: const EdgeInsets.all(1),
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: Palette.blue,
              shape: BoxShape.circle,
              border: Border.all(color: Palette.dirtyWhite),
            ),
          ),
      ],
    );
  }
}
