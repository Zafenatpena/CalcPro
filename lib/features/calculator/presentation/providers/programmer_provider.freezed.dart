// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'programmer_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$ProgrammerState {
  int get radix =>
      throw _privateConstructorUsedError; // Aktif giriş tabanı (16: HEX, 10: DEC, 8: OCT, 2: BIN)
  String get expression =>
      throw _privateConstructorUsedError; // Girilen ifade (Örn: "A5 + 10")
  String get result =>
      throw _privateConstructorUsedError; // Sonuç değeri (seçili tabanda gösterilir)
  String get hexVal =>
      throw _privateConstructorUsedError; // HEX tabanındaki değeri
  String get decVal =>
      throw _privateConstructorUsedError; // DEC tabanındaki değeri
  String get octVal =>
      throw _privateConstructorUsedError; // OCT tabanındaki değeri
  String get binVal =>
      throw _privateConstructorUsedError; // BIN tabanındaki değeri
  bool get isError => throw _privateConstructorUsedError;

  /// Create a copy of ProgrammerState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProgrammerStateCopyWith<ProgrammerState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProgrammerStateCopyWith<$Res> {
  factory $ProgrammerStateCopyWith(
    ProgrammerState value,
    $Res Function(ProgrammerState) then,
  ) = _$ProgrammerStateCopyWithImpl<$Res, ProgrammerState>;
  @useResult
  $Res call({
    int radix,
    String expression,
    String result,
    String hexVal,
    String decVal,
    String octVal,
    String binVal,
    bool isError,
  });
}

/// @nodoc
class _$ProgrammerStateCopyWithImpl<$Res, $Val extends ProgrammerState>
    implements $ProgrammerStateCopyWith<$Res> {
  _$ProgrammerStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProgrammerState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? radix = null,
    Object? expression = null,
    Object? result = null,
    Object? hexVal = null,
    Object? decVal = null,
    Object? octVal = null,
    Object? binVal = null,
    Object? isError = null,
  }) {
    return _then(
      _value.copyWith(
            radix: null == radix
                ? _value.radix
                : radix // ignore: cast_nullable_to_non_nullable
                      as int,
            expression: null == expression
                ? _value.expression
                : expression // ignore: cast_nullable_to_non_nullable
                      as String,
            result: null == result
                ? _value.result
                : result // ignore: cast_nullable_to_non_nullable
                      as String,
            hexVal: null == hexVal
                ? _value.hexVal
                : hexVal // ignore: cast_nullable_to_non_nullable
                      as String,
            decVal: null == decVal
                ? _value.decVal
                : decVal // ignore: cast_nullable_to_non_nullable
                      as String,
            octVal: null == octVal
                ? _value.octVal
                : octVal // ignore: cast_nullable_to_non_nullable
                      as String,
            binVal: null == binVal
                ? _value.binVal
                : binVal // ignore: cast_nullable_to_non_nullable
                      as String,
            isError: null == isError
                ? _value.isError
                : isError // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ProgrammerStateImplCopyWith<$Res>
    implements $ProgrammerStateCopyWith<$Res> {
  factory _$$ProgrammerStateImplCopyWith(
    _$ProgrammerStateImpl value,
    $Res Function(_$ProgrammerStateImpl) then,
  ) = __$$ProgrammerStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int radix,
    String expression,
    String result,
    String hexVal,
    String decVal,
    String octVal,
    String binVal,
    bool isError,
  });
}

/// @nodoc
class __$$ProgrammerStateImplCopyWithImpl<$Res>
    extends _$ProgrammerStateCopyWithImpl<$Res, _$ProgrammerStateImpl>
    implements _$$ProgrammerStateImplCopyWith<$Res> {
  __$$ProgrammerStateImplCopyWithImpl(
    _$ProgrammerStateImpl _value,
    $Res Function(_$ProgrammerStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProgrammerState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? radix = null,
    Object? expression = null,
    Object? result = null,
    Object? hexVal = null,
    Object? decVal = null,
    Object? octVal = null,
    Object? binVal = null,
    Object? isError = null,
  }) {
    return _then(
      _$ProgrammerStateImpl(
        radix: null == radix
            ? _value.radix
            : radix // ignore: cast_nullable_to_non_nullable
                  as int,
        expression: null == expression
            ? _value.expression
            : expression // ignore: cast_nullable_to_non_nullable
                  as String,
        result: null == result
            ? _value.result
            : result // ignore: cast_nullable_to_non_nullable
                  as String,
        hexVal: null == hexVal
            ? _value.hexVal
            : hexVal // ignore: cast_nullable_to_non_nullable
                  as String,
        decVal: null == decVal
            ? _value.decVal
            : decVal // ignore: cast_nullable_to_non_nullable
                  as String,
        octVal: null == octVal
            ? _value.octVal
            : octVal // ignore: cast_nullable_to_non_nullable
                  as String,
        binVal: null == binVal
            ? _value.binVal
            : binVal // ignore: cast_nullable_to_non_nullable
                  as String,
        isError: null == isError
            ? _value.isError
            : isError // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$ProgrammerStateImpl implements _ProgrammerState {
  const _$ProgrammerStateImpl({
    this.radix = 10,
    this.expression = '',
    this.result = '0',
    this.hexVal = '0',
    this.decVal = '0',
    this.octVal = '0',
    this.binVal = '0',
    this.isError = false,
  });

  @override
  @JsonKey()
  final int radix;
  // Aktif giriş tabanı (16: HEX, 10: DEC, 8: OCT, 2: BIN)
  @override
  @JsonKey()
  final String expression;
  // Girilen ifade (Örn: "A5 + 10")
  @override
  @JsonKey()
  final String result;
  // Sonuç değeri (seçili tabanda gösterilir)
  @override
  @JsonKey()
  final String hexVal;
  // HEX tabanındaki değeri
  @override
  @JsonKey()
  final String decVal;
  // DEC tabanındaki değeri
  @override
  @JsonKey()
  final String octVal;
  // OCT tabanındaki değeri
  @override
  @JsonKey()
  final String binVal;
  // BIN tabanındaki değeri
  @override
  @JsonKey()
  final bool isError;

  @override
  String toString() {
    return 'ProgrammerState(radix: $radix, expression: $expression, result: $result, hexVal: $hexVal, decVal: $decVal, octVal: $octVal, binVal: $binVal, isError: $isError)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProgrammerStateImpl &&
            (identical(other.radix, radix) || other.radix == radix) &&
            (identical(other.expression, expression) ||
                other.expression == expression) &&
            (identical(other.result, result) || other.result == result) &&
            (identical(other.hexVal, hexVal) || other.hexVal == hexVal) &&
            (identical(other.decVal, decVal) || other.decVal == decVal) &&
            (identical(other.octVal, octVal) || other.octVal == octVal) &&
            (identical(other.binVal, binVal) || other.binVal == binVal) &&
            (identical(other.isError, isError) || other.isError == isError));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    radix,
    expression,
    result,
    hexVal,
    decVal,
    octVal,
    binVal,
    isError,
  );

  /// Create a copy of ProgrammerState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProgrammerStateImplCopyWith<_$ProgrammerStateImpl> get copyWith =>
      __$$ProgrammerStateImplCopyWithImpl<_$ProgrammerStateImpl>(
        this,
        _$identity,
      );
}

abstract class _ProgrammerState implements ProgrammerState {
  const factory _ProgrammerState({
    final int radix,
    final String expression,
    final String result,
    final String hexVal,
    final String decVal,
    final String octVal,
    final String binVal,
    final bool isError,
  }) = _$ProgrammerStateImpl;

  @override
  int get radix; // Aktif giriş tabanı (16: HEX, 10: DEC, 8: OCT, 2: BIN)
  @override
  String get expression; // Girilen ifade (Örn: "A5 + 10")
  @override
  String get result; // Sonuç değeri (seçili tabanda gösterilir)
  @override
  String get hexVal; // HEX tabanındaki değeri
  @override
  String get decVal; // DEC tabanındaki değeri
  @override
  String get octVal; // OCT tabanındaki değeri
  @override
  String get binVal; // BIN tabanındaki değeri
  @override
  bool get isError;

  /// Create a copy of ProgrammerState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProgrammerStateImplCopyWith<_$ProgrammerStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
