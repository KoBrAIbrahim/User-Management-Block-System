# Firebase Storage Integration Guide

## Overview
This app integrates Firebase Storage to handle user profile images. The API returns only the filename (e.g., "osama-2-01.jpg"), and the app fetches the actual image from Firebase Storage.

## Architecture

### Flow
1. **API Response**: Returns user data with `photo` field containing filename
   ```json
   {
     "id": 1,
     "email": "user@example.com",
     "first_name": "Osama",
     "last_name": "Ahmed",
     "photo": "osama-2-01.jpg"
   }
   ```

2. **Firebase Storage**: Images stored at `gs://technical-assignment-a487e.firebasestorage.app/users/`

3. **App**: Fetches image URL using `FirebaseStorageService.getImageUrl(filename)`

## Implementation Details

### 1. Firebase Storage Service
**Location**: `lib/services/firebase_storage_service.dart`

**Key Methods**:
- `getImageUrl(String imageName)` - Fetches download URL from Firebase Storage
- `uploadImage(File imageFile, {String? imageName})` - Uploads new image
- `deleteImage(String imageName)` - Removes image from storage
- `listImages()` - Lists all images in users folder

**Features**:
- Handles both Firebase filenames and direct URLs
- Automatic fallback for reqres.in API images
- Error handling with detailed exceptions

### 2. Firebase Image Widget
**Location**: `lib/widgets/firebase_image_widget.dart`

**Components**:
- `FirebaseImageWidget` - Generic image display with loading/error states
- `CircularFirebaseImage` - Circular avatar variant

**Features**:
- FutureBuilder for async loading
- Loading indicator (SpinKitCircle)
- Error widget with retry option
- Supports both Firebase and direct URLs
- Customizable size and border

### 3. User Model Updates
**Location**: `lib/models/user_model.dart`

**Changes**:
```dart
// Supports both 'photo' and 'avatar' fields
avatar: (json['photo'] ?? json['avatar'] ?? '') as String

// Sends 'photo' field to API
'photo': avatar
```

### 4. Constants
**Location**: `lib/constants/app_constants.dart`

```dart
static const String firebaseStorageBucket = 
    'gs://technical-assignment-a487e.firebasestorage.app';
static const String usersImagePath = 'users/';
```

## Firebase Configuration

### Required Files

1. **Android**: `android/app/google-services.json`
2. **iOS**: `ios/Runner/GoogleService-Info.plist`
3. **Web**: Update `lib/firebase_options.dart` with your config

### Security Rules
Set up Firebase Storage rules in Firebase Console:

```
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /users/{imageId} {
      allow read: if true;
      allow write: if request.auth != null;
    }
  }
}
```

## Usage Examples

### Display User Image
```dart
// In UserCard widget
CircularFirebaseImage(
  imageName: user.avatar,
  radius: 30,
  borderWidth: 2,
  borderColor: Theme.of(context).colorScheme.primary,
)
```

### Upload New Image
```dart
final storageService = Provider.of<FirebaseStorageService>(context, listen: false);

// Pick image from gallery
final ImagePicker picker = ImagePicker();
final XFile? image = await picker.pickImage(source: ImageSource.gallery);

if (image != null) {
  final File imageFile = File(image.path);
  
  // Upload to Firebase Storage
  final filename = await storageService.uploadImage(
    imageFile,
    imageName: 'user-${DateTime.now().millisecondsSinceEpoch}.jpg',
  );
  
  // Update user with filename
  user.avatar = filename;
  
  // Send to API (API stores only filename)
  await apiService.updateUser(user);
}
```

### Delete Image
```dart
final storageService = Provider.of<FirebaseStorageService>(context, listen: false);

await storageService.deleteImage(user.avatar);
```

## Testing

### Local Testing
1. Ensure Firebase is properly configured
2. Upload test images to Firebase Storage at `users/` path
3. Update API responses to return image filenames
4. Run app: `flutter run`

### Test Images
Your Firebase Storage contains:
- `IMG_2701.jpg`
- `osama-2-01.jpg`

### Verify
1. Images should load in user cards
2. Loading indicator appears while fetching
3. Error widget shows if image not found
4. Fallback to reqres.in URLs works for demo data

## Error Handling

### Common Issues

1. **Image Not Found**
   - Check Firebase Storage path: `users/filename.jpg`
   - Verify Firebase rules allow read access
   - Check filename matches exactly (case-sensitive)

2. **Permission Denied**
   - Update Firebase Storage security rules
   - Ensure read access is allowed for unauthenticated users

3. **Slow Loading**
   - Consider caching images with `cached_network_image` package
   - Optimize image sizes (compress before upload)

4. **Upload Failures**
   - Check write permissions in Firebase rules
   - Verify user authentication if required
   - Check file size limits

## Performance Optimization

### Recommendations
1. **Image Caching**: Add `cached_network_image` package
2. **Compression**: Compress images before upload
3. **Thumbnails**: Generate thumbnails for list views
4. **Lazy Loading**: Current implementation uses FutureBuilder (good)
5. **CDN**: Firebase Storage uses Google Cloud CDN automatically

### Example with Caching
```dart
dependencies:
  cached_network_image: ^3.3.0
```

```dart
CachedNetworkImage(
  imageUrl: imageUrl,
  placeholder: (context, url) => LoadingWidget(),
  errorWidget: (context, url, error) => ErrorWidget(),
)
```

## API Integration

### Current Setup
- **API**: https://reqres.in/api/users
- **Response**: Returns `avatar` field with full URL
- **Fallback**: App handles both Firebase filenames and direct URLs

### Production Setup
- Update API to return only filename in `photo` field
- Store images in Firebase Storage at `users/` path
- App automatically fetches from Firebase using filename

### Example API Response (Production)
```json
{
  "data": [
    {
      "id": 1,
      "email": "osama@example.com",
      "first_name": "Osama",
      "last_name": "Ahmed",
      "photo": "osama-2-01.jpg"
    }
  ]
}
```

## Next Steps

1. **Configure Firebase Project**
   - Update `lib/firebase_options.dart` with your actual API keys
   - Add your `google-services.json` (Android)
   - Add your `GoogleService-Info.plist` (iOS)

2. **Update Security Rules**
   - Set appropriate read/write permissions
   - Consider authentication requirements

3. **Upload Test Images**
   - Upload images to Firebase Storage at `users/` path
   - Test image loading in the app

4. **Update API**
   - Modify backend to return only filenames
   - Store filenames in database instead of full URLs

5. **Add Image Upload UI**
   - Create form for adding/editing users
   - Integrate `image_picker` package
   - Use `FirebaseStorageService.uploadImage()`

## Benefits

✅ **Centralized Storage**: All images in one place
✅ **Performance**: Firebase Storage uses CDN
✅ **Scalability**: Handles large files efficiently
✅ **Cost-Effective**: Pay only for what you use
✅ **Security**: Granular access control
✅ **Clean API**: API stores only filenames
✅ **Flexibility**: Easy to migrate or backup images

## Dependencies

Required packages in `pubspec.yaml`:
```yaml
dependencies:
  firebase_core: ^2.24.2
  firebase_storage: ^11.6.0
  provider: ^6.1.2
  http: ^1.2.0

  # Optional for image picking
  image_picker: ^1.0.4
  
  # Optional for caching
  cached_network_image: ^3.3.0
```

## Resources

- [Firebase Storage Documentation](https://firebase.google.com/docs/storage)
- [Flutter Firebase Setup](https://firebase.flutter.dev/docs/overview)
- [Security Rules Guide](https://firebase.google.com/docs/storage/security)
- [FlutterFire CLI](https://firebase.flutter.dev/docs/cli)

---

**Integration Date**: January 2025
**Firebase Project**: technical-assignment-a487e
**Storage Bucket**: gs://technical-assignment-a487e.firebasestorage.app
