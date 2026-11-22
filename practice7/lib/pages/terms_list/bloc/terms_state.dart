part of 'terms_bloc.dart';

@immutable
sealed class TermsState {
  const TermsState();
}

// Список ещё не запрашивали.
final class TermsInitial extends TermsState {
  const TermsInitial();
}

// Список загружается.
final class TermsLoading extends TermsState {
  const TermsLoading();
}

// Успешный результат хранит термины для построения списка.
final class TermsLoaded extends TermsState {
  const TermsLoaded(this.terms);

  final List<Term> terms;
}

// Ошибка содержит текст, который HomePage покажет пользователю.
final class TermsError extends TermsState {
  const TermsError(this.message);

  final String message;
}
