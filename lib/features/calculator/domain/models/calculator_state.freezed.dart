// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calculator_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$CalculatorState {
  String get expression =>
      throw _privateConstructorUsedError; // Kullanıcının girdiği ifade
  String get result =>
      throw _privateConstructorUsedError; // Sonuç değeri veya hata açıklaması
  AngleMode get angleMode =>
      throw _privateConstructorUsedError; // Aktif açı birimi (DEG, RAD, GRAD)
  String get activeMode =>
      throw _privateConstructorUsedError; // Aktif sekme/mod (standard, scientific vb.)
  List<String> get memory =>
      throw _privateConstructorUsedError; // Hafıza yuvaları M1-M5
  List<CalculationResult> get history =>
      throw _privateConstructorUsedError; // Bellekteki son hesaplama geçmişi
  bool get isError => throw _privateConstructorUsedError;

  /// Create a copy of CalculatorState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CalculatorStateCopyWith<CalculatorState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CalculatorStateCopyWith<$Res> {
  factory $CalculatorStateCopyWith(
    CalculatorState value,
    $Res Function(CalculatorState) then,
  ) = _$CalculatorStateCopyWithImpl<$Res, CalculatorState>;
  @useResult
  $Res call({
    String expression,
    String result,
    AngleMode angleMode,
    String activeMode,
    List<String> memory,
    List<CalculationResult> history,
    bool isError,
  });
}

/// @nodoc
class _$CalculatorStateCopyWithImpl<$Res, $Val extends CalculatorState>
    implements $CalculatorStateCopyWith<$Res> {
  _$CalculatorStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CalculatorState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? expression = null,
    Object? result = null,
    Object? angleMode = null,
    Object? activeMode = null,
    Object? memory = null,
    Object? history = null,
    Object? isError = null,
  }) {
    return _then(
      _value.copyWith(
            expression: null == expression
                ? _value.expression
                : expression // ignore: cast_nullable_to_non_nullable
                      as String,
            result: null == result
                ? _value.result
                : result // ignore: cast_nullable_to_non_nullable
                      as String,
            angleMode: null == angleMode
                ? _value.angleMode
                : angleMode // ignore: cast_nullable_to_non_nullable
                      as AngleMode,
            activeMode: null == activeMode
                ? _value.activeMode
                : activeMode // ignore: cast_nullable_to_non_nullable
                      as String,
            memory: null == memory
                ? _value.memory
                : memory // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            history: null == history
                ? _value.history
                : history // ignore: cast_nullable_to_non_nullable
                      as List<CalculationResult>,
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
abstract class _$$CalculatorStateImplCopyWith<$Res>
    implements $CalculatorStateCopyWith<$Res> {
  factory _$$CalculatorStateImplCopyWith(
    _$CalculatorStateImpl value,
    $Res Function(_$CalculatorStateImpl) then,
  ) = __$$CalculatorStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String expression,
    String result,
    AngleMode angleMode,
    String activeMode,
    List<String> memory,
    List<CalculationResult> history,
    bool isError,
  });
}

/// @nodoc
class __$$CalculatorStateImplCopyWithImpl<$Res>
    extends _$CalculatorStateCopyWithImpl<$Res, _$CalculatorStateImpl>
    implements _$$CalculatorStateImplCopyWith<$Res> {
  __$$CalculatorStateImplCopyWithImpl(
    _$CalculatorStateImpl _value,
    $Res Function(_$CalculatorStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CalculatorState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? expression = null,
    Object? result = null,
    Object? angleMode = null,
    Object? activeMode = null,
    Object? memory = null,
    Object? history = null,
    Object? isError = null,
  }) {
    return _then(
      _$CalculatorStateImpl(
        expression: null == expression
            ? _value.expression
            : expression // ignore: cast_nullable_to_non_nullable
                  as String,
        result: null == result
            ? _value.result
            : result // ignore: cast_nullable_to_non_nullable
                  as String,
        angleMode: null == angleMode
            ? _value.angleMode
            : angleMode // ignore: cast_nullable_to_non_nullable
                  as AngleMode,
        activeMode: null == activeMode
            ? _value.activeMode
            : activeMode // ignore: cast_nullable_to_non_nullable
                  as String,
        memory: null == memory
            ? _value._memory
            : memory // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        history: null == history
            ? _value._history
            : history // ignore: cast_nullable_to_non_nullable
                  as List<CalculationResult>,
        isError: null == isError
            ? _value.isError
            : isError // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$CalculatorStateImpl implements _CalculatorState {
  const _$CalculatorStateImpl({
    this.expression = '',
    this.result = '0',
    this.angleMode = AngleMode.degree,
    this.activeMode = 'standard',
    final List<String> memory = const ['0', '0', '0', '0', '0'],
    final List<CalculationResult> history = const [],
    this.isError = false,
  }) : _memory = memory,
       _history = history;

  @override
  @JsonKey()
  final String expression;
  // Kullanıcının girdiği ifade
  @override
  @JsonKey()
  final String result;
  // Sonuç değeri veya hata açıklaması
  @override
  @JsonKey()
  final AngleMode angleMode;
  // Aktif açı birimi (DEG, RAD, GRAD)
  @override
  @JsonKey()
  final String activeMode;
  // Aktif sekme/mod (standard, scientific vb.)
  final List<String> _memory;
  // Aktif sekme/mod (standard, scientific vb.)
  @override
  @JsonKey()
  List<String> get memory {
    if (_memory is EqualUnmodifiableListView) return _memory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_memory);
  }

  // Hafıza yuvaları M1-M5
  final List<CalculationResult> _history;
  // Hafıza yuvaları M1-M5
  @override
  @JsonKey()
  List<CalculationResult> get history {
    if (_history is EqualUnmodifiableListView) return _history;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_history);
  }

  // Bellekteki son hesaplama geçmişi
  @override
  @JsonKey()
  final bool isError;

  @override
  String toString() {
    return 'CalculatorState(expression: $expression, result: $result, angleMode: $angleMode, activeMode: $activeMode, memory: $memory, history: $history, isError: $isError)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CalculatorStateImpl &&
            (identical(other.expression, expression) ||
                other.expression == expression) &&
            (identical(other.result, result) || other.result == result) &&
            (identical(other.angleMode, angleMode) ||
                other.angleMode == angleMode) &&
            (identical(other.activeMode, activeMode) ||
                other.activeMode == activeMode) &&
            const DeepCollectionEquality().equals(other._memory, _memory) &&
            const DeepCollectionEquality().equals(other._history, _history) &&
            (identical(other.isError, isError) || other.isError == isError));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    expression,
    result,
    angleMode,
    activeMode,
    const DeepCollectionEquality().hash(_memory),
    const DeepCollectionEquality().hash(_history),
    isError,
  );

  /// Create a copy of CalculatorState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CalculatorStateImplCopyWith<_$CalculatorStateImpl> get copyWith =>
      __$$CalculatorStateImplCopyWithImpl<_$CalculatorStateImpl>(
        this,
        _$identity,
      );
}

abstract class _CalculatorState implements CalculatorState {
  const factory _CalculatorState({
    final String expression,
    final String result,
    final AngleMode angleMode,
    final String activeMode,
    final List<String> memory,
    final List<CalculationResult> history,
    final bool isError,
  }) = _$CalculatorStateImpl;

  @override
  String get expression; // Kullanıcının girdiği ifade
  @override
  String get result; // Sonuç değeri veya hata açıklaması
  @override
  AngleMode get angleMode; // Aktif açı birimi (DEG, RAD, GRAD)
  @override
  String get activeMode; // Aktif sekme/mod (standard, scientific vb.)
  @override
  List<String> get memory; // Hafıza yuvaları M1-M5
  @override
  List<CalculationResult> get history; // Bellekteki son hesaplama geçmişi
  @override
  bool get isError;

  /// Create a copy of CalculatorState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CalculatorStateImplCopyWith<_$CalculatorStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
