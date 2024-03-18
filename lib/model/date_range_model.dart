// ignore_for_file: public_member_api_docs, sort_constructors_first
class RangeDateTime {
  final DateTime? start;
  final DateTime? end;

  RangeDateTime({required this.start, required this.end});


  RangeDateTime copyWith({
    DateTime? start,
    DateTime? end,
  }) {
    return RangeDateTime(
      start: start ?? this.start,
      end: end ?? this.end,
    );
  }
}
