import 'dart:async';
import 'arguments.dart';
import 'package:command_runner/logger_helper.dart';

class HelpCommand extends Command {
  HelpCommand() {
    log.d("Inside HelpCommand");
    addFlag(
      'verbose',
      abbr: 'v',
      help: 'When true, prints each command and its options.',
    );
    addOption(
      'command',
      abbr: 'c',
      help: 'Prints verbose usage for the specified command.',
    );
  }

  @override
  String get name => 'help';

  @override
  String get description => 'Prints usage information to the command line.';

  @override
  String? get help => 'Prints this usage information';

  @override
  FutureOr<Object?> run(ArgResults args) async {
    var usage = runner.usage;
    for (var command in runner.commands) {
      usage += '\n ${command.usage}';
    }

    return usage;
  }

  @override
  Object? get defaultValue => null;

  @override
  String? get valueHelp => null;

  @override
  String toString() {
    return 'HelpCommand(name: $name, description: $description, help: $help, defaultValue: $defaultValue, valueHelp: $valueHelp)';
  }
}