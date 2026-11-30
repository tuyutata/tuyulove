// 转换和校验途遇接口的毫秒时间值。 / Convert and validate millisecond timestamps used by Tuyu interfaces.

typedef Clock = DateTime Function();

DateTime systemClock() => DateTime.now().toUtc();
