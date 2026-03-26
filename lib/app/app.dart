import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Import this to use SystemChrome
import 'package:get/get.dart';
import 'package:now_movie/app/routes.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: dashboard,
      getPages: routes,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.black,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
    );
  }
}

class Page1 extends StatelessWidget {
  const Page1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Use FadeTransition to smoothly fade into Page2's initial black screen
            Navigator.of(context).push(
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) => const Page2(),
                transitionDuration: const Duration(milliseconds: 400),
                reverseTransitionDuration: const Duration(milliseconds: 400),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  return FadeTransition(
                    opacity: animation,
                    child: child,
                  );
                },
              ),
            );
          },
          child: const Text('Go!'),
        ),
      ),
    );
  }
}

class Page2 extends StatefulWidget {
  const Page2({super.key});

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  // Use a double for opacity: 0.0 is fully transparent (black screen), 1.0 is fully visible
  double _contentOpacity = 0.0;
  bool _isPopping = false;

  @override
  void initState() {
    super.initState();
    _prepareAndShowContent();
  }

  Future<void> _prepareAndShowContent() async {
    // Step 1: Wait for the route's FadeTransition (400ms) to complete
    await Future.delayed(const Duration(milliseconds: 400));

    // Step 2: Force landscape mode while the screen is completely black
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeRight,
      DeviceOrientation.landscapeLeft,
    ]);

    // Step 3: Wait for the OS rotation animation to finish
    await Future.delayed(const Duration(milliseconds: 500));

    // Step 4: Fade in the content of Page 2
    if (mounted) {
      setState(() {
        _contentOpacity = 1.0;
      });
    }
  }

  Future<void> _handlePop() async {
    if (_isPopping) return;

    // Step 1: Trigger the fade-out effect for the content
    setState(() {
      _isPopping = true;
      _contentOpacity = 0.0;
    });

    // Step 2: Wait for the AnimatedOpacity (300ms) to finish fading to black
    await Future.delayed(const Duration(milliseconds: 300));

    // Step 3: Revert back to portrait mode while the screen is black
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    // Step 4: Wait for the OS to complete the rotation back to portrait
    await Future.delayed(const Duration(milliseconds: 500));

    // Step 5: Pop the stack, triggering the reverse FadeTransition back to Page 1
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  void dispose() {
    // Fallback to ensure portrait mode is restored if disposed unexpectedly
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _handlePop();
      },
      // Keep a solid black background container behind everything
      child: Container(
        color: Colors.black,
        child: AnimatedOpacity(
          // This will fade the entire Scaffold (including AppBar and Body)
          opacity: _contentOpacity,
          duration: const Duration(milliseconds: 300),
          child: Scaffold(
            backgroundColor: Colors.black,
            appBar: AppBar(
              backgroundColor: Colors.black,
              iconTheme: const IconThemeData(color: Colors.white),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: _handlePop,
              ),
            ),
            body: const Center(
              child: Text(
                'Page 2',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
