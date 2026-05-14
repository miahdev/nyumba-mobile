import 'package:flutter/material.dart';

import '../screens/shell/main_shell.dart';

/// Remplace la pile par l’app principale (connecté).
void openLandlordApp(BuildContext context) {
  Navigator.of(context).pushAndRemoveUntil(
    MaterialPageRoute<void>(builder: (_) => const MainShell()),
    (_) => false,
  );
}
