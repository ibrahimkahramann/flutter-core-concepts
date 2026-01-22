# Widget Lifecycle Demo

This project is part of the **Flutter Core Concepts** series. It demonstrates the fundamental lifecycle methods of a StatefulWidget (`initState` and `dispose`) and illustrates how to prevent memory leaks when using asynchronous tasks like `Timer`.

## 📚 Key Concepts

### 1. `initState`
Called exactly once when the widget is inserted into the widget tree.
- **Use case:** Initialize variables, subscribe to streams, start timers, or controllers.
- **In this demo:** We start a periodic `Timer` to increment a counter every second.

### 2. `dispose`
Called when the widget is permanently removed from the widget tree.
- **Use case:** Clean up resources to free memory.
- **In this demo:** We **cancel** the `Timer` here.

### ⚠️ The Memory Leak Scenario
If you start a `Timer` (or subscribe to a Stream) in `initState` but fail to cancel it in `dispose`, the timer continues running in the background even after the user navigates away or the widget is destroyed. This leads to:
- Performance degradation (CPU/Memory usage).
- Errors when the background task tries to call `setState` on a widget that no longer exists.

## 🛠 Usage

1. **Run the app:**
   ```bash
   flutter run
   ```
2. **Navigate** to the Counter page.
3. **Observe** the console logs:
   - `CounterPage: initState called. Widget created.`
   - `Counter Tick: 1`, `Counter Tick: 2`, etc.
4. **Go back** to the Home Page.
5. **Observe** the safety check:
   - `CounterPage: dispose called. Widget destroyed.`
   - The ticking logs **stop** immediately.

## 📄 Code Reference

**Correctly disposing of a Timer:**

```dart
@override
void dispose() {
  debugPrint("CounterPage: dispose called. Widget destroyed.");

  // CRITICAL: Stop the timer to prevent memory leaks!
  _timer?.cancel();
  
  super.dispose();
}
```
