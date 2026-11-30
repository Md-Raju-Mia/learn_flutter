
const version = '0.0.1'; // Add this line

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


void searchWikipedia(List<String>? arguments) { // Add this new function and add ? to arguments type
  print('searchWikipedia received arguments: $arguments');
}


///dart bin/cli.dart search Dart Programming
///You should see:
/// searchWikipedia received arguments: [Dart, Programming]
/// Next, run the same command without the extra arguments:
/// dart bin/cli.dart search
/// You should see:
/// searchWikipedia received arguments: null