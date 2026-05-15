# Rivium Trace — Flutter Demo

A minimal Flutter app demonstrating [Rivium Trace](https://rivium.co) — error tracking, logging, and gesture breadcrumbs for Flutter applications.

This sample shows how to:

- Initialize the Rivium Trace SDK with `initWithZone` so uncaught sync and async errors are captured automatically
- Send structured `info`, `warn`, and `error` logs with metadata
- Enable automatic gesture breadcrumbs
- Throw a sync error and an async error to verify capture end-to-end

## Prerequisites

- Flutter SDK `^3.11.5`
- A Rivium account and project API key — sign up at [rivium.co](https://rivium.co)

## Getting Started

1. Clone the repo:

   ```sh
   git clone https://github.com/Rivium-co/rivium_trace_flutter_demo.git
   cd rivium_trace_flutter_demo
   ```

2. Install dependencies:

   ```sh
   flutter pub get
   ```

3. Open [lib/main.dart](lib/main.dart) and replace `YOUR_RIVIUM_API_KEY` with the API key from your Rivium dashboard.

4. Run on your device or simulator:

   ```sh
   flutter run
   ```

5. Tap **Throw an error** or **Throw async error** in the app — events appear in your Rivium dashboard within seconds.

## What to Look At

- [lib/main.dart](lib/main.dart) — SDK initialization, logging, and the buttons that trigger sync/async errors.

## Resources

- [Rivium Console](https://console.rivium.co/)
- [Rivium Trace docs (Flutter)](https://rivium.co/cloud/rivium-trace/docs/sdks-flutter)
- [Flutter SDK on pub.dev](https://pub.dev/packages/rivium_trace_flutter_sdk)
- [Rivium Studio (desktop app)](https://rivium.co/studio)

## License

MIT — see [LICENSE](LICENSE).
