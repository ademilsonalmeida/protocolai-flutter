/// Fonte da hora atual, substituível em teste.
typedef Clock = DateTime Function();

DateTime systemClock() => DateTime.now().toUtc();
