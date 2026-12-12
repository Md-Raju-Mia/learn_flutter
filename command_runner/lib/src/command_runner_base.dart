import 'dart:collection';
import 'dart:io';
import 'arguments.dart';
import 'package:command_runner/logger_helper.dart';

class CommandRunner {
  final Map<String, Command> _commands = <String, Command>{};

  UnmodifiableSetView<Command> get commands =>
      UnmodifiableSetView<Command>(<Command>{..._commands.values});
  ///{..._commands.values}: স্প্রেড অপারেটর (...) দিয়ে সব কমান্ড নিয়ে একটি ইউনিক Set বানায়।

  Future<void> run(List<String> input) async {
    final ArgResults results = parse(input);
    if (results.command != null) {
      Object? output = await results.command!.run(results);
      print(output.toString());
    }
  }

  void

  addCommand(Command command) {
    log.d("Inside add command with HealthCommand() object");
    log.d("Here `command.name` value is: ${command.name}");
    log.d("Here command object value is: $command");
    _commands[command.name] = command;
    log.i("_commands: $_commands");
    command.runner = this;
  }

  ArgResults parse(List<String> input) {
    var results = ArgResults();
    results.command = _commands[input.first];
    return results;
  }

  String get usage {
    final exeFile = Platform.script.path.split('/').last;
    return 'Usage: dart bin/$exeFile <command> [commandArg?] [...options?]';
  }
}
