//import 'dart:io'; // Add this line at the top
// import 'package:http/http.dart' as http;
import 'package:command_runner/command_runner.dart';
import 'package:cli/logger_helper.dart';

const version = '0.0.1';

void main(List<String> arguments) {
  // var commandRunner = CommandRunner()..addCommand(HelpCommand());
  var commandRunner = CommandRunner();
  log.d("commandRunner instance create");
  log.d("HelpCommand() constructor call");
  commandRunner.addCommand(HelpCommand());
  commandRunner.run(arguments);
}