import 'dart:io'; // Add this line at the top
import 'package:http/http.dart' as http;


const version = '0.0.1'; // Add this line

void main(List<String> arguments) {
  if (arguments.isEmpty || arguments.first == 'help') {
    printUsage();
  } else if (arguments.first == 'version') {
    print('Dartpedia CLI version $version');
  } else if (arguments.first == 'search') {
    // Add this new block:
    final inputArgs = arguments.length > 1 ? arguments.sublist(1) : null;
    print('searchWikipedia received arguments: $inputArgs');
    searchWikipedia(inputArgs);
  } else {
    printUsage();
  }
}


void printUsage() {
  // Add this new function
  print(
      "The following commands are valid: 'help', 'version', 'search <ARTICLE-TITLE>'"
  );
}

///Test the new command: Run your application with the search command:
///dart bin/cli.dart search
///You should see:
///Search command recognized!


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

  print('Looking up articles about "$articleTitle". Please wait.');
  print('Here ya go!');
  print('(Pretend this is an article about "$articleTitle")');
}



///dart bin/cli.dart search Dart Programming
///You should see:
/// searchWikipedia received arguments: [Dart, Programming]
/// Next, run the same command without the extra arguments:
/// dart bin/cli.dart search
/// You should see:
/// searchWikipedia received arguments: null