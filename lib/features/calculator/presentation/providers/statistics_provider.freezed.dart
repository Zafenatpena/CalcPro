// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'statistics_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$StatisticsState {
  List<double> get data =>
      throw _privateConstructorUsedError; // Kullanıcının girdiği veri serisi
  String get inputBuffer =>
      throw _privateConstructorUsedError; // Yeni sayı girmek için ara bellek
  double get mean => throw _privateConstructorUsedError; // Aritmetik ortalama
  double get median => throw _privateConstructorUsedError; // Medyan
  List<double> get modes => throw _privateConstructorUsedError; // Mod listesi
  double get sampleStdDev =>
      throw _privateConstructorUsedError; // Örneklem standart sapması
  double get populationStdDev =>
      throw _privateConstructorUsedError; // Popülasyon standart sapması
  double get sampleVariance =>
      throw _privateConstructorUsedError; // Örneklem varyansı
  double get populationVariance =>
      throw _privateConstructorUsedError; // Popülasyon varyansı
  double get min => throw _privateConstructorUsedError; // Minimum değer
  double get max => throw _privateConstructorUsedError; // Maksimum değer
  double get range => throw _privateConstructorUsedError; // Genişlik (Range)
  double get sum => throw _privateConstructorUsedError; // Toplam (Σx)
  double get sumSq => throw _privateConstructorUsedError;

  /// Create a copy of StatisticsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StatisticsStateCopyWith<StatisticsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StatisticsStateCopyWith<$Res> {
  factory $StatisticsStateCopyWith(
    StatisticsState value,
    $Res Function(StatisticsState) then,
  ) = _$StatisticsStateCopyWithImpl<$Res, StatisticsState>;
  @useResult
  $Res call({
    List<double> data,
    String inputBuffer,
    double mean,
    double median,
    List<double> modes,
    double sampleStdDev,
    double populationStdDev,
    double sampleVariance,
    double populationVariance,
    double min,
    double max,
    double range,
    double sum,
    double sumSq,
  });
}

/// @nodoc
class _$StatisticsStateCopyWithImpl<$Res, $Val extends StatisticsState>
    implements $StatisticsStateCopyWith<$Res> {
  _$StatisticsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StatisticsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? inputBuffer = null,
    Object? mean = null,
    Object? median = null,
    Object? modes = null,
    Object? sampleStdDev = null,
    Object? populationStdDev = null,
    Object? sampleVariance = null,
    Object? populationVariance = null,
    Object? min = null,
    Object? max = null,
    Object? range = null,
    Object? sum = null,
    Object? sumSq = null,
  }) {
    return _then(
      _value.copyWith(
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as List<double>,
            inputBuffer: null == inputBuffer
                ? _value.inputBuffer
                : inputBuffer // ignore: cast_nullable_to_non_nullable
                      as String,
            mean: null == mean
                ? _value.mean
                : mean // ignore: cast_nullable_to_non_nullable
                      as double,
            median: null == median
                ? _value.median
                : median // ignore: cast_nullable_to_non_nullable
                      as double,
            modes: null == modes
                ? _value.modes
                : modes // ignore: cast_nullable_to_non_nullable
                      as List<double>,
            sampleStdDev: null == sampleStdDev
                ? _value.sampleStdDev
                : sampleStdDev // ignore: cast_nullable_to_non_nullable
                      as double,
            populationStdDev: null == populationStdDev
                ? _value.populationStdDev
                : populationStdDev // ignore: cast_nullable_to_non_nullable
                      as double,
            sampleVariance: null == sampleVariance
                ? _value.sampleVariance
                : sampleVariance // ignore: cast_nullable_to_non_nullable
                      as double,
            populationVariance: null == populationVariance
                ? _value.populationVariance
                : populationVariance // ignore: cast_nullable_to_non_nullable
                      as double,
            min: null == min
                ? _value.min
                : min // ignore: cast_nullable_to_non_nullable
                      as double,
            max: null == max
                ? _value.max
                : max // ignore: cast_nullable_to_non_nullable
                      as double,
            range: null == range
                ? _value.range
                : range // ignore: cast_nullable_to_non_nullable
                      as double,
            sum: null == sum
                ? _value.sum
                : sum // ignore: cast_nullable_to_non_nullable
                      as double,
            sumSq: null == sumSq
                ? _value.sumSq
                : sumSq // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StatisticsStateImplCopyWith<$Res>
    implements $StatisticsStateCopyWith<$Res> {
  factory _$$StatisticsStateImplCopyWith(
    _$StatisticsStateImpl value,
    $Res Function(_$StatisticsStateImpl) then,
  ) = __$$StatisticsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<double> data,
    String inputBuffer,
    double mean,
    double median,
    List<double> modes,
    double sampleStdDev,
    double populationStdDev,
    double sampleVariance,
    double populationVariance,
    double min,
    double max,
    double range,
    double sum,
    double sumSq,
  });
}

/// @nodoc
class __$$StatisticsStateImplCopyWithImpl<$Res>
    extends _$StatisticsStateCopyWithImpl<$Res, _$StatisticsStateImpl>
    implements _$$StatisticsStateImplCopyWith<$Res> {
  __$$StatisticsStateImplCopyWithImpl(
    _$StatisticsStateImpl _value,
    $Res Function(_$StatisticsStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StatisticsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? inputBuffer = null,
    Object? mean = null,
    Object? median = null,
    Object? modes = null,
    Object? sampleStdDev = null,
    Object? populationStdDev = null,
    Object? sampleVariance = null,
    Object? populationVariance = null,
    Object? min = null,
    Object? max = null,
    Object? range = null,
    Object? sum = null,
    Object? sumSq = null,
  }) {
    return _then(
      _$StatisticsStateImpl(
        data: null == data
            ? _value._data
            : data // ignore: cast_nullable_to_non_nullable
                  as List<double>,
        inputBuffer: null == inputBuffer
            ? _value.inputBuffer
            : inputBuffer // ignore: cast_nullable_to_non_nullable
                  as String,
        mean: null == mean
            ? _value.mean
            : mean // ignore: cast_nullable_to_non_nullable
                  as double,
        median: null == median
            ? _value.median
            : median // ignore: cast_nullable_to_non_nullable
                  as double,
        modes: null == modes
            ? _value._modes
            : modes // ignore: cast_nullable_to_non_nullable
                  as List<double>,
        sampleStdDev: null == sampleStdDev
            ? _value.sampleStdDev
            : sampleStdDev // ignore: cast_nullable_to_non_nullable
                  as double,
        populationStdDev: null == populationStdDev
            ? _value.populationStdDev
            : populationStdDev // ignore: cast_nullable_to_non_nullable
                  as double,
        sampleVariance: null == sampleVariance
            ? _value.sampleVariance
            : sampleVariance // ignore: cast_nullable_to_non_nullable
                  as double,
        populationVariance: null == populationVariance
            ? _value.populationVariance
            : populationVariance // ignore: cast_nullable_to_non_nullable
                  as double,
        min: null == min
            ? _value.min
            : min // ignore: cast_nullable_to_non_nullable
                  as double,
        max: null == max
            ? _value.max
            : max // ignore: cast_nullable_to_non_nullable
                  as double,
        range: null == range
            ? _value.range
            : range // ignore: cast_nullable_to_non_nullable
                  as double,
        sum: null == sum
            ? _value.sum
            : sum // ignore: cast_nullable_to_non_nullable
                  as double,
        sumSq: null == sumSq
            ? _value.sumSq
            : sumSq // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc

class _$StatisticsStateImpl implements _StatisticsState {
  const _$StatisticsStateImpl({
    final List<double> data = const [],
    this.inputBuffer = '',
    this.mean = 0.0,
    this.median = 0.0,
    final List<double> modes = const [],
    this.sampleStdDev = 0.0,
    this.populationStdDev = 0.0,
    this.sampleVariance = 0.0,
    this.populationVariance = 0.0,
    this.min = 0.0,
    this.max = 0.0,
    this.range = 0.0,
    this.sum = 0.0,
    this.sumSq = 0.0,
  }) : _data = data,
       _modes = modes;

  final List<double> _data;
  @override
  @JsonKey()
  List<double> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  // Kullanıcının girdiği veri serisi
  @override
  @JsonKey()
  final String inputBuffer;
  // Yeni sayı girmek için ara bellek
  @override
  @JsonKey()
  final double mean;
  // Aritmetik ortalama
  @override
  @JsonKey()
  final double median;
  // Medyan
  final List<double> _modes;
  // Medyan
  @override
  @JsonKey()
  List<double> get modes {
    if (_modes is EqualUnmodifiableListView) return _modes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_modes);
  }

  // Mod listesi
  @override
  @JsonKey()
  final double sampleStdDev;
  // Örneklem standart sapması
  @override
  @JsonKey()
  final double populationStdDev;
  // Popülasyon standart sapması
  @override
  @JsonKey()
  final double sampleVariance;
  // Örneklem varyansı
  @override
  @JsonKey()
  final double populationVariance;
  // Popülasyon varyansı
  @override
  @JsonKey()
  final double min;
  // Minimum değer
  @override
  @JsonKey()
  final double max;
  // Maksimum değer
  @override
  @JsonKey()
  final double range;
  // Genişlik (Range)
  @override
  @JsonKey()
  final double sum;
  // Toplam (Σx)
  @override
  @JsonKey()
  final double sumSq;

  @override
  String toString() {
    return 'StatisticsState(data: $data, inputBuffer: $inputBuffer, mean: $mean, median: $median, modes: $modes, sampleStdDev: $sampleStdDev, populationStdDev: $populationStdDev, sampleVariance: $sampleVariance, populationVariance: $populationVariance, min: $min, max: $max, range: $range, sum: $sum, sumSq: $sumSq)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StatisticsStateImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.inputBuffer, inputBuffer) ||
                other.inputBuffer == inputBuffer) &&
            (identical(other.mean, mean) || other.mean == mean) &&
            (identical(other.median, median) || other.median == median) &&
            const DeepCollectionEquality().equals(other._modes, _modes) &&
            (identical(other.sampleStdDev, sampleStdDev) ||
                other.sampleStdDev == sampleStdDev) &&
            (identical(other.populationStdDev, populationStdDev) ||
                other.populationStdDev == populationStdDev) &&
            (identical(other.sampleVariance, sampleVariance) ||
                other.sampleVariance == sampleVariance) &&
            (identical(other.populationVariance, populationVariance) ||
                other.populationVariance == populationVariance) &&
            (identical(other.min, min) || other.min == min) &&
            (identical(other.max, max) || other.max == max) &&
            (identical(other.range, range) || other.range == range) &&
            (identical(other.sum, sum) || other.sum == sum) &&
            (identical(other.sumSq, sumSq) || other.sumSq == sumSq));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_data),
    inputBuffer,
    mean,
    median,
    const DeepCollectionEquality().hash(_modes),
    sampleStdDev,
    populationStdDev,
    sampleVariance,
    populationVariance,
    min,
    max,
    range,
    sum,
    sumSq,
  );

  /// Create a copy of StatisticsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StatisticsStateImplCopyWith<_$StatisticsStateImpl> get copyWith =>
      __$$StatisticsStateImplCopyWithImpl<_$StatisticsStateImpl>(
        this,
        _$identity,
      );
}

abstract class _StatisticsState implements StatisticsState {
  const factory _StatisticsState({
    final List<double> data,
    final String inputBuffer,
    final double mean,
    final double median,
    final List<double> modes,
    final double sampleStdDev,
    final double populationStdDev,
    final double sampleVariance,
    final double populationVariance,
    final double min,
    final double max,
    final double range,
    final double sum,
    final double sumSq,
  }) = _$StatisticsStateImpl;

  @override
  List<double> get data; // Kullanıcının girdiği veri serisi
  @override
  String get inputBuffer; // Yeni sayı girmek için ara bellek
  @override
  double get mean; // Aritmetik ortalama
  @override
  double get median; // Medyan
  @override
  List<double> get modes; // Mod listesi
  @override
  double get sampleStdDev; // Örneklem standart sapması
  @override
  double get populationStdDev; // Popülasyon standart sapması
  @override
  double get sampleVariance; // Örneklem varyansı
  @override
  double get populationVariance; // Popülasyon varyansı
  @override
  double get min; // Minimum değer
  @override
  double get max; // Maksimum değer
  @override
  double get range; // Genişlik (Range)
  @override
  double get sum; // Toplam (Σx)
  @override
  double get sumSq;

  /// Create a copy of StatisticsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StatisticsStateImplCopyWith<_$StatisticsStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
