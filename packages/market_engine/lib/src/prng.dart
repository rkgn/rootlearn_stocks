import 'dart:math' as math;

int _u32(int value) => value & 0xFFFFFFFF;

int _rotl(int value, int bits) {
  final x = _u32(value);
  return _u32((x << bits) | (x >> (32 - bits)));
}

/// xoshiro128** seeded from a 32-bit integer. Same seed, same stream.
class Xoshiro128StarStar {
  new(int seed) {
    var state = _u32(seed);
    for (var i = 0; i < 4; i++) {
      state = _splitmix(state);
      _s[i] = state;
    }
    if (_s.every((word) => word == 0)) {
      _s[0] = 1;
    }
  }

  final List<int> _s = <int>[0, 0, 0, 0];
  double? _spareGaussian;

  static int _splitmix(int state) {
    var z = _u32(state + 0x9E3779B9);
    z = _u32((z ^ (z >> 16)) * 0x85EBCA6B);
    z = _u32((z ^ (z >> 13)) * 0xC2B2AE35);
    return _u32(z ^ (z >> 16));
  }

  /// Next unsigned 32-bit word.
  int nextUint32() {
    final result = _u32(_rotl(_u32(_s[1] * 5), 7) * 9);
    final t = _u32(_s[1] << 9);
    _s[2] = _u32(_s[2] ^ _s[0]);
    _s[3] = _u32(_s[3] ^ _s[1]);
    _s[1] = _u32(_s[1] ^ _s[2]);
    _s[0] = _u32(_s[0] ^ _s[3]);
    _s[2] = _u32(_s[2] ^ t);
    _s[3] = _rotl(_s[3], 11);
    return result;
  }

  /// Uniform value in `[0, 1)`.
  double nextDouble() => nextUint32() / 4294967296;

  /// Standard normal sample via Box–Muller. The spare is kept for the next call.
  double nextGaussian() {
    final spare = _spareGaussian;
    if (spare != null) {
      _spareGaussian = null;
      return spare;
    }
    var u1 = nextDouble();
    if (u1 < 1e-12) u1 = 1e-12;
    final u2 = nextDouble();
    final radius = math.sqrt(-2 * math.log(u1));
    final angle = 2 * math.pi * u2;
    _spareGaussian = radius * math.sin(angle);
    return radius * math.cos(angle);
  }
}

/// mulberry32, matching the approved prototype's chart-drill series.
class Mulberry32 {
  new(int seed) : _state = _u32(seed);

  int _state;

  double nextDouble() {
    _state = _u32(_state + 0x6D2B79F5);
    var t = _state;
    t = _u32((t ^ (t >> 15)) * (t | 1));
    t = _u32(t ^ _u32(t + _u32((t ^ (t >> 7)) * (t | 61))));
    return _u32(t ^ (t >> 14)) / 4294967296;
  }
}
