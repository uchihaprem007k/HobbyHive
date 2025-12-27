# 📱 HobbyHive Mobile App Run Scripts

This directory contains scripts to easily run the HobbyHive React Native mobile application.

## Quick Start

### Android (Windows PowerShell) - Recommended
```powershell
.\run-mobile-android.ps1
```

### Android (Windows Command Prompt)
```cmd
run-mobile-android.bat
```

### Android (Mac / Linux)
```bash
./run-mobile-android.sh
```

### iOS (macOS only)
```bash
./run-mobile-ios.sh
```

### Using npm (Cross-platform)

**Start Metro bundler:**
```bash
npm run mobile:start
```

**Run on Android:**
```bash
npm run mobile:android
```

**Run on iOS (macOS only):**
```bash
npm run mobile:ios
```

## Prerequisites

### For Android Development

1. **Install dependencies** (first time only):
   ```bash
   cd apps/mobile
   npm install
   ```

2. **Android Studio Setup:**
   - Install [Android Studio](https://developer.android.com/studio)
   - Install Android SDK (API level 33 or higher recommended)
   - Set up Android Virtual Device (AVD) or connect a physical device
   - Ensure `ANDROID_HOME` environment variable is set (optional but recommended)

3. **Enable USB Debugging** (for physical devices):
   - Enable Developer Options on your Android device
   - Enable USB Debugging
   - Connect device via USB

### For iOS Development (macOS only)

1. **Install dependencies** (first time only):
   ```bash
   cd apps/mobile
   npm install
   ```

2. **CocoaPods Setup:**
   ```bash
   cd ios
   pod install
   cd ..
   ```

3. **Xcode Setup:**
   - Install [Xcode](https://apps.apple.com/app/xcode/id497799835) from the App Store
   - Install Xcode Command Line Tools: `xcode-select --install`
   - Open `ios/HobbyHiveMobile.xcworkspace` in Xcode at least once to set up signing

## What These Scripts Do

All scripts:
- Check for required dependencies
- Navigate to the mobile app directory
- Start Metro bundler (if not already running)
- Build and launch the app on the selected platform

## Running the App

### Android

**Using the script:**
```powershell
# Windows PowerShell
.\run-mobile-android.ps1

# Windows Command Prompt
run-mobile-android.bat

# Mac/Linux
./run-mobile-android.sh
```

**Using npm:**
```bash
# From root directory
npm run mobile:android

# Or from apps/mobile directory
cd apps/mobile
npm run android
```

**Requirements:**
- Android Studio installed
- Android emulator running OR Android device connected via USB with USB debugging enabled

### iOS (macOS only)

**Using the script:**
```bash
./run-mobile-ios.sh
```

**Using npm:**
```bash
# From root directory
npm run mobile:ios

# Or from apps/mobile directory
cd apps/mobile
npm run ios
```

**Requirements:**
- macOS with Xcode installed
- iOS Simulator available OR iOS device connected

## API Configuration

For the mobile app to connect to your backend API, you need to configure the API URL in `apps/mobile/src/constants/index.ts`:

**Android Emulator:**
```typescript
export const API_URL = __DEV__
  ? 'http://10.0.2.2:3001/api'  // Android emulator uses 10.0.2.2 for localhost
  : 'https://api.hobbyhive.com/api'
```

**iOS Simulator:**
```typescript
export const API_URL = __DEV__
  ? 'http://localhost:3001/api'  // iOS simulator uses localhost directly
  : 'https://api.hobbyhive.com/api'
```

**Physical Devices:**
```typescript
export const API_URL = __DEV__
  ? 'http://192.168.1.100:3001/api'  // Use your computer's local IP address
  : 'https://api.hobbyhive.com/api'
```

**Note:** Replace `192.168.1.100` with your computer's actual local IP address. Find it with:
- Windows: `ipconfig` (look for IPv4 Address)
- Mac/Linux: `ifconfig` or `ip addr`

## Troubleshooting

### Metro Bundler Issues

**Clear Metro cache:**
```bash
cd apps/mobile
npm start -- --reset-cache
```

### Android Build Issues

**Clean Android build:**
```bash
cd apps/mobile/android
./gradlew clean
cd ..
npm run android
```

**Check if emulator is running:**
```bash
adb devices
```

**Kill adb server and restart:**
```bash
adb kill-server
adb start-server
```

### iOS Build Issues

**Clean iOS build:**
```bash
cd apps/mobile/ios
rm -rf Pods Podfile.lock
pod install
cd ..
npm run ios
```

**Reset iOS Simulator:**
```bash
xcrun simctl erase all
```

### Dependency Issues

**Reinstall dependencies:**
```bash
cd apps/mobile
rm -rf node_modules
npm install
cd ios && pod install && cd ..
```

### Port Already in Use

**Kill process on port 8081 (Metro bundler):**
```bash
# Windows
netstat -ano | findstr :8081
taskkill /PID <pid> /F

# Mac/Linux
lsof -ti:8081 | xargs kill -9
```

### API Connection Issues

**Android Emulator:**
- Ensure API URL uses `10.0.2.2` instead of `localhost`
- Check that backend server is running on host machine
- Verify network permissions in `AndroidManifest.xml`

**iOS Simulator:**
- Use `localhost` in API URL
- Check that backend server is running
- Verify CORS settings on backend

**Physical Device:**
- Use your computer's local IP address (e.g., `192.168.1.100`)
- Ensure device and computer are on same Wi-Fi network
- Check firewall settings on your computer
- Ensure backend server is accessible from network

## Development Workflow

### Recommended Setup

1. **Start backend server** (if using API):
   ```bash
   npm run dev:backend
   ```

2. **Start Metro bundler** (in separate terminal):
   ```bash
   npm run mobile:start
   ```

3. **Run app on device/emulator**:
   ```bash
   # Android
   npm run mobile:android

   # iOS
   npm run mobile:ios
   ```

### Hot Reloading

React Native supports Fast Refresh (hot reloading) by default. Changes to your code will automatically refresh the app on your device/emulator.

### Debugging

**Open Developer Menu:**
- Android: Press `Ctrl+M` (Windows/Linux) or `Cmd+M` (Mac) in emulator, or shake device
- iOS: Press `Cmd+D` in simulator, or shake device

**Chrome DevTools:**
1. Open Developer Menu
2. Select "Debug"
3. Chrome will open at `http://localhost:8081/debugger-ui`

**React Native Debugger:**
Install [React Native Debugger](https://github.com/jhen0409/react-native-debugger) for enhanced debugging experience.

## Building for Production

### Android

**Generate APK:**
```bash
cd apps/mobile/android
./gradlew assembleRelease
```

**Generate AAB (for Play Store):**
```bash
./gradlew bundleRelease
```

### iOS

1. Open `ios/HobbyHiveMobile.xcworkspace` in Xcode
2. Select "Any iOS Device" as target
3. Product → Archive
4. Follow prompts to distribute to App Store or TestFlight

## Additional Resources

- [React Native Documentation](https://reactnative.dev/docs/getting-started)
- [Android Studio Setup](https://developer.android.com/studio)
- [Xcode Setup](https://developer.apple.com/xcode/)
- [React Native Debugging](https://reactnative.dev/docs/debugging)

