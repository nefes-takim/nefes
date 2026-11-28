import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'firebase_options.dart';

Future<void> main() async {
  // Firebase, runApp'ten önce başlatılmalı. Bunun için Flutter'ın
  // motorunun hazır olduğundan emin oluyoruz.
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const NefesApp());
}
