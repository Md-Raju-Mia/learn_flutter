### Run the following command to check your Dart SDK version:
dart --version

### Create a new Dart project  
Create a new directory called dartpedia to hold your project. Then switch into that directory.
mkdir dartpedia  
cd dartpedia  
```dart
dart create cli
```
The dart create command generates a basic Dart project named "cli" (for Command Line Interface). It sets up the essential files and directories you need.
  
### Run your first Dart program  
In the terminal, navigate into your new project directory:  
cd cli  
dart run  

### Interpolation  
The $version syntax is called string interpolation. It lets you embed the value of the variable directly into a string by prefixing the variable name with a $ sign.  

### Dartpedia CLI: Handling Commands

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

### Dartpedia CLI — Adding the `search` Command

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

### Define the Option class  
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

### Dart ভাষায় => কে বলা হয় Arrow Syntax বা Fat Arrow Operator।

```dart
bool get requiresArgument => false;
```
উপরের কোডটি এবং নিচের কোডটি একই কাজ করে:

```dart
bool get requiresArgument {
  return false;
}
```
যখন কোনো ফাংশন বা গ্যেটারের ভেতরে মাত্র এক লাইনের কোড (Single Expression) থাকে এবং সেখান থেকে কোনো মান রিটার্ন করতে হয়, তখন কার্লি ব্র্যাকেট { } এবং return না লিখে সংক্ষেপে => ব্যবহার করা হয়।

### late keyword  
কোনো Non-Nullable ভ্যারিয়েবল বা অবজেক্টের মান যদি সাথে সাথে না দিয়ে পরে দিতে চান, তবেই late কিওয়ার্ড ব্যবহার করা হয়।  

⚠️ সতর্কতা: মান অ্যাসাইন করার আগেই যদি ভ্যারিয়েবলটি ব্যবহার (read) করতে যান, তবে অ্যাপে `LateInitializationError` আসবে।

### Understand Code Line
```dart
UnmodifiableSetView<Option> get options =>
      UnmodifiableSetView(_options.toSet());
```

1. `get options (গ্যেটার)`  
   - এটি একটি getter, যার মাধ্যমে ক্লাসের বাইর থেকে command.options লিখে অপশনগুলোর তালিকা দেখা যাবে।
2. `_options.toSet()`  
   - `_options` হলো ক্লাসের ভেতরের প্রাইভেট List<Option> (লিস্ট)।
   - `.toSet()` মেথডটি এই লিস্টটিকে একটি Set (সেট)-এ রূপান্তর করে। সেটের বিশেষত্ব হলো এতে কোনো ডুপ্লিকেট (একই জিনিস দুইবার) অপশন থাকতে পারে না।

3. `UnmodifiableSetView<Option> (রিড-ওনলি সুরক্ষা)`  
এটি dart:collection লাইব্রেরির একটি বিশেষ ক্লাস।    
    - `Unmodifiable` = যা পরিবর্তন করা যায় না (Read-only)।
    -  `SetView` = সেটের ডাটাগুলো দেখার একটি ভিউ।  

অর্থাৎ, _options.toSet() দিয়ে তৈরি হওয়া সেটটিকে UnmodifiableSetView-এর ভেতরে ঘিরে (wrap করে) রিটার্ন করা হচ্ছে।  
### কেন এই বাড়তি কষ্ট করা হলো? (এর মূল উদ্দেশ্য)  
যদি সরাসরি প্রাইভেট লিস্টটিকে এভাবে রিটার্ন করা হতো:
```dart
List<Option> get options => _options; // ❌ এটি ঝুঁকিপূর্ণ
```
তাহলে ক্লাসের বাইরের যেকোনো কোড ভুলেও command.options.clear() বা command.options.add(...) করে আপনার প্রাইভেট _options লিস্টটি নষ্ট করে দিতে পারত।  
কিন্তু `UnmodifiableSetView` ব্যবহার করার ফলে:  
1. বাইরের কোড বা ক্লাসের কেউ এই অপশনগুলো কেবল দেখতে/পড়তে (Read করতে) পারবে।  
2. কিন্তু কেউ এতে ভুল করেও কিছু যোগ (.add), বিয়োগ (.remove) বা পরিবর্তন করতে পারবে না। যদি করার চেষ্টা করে, তবে Dart সাথে সাথে Error দেবে।

### FutureOr  
```dart
FutureOr<Object?> run(ArgResults args);
```
**ক) Object?**  
Object? মানে হলো এই মেথডটি যেকোনো টাইপের ডাটা (যেমন: String, int, List, Map ইত্যাদি) অথবা null রিটার্ন করতে পারবে।  
**খ) FutureOr<T>**  
FutureOr হলো dart:async লাইব্রেরির একটি বিশেষ সুবিধা। FutureOr<Object?> এর মানে হলো run মেথডটি দুই ধরনের উপায়ে রিটার্ন করতে পারবে:
1. সরাসরি কোনো মান (Synchronous Value): যেমন সংগে সংগে return 'Hello'; বলে দেওয়া।
2. ভবিষ্যতের কোনো মান (Asynchronous Future): যদি মেথডটিতে সময় সাপেক্ষ কাজ (যেমন API কল, ফাইল রিড করা) থাকে, তবে এটি Future রিটার্ন করতে পারবে (যেমন: async দিয়ে কাজ করে মান রিটার্ন করা)।  

### সহজ কথায় পুরো লাইনের অর্থ:
run মেথডটি ইনপুট হিসেবে কমান্ডলাইনের রেজাল্ট (ArgResults args) গ্রহণ করবে এবং কাজ শেষে সরাসরি বা অ্যাসিঙ্ক্রোনাসলি (Future) যেকোনো ধরনের মান/অবজেক্ট বা null (Object?) রিটার্ন করতে পারবে।

### List, Map, Set এক নজরে পার্থক্য ও সংকেত চিহ্ন:

| ডাটা স্ট্রাকচার | ব্র্যাকেট সংকেত | কাজের ধরণ | উদাহরণ |
| :--- | :--- | :--- | :--- |
| **List** | `[ ]` (Square) | সিরিয়াল অনুযায়ী মান রাখে | `['Apple', 'Banana']` |
| **Map** | `{ }` (Curly) | `Key : Value` জোড়ায় মান রাখে | `{'fruit': 'Apple'}` |
| **Set** | `{ }` (Curly) | কেবল ইউনিক/অনন্য মান রাখে | `{'Apple', 'Banana'}` |


### options.keys.any((option) => option.name == name);

- `.any(...)` মেথডটির কাজই হলো— সে পুরো সেটের ওপর লুপ চালিয়ে দেখে কমপক্ষে একটি আইটেম শর্তটি পূরণ করে কিনা। মিল পেলে true, না পেলে false দেয়।

### options.keys.where((option) => option.type == OptionType.flag)
options ম্যাপের ভেতর থাকা সমস্ত অপশন থেকে বেছে বেছে শুধুমাত্র ফ্ল্যাগ (Flag) টাইপের অপশনগুলোকে ছেঁকে (Filter করে) বের করা।
**ধাপে ধাপে ব্যাখ্যা:**
1. `options.keys:` ম্যাপের ভেতরে যতগুলো Option অবজেক্ট জমা আছে, সেগুলোর সবগুলোর একটি তালিকা দেয়।
2. `.where(...):` এটি ডার্টের একটি ফিল্টারিং মেথড (Filtering Method)। এটি তালিকার প্রতিটি আইটেমকে ধরে ধরে পরীক্ষা করে যে তারা নির্দিষ্ট শর্তটি পূরণ করে কিনা।
3. `(option) => option.type == OptionType.flag:` এটি হলো ফিল্টারের শর্ত। বলা হচ্ছে: "যেসব অপশনের টাইপ OptionType.flag, কেবল সেগুলোকে রাখো; বাকিদের বাদ দাও।"


### Dart 3.0-এর Record টাইপ
```dart
({Option option, Object? input}) getOption(String name) {
    var mapEntry = options.entries.firstWhere(
          (entry) => entry.key.name == name || entry.key.abbr == name,
    );

    return (option: mapEntry.key, input: mapEntry.value);
  }
```
1. **রিটার্ন টাইপ: ({Option option, Object? input})**  
এটি Dart Record (Named Record) নামক একটি আধুনিক ডাটা স্ট্রাকচার।
 - সাধারণ ফাংশন থেকে কেবল একটি জিনিস রিটার্ন করা যায়।
 - কিন্তু Record ব্যবহার করায় এই ফাংশনটি একসাথে দুটি তথ্য রিটার্ন করতে পারবে:  
     i. `option:` খুঁজে পাওয়া Option অবজেক্টটি।  
    ii. `input:` সেই অপশনের বিপরীতের প্রাপ্ত মান (Value) টি।

2. **ফাংশনের নাম ও ইনপুট: getOption(String name)**  
ফাংশনটির নাম getOption এবং এটি প্যারামিটার হিসেবে একটি নাম (name) গ্রহণ করবে।  
3. **ম্যাপ থেকে ডাটা খোঁজা (options.entries.firstWhere(...))**
```dart
var mapEntry = options.entries.firstWhere(
      (entry) => entry.key.name == name || entry.key.abbr == name,
);
```
- `options.entries:` ম্যাপের সমস্ত Key-Value জোড়াকে (Map Entry হিসেবে) নিয়ে আসে।
- `.firstWhere(...):` এটি তালিকার প্রথম থেকে খোঁজা শুরু করে এবং শর্তের সাথে মেলা প্রথম আইটেমটিকে এনে দেয়।  
4. **রেজাল্ট রিটার্ন করা (return (...))**  

```dart
return (option: mapEntry.key, input: mapEntry.value);
```
খুঁজে পাওয়া mapEntry থেকে:
- mapEntry.key (যা মূল Option অবজেক্ট) → option ফিল্ডে বসানো হয়েছে।
- mapEntry.value (যা ওই অপশনের ভ্যালু) → input ফিল্ডে বসানো হয়েছে।  

এবং এই দুটি তথ্যকে একটি Record হিসেবে একসাথে রিটার্ন করে দেওয়া হয়েছে!  

### .where(), .firstWhere() এবং .any() এর পার্থক্য  
var numbers = [10, 25, 30, 45]; আমরা এমন সংখ্যা খুঁজছি যা ২০ এর চেয়ে বড় (x > 20)।  

| মেথড | কী কাজ করে? | রিটার্ন কী করে? | উদাহরণ ফলাফল |
| :--- | :--- | :--- | :--- |
| **`.where(...)`** | শর্তের সাথে মেলা **সবগুলো ডাটা** খুঁজে বের করে। | একাধিক ডাটার তালিকা (`Iterable`) | `(25, 30, 45)` |
| **`.firstWhere(...)`** | শর্তের সাথে মেলা **প্রথম ১টি ডাটা** এনে দেয়। | কেবল **একটি** একক অবজেক্ট/ভ্যালু | `25` |
| **`.any(...)`** | শর্তের সাথে মেলা কোনো ডাটা **আছে কিনা চেক করে**। | **`true`** অথবা **`false`** | `true` |

**এক নজরে মনে রাখার সহজ উপায়:**  
- সবগুলো চাই? → .where()
- শুধু প্রথমটি চাই? → .firstWhere()
- আছে কি নাই জানতে চাই? → .any()

```dart
var commandRunner = CommandRunner()..addCommand(HelpCommand());
```
এখানে .. (Cascade Notation)
### ক্যাস্কেড অপারেটর (..) কী করে?  
একই অবজেক্টের ওপর মেথড কল করে মূল অবজেক্টটিকেই আবার ভ্যারিয়েবলে বসায়।  

// ক্যাস্কেড ছাড়া ২ লাইনে লিখলে এমন হতো:
```dart
var commandRunner = CommandRunner();
commandRunner.addCommand(HelpCommand());
```
**OOP-র নিয়ম (Polymorphism) বলে:**  
"কোনো মেথড যদি তার প্যারামিটারে কোনো প্যারেন্ট (Parent/Super) ক্লাসের অবজেক্ট চায়, তবে সেই জায়গায় তার যেকোনো চাইল্ড (Child/Sub) ক্লাসের অবজেক্ট অনায়াসে পাস করা যাবে।"  

### Dart Project-এ Logger সেটআপ ও ব্যবহারের পূর্ণাঙ্গ গাইড

Dart প্রজেক্টে কালারফুল, বর্ডারযুক্ত এবং সহজে ডিবাগিং করার জন্য `logger` প্যাকেজ ব্যবহার করার নিয়ম নিচে ধাপে ধাপে দেওয়া হলো:

---

**ধাপ ১: প্যাকেজ ইন্সটল করা**
আপনার প্রজেক্টের টার্মিনালে (Terminal) গিয়ে নিচের কমান্ডটি রান করুন:

```bash
dart pub add logger
```
**ধাপ ২: সেন্ট্রাল হেল্পার ফাইল তৈরি করা**
প্রজেক্টের lib/ ফোল্ডারের ভেতরে logger_helper.dart নামে একটি নতুন ফাইল তৈরি করুন এবং নিচের কোডটুকু বসিয়ে দিন:  
```dart
import 'package:logger/logger.dart';

// ProductionFilter() ব্যবহার করায় সাধারণ রান এবং প্রোডাকশন সব মোডেই কনসোলে আউটপুট দেখাবে
final log = Logger(
  filter: ProductionFilter(),
);
```
**ধাপ ৩: প্রজেক্টের যেকোনো ফাইলে ব্যবহার করা**
প্রজেক্টের যেকোনো ডার্ট ফাইলে কেবল তৈরি করা logger_helper.dart ফাইলটি ইমপোর্ট করে সরাসরি log ব্যবহার করুন:  
```dart
import 'package:your_project_name/logger_helper.dart'; // আপনার হেল্পার ফাইলের ইমপোর্ট

void main() {
  log.d("এটি ডিবাগ মেসেজ (Debug)");     // 🐛 Debug log
  log.i("এটি তথ্যমূলক মেসেজ (Info)");   // 💡 Info log
  log.w("এটি সতর্কবার্তা (Warning)");    // ⚠️ Warning log
  log.e("এটি এরর মেসেজ (Error)");       // ⛔ Error log
}
```


### `command.runner = this;` — Parent-Child Relationship (কমান্ড লিংকিং)

`CommandRunner` ক্লাসের `addCommand` মেথডে এই লাইনটির ভূমিকা নিচে সহজভাবে ব্যাখ্যা করা হলো:

```dart
void addCommand(Command command) {
  _commands[command.name] = command;
  command.runner = this; // 👈 Parent-Child Linking
}
```

#### 📌 **উপাদানসমূহ:**
* **`command`**: যে চাইল্ড কমান্ডটি যোগ করা হচ্ছে (যেমন: `HelpCommand()`)।
* **`command.runner`**: `Command` অ্যাবস্ট্রাক্ট ক্লাসে ঘোষিত `late CommandRunner runner;` ভ্যারিয়েবল।
* **`this`**: বর্তমান যে `CommandRunner` অবজেক্টের ভেতর থেকে মেথডটি রান হচ্ছে।

#### 💡 **মূল কাজ:**
এটি চাইল্ড কমান্ডটির (`HelpCommand`) সাথে তার অভিভাবক (`CommandRunner`)-এর **হ্যান্ডশেক বা সম্পর্ক তৈরি করে**।

#### ⚠️ **কেন এটি প্রয়োজনীয়?**
`HelpCommand` নিজের কাজ সম্পন্ন করতে অভিভাবক `CommandRunner`-এর ওপর নির্ভরশীল (যেমন: `runner.usage` এবং `runner.commands` অ্যাক্সেস করতে)। 
যদি `command.runner = this;` দিয়ে লিংক না করা হতো, তবে `HelpCommand` তার অভিভাবককে চিনতে পারত না এবং **`LateInitializationError`** থ্রো করে অ্যাপ ক্র্যাশ করত।

---

**Prepared by Raju**
