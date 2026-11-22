import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../mock/terms_data.dart';
import '../../../models/term.dart';

part 'terms_event.dart';
part 'terms_state.dart';

class TermsBloc extends Bloc<TermsEvent, TermsState> {
  TermsBloc() : super(const TermsInitial()) {
    // Обработчик связывает событие загрузки с асинхронным действием.
    on<LoadTermsEvent>(_onLoadTerms);
  }

  Future<void> _onLoadTerms(
    LoadTermsEvent event,
    Emitter<TermsState> emit,
  ) async {
    // Сначала интерфейс получает состояние загрузки.
    emit(const TermsLoading());

    try {
      // Пауза показывает индикатор и имитирует работу источника данных.
      await Future<void>.delayed(const Duration(milliseconds: 500));
      emit(TermsLoaded(terms));
    } catch (_) {
      // Ошибка уходит в отдельное состояние, которое обрабатывает HomePage.
      emit(const TermsError('Не удалось загрузить список терминов'));
    }
  }
}
