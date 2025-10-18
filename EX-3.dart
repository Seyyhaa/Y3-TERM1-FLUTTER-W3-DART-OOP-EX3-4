//Duration

class CustomDuration {
  final int _durationMillisecond;

  CustomDuration._fromMilliseconds(this._durationMillisecond);

  @override
  String toString() {
    return '${_durationMillisecond} ms';
  }

  CustomDuration.fromHours(int hour)
    : assert(hour >= 0, "Duration must be Positive Number"),
      _durationMillisecond = hour * 60 * 60 * 1000;

  CustomDuration.fromMinutes(int minute)
    : assert(minute >= 0, "Duration must be Positive Number"),
      _durationMillisecond = minute * 60 * 1000;

  CustomDuration.fromSeconds(int second)
    : assert(second >= 0, "Duration must be Positive number"),
      _durationMillisecond = second * 1000;

  int get duration => _durationMillisecond;

  bool operator >(CustomDuration other) {
    return _durationMillisecond > other._durationMillisecond;
  }

  CustomDuration operator +(CustomDuration other) {
    return CustomDuration._fromMilliseconds(
      _durationMillisecond + other._durationMillisecond,
    );
  }

  CustomDuration operator -(CustomDuration other) {
    int result = _durationMillisecond - other._durationMillisecond;

    if (result < 0) result = 0;
    return CustomDuration._fromMilliseconds(result);
    
  }
}

void main() {
  var d1 = CustomDuration.fromHours(2);
  var d2 = CustomDuration.fromMinutes(30);

  print(d1 > d2);
  print(d1 + d2);
  print(d1 - d2);
}
