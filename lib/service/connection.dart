import 'dart:convert';
import 'dart:io';

import 'package:auction/model/api.dart';
import 'package:auction/model/towing.dart';
import 'package:auction/service/initialization.dart';
import 'package:http/http.dart' as http;

import '../model/auction.dart';
import '../model/auction_type.dart';
import '../model/bid.dart';
import '../model/method.dart';
import '../model/towing_param.dart';
import '../model/user.dart';

class ApiService {
  Future<http.Response> call({
    required String? endpoint,
    required Method method,
    Map<String, dynamic> body = const {},
    List<Map<String, dynamic>> files = const [],
  }) async {
    try {
      final token = MorniService.token;
      final baseURL = MorniService.baseUrl;
      final lang = MorniService.language;
      late http.Response response;

      if (token == null) {
        throw Exception('Token is missing or invalid.');
      }

      if (baseURL == null) {
        throw Exception('baseURL is missing or invalid.');
      }

      final headers = {
        'Content-Type': files.isNotEmpty ? 'multipart/form-data' : 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
        'accept-language': lang.toString(),
      };

      Uri uri = Uri.parse('$baseURL/api/$endpoint');
      if (method == Method.GET) {
        final queryParameters = {
          ...body.map((k, v) => MapEntry(k, v.toString())),
        };
        uri = uri.replace(queryParameters: queryParameters);
      }

      if (files.isNotEmpty) {

        var request = http.MultipartRequest(method.toApiString, uri);
        request.headers.addAll(headers);

        for (var fileData in files) {
          File file = fileData['file'];
          String key = fileData['key'];
          request.files.add(await http.MultipartFile.fromPath(key, file.path));
        }

        if (body.isNotEmpty) {
          body.forEach((key, value) {
            request.fields[key] = value.toString();
          });
        }

        var streamedResponse = await request.send();
        return await http.Response.fromStream(streamedResponse);
      }

      String? encodedBody;

      if (body.isNotEmpty) {
        encodedBody = json.encode(body);
      }

      switch (method) {
        case Method.GET:
          response = await http.get(uri, headers: headers);
          break;
        case Method.POST:
          response = await http.post(uri, headers: headers, body: encodedBody);
          break;
        case Method.PUT:
          response = await http.put(uri, headers: headers, body: encodedBody);
          break;
        case Method.DELETE:
          response = await http.delete(
            uri,
            headers: headers,
            body: encodedBody,
          );
        default:
          throw UnsupportedError('Method $method not supported');
      }
      return response;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<ApiResponse<User>> getUser() async {
    try {
      final response = await call(endpoint: 'users', method: Method.GET);
      final bodyJson = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return ApiResponse.fromJson(
          bodyJson,
              (data) => User.fromJson(data),
        );
      } else {
        return ApiResponse(
          success: false,
          data: null,
          message: bodyJson['message'] ?? "Failed to fetch user data",
        );
      }
    } catch (e) {
      return ApiResponse(
        success: false,
        data: null,
        message: "Error fetching user: $e",
      );
    }
  }

  Future<ApiResponse<Bid>> bid(int id, int amount) async {
    final Map<String, dynamic> body = {
      "total_amount": amount.toString(),
      "auction_id": id
    };
    try {
      final response = await call(endpoint: 'bids', method: Method.POST, body: body);
      final bodyJson = jsonDecode(response.body);

      if (response.statusCode == 201) {
        return ApiResponse.fromJson(
          bodyJson,
              (data) => Bid.fromJson(data),
        );
      } else {
        return ApiResponse(
          success: false,
          data: null,
          message: bodyJson['message'] ?? 'Bid request failed',
        );
      }
    } catch (e) {
      return ApiResponse(
        success: false,
        data: null,
        message: 'Error placing bid: $e',
      );
    }
  }

  Future<ApiResponse<List<Auction>>> getAuctions(
      AuctionType auctionType,
      int page,
      int perPage,
      ) async {
    try {
      final Map<String, dynamic> queryParams = {
        "expand": "order,order.vehicle,order.featuredImage",
        'page': page,
        'per_page': perPage,
        'auction_type': auctionType.toApiString,
      };

      final response = await call(endpoint: 'auctions', method: Method.GET, body: queryParams);
      final bodyJson = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return ApiResponse.fromJson(
          bodyJson,
              (data) => (data as List).map<Auction>((json) => Auction.fromJson(json)).toList(),
        );
      } else {
        return ApiResponse(
          success: false,
          data: null,
          message: bodyJson['message'] ?? 'Failed to fetch auctions',
        );
      }
    } catch (e) {
      return ApiResponse(
        success: false,
        data: null,
        message: 'Error fetching auctions: $e',
      );
    }
  }
  Future<ApiResponse<Auction>> getAuction(int id) async {
    final Map<String, dynamic> queryParams = {
      "expand": "order,order.vehicle,order.featuredImage"
    };

    try {
      final response = await call(endpoint: 'auctions/$id', method: Method.GET, body: queryParams);
      final bodyJson = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return ApiResponse.fromJson(
          bodyJson,
              (data) => Auction.fromJson(data),
        );
      } else {
        return ApiResponse(
          success: false,
          data: null,
          message: bodyJson['message'] ?? 'Failed to fetch auction details',
        );
      }
    } catch (e) {
      return ApiResponse(
        success: false,
        data: null,
        message: 'Error fetching auction: $e',
      );
    }
  }

  Future<ApiResponse<bool>> pay(int id, double amount, File receipt) async {
    List<Map<String, dynamic>> files = [
      {'key': 'mediaFiles', 'file': receipt},
    ];

    final Map<String, dynamic> body = {
      "amount": amount,
      "auction_id": id,
      "user_type":'bidder'
    };

    try {
      final response = await call(endpoint: 'payment', method: Method.POST, files: files,body: body);
      final bodyJson = jsonDecode(response.body);

      if (response.statusCode == 201) {
        return ApiResponse(success: true, data: true, message: "Payment successful");
      } else {
        return ApiResponse(
          success: false,
          data: false,
          message: bodyJson['message'] ?? "Payment failed",
        );
      }
    } catch (e) {
      return ApiResponse(
        success: false,
        data: false,
        message: "Error processing payment: $e",
      );
    }
  }

  Future<ApiResponse<Towing>> requestTowing(TowingParam param) async {
    try {
      final response = await call(endpoint: 'towing-request', method: Method.POST, body: param.toJson());
      final bodyJson = jsonDecode(response.body);

      if (response.statusCode == 201) {
        return ApiResponse.fromJson(
          bodyJson,
              (data) => Towing.fromJson(data),
        );
      } else {
        return ApiResponse(
          success: false,
          data: null,
          message: bodyJson['message'] ?? "Failed to request towing",
        );
      }
    } catch (e) {
      return ApiResponse(
        success: false,
        data: null,
        message: "Error requesting towing: $e",
      );
    }
  }

  Future<ApiResponse<bool>> updateUser(
      int userId,
      File? licenseImage,
      File? nationalEqamaImage,
      ) async {
    List<Map<String, dynamic>> files = [];

    if (licenseImage != null) {
      files.add({'key': 'licenseImage', 'file': licenseImage});
    }
    if (nationalEqamaImage != null) {
      files.add({'key': 'nationalEqamaImage', 'file': nationalEqamaImage});
    }

    try {
      final response = await call(
        endpoint: 'users/$userId',
        method: Method.PUT,
        files: files,
      );
      final bodyJson = jsonDecode(response.body);

      if (response.statusCode == 201) {
        return ApiResponse(success: true, data: true, message: "User updated successfully");
      } else {
        return ApiResponse(
          success: false,
          data: false,
          message: bodyJson['message'] ?? "Failed to update user",
        );
      }
    } catch (e) {
      return ApiResponse(
        success: false,
        data: false,
        message: "Error updating user: $e",
      );
    }
  }

}
