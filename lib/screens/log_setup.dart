import 'package:logging/logging.dart';

void setupLogging() {
  Logger.root.level = Level.ALL; // Set the level of logging

  Logger.root.onRecord.listen((record) {
    final logMessage = '${record.level.name}: ${record.time}: ${record.message}';

    // You can customize the output here, e.g., write to a file, send to a server, etc.
    print(logMessage);
  });
}
