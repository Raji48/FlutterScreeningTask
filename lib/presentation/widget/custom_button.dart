
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final GestureTapCallback onPressed;
  final String btnText;
  final double height;
  final double width;
  final bool circleBorder;
  final IconData? icon;
  final String? svg;
  final Color btnColor;
  final double iconSize;
  final Color? borderColor;
  final TextStyle btnTextStyle;
  final double? radiusPx;
  final Color? iconColor;

  const CustomButton(
      this.btnText,
      this.width,
      this.height,
      this.onPressed,
      this.circleBorder,
      this.icon,
      this.svg,
      this.btnColor,
      this.iconSize,
      this.borderColor,
      this.btnTextStyle, {
        this.radiusPx,
        this.iconColor,
        super.key,
      });

  @override
  Widget build(BuildContext context) {
    return Stack(children: <Widget>[
      Material(
          color: Colors.transparent,
          child: InkWell(
              onTap: _onPressed,
              child: Container(
                width: width,
                height: height,
                decoration: BoxDecoration(
                  border: borderColor != null
                      ? Border.all(
                    color: borderColor!,
                    width: 1,
                  )
                      : null,
                  borderRadius: circleBorder
                      ? BorderRadius.circular(
                      radiusPx != null ? radiusPx! : 50)
                      : BorderRadius.circular(10),
                  color: btnColor,
                ),
                child: icon != null || svg != ""
                    ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                    Icon(icon, size: iconSize, color: iconColor),
                      Text(btnText, style: btnTextStyle),
                    ])
                    : Center(child: Text(btnText, style: btnTextStyle)),
              )))
    ]);
  }

  // onTap call back handled here.
  _onPressed() {
    onPressed();
  }
}
