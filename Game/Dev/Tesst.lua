SystemMessage(
    ESystemMessageType.Note,
    "Изменения языка вступят в силу после перезапуска игры.",
    false
)

SystemMessage(
    ESystemMessageType.Success,
    string.format("Сборка модов «%s» сохранена. Модов в сборке: %d.", "Моя сборка", 12),
    false
)

SystemMessage(
    ESystemMessageType.Warning,
    string.format("Мод «%s» создан для другой версии игры. Возможны проблемы совместимости.", "Расширенный интерфейс"),
    false
)

SystemMessage(
    ESystemMessageType.Fail,
    "Не удалось скопировать текст: ни одна запись лога не выбрана.",
    false
)

SystemMessage(
    ESystemMessageType.Error,
    "Не удалось записать настройки в файл.\nПроверьте права доступа к папке игры.",
    false
)