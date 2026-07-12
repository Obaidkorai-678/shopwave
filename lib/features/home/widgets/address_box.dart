import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopwave/constants/global_variables.dart';
import 'package:shopwave/providers/user_provider.dart';

class AddressBox extends StatelessWidget {
  const AddressBox({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context).user;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(
        GlobalVariables.spaceM,
        GlobalVariables.spaceM,
        GlobalVariables.spaceM,
        0,
      ),
      padding: const EdgeInsets.all(GlobalVariables.spaceM),
      decoration: BoxDecoration(
        color: GlobalVariables.surfaceColor,
        borderRadius: BorderRadius.circular(GlobalVariables.radiusM),
        border: Border.all(color: GlobalVariables.borderColor),
      ),
      child: Row(
        children: [
          Container(
            height: 36,
            width: 36,
            decoration: BoxDecoration(
              color: GlobalVariables.secondaryColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(GlobalVariables.radiusS),
            ),
            child: const Icon(
              Icons.location_on_outlined,
              size: 20,
              color: GlobalVariables.primaryColorDark,
            ),
          ),
          const SizedBox(width: GlobalVariables.spaceM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Deliver to',
                  style: TextStyle(
                    fontSize: 12,
                    color: GlobalVariables.textSecondary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  user.address.isNotEmpty
                      ? '${user.name} • ${user.address}'
                      : user.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: GlobalVariables.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: GlobalVariables.textSecondary,
          ),
        ],
      ),
    );
  }
}