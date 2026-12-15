import 'package:dio/dio.dart';
import 'package:dio_contact/model/contact_model.dart';
import 'package:flutter/material.dart';
import 'package:dio_contact/model/login_model.dart';

class ApiServices {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://contactsapi-production.up.railway.app',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );

  Future<List<ContactsModel>?> getAllContact() async {
    try {
      final response = await dio.get('/contacts');
      if (response.statusCode == 200) {
        final data = response.data;
        if (data is! Map<String, dynamic>) return null;
        final list = (data['data'] as List? ?? [])
            .whereType()
            .map(
              (item) => ContactsModel.fromJson(Map<String, dynamic>.from(item)),
            )
            .toList();
        return list;
      }
      return null;
    } on DioException catch (e) {
      debugPrint('Dio error: ${e.response?.statusCode} - ${e.message}');
      return null;
    }
  }

  Future<ContactsModel?> getSingleContact(String id) async {
    try {
      final response = await dio.get('/contacts/$id');
      if (response.statusCode == 200) {
        final responseData = response.data;
        if (responseData is Map) {
          final contactData = responseData['data'] ?? responseData;
          if (contactData is Map) {
            return ContactsModel.fromJson(
              Map<String, dynamic>.from(contactData),
            );
          }
        }
      }
      return null;
    } on DioException catch (e) {
      debugPrint('Dio error: ${e.response?.statusCode} - ${e.message}');
      return null;
    }
  }

  Future<ContactResponse?> postContact(ContactInput ct) async {
    try {
      final response = await dio.post('/insert', data: ct.toJson());
      if (response.statusCode == 201) {
        return ContactResponse.fromJson(
          Map<String, dynamic>.from(response.data as Map),
        );
      }
      return null;
    } on DioException catch (e) {
      debugPrint('Dio error: ${e.response?.statusCode} - ${e.message}');
      return null;
    }
  }

  Future<ContactResponse?> putContact(String id, ContactInput ct) async {
    try {
      final response = await dio.put('/update/$id', data: ct.toJson());
      if (response.statusCode == 200) {
        return ContactResponse.fromJson(
          Map<String, dynamic>.from(response.data as Map),
        );
      }
      return null;
    } on DioException catch (e) {
      debugPrint('Dio error: ${e.response?.statusCode} - ${e.message}');
      return null;
    }
  }

  Future<ContactResponse?> deleteContact(String id) async {
    try {
      final response = await dio.delete('/delete/$id');
      if (response.statusCode == 200) {
        return ContactResponse.fromJson(
          Map<String, dynamic>.from(response.data as Map),
        );
      }
      return null;
    } on DioException catch (e) {
      debugPrint('Dio error: ${e.response?.statusCode} - ${e.message}');
      return null;
    }
  }

  Future<LoginResponse?> login(LoginInput login) async {
    try {
      final response = await dio.post(
        '/login',
        data: login.toJson(),
      );

      if (response.statusCode == 200) {
        return LoginResponse.fromJson(response.data);
      }
      return null;
    } on DioException catch (e) {
      if (e.response?.data is Map<String, dynamic>) {
        return LoginResponse.fromJson(e.response!.data);
      }
      debugPrint('Login error: ${e.message}');
      return null;
    }
  }
}