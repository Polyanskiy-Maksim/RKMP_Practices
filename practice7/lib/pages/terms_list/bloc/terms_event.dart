part of 'terms_bloc.dart';

@immutable
sealed class TermsEvent {
  const TermsEvent();
}

// HomePage отправляет это событие, когда пользователь нажимает кнопку.
final class LoadTermsEvent extends TermsEvent {
  const LoadTermsEvent();
}
