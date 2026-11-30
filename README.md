**Run the following command to check your Dart SDK version:**  
dart --version

**Create a new Dart project**  
Create a new directory called dartpedia to hold your project. Then switch into that directory.
mkdir dartpedia  
cd dartpedia  
dart create cli  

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



**Prepared by Raju**
