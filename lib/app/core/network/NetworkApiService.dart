// ignore_for_file: file_names, prefer_const_constructors, prefer_adjacent_string_concatenation

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

import 'BaseApiServices.dart';
import 'app_exceptions.dart';



class NetworkApiService extends BaseApiServices {

  // @override
  // Future getGetApiResponse(String url) async {
  //   print('$url');
  //   dynamic responseJson;
  //   try {
  //     final response = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 30));
  //     final responseData = jsonDecode(response.body);
  //     responseJson = returnResponse(responseData['subCode']);
  //   } on SocketException {
  //     throw FetchDataException('No Internet Connection');
  //   }
  //
  //   return responseJson;
  // }


  Future<dynamic> getGetApiResponse(String url) async {
    print('GET Request URL: $url');
    dynamic responseJson;
    try {
      final response = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 20));
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    } on TimeoutException {
      throw FetchDataException('Request timed out. Please try again.');
    } catch (e) {
      throw FetchDataException('Unexpected error occurred: $e');
    }
    return responseJson;
  }


  @override
  Future getPostApiResponse(String url, dynamic data) async {
    print('$url');
    dynamic responseJson;
    try {
      Response response = await post(Uri.parse(url), body: data).timeout(Duration(seconds: 30));
      responseJson = returnResponse(response);
      final responseData = jsonDecode(response.body);
      print('${responseData['subCode']}');
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }

  dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 400: throw BadRequestException(response.body.toString());
      case 500:
      case 404:
        throw UnauthorisedException(response.body.toString());
      default:
        throw FetchDataException(
            'Error accured while communicating with server' +
                'with status code' +
                response.statusCode.toString());
    }
  }

  @override
  Future postMethodApi(String url) async {
    print('$url');
    dynamic responseJson;
    try {
      Response response =
      await post(Uri.parse(url)).timeout(Duration(seconds: 30));
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  @override
  Future getGetApiResponse2(String url, header) async {
    print('GET Request URL: $url');
    print('Headers: $header');
    dynamic responseJson;

    try {
      final response = await http
          .get(Uri.parse(url),headers: header)
          .timeout(const Duration(seconds: 30));
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    } on TimeoutException {
      throw FetchDataException('Request timed out. Please try again.');
    } catch (e) {
      throw FetchDataException('Unexpected error occurred: $e');
    }
    print('Response 123: $responseJson');
    return responseJson;
  }

  @override
  Future getPostApiResponse2(String url, dynamic data, dynamic header) async {
    print('$url');
    print('Data: $data');
    dynamic responseJson;
    try {
      Response response =
          await post(Uri.parse(url),body: data,headers: header).timeout(Duration(seconds: 30));
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  Future getGetQueryResponse(String url , queryParams) async {
    print('$url');
    dynamic responseJson;
    try {
      String queryString = Uri(queryParameters: queryParams).query;

      // Construct final URL with query parameters
      String finalUrl = "$url?$queryString";
      Response response =
      await get(Uri.parse(finalUrl)).timeout(Duration(seconds: 30));
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;

  }


  @override
  Future getPostApiResponse3(String url, dynamic data, dynamic header) async {
    print('➡️ URL: $url');
    print('➡️ Raw Data: $data');

    final fullHeader = {
      'Content-Type': 'application/json',
      ...?Map<String, String>.from(header ?? {}),
    };

    print('➡️ Headers: $fullHeader');

    dynamic responseJson;

    try {
      Response response = await post(
        Uri.parse(url),
        body: jsonEncode(data),
        headers: fullHeader,
      ).timeout(const Duration(seconds: 30));

      print("✅ Status Code: ${response.statusCode}");
      print("✅ Response: ${response.body}");

      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }

    return responseJson;
  }



}
