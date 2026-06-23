// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'matrix_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$MatrixState {
  int get size =>
      throw _privateConstructorUsedError; // Matris boyutu (2x2 veya 3x3)
  List<List<double>> get matrixA =>
      throw _privateConstructorUsedError; // Matris A verileri
  List<List<double>> get matrixB =>
      throw _privateConstructorUsedError; // Matris B verileri
  String get activeMatrix =>
      throw _privateConstructorUsedError; // Şu an odaklanılan matris ('A' veya 'B')
  int get activeRow =>
      throw _privateConstructorUsedError; // Odaklanılan hücre satırı
  int get activeCol =>
      throw _privateConstructorUsedError; // Odaklanılan hücre sütunu
  String get cellInputBuffer =>
      throw _privateConstructorUsedError; // Hücre için giriş arabelleği (String olarak)
  List<List<double>>? get resultMatrix =>
      throw _privateConstructorUsedError; // Sonuç matrisi (varsa)
  double? get resultScalar =>
      throw _privateConstructorUsedError; // Skaler sonuç değeri (örn: determinant için)
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Create a copy of MatrixState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MatrixStateCopyWith<MatrixState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MatrixStateCopyWith<$Res> {
  factory $MatrixStateCopyWith(
    MatrixState value,
    $Res Function(MatrixState) then,
  ) = _$MatrixStateCopyWithImpl<$Res, MatrixState>;
  @useResult
  $Res call({
    int size,
    List<List<double>> matrixA,
    List<List<double>> matrixB,
    String activeMatrix,
    int activeRow,
    int activeCol,
    String cellInputBuffer,
    List<List<double>>? resultMatrix,
    double? resultScalar,
    String? errorMessage,
  });
}

/// @nodoc
class _$MatrixStateCopyWithImpl<$Res, $Val extends MatrixState>
    implements $MatrixStateCopyWith<$Res> {
  _$MatrixStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MatrixState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? size = null,
    Object? matrixA = null,
    Object? matrixB = null,
    Object? activeMatrix = null,
    Object? activeRow = null,
    Object? activeCol = null,
    Object? cellInputBuffer = null,
    Object? resultMatrix = freezed,
    Object? resultScalar = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _value.copyWith(
            size: null == size
                ? _value.size
                : size // ignore: cast_nullable_to_non_nullable
                      as int,
            matrixA: null == matrixA
                ? _value.matrixA
                : matrixA // ignore: cast_nullable_to_non_nullable
                      as List<List<double>>,
            matrixB: null == matrixB
                ? _value.matrixB
                : matrixB // ignore: cast_nullable_to_non_nullable
                      as List<List<double>>,
            activeMatrix: null == activeMatrix
                ? _value.activeMatrix
                : activeMatrix // ignore: cast_nullable_to_non_nullable
                      as String,
            activeRow: null == activeRow
                ? _value.activeRow
                : activeRow // ignore: cast_nullable_to_non_nullable
                      as int,
            activeCol: null == activeCol
                ? _value.activeCol
                : activeCol // ignore: cast_nullable_to_non_nullable
                      as int,
            cellInputBuffer: null == cellInputBuffer
                ? _value.cellInputBuffer
                : cellInputBuffer // ignore: cast_nullable_to_non_nullable
                      as String,
            resultMatrix: freezed == resultMatrix
                ? _value.resultMatrix
                : resultMatrix // ignore: cast_nullable_to_non_nullable
                      as List<List<double>>?,
            resultScalar: freezed == resultScalar
                ? _value.resultScalar
                : resultScalar // ignore: cast_nullable_to_non_nullable
                      as double?,
            errorMessage: freezed == errorMessage
                ? _value.errorMessage
                : errorMessage // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MatrixStateImplCopyWith<$Res>
    implements $MatrixStateCopyWith<$Res> {
  factory _$$MatrixStateImplCopyWith(
    _$MatrixStateImpl value,
    $Res Function(_$MatrixStateImpl) then,
  ) = __$$MatrixStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int size,
    List<List<double>> matrixA,
    List<List<double>> matrixB,
    String activeMatrix,
    int activeRow,
    int activeCol,
    String cellInputBuffer,
    List<List<double>>? resultMatrix,
    double? resultScalar,
    String? errorMessage,
  });
}

/// @nodoc
class __$$MatrixStateImplCopyWithImpl<$Res>
    extends _$MatrixStateCopyWithImpl<$Res, _$MatrixStateImpl>
    implements _$$MatrixStateImplCopyWith<$Res> {
  __$$MatrixStateImplCopyWithImpl(
    _$MatrixStateImpl _value,
    $Res Function(_$MatrixStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MatrixState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? size = null,
    Object? matrixA = null,
    Object? matrixB = null,
    Object? activeMatrix = null,
    Object? activeRow = null,
    Object? activeCol = null,
    Object? cellInputBuffer = null,
    Object? resultMatrix = freezed,
    Object? resultScalar = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _$MatrixStateImpl(
        size: null == size
            ? _value.size
            : size // ignore: cast_nullable_to_non_nullable
                  as int,
        matrixA: null == matrixA
            ? _value._matrixA
            : matrixA // ignore: cast_nullable_to_non_nullable
                  as List<List<double>>,
        matrixB: null == matrixB
            ? _value._matrixB
            : matrixB // ignore: cast_nullable_to_non_nullable
                  as List<List<double>>,
        activeMatrix: null == activeMatrix
            ? _value.activeMatrix
            : activeMatrix // ignore: cast_nullable_to_non_nullable
                  as String,
        activeRow: null == activeRow
            ? _value.activeRow
            : activeRow // ignore: cast_nullable_to_non_nullable
                  as int,
        activeCol: null == activeCol
            ? _value.activeCol
            : activeCol // ignore: cast_nullable_to_non_nullable
                  as int,
        cellInputBuffer: null == cellInputBuffer
            ? _value.cellInputBuffer
            : cellInputBuffer // ignore: cast_nullable_to_non_nullable
                  as String,
        resultMatrix: freezed == resultMatrix
            ? _value._resultMatrix
            : resultMatrix // ignore: cast_nullable_to_non_nullable
                  as List<List<double>>?,
        resultScalar: freezed == resultScalar
            ? _value.resultScalar
            : resultScalar // ignore: cast_nullable_to_non_nullable
                  as double?,
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$MatrixStateImpl implements _MatrixState {
  const _$MatrixStateImpl({
    this.size = 2,
    final List<List<double>> matrixA = const [
      [0.0, 0.0],
      [0.0, 0.0],
    ],
    final List<List<double>> matrixB = const [
      [0.0, 0.0],
      [0.0, 0.0],
    ],
    this.activeMatrix = 'A',
    this.activeRow = 0,
    this.activeCol = 0,
    this.cellInputBuffer = '',
    final List<List<double>>? resultMatrix,
    this.resultScalar,
    this.errorMessage,
  }) : _matrixA = matrixA,
       _matrixB = matrixB,
       _resultMatrix = resultMatrix;

  @override
  @JsonKey()
  final int size;
  // Matris boyutu (2x2 veya 3x3)
  final List<List<double>> _matrixA;
  // Matris boyutu (2x2 veya 3x3)
  @override
  @JsonKey()
  List<List<double>> get matrixA {
    if (_matrixA is EqualUnmodifiableListView) return _matrixA;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_matrixA);
  }

  // Matris A verileri
  final List<List<double>> _matrixB;
  // Matris A verileri
  @override
  @JsonKey()
  List<List<double>> get matrixB {
    if (_matrixB is EqualUnmodifiableListView) return _matrixB;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_matrixB);
  }

  // Matris B verileri
  @override
  @JsonKey()
  final String activeMatrix;
  // Şu an odaklanılan matris ('A' veya 'B')
  @override
  @JsonKey()
  final int activeRow;
  // Odaklanılan hücre satırı
  @override
  @JsonKey()
  final int activeCol;
  // Odaklanılan hücre sütunu
  @override
  @JsonKey()
  final String cellInputBuffer;
  // Hücre için giriş arabelleği (String olarak)
  final List<List<double>>? _resultMatrix;
  // Hücre için giriş arabelleği (String olarak)
  @override
  List<List<double>>? get resultMatrix {
    final value = _resultMatrix;
    if (value == null) return null;
    if (_resultMatrix is EqualUnmodifiableListView) return _resultMatrix;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  // Sonuç matrisi (varsa)
  @override
  final double? resultScalar;
  // Skaler sonuç değeri (örn: determinant için)
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'MatrixState(size: $size, matrixA: $matrixA, matrixB: $matrixB, activeMatrix: $activeMatrix, activeRow: $activeRow, activeCol: $activeCol, cellInputBuffer: $cellInputBuffer, resultMatrix: $resultMatrix, resultScalar: $resultScalar, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MatrixStateImpl &&
            (identical(other.size, size) || other.size == size) &&
            const DeepCollectionEquality().equals(other._matrixA, _matrixA) &&
            const DeepCollectionEquality().equals(other._matrixB, _matrixB) &&
            (identical(other.activeMatrix, activeMatrix) ||
                other.activeMatrix == activeMatrix) &&
            (identical(other.activeRow, activeRow) ||
                other.activeRow == activeRow) &&
            (identical(other.activeCol, activeCol) ||
                other.activeCol == activeCol) &&
            (identical(other.cellInputBuffer, cellInputBuffer) ||
                other.cellInputBuffer == cellInputBuffer) &&
            const DeepCollectionEquality().equals(
              other._resultMatrix,
              _resultMatrix,
            ) &&
            (identical(other.resultScalar, resultScalar) ||
                other.resultScalar == resultScalar) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    size,
    const DeepCollectionEquality().hash(_matrixA),
    const DeepCollectionEquality().hash(_matrixB),
    activeMatrix,
    activeRow,
    activeCol,
    cellInputBuffer,
    const DeepCollectionEquality().hash(_resultMatrix),
    resultScalar,
    errorMessage,
  );

  /// Create a copy of MatrixState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MatrixStateImplCopyWith<_$MatrixStateImpl> get copyWith =>
      __$$MatrixStateImplCopyWithImpl<_$MatrixStateImpl>(this, _$identity);
}

abstract class _MatrixState implements MatrixState {
  const factory _MatrixState({
    final int size,
    final List<List<double>> matrixA,
    final List<List<double>> matrixB,
    final String activeMatrix,
    final int activeRow,
    final int activeCol,
    final String cellInputBuffer,
    final List<List<double>>? resultMatrix,
    final double? resultScalar,
    final String? errorMessage,
  }) = _$MatrixStateImpl;

  @override
  int get size; // Matris boyutu (2x2 veya 3x3)
  @override
  List<List<double>> get matrixA; // Matris A verileri
  @override
  List<List<double>> get matrixB; // Matris B verileri
  @override
  String get activeMatrix; // Şu an odaklanılan matris ('A' veya 'B')
  @override
  int get activeRow; // Odaklanılan hücre satırı
  @override
  int get activeCol; // Odaklanılan hücre sütunu
  @override
  String get cellInputBuffer; // Hücre için giriş arabelleği (String olarak)
  @override
  List<List<double>>? get resultMatrix; // Sonuç matrisi (varsa)
  @override
  double? get resultScalar; // Skaler sonuç değeri (örn: determinant için)
  @override
  String? get errorMessage;

  /// Create a copy of MatrixState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MatrixStateImplCopyWith<_$MatrixStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
