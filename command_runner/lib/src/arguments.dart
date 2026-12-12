import 'dart:async';
import 'dart:collection';
import 'package:command_runner/logger_helper.dart';

import 'command_runner_base.dart';


abstract class Command extends CliElement{
  @override
  String get name;

  String get description;

  bool get requiresArgument => false;

  late CommandRunner runner;

  @override
  String? get help;

  @override
  Object? get defaultValue;

  @override
  String? get valueHelp;

  final List<Option> _options = [];

  UnmodifiableSetView<Option> get options =>
      UnmodifiableSetView(_options.toSet());

  void addFlag(
      String name, {
        String? help,
        String? abbr,
        String? valueHelp,
      }) {
    log.d("addFlag call with value name: $name, help: $help, abbr: $abbr, valuHelp: $valueHelp");
    _options.add(
      Option(
        name,
        help: help,
        abbr: abbr,
        defaultValue: false,
        valueHelp: valueHelp,
        type: OptionType.flag,
      ),
    );
    log.d("Options add Flag $_options");
  }

  void addOption(
      String name, {
        String? help,
        String? abbr,
        String? defaultValue,
        String? valueHelp,
      }) {
    log.d("addOption call with value name: $name, help: $help, abbr: $abbr, defaultValue: $defaultValue, valuHelp: $valueHelp");
    _options.add(
      Option(
        name,
        help: help,
        abbr: abbr,
        defaultValue: defaultValue,
        valueHelp: valueHelp,
        type: OptionType.option,
      ),
    );
    log.d("Options add Option $_options");
  }

  FutureOr<Object?> run(ArgResults args);

  @override
  String get usage {
    return '$name:  $description';
  }

  @override
  String toString() {
    return 'Parent-Command(name: $name, description: $description, options: $options)';
  }

}

enum OptionType {
  flag,
  option
}

abstract class CliElement {
  String get name;
  String? get help;

  // In the case of flags, the default value is a bool.
  // In other options and commands, the default value is a String.
  // NB: flags are just Option objects that don't take arguments
  Object? get defaultValue;
  String? get valueHelp;


  String get usage;

}


class Option extends CliElement {

  Option(
      this.name, {
        required this.type,
        this.help,
        this.abbr,
        this.defaultValue,
        this.valueHelp,
      });

  @override
  final String name;

  final OptionType type;

  @override
  final String? help;

  final String? abbr;

  @override
  final Object? defaultValue;

  @override
  final String? valueHelp;



  @override
  String get usage {
    if (abbr != null) {
      return '-$abbr,--$name: $help';
    }

    return '--$name: $help';
  }

  @override
  String toString() {
    return 'Option(name: $name, type: $type, abbr: $abbr, help: $help, defaultValue: $defaultValue)';
  }
}


class ArgResults {
  Command? command;
  String? commandArg;
  Map<Option, Object?> options = {};

  // Returns true if the flag exists and is true.
  bool flag(String name) {
    for (var option in options.keys.where(
          (item) => item.type == OptionType.flag,
    )) {
      if (option.name == name) {
        return options[option] as bool;
      }
    }
    return false;
  }

  bool hasOption(String name) {
    return options.keys.any((item) => item.name == name);
  }

  ({Option option, Object? input}) getOption(String name) {
    var mapEntry = options.entries.firstWhere(
          (entry) => entry.key.name == name || entry.key.abbr == name,
    );

    return (option: mapEntry.key, input: mapEntry.value);
  }
}