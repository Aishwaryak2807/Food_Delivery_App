import 'package:flutter/material.dart';
/* PreferredSizeWidget- is an interface to tell parent(Scaffold/appBar) how big they want to be
By default AppBar already implements PSW ,its height is kToolbarHeight (56px).
so custom appbar shoulf implement PSW to tell the height */
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool showLocation;
  final String? location;
  final VoidCallback? onLocationTap;
  final Color backgroundColor;
  final List<Widget>? actions;

  const CustomAppBar({
    super.key,
    this.title,
    this.showLocation = false,
    this.location,
    this.onLocationTap,
    this.backgroundColor = Colors.blue,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      title: showLocation
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Delivering to",
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                ),
                InkWell(
                  onTap: onLocationTap,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: Text(
                          location ?? "Select location",
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                          overflow: TextOverflow.ellipsis,//(.clip/.fade/.visible// marquee for auto scroll)
                        ),
                      ),
                      Icon(Icons.keyboard_arrow_down,
                          color: Colors.white, size: 24),
                    ],
                  ),
                ),
              ],
            )
          : Text(
        title!,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);// any value can be given for heignt
}
