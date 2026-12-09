import 'dart:io'; // Add this line at the top
import 'package:http/http.dart' as http;


const version = '0.0.1'; // Add this line

void main(List<String> arguments) {
  if (arguments.isEmpty || arguments.first == 'help') {
    printUsage();
  } else if (arguments.first == 'version') {
    print('Dartpedia CLI version $version');
  } else if (arguments.first == 'wikipedia') {
    // Pass all arguments *after* 'wikipedia' to searchWikipedia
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

Future<String> getWikipediaArticle(String articleTitle) async {
  //You'll add more code here soon
  final url = Uri.https(
    'en.wikipedia.org', // Wikipedia API domain
    '/api/rest_v1/page/summary/$articleTitle', // API path for article summary
  );

  print('Fetching article from $url');
  final response = await http.get(url); // Make the HTTP request

  if (response.statusCode == 200) {
    return response.body; // Return the response body if successful
  }
  return 'Error: Failed to fetch article "$articleTitle". Status code: ${response.statusCode}';
}

///Test the new command: Run your application with the search command:
///dart bin/cli.dart search
///You should see:
///Search command recognized!


void searchWikipedia(List<String>? arguments) async {
  final String articleTitle;

  // If the user didn't pass in arguments, request an article title.
  if (arguments == null || arguments.isEmpty) {
    print('Please provide an article title.');
    // Read input without the `?? ''` fallback.
    final inputFromStdin = stdin.readLineSync();
    if (inputFromStdin == null || inputFromStdin.isEmpty) {
      print('No article title provided. Exiting.');
      return; // Exit the function if there's no valid input.
    }
    articleTitle = inputFromStdin;
  } else {
    // Otherwise, join the arguments into a single string.
    articleTitle = arguments.join(' ');
  }

  print('Looking up articles about "$articleTitle". Please wait.');

  // Call the API and await the result.
  var articleContent = await getWikipediaArticle(articleTitle);
  print(articleContent); // Print the full article response (raw JSON for now)
}



///dart bin/cli.dart search Dart Programming
///You should see:
/// searchWikipedia received arguments: [Dart, Programming]
/// Next, run the same command without the extra arguments:
/// dart bin/cli.dart search
/// You should see:
/// searchWikipedia received arguments: null