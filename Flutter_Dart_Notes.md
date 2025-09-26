# Flutter / Dart Notes:

### Introduction

*This document assumes intermediate programming knowledge (Java/JS background).*
This document covers Dart basics, Flutter widgets, styling, layouts, theming, and UI tips & tricks.

#### What is Flutter?

*"Flutter is an open-source UI software development kit created by Google" (flutter.dev)*

Flutter allows you to build natively compiled <b>applications</b> for mobile, web, and desktop from <u>a single codebase</u>.

It uses the Dart programming language, which is designed for client-side development and reactive programming.

Flutter works on a widget-based system, meaning everything you see on the screen is a widget—buttons, text, images, even layout elements.

>*Please Note: <br>
>Understanding Dart first will make Flutter easier to learn as Flutter applications are >written in Dart. Dart syntax is C-like (similar to Java, JS, or C#), so if you already know >one of these languages, you’ll feel at pick it up quick.*

--- 
<br>

# Dart Basics

### Variables
| Keyword | Description                       | Example                 | Explanation                                                                                         |
| ------- | --------------------------------- | ----------------------- | --------------------------------------------------------------------------------------------------- |
| `var`   | Mutable, type inferred            | `var x = 5;`            | Dart automatically infers the data type. ( reassign `x` later )                                  |
| `final` | Immutable (runtime constant)      | `final name = "Alice";` | Value cannot change after initialization.                 |
| `const` | Immutable (compile-time constant) | `const pi = 3.14;`      | Value is fixed at compile-time. |
| |

### Syntax and Structure: 

void main() is the <b>entry point</b> of every Dart app.<br>
print() outputs text to the console.

``` dart
void main() {
    print("Hello world!");
}
```
> Please Note: That Dart programs are top-down executed, so order matters.

#### Common Dart Keywords:
| Keyword    | Description                                         |
| ---------- | --------------------------------------------------- |
| `var`      | Mutable variable, type inferred.                    |
| `final`    | Immutable after runtime initialization.             |
| `const`    | Compile-time constant.                              |
| `late`     | Declares a non-nullable variable initialized later. |
| `required` | Forces a named parameter to be provided.            |
| |


### Functions
Dart supports <b>arrow functions</b> (=>) for simple expressions.<br><br>
<b>Optional positional parameters</b>: [String name = "World"]<br>
This means that the argument is optional and has a default value.<br><br>
<b>Named parameters</b>: { required String user, String role = "guest" }<br>
This allows arguments to be passed by their name, improving readability.

``` dart
int add(int a, int b) => a + b;

void greet([String name = "World"]) => print("Hello $name");

void login({required String user, String role = "guest"}) {
  print("$user logged in as $role");
}
```
>Please note: To use named parameters for clarity, especially when a function has multiple arguments.

| Feature                  | Explanation                                     |
| ------------------------ | ----------------------------------------------- |
| Arrow function `=>`      | Shorthand for single-expression functions.      |
| Optional positional `[]` | Default values allowed for parameters.          |
| Named parameters `{}`    | Improves readability, default values supported. |
| Async/await              | Handle asynchronous operations.                 |
| `Future`                 | Represents a single async value.                |
| `Stream`                 | Represents multiple async events over time.     |
| |

### Classes: 
Dart classes can have constructors like ``` Animal(this.name);```. <br>
Methods are defined inside the class and can access instance variables.
``` dart
class Animal {
  String name;
  Animal(this.name);
  void speak() => print("$name makes a sound");
}
```
<br>
<b>extends</b> allows inheritance, so Dog inherits all properties/methods from Animal.

@override tells Dart you are replacing a superclass method.

``` dart
class Dog extends Animal {
  Dog(String name) : super(name);
  @override
  void speak() => print("$name barks!");
}
```
>Please Note: That Dart supports mixins and interfaces, which provide more flexibility than classic inheritance.


### Async 
<b>Future</b>: Represents a single asynchronous result. await pauses execution until completion.<br>
<b>Stream</b>: Represents multiple asynchronous events over time. Useful for animations or data streams.

``` dart
Future<String> fetchData() async {
  await Future.delayed(Duration(seconds: 2));
  return "Done!";
}

Stream<int> counter() async* {
  for (int i = 1; i <= 3; i++) yield i;
}
```
>Please Note: To always handle errors using try-catch when working with async functions.

### Flutter Basics
```runApp()``` initializes the widget tree.<br>
```MaterialApp``` sets up navigation, theming, and basic app structure.<br>

<b>StatelessWidget</b>: Immutable UI;<br>
<b>StatefulWidget</b>: UI that can change dynamically.
``` dart
void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Flutter Demo",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(),
    );
  }
}
```

#### Folder Structure:

| Folder                     | Purpose                     | Explanation                                         |
| -------------------------- | --------------------------- | --------------------------------------------------- |
| `lib/`                     | App source code             | All your Dart/Flutter code lives here.              |
| `pubspec.yaml`             | Dependencies, assets, fonts | Declares packages, assets, fonts, and app metadata. |
| `android/`, `ios/`, `web/` | Platform-specific code      | Modify platform-level functionality here.           |
| `build/`                   | Generated output            | Compiled output for deployment.                     |
| |

### Widgets:
<b>StatelessWidget</b>: Used for widgets that do not change once rendered. Ideal for static content like labels or images.<br>
<b>StatefulWidget</b>: Used for widgets that need to react to user interaction or data changes. i.e., pressing button updates count.<br>
<b>setState()</b> tells Flutter to rebuild the widget tree to reflect changes.
```dart
class Hello extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Text("Hello");
}

class Counter extends StatefulWidget {
  @override
  _CounterState createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int count = 0;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text("Count: $count"),
      ElevatedButton(
        onPressed: () => setState(() => count++),
        child: Text("Increment"),
      )
    ],
  );
}
```
>Please Note" To keep the logic inside the State class, not the StatefulWidget itself. Only UI and state live inside the widget’s state.

#### Flutter Widget Types:
| Widget Type         | Examples / Usage                                      |
| ------------------- | ----------------------------------------------------- |
| **StatelessWidget** | `Text`, `Icon`, `Container`                           |
| **StatefulWidget**  | `Checkbox`, `Slider`, `TextField`, any interactive UI |
| **Layout Widgets**  | `Row`, `Column`, `Stack`, `Wrap`, `GridView`          |
| **Styling Widgets** | `Container`, `Padding`, `Align`, `SizedBox`           |
| **Input Widgets**   | `TextField`, `Checkbox`, `Switch`, `Radio`            |
| **Navigation**      | `Navigator`, `MaterialPageRoute`                      |
| |

## Layouts

| Property             | Applies to | Options / Notes                                            |
| -------------------- | ---------- | ---------------------------------------------------------- |
| `mainAxisAlignment`  | Row/Column | start, center, end, spaceBetween, spaceAround, spaceEvenly |
| `crossAxisAlignment` | Row/Column | start, center, end, stretch                                |
| `Expanded`           | Row/Column | Fills remaining space                                      |
| `Flexible`           | Row/Column | Can shrink or grow within available space                  |
| `Spacer`             | Row/Column | Fills available space                                      |
| `SizedBox`           | Any        | Adds fixed space                                           |
| `Padding`            | Any        | Adds flexible space using EdgeInsets                       |
| `Align`              | Any        | Positions child relative to parent                         |
| `Stack + Positioned` | Stack      | Allows overlay and precise positioning                     |
| |


``` dart
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [Text("Left"), Text("Right")],
)

Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [Text("Top"), Text("Bottom")],
)
```

#### Expanded and Flexible
<b>Expanded</b>: Takes up all remaining space.<br>
<b>Flexible</b>: Can take a flexible portion of space but respects the child’s size.
``` dart
Row(
  children: [
    Expanded(child: Container(color: Colors.red)),
    Flexible(child: Container(width: 100, color: Colors.blue)),
  ],
)
```

### Stack
<b>Stack</b>: Places widgets on top of each other.<br>
<b>Positioned</b>: Allows precise placement inside a Stack.
``` dart
Stack(
  children: [
    Container(width: 200, height: 200, color: Colors.green),
    Positioned(bottom: 10, right: 10, child: Icon(Icons.star)),
  ],
)
```

### Lists and Grids
```ListView.builder``` is efficient for long lists because it creates widgets on demand.<br>
```GridView.count``` creates grid layouts, useful for galleries or dashboards.
``` dart
ListView.builder(
  itemCount: 10,
  itemBuilder: (context, i) => ListTile(title: Text("Item $i")),
)

GridView.count(
  crossAxisCount: 3,
  children: List.generate(9, (i) => Container(color: Colors.blue)),
)
```

### Containers and Decoration
<b>Container</b>: The workhorse of Flutter layout; can include margin, padding, decoration, and child.<br>
<b>BoxDecoration</b>: can add background color, gradients, border radius, and shadows.
``` dart
Container(
  margin: EdgeInsets.all(8),
  padding: EdgeInsets.all(16),
  decoration: BoxDecoration(
    color: Colors.blue,
    borderRadius: BorderRadius.circular(12),
    gradient: LinearGradient(colors: [Colors.blue, Colors.purple]),
    boxShadow: [
      BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(2, 4)),
    ],
  ),
  child: Text("Hello", style: TextStyle(color: Colors.white)),
)
```
>Please Note: To use const when the decoration is static to reduce rebuild costs.
### Styling Text:

| Property        | Example                                        | Explanation                    |
| --------------- | ---------------------------------------------- | ------------------------------ |
| `fontSize`      | `20`                                           | Controls the size of text.     |
| `fontWeight`    | `FontWeight.bold`                              | Bold, normal, or light weight. |
| `fontStyle`     | `FontStyle.italic`                             | Italics.                       |
| `color`         | `Colors.teal`                                  | Text color.                    |
| `letterSpacing` | `1.5`                                          | Spacing between characters.    |
| `shadows`       | `[Shadow(blurRadius: 2, offset: Offset(1,1))]` | Adds subtle shadow effects.    |
| |

<b>TextStyle</b> controls the visual appearance of text.<br>
<b>textAlign</b> controls horizontal alignment within its parent.
``` dart
Text(
  "Flutter Notes",
  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
  textAlign: TextAlign.center,
)
```

### Themes
<b>Themes</b> let you centralize styling across the app.<br>
<b>ThemeData</b> allows customization of colors, text, buttons, icons, and more.
``` dart
MaterialApp(
  theme: ThemeData(
    primarySwatch: Colors.indigo,
    textTheme: TextTheme(
      bodyLarge: TextStyle(fontSize: 16, color: Colors.black87),
      titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
    ),
  ),
)
```
>Please Note: That using themes makes it easier to maintain consistent design and adapt for dark mode.

### Images and Icons
```Image.asset``` for local images;<br>
``` Image.network``` for online images.<br>

```BoxFit.cover``` ensures the image fills its container without distortion.<br>
<b>Icons</b> are <u>vector-based</u> and scale cleanly.
``` dart
Image.asset("assets/images/logo.png", fit: BoxFit.cover)
Image.network("https://picsum.photos/200", height: 200)

Icon(Icons.favorite, color: Colors.red, size: 32)
```

<b>ClipRRect</b> applies rounded corners to widgets.<br>
<b>Opacity</b> controls visibility of any child widget.

``` dart
ClipRRect(
  borderRadius: BorderRadius.circular(20),
  child: Image.asset("assets/pic.jpg"),
)

Opacity(opacity: 0.5, child: Text("Faded"))
```
<b>flexibleSpace</b> allows custom AppBar styling, including gradients or background images.

``` dart
AppBar(
  title: Text("Gradient AppBar"),
  flexibleSpace: Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(colors: [Colors.blue, Colors.purple]),
    ),
  ),
)
```

### Navigation
```Navigator.push``` adds a new page to the navigation stack, creating a back button automatically.<br>
```Navigator.pop``` removes the top page from the stack (go back).<br>
```Navigator.pushNamed``` allows named routes, which is cleaner for larger apps.
``` dart
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => DetailsPage()),
);

Navigator.pop(context);

Navigator.pushNamed(context, '/details');
```
>Please Note: That for complex apps, define routes in MaterialApp.routes to centralize navigation.

### Forms and Inputs
<b>TextField</b> is the basic input widget, customizable with InputDecoration.<br>
<b>prefixIcon</b> or <b>suffixIcon</b> improves UX by adding visual cues.<br>

```ElevatedButton.styleFrom``` allows styling buttons consistently.<br>

<b>Form</b> + <b>GlobalKey</b>: allows for submission handling and validation.<br>
<b>InputDecoration</b>: provides labels, hints, icons, etc.

``` dart
TextField(
  decoration: InputDecoration(
    labelText: "Username",
    border: OutlineInputBorder(),
    prefixIcon: Icon(Icons.person),
  ),
)

ElevatedButton(
  onPressed: () {},
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.blue,
    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  ),
  child: Text("Login"),
)
```
>Please note: That wrap TextFields in a Form widget with a GlobalKey<FormState> to handle validation and submission.

### Alignment and Spacing
<b>Align</b> positions a child relative to its parent.<br>
```Spacer()``` takes up remaining space, useful in Row or Column.<br>
<b>SizedBox</b> adds fixed spacing, both vertically and horizontally.

``` dart
Align(
  alignment: Alignment.bottomRight,
  child: Text("Bottom Right"),
)

Row(children: [Text("Left"), Spacer(), Text("Right")])
SizedBox(height: 20)
```
>Please note: To use Padding or EdgeInsets for flexible spacing instead of hardcoding dimensions when possible.

### Utility Widgets
| Widget                  | Purpose                            | Explanation                                                                              |
| ----------------------- | ---------------------------------- | ---------------------------------------------------------------------------------------- |
| `Wrap`                  | Wraps children onto multiple lines | Useful for chips, tags, or responsive layouts.                                           |
| `AspectRatio`           | Maintains width:height ratio       | Prevents layout distortion across screen sizes.                                          |
| `FittedBox`             | Scales child to fit                | Adjusts child size within constraints.                                                   |
| `IntrinsicHeight/Width` | Sizes to content (expensive)       | Forces a widget to size itself to the intrinsic size of its children, but use sparingly. |
| |


``` dart
Wrap(
  spacing: 8,
  children: [Chip(label: Text("One")), Chip(label: Text("Two"))],
)
```
>Please Note: That utility widgets are your Swiss army knife in Flutter—they help fix layout challenges without complicating the structure.

### Responsive Layout
<b>LayoutBuilder</b> gives you access to the parent’s constraints.<br>
Adjust widget sizes or counts based on screen width, ideal for tablets and web.

``` dart
LayoutBuilder(
  builder: (context, constraints) {
    int count = constraints.maxWidth > 600 ? 4 : 2;
    return GridView.count(crossAxisCount: count, children: [...]);
  },
)
```
>Please Note: To combine MediaQuery and LayoutBuilder for full responsive design.

| Technique                                 | Explanation                    |
| ----------------------------------------- | ------------------------------ |
| `MediaQuery.of(context).size`             | Get screen width/height        |
| `LayoutBuilder`                           | Build UI based on constraints  |
| Flexible layouts (`Expanded`, `Flexible`) | Adapt widgets to screen size   |
| `OrientationBuilder`                      | React to portrait vs landscape |

``` dart
// Get screen size
Size size = MediaQuery.of(context).size;
double screenWidth = size.width;
double screenHeight = size.height;

// Orientation
Orientation orientation = MediaQuery.of(context).orientation;

// Safe areas (status bar, notch)
EdgeInsets padding = MediaQuery.of(context).padding;

// Example responsive widget
Container(
  width: MediaQuery.of(context).size.width * 0.8,
  height: MediaQuery.of(context).size.height * 0.3,
  color: Colors.blue,
)
```
>Please Note: To avoid hardcoding widget dimensions; scale them based on MediaQuery values instead.
## Tips

- Use <b>const</b> for widgets that <u>don’t change</u> to reduce rebuild costs.

- <b>Keep build() pure</b>: Avoid side effects like network calls inside build().

- Extract reusable widgets to <b>simplify code</b> and <b>improve readability</b>.

- Use <b>ListView.builder</b> or <b>GridView.builder</b> for <u>large dynamic lists</u>.

- Use <b>themes</b> to maintain a consistent style across your app.

- Use <b>Keys</b> in lists to preserve widget state during rebuilds.
