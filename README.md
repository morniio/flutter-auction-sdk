# API Service Library for Dart

## Overview
This library provides a convenient way to interact with a backend API for an auction-based system. It handles authentication, API requests, and response parsing.

## Prerequisites
Before using this library, ensure you have:
- Dart SDK installed
- `http` package included in your `pubspec.yaml`

## Installation
Add the necessary dependencies to your `pubspec.yaml`:
```yaml
dependencies:
  http: ^0.13.3
```
Then, run:
```sh
dart pub get
```

## Initialization
Before making API calls, initialize `MorniService` with your backend URL and authentication token:
```dart
MorniService.init(baseUrl, token, language);
```

## Usage

### Making API Calls
Use the `ApiService` class to interact with the backend:

#### Get User Information
```dart
final apiService = ApiService();
final response = await apiService.getUser();
if (response.success) {
  print("User: \${response.data}");
} else {
  print("Error: \${response.message}");
}
```

#### Placing a Bid
```dart
final response = await apiService.bid(auctionId, bidAmount);
if (response.success) {
  print("Bid placed successfully");
} else {
  print("Error: \${response.message}");
}
```

#### Fetching Auctions
```dart
final response = await apiService.getAuctions(AuctionType.activeAuctions, page, perPage);
if (response.success) {
  print("Auctions: \${response.data}");
} else {
  print("Error: \${response.message}");
}
```

#### Fetching Auction Details
```dart
final response = await apiService.getAuction(auctionId);
if (response.success) {
  print("Auction Details: \${response.data}");
} else {
  print("Error: \${response.message}");
}
```

#### Processing Payment
```dart
File receipt = File("/path/to/receipt.jpg");
final response = await apiService.pay(auctionId, amount, receipt);
if (response.success) {
  print("Payment successful");
} else {
  print("Error: \${response.message}");
}
```

#### Requesting Towing
```dart
final towingParam = TowingParam(/* set parameters */);
final response = await apiService.requestTowing(towingParam);
if (response.success) {
  print("Towing request successful");
} else {
  print("Error: \${response.message}");
}
```

#### Updating User Information
```dart
File? licenseImage = File("/path/to/license.jpg");
File? nationalIdImage = File("/path/to/national_id.jpg");
final response = await apiService.updateUser(userId, licenseImage, nationalIdImage);
if (response.success) {
  print("User updated successfully");
} else {
  print("Error: \${response.message}");
}
```

## Error Handling
Each API call returns an `ApiResponse<T>` object containing:
- `success` (bool): Indicates if the request was successful
- `data` (T?): The response data if successful
- `message` (String): Error message if the request fails


