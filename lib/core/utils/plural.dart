/// English count labels. A count of 1 uses [one]; every other count uses [many].
String plural(int count, String one, String many) => count == 1 ? one : many;

/// "1 chapter" or "3 chapters".
String countLabel(int count, String one, String many) =>
    '$count ${plural(count, one, many)}';
