import 'package:flutter/material.dart';

class LoginAsCard extends StatefulWidget {
  const LoginAsCard({
    super.key,
    required this.image,
    required this.text,
    required this.subText,
    required this.borderColor,
    required this.onTap,
    required this.hoverColor,
  });

  final String image;
  final String text;
  final String subText;
  final Color borderColor;
  final void Function()? onTap;
  final Color? hoverColor;

  @override
  State<LoginAsCard> createState() => _LoginAsCardState();
}

class _LoginAsCardState extends State<LoginAsCard> {
  bool isHovered = false;
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    final bool isActive = isHovered || isPressed;

    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),

      child: GestureDetector(
        onTapDown: (_) => setState(() => isPressed = true),
        onTapUp: (_) => setState(() => isPressed = false),
        onTapCancel: () => setState(() => isPressed = false),
        onTap: widget.onTap,

        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),

          curve: Curves.easeOut,
          decoration: BoxDecoration(
            color: isActive
                ? widget.hoverColor?.withValues(alpha: 0.08)
                : Colors.white,

            borderRadius: BorderRadius.circular(8),

            border: Border.all(
              color: isActive
                  ? widget.borderColor
                  : Colors.grey.withValues(alpha: 0.25),
              width: 1.5,
            ),

            boxShadow: isActive
                ? [
                    BoxShadow(
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                      color: widget.borderColor.withValues(alpha: 0.25),
                    ),
                  ]
                : [],
          ),

          child: Padding(
            padding: const EdgeInsets.all(25),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Image.asset(widget.image),
              trailing: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.text,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                  Text(
                    widget.subText,
                    style: const TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}



// import 'package:flutter/material.dart';

// class LoginAsCard extends StatelessWidget {
//   const LoginAsCard({
//     super.key,
//     required this.image,
//     required this.text,
//     required this.subText,
//     required this.borderColor,
//     required this.onTap,
//     required this.hoverColor,
//   });
//   final String image;
//   final String text;
//   final String subText;
//   final Color borderColor;
//   final void Function()? onTap;
//   final Color? hoverColor;
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       hoverColor: hoverColor,
//       onTap: onTap,

//       child: Container(
//         decoration: BoxDecoration(
//           color: Colors.white,
//         //  boxShadow: [
//         //     BoxShadow(
//         //       blurRadius: .002,

//         //       // spreadRadius: .07,
//         //       color: const Color.fromARGB(137, 54, 54, 54),
//         //     ),
//         //   ],

//           borderRadius: BorderRadius.circular(8),

//           //border: Border.all(color: borderColor),
//         ),
//         child: Padding(
//           padding: const EdgeInsets.only(
//             top: 25,
//             bottom: 25,
//             left: 25,
//             right: 25,
//           ),
//           child: ListTile(
//             contentPadding: EdgeInsetsGeometry.zero,
//             leading: Image.asset(image),
//             trailing: Column(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                   text,
//                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
//                 ),

//                 Text(
//                   subText,
//                   style: TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
// //color: Color(0xff3762C0)