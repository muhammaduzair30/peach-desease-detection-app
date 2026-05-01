

import 'dart:io';

import 'package:peachdetectionapp/model/responseModel.dart';
import 'package:peachdetectionapp/repos/repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'viewmodel.g.dart'; // for build_runner


@riverpod
class DetectionProvider extends _$DetectionProvider {
  late HomeRepository _repo;

  @override
  AsyncValue<DetectionResponse> build() {
    _repo = ref.read(homeRepositoryProvider);
    return const AsyncValue.loading();
  }

  Future<DetectionResponse> detectImage(File imageFile) async {
    print("I am view model function");
    state = const AsyncValue.loading();
    final result = await _repo.detectDisease(imageFile);
    
    return result.fold(
      (failure) {
        state = AsyncValue.error(failure.message, StackTrace.current);
        throw failure; // Re-throw if you want the future to fail
      },
      (response) {
        state = AsyncValue.data(response);
        return response;
      },
    );
  }
}
