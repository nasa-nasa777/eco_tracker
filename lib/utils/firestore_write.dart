/// Результат записи в Firestore.
enum WriteResult { synced, queued }

/// Без сети Firestore сразу пишет в локальный кэш, но Future ждёт ответа
/// сервера. Поэтому ждём недолго и сообщаем, что запись отправится позже.
Future<WriteResult> awaitWrite(Future<void> write) => write
    .then((_) => WriteResult.synced)
    .timeout(const Duration(seconds: 5), onTimeout: () => WriteResult.queued);
