# iOS Build Fix - Xcode Error: unsupported option '-G' for target 'arm64-apple-ios14.0'

## Problem
```
Error (Xcode): unsupported option '-G' for target 'arm64-apple-ios14.0'
```

This error occurs when building Flutter app for iOS with Xcode 15+ due to compiler flag incompatibility.

## Solution Applied

### 1. Created Podfile ✅
Created `ios/Podfile` with proper configuration:
- iOS deployment target: 13.0
- Disabled bitcode
- Fixed -G flag issue in post_install script
- Compatible with Firebase and Flutter

### 2. Updated xcconfig Files ✅
Updated `ios/Flutter/Debug.xcconfig` and `Release.xcconfig`:
- Set IPHONEOS_DEPLOYMENT_TARGET = 13.0
- Added Pods configuration includes

### 3. Clean Build ✅
Ran `flutter clean` to remove old build artifacts

## Next Steps (Run on Mac/Xcode)

Since you're building for iOS device, you need to run these commands on macOS:

### Step 1: Install CocoaPods (if not installed)
```bash
sudo gem install cocoapods
```

### Step 2: Install Pods
```bash
cd ios
pod install
cd ..
```

### Step 3: Clean and Build
```bash
flutter clean
flutter pub get
flutter build ios
```

### Step 4: Run on Device
```bash
flutter run -d [device-id]
```

Or open in Xcode:
```bash
open ios/Runner.xcworkspace
```
Then build and run from Xcode.

## Alternative: Quick Fix on Mac

If you're already on Mac, just run:

```bash
cd "c:/Users/Ibrahim Ghanem/Desktop/User Management & Block System/app"
cd ios
pod install
cd ..
flutter clean
flutter pub get
flutter run
```

## Files Modified

1. ✅ `ios/Podfile` - Created with proper configuration
2. ✅ `ios/Flutter/Debug.xcconfig` - Added deployment target
3. ✅ `ios/Flutter/Release.xcconfig` - Added deployment target

## Verification

After running pod install on Mac, you should see:
- `ios/Pods/` directory created
- `ios/Podfile.lock` generated
- `ios/Runner.xcworkspace` updated

Then the build should succeed without the '-G' error.

## Notes

- **Windows**: Cannot run pod install on Windows, need macOS
- **Deployment Target**: Set to iOS 13.0 for Firebase compatibility
- **Bitcode**: Disabled as it's deprecated in Xcode 14+
- **Workspace**: Always use `.xcworkspace` not `.xcodeproj` after pod install

## Common Issues

### Issue 1: CocoaPods not found
```bash
sudo gem install cocoapods
pod setup
```

### Issue 2: Pod install fails
```bash
cd ios
pod deintegrate
pod install --repo-update
```

### Issue 3: Still getting -G error
```bash
flutter clean
rm -rf ios/Pods ios/Podfile.lock
cd ios
pod install
cd ..
flutter run
```

### Issue 4: Deployment target mismatch
Check `ios/Podfile` post_install block sets:
```ruby
config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '13.0'
```

## Summary

✅ Podfile created with iOS 13.0 deployment target
✅ xcconfig files updated
✅ Flutter clean completed
⚠️ Need macOS to run `pod install`
⚠️ Then rebuild and run on device

The error should be resolved after running `pod install` on macOS.
