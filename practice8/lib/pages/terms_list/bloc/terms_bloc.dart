import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../data/terms_repository.dart';
import '../../../models/term.dart';

part 'terms_event.dart';
part 'terms_state.dart';

@injectable
class TermsBloc extends Bloc<TermsEvent, TermsState> {
  TermsBloc(this._repository) : super(const TermsInitial()) {
    on<LoadTermsEvent>(_onLoadTerms);
  }

  final TermsRepository _repository;

  Future<void> _onLoadTerms(
    LoadTermsEvent event,
    Emitter<TermsState> emit,
  ) async {
    emit(const TermsLoading());

    try {
      // Блок вызывает репозиторий и не зависит от того, как устроена SQLite.
      final terms = await _repository.fetchTerms();
      emit(TermsLoaded(terms));
    } catch (error) {
      // В журнал попадает причина, а на экране остаётся понятное сообщение.
      debugPrint('Ошибка чтения каталога: $error');
      emit(const TermsError('Не удалось загрузить список терминов'));
    }
  }
}
