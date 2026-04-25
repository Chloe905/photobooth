import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:photobooth/l10n/app_localizations.dart';
import 'package:photobooth/page/camera_page.dart';

// 啟動 App
void main() {
  runApp(const PhotoBoothApp());
}

// 全域設定
class PhotoBoothApp extends StatefulWidget {
  const PhotoBoothApp({super.key});

  @override
  State<PhotoBoothApp> createState() => _PhotoBoothAppState();
}

class _PhotoBoothAppState extends State<PhotoBoothApp> {
  Locale currentLocale = const Locale("zh");

  void changeLocale(Locale locale) {
    setState(() {
      currentLocale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    // 整個 App 外殼
    return MaterialApp(
      key: ValueKey(currentLocale.languageCode),
      debugShowCheckedModeBanner: false,
      locale: currentLocale,

      localeResolutionCallback: (deviceLocale, supportedLocales) {
        return currentLocale;
      },

      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: const CameraPage(),
    );
  }
}

// 真正畫面
class PhotoBoothHome extends StatefulWidget {
  final Locale currentLocale;
  final Function(Locale) onLocaleChange;

  const PhotoBoothHome({
    super.key,
    required this.currentLocale,
    required this.onLocaleChange,
  });

  @override
  PhotoBoothHomeState createState() => PhotoBoothHomeState();
}

class PhotoBoothHomeState extends State<PhotoBoothHome> {
  int coins = 0;

  @override
  void initState() {
    super.initState();
  }

  void insertCoin() {
    setState(() {
      coins++;
    });
  }

  void openCamera() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CameraPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    // build()：畫整個 UI
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        actions: [
          Container(
            width: 120, // 👈 關鍵：固定整組寬度
            alignment: Alignment.centerRight,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.currentLocale.languageCode == "en"
                      ? "English"
                      : widget.currentLocale.languageCode == "zh"
                      ? "中文"
                      : "にほんご",
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: const Icon(Icons.language, color: Colors.black),
                  onPressed: () {
                    final nextLocale = widget.currentLocale.languageCode == "en"
                        ? const Locale("zh")
                        : widget.currentLocale.languageCode == "zh"
                        ? const Locale("ja")
                        : const Locale("en");

                    widget.onLocaleChange(nextLocale);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
      backgroundColor: Colors.pink[100],
      body: Align(
        alignment: const Alignment(0, -0.1), // x: 0(水平居中), y: -0.1(稍微往上)
        child: Container(
          width: screenWidth * 0.85,
          height: screenHeight * 0.8,
          decoration: BoxDecoration(
            color: Colors.yellow[200],
            borderRadius: BorderRadius.circular(30),
          ),
          padding: const EdgeInsets.all(16),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Column(
                children: [
                  // Title
                  Expanded(
                    flex: 1,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        AppLocalizations.of(context)!.welcome,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontSize: 30,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),

                  Expanded(
                    flex: 4,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: const CameraPage(),
                    ),
                  ),

                  // Buttons
                  Expanded(
                    flex: 1,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(width: 20),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.pink,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                          ),
                          onPressed: () {},
                          child: Text(
                            AppLocalizations.of(context)!.start,
                            style: TextStyle(fontSize: 18),
                          ),
                        ),
                        const SizedBox(width: 20),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                          ),
                          onPressed: () {},
                          child: Text(
                            AppLocalizations.of(context)!.filter,
                            style: TextStyle(fontSize: 18),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Coin display
                  Expanded(
                    flex: 2,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(AppLocalizations.of(context)!.count_coin),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              "$coins",
                              style: const TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton.icon(
                          onPressed: insertCoin,
                          icon: const Icon(Icons.monetization_on),
                          label: Text(
                            AppLocalizations.of(context)!.insert_coin,
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Placeholder
                  Expanded(
                    flex: 1,
                    child: Container(
                      width: screenWidth * 0.6,
                      decoration: BoxDecoration(
                        color: Colors.grey[800],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          AppLocalizations.of(context)!.placeholder,
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
