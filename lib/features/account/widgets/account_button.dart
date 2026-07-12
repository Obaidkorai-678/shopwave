import 'package:flutter/material.dart';
import 'package:shopwave/constants/global_variables.dart';

class AccountButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final IconData? icon;

  const AccountButton({
    super.key,
    required this.text,
    required this.onTap,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: GlobalVariables.spaceXS,
        ),
        child: OutlinedButton(
          onPressed: onTap,
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
            backgroundColor: GlobalVariables.surfaceColor,
            side: const BorderSide(
              color: GlobalVariables.borderColor,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                GlobalVariables.radiusM,
              ),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: GlobalVariables.spaceS,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 18,
                  color: GlobalVariables.primaryColorDark,
                ),
                const SizedBox(
                  width: GlobalVariables.spaceS,
                ),
              ],
              Flexible(
                child: Text(
                  text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: GlobalVariables.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}