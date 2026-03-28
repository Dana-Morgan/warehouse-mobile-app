import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'submit_form_controller.g.dart';

@riverpod
class SubmitFormController extends _$SubmitFormController {
  @override
  SubmitFormState? build() => null;

  Future<bool> submit(
    Future<void> Function() callBack, [
    String? submittingMessage,
    String? submittedMessage,
  ]) async {
    state = SubmitFormState.submitting(submittingMessage);
    print("🚶‍♀️‍➡️🚶‍♀️‍➡️🚶‍♀️‍➡️ $state");
    try {
      await callBack();
      state = SubmitFormState.success(submittedMessage);
      print("✅✅✅✅ $state");
      return true;
    } catch (e, stackTrace) {
      state = SubmitFormState.error(e, stackTrace);
      return false;
    }
  }

  void reset() => state = null;
}

sealed class SubmitFormState {
  const SubmitFormState();

  const factory SubmitFormState.submitting([String? message]) = Submitting;
  const factory SubmitFormState.success([String? message]) = Success;
  const factory SubmitFormState.error(Object error, StackTrace stackTrace) =
      ErrorState;
}

class Submitting extends SubmitFormState {
  const Submitting([this.message]);
  final String? message;
}

class Success extends SubmitFormState {
  const Success([this.message]);
  final String? message;
}

class ErrorState extends SubmitFormState {
  const ErrorState(this.error, this.stackTrace);

  final Object error;
  final StackTrace stackTrace;
}
