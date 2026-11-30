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
  
  

Prepared by Raju
