**Run the following command to check your Dart SDK version:**  
dart --version

**Create a new Dart project**  
Create a new directory called dartpedia to hold your project. Then switch into that directory.
mkdir dartpedia  
cd dartpedia  
```dart
dart create cli
```
The dart create command generates a basic Dart project named "cli" (for Command Line Interface). It sets up the essential files and directories you need.
  
**Run your first Dart program**  
In the terminal, navigate into your new project directory:  
cd cli  
dart run  

**Interpolation**  
The $version syntax is called string interpolation. It lets you embed the value of the variable directly into a string by prefixing the variable name with a $ sign.  
## Dartpedia CLI: Handling Commands

```dart
void main(List<String> arguments) {
  if (arguments.isEmpty || arguments.first == 'help') {
    printUsage(); // Change this from 'Hello, Dart!'
  } else if (arguments.first == 'version') {
    print('Dartpedia CLI version $version');
  } else {
    printUsage(); // Catch-all for any unrecognized command.
  }
}
```


| Input | Result |
| --- | --- |
| No arguments | Shows usage instructions |
| `help` | Shows usage instructions |
| `version` | Prints the Dartpedia CLI version |
| Any other command | Shows usage instructions |


### Understand the `if/else` structure and variables

Now that you've implemented control flow in the `main` function, review the code that was added for it.

- `arguments.isEmpty` checks if no command-line arguments were provided.
- `arguments.first` accesses the very first argument, which you're using as our command.
- `version` is declared as a `const`. This means its value is known at compile time, and you can't change it during runtime.
- `arguments` is a regular (non-constant) variable because its content can change during runtime based on user input.


```dart
void searchWikipedia(List<String>? arguments) {
}

```  


**List<String>? arguments means that the arguments list itself can be null.**  

**Note**  
Dart enforces sound null safety, which means you have to explicitly state when a variable can be null. Any variable that isn't marked as nullable is guaranteed to never be null, even in production.  


## Dartpedia CLI — Adding the `search` Command

```dart
void main(List<String> arguments) {
  if (arguments.isEmpty || arguments.first == 'help') {
    printUsage();
  } else if (arguments.first == 'version') {
    print('Dartpedia CLI version $version');
  } else if (arguments.first == 'search') {
    // Add this new block:
    final inputArgs = arguments.length > 1 ? arguments.sublist(1) : null;
    searchWikipedia(inputArgs);
  } else {
    printUsage();
  }
}
```

Highlights from the preceding code:

- `final` variables can only be set once and are used when you never intend to reassign the variable—even when its value is determined at runtime (such as command-line input), unlike `const` which requires a compile-time constant.
- `arguments.sublist(1)` creates a new list containing all elements of the `arguments` list *after* the first element (which was `search`).
- `arguments.length > 1 ? ... : null;` is a conditional **(ternary) operator**. It ensures that if no arguments are provided after the `search` command, `inputArgs` becomes `null`, matching the sample code's behavior for `searchWikipedia`'s `arguments` parameter of `List<String>?`.
  
  
```dart
import 'dart:io';
```
**dart:io** is a core library in the Dart SDK, and provides APIs to deal with files, directories, sockets, and HTTP clients and servers, and more.


```dart
void searchWikipedia(List<String>? arguments) {
  final String articleTitle;

  // If the user didn't pass in arguments, request an article title.
  if (arguments == null || arguments.isEmpty) {
    print('Please provide an article title.');
    // Await input and provide a default empty string if the input is null.
    articleTitle = stdin.readLineSync() ?? '';
  } else {
    // Otherwise, join the arguments into a single string.
    articleTitle = arguments.join(' ');
  }

  print('Current article title: $articleTitle');
}
```

**This preceding code block introduces a few key concepts:**
- It declares a final String articleTitle variable. This allows static analysis to detect that articleTitle will be a String and won't be null.
- An if/else statement then checks if command-line arguments for the search were provided.
- If arguments are missing, it prompts the user, reads input using stdin.readLineSync(), and safely handles cases where no input is given.
- If arguments are present, it uses `arguments.join(' ')` to combine them into a single search string.  

**Highlights from the preceding code:**  
- `stdin.readLineSync() ?? ''` reads the input from the user. While stdin.readLineSync() can return null, the `null-coalescing operator (??)` is used to provide an empty string ('') as a fallback if the input is null. This is a concise way to ensure that the variable is a non-null string.
- `arguments.join(' ')` concatenates all elements of the arguments list into a single string, using a space as the separator. For example, ['Dart', 'Programming'] becomes "Dart Programming". This is crucial for treating multi-word command-line inputs as a single search phrase.
- Dart static analysis can detect that articleTitle is guaranteed to be initialized when the print statement is executed. No matter which path is taken through this function body, the variable is non-nullable.


```dart
dart create -t package command_runner
```
This command creates a new directory named command_runner with the basic structure of a Dart package.

**command_runner/lib/command_runner.dart**
```dart
/// A simple command runner to handle command-line arguments.
///
/// More extensive documentation for this library goes here.
library;

export 'src/command_runner_base.dart';
// TODO: Export any other libraries intended for clients of this package.
```
  
**Highlights from the preceding code:**  
- `library;` declares this file as a library, which defines the boundaries and public interface of a reusable unit of Dart code.  
- export 'src/command_runner_base.dart'; is a crucial line that makes declarations from command_runner_base.dart available to other packages that import the command_runner package. Without this export statement, the classes and functions within command_runner_base.dart would be private to the command_runner package, and you wouldn't be able to use them in your dartpedia application.


```dart
enum OptionType { flag, option }
```
-  Enums provide compile-time type safety, ensuring code accepts only valid option types.  

## Define the Option class  
```dart
class Option {
  Option(this.name, {required this.type});

  final String name;
  final OptionType type;
}
```
- `Fields (final String name;, final OptionType type;)`: Variables that store the object's data. Declaring them as **final** ensures they cannot change after creation.  
- `Constructor (Option(...))`: Instantiates new Option objects. The **this.name** syntax is an initializing formal—**a Dart shortcut** that assigns the argument directly to the instance field before the constructor body runs.  
- The **required** keyword makes the parameter mandatory.

**Nullable types (String?, Object?):** The question mark ? indicates that a field is optional and can hold `null`  

**Prepared by Raju**
