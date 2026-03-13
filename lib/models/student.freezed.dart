// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

/*
================================================================================
ARCHIVO GENERADO AUTOMÁTICAMENTE POR FREEZED
================================================================================

Este archivo fue generado automáticamente por el paquete Freezed en Flutter.
Freezed permite crear modelos de datos inmutables y seguros, además de
generar automáticamente funcionalidades útiles como:

• Serialización y deserialización JSON
• Comparación de objetos
• Método copyWith()
• hashCode
• toString()

IMPORTANTE:
Este archivo NO debe modificarse manualmente porque cualquier cambio
se perderá cuando se vuelva a ejecutar el generador de código.

El archivo original del modelo se encuentra en:
lib/models/student.dart
================================================================================
*/

part of 'student.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

/*
------------------------------------------------------------------------------
FUNCIÓN IDENTIDAD
------------------------------------------------------------------------------
Devuelve exactamente el mismo valor recibido. Es utilizada internamente
por Freezed para manejar operaciones genéricas durante la generación
del código.
*/
T _$identity<T>(T value) => value;

/*
------------------------------------------------------------------------------
ERROR DE CONSTRUCTOR PRIVADO
------------------------------------------------------------------------------
Este error se lanza si alguien intenta utilizar el constructor privado
de la clase generado por Freezed. Dichos constructores son únicamente
para uso interno del generador de código.
*/
final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. '
    'This constructor is only meant to be used by freezed and you are not '
    'supposed to need it nor use it.\nPlease check the documentation here for more information: '
    'https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/*
------------------------------------------------------------------------------
FUNCIÓN QUE CREA UN OBJETO STUDENT DESDE JSON
------------------------------------------------------------------------------
Convierte un Map<String, dynamic> en un objeto Student. Esto es útil
cuando los datos provienen de una API, base de datos o almacenamiento local.
*/
Student _$StudentFromJson(Map<String, dynamic> json) {
  return _Student.fromJson(json);
}

/// @nodoc
/*
------------------------------------------------------------------------------
MIXIN DEL MODELO STUDENT
------------------------------------------------------------------------------
Define la estructura del modelo Student y los atributos que debe contener.
Estos atributos representan la información básica de cada estudiante.
*/
mixin _$Student {
  String get id => throw _privateConstructorUsedError;
  String get fullName => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  int get cycle => throw _privateConstructorUsedError;
  String? get photoUrl => throw _privateConstructorUsedError;

  /*
  Método que convierte el objeto Student en formato JSON.
  */
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /*
  Método copyWith que permite crear una copia del objeto Student
  modificando solamente algunos atributos.
  */
  @JsonKey(ignore: true)
  $StudentCopyWith<Student> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
/*
------------------------------------------------------------------------------
INTERFAZ PARA EL MÉTODO copyWith
------------------------------------------------------------------------------
Permite especificar qué campos pueden modificarse al copiar un objeto.
*/
abstract class $StudentCopyWith<$Res> {
  factory $StudentCopyWith(Student value, $Res Function(Student) then) =
      _$StudentCopyWithImpl<$Res, Student>;
  @useResult
  $Res call(
      {String id,
      String fullName,
      String email,
      int cycle,
      String? photoUrl});
}

/// @nodoc
/*
------------------------------------------------------------------------------
IMPLEMENTACIÓN DE copyWith
------------------------------------------------------------------------------
Clase generada automáticamente que permite clonar el objeto Student
cambiando únicamente los campos deseados.
*/
class _$StudentCopyWithImpl<$Res, $Val extends Student>
    implements $StudentCopyWith<$Res> {
  _$StudentCopyWithImpl(this._value, this._then);

  final $Val _value;
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fullName = null,
    Object? email = null,
    Object? cycle = null,
    Object? photoUrl = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id ? _value.id : id as String,
      fullName: null == fullName ? _value.fullName : fullName as String,
      email: null == email ? _value.email : email as String,
      cycle: null == cycle ? _value.cycle : cycle as int,
      photoUrl: freezed == photoUrl
          ? _value.photoUrl
          : photoUrl as String?,
    ) as $Val);
  }
}

/// @nodoc
/*
------------------------------------------------------------------------------
INTERFAZ DE copyWith PARA LA IMPLEMENTACIÓN
------------------------------------------------------------------------------
Define la versión específica del método copyWith para la clase generada.
*/
abstract class _$$StudentImplCopyWith<$Res>
    implements $StudentCopyWith<$Res> {
  factory _$$StudentImplCopyWith(
          _$StudentImpl value, $Res Function(_$StudentImpl) then) =
      __$$StudentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String fullName,
      String email,
      int cycle,
      String? photoUrl});
}

/// @nodoc
class __$$StudentImplCopyWithImpl<$Res>
    extends _$StudentCopyWithImpl<$Res, _$StudentImpl>
    implements _$$StudentImplCopyWith<$Res> {
  __$$StudentImplCopyWithImpl(
      _$StudentImpl _value, $Res Function(_$StudentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fullName = null,
    Object? email = null,
    Object? cycle = null,
    Object? photoUrl = freezed,
  }) {
    return _then(_$StudentImpl(
      id: null == id ? _value.id : id as String,
      fullName: null == fullName ? _value.fullName : fullName as String,
      email: null == email ? _value.email : email as String,
      cycle: null == cycle ? _value.cycle : cycle as int,
      photoUrl: freezed == photoUrl ? _value.photoUrl : photoUrl as String?,
    ));
  }
}

/// @nodoc
/*
------------------------------------------------------------------------------
CLASE IMPLEMENTACIÓN DEL MODELO STUDENT
------------------------------------------------------------------------------
Contiene la implementación concreta del modelo de datos del estudiante.
Incluye los atributos principales y las funciones automáticas generadas.
*/
@JsonSerializable()
class _$StudentImpl implements _Student {
  const _$StudentImpl(
      {required this.id,
      required this.fullName,
      required this.email,
      required this.cycle,
      this.photoUrl});

  /*
  Permite crear un objeto Student a partir de datos JSON.
  */
  factory _$StudentImpl.fromJson(Map<String, dynamic> json) =>
      _$$StudentImplFromJson(json);

  /*
  Atributos del estudiante
  */
  @override
  final String id;
  @override
  final String fullName;
  @override
  final String email;
  @override
  final int cycle;
  @override
  final String? photoUrl;

  /*
  Representación en texto del objeto.
  */
  @override
  String toString() {
    return 'Student(id: $id, fullName: $fullName, email: $email, cycle: $cycle, photoUrl: $photoUrl)';
  }

  /*
  Comparación entre objetos Student.
  */
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StudentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.cycle, cycle) || other.cycle == cycle) &&
            (identical(other.photoUrl, photoUrl) ||
                other.photoUrl == photoUrl));
  }

  /*
  hashCode utilizado para colecciones como Set o Map.
  */
  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, fullName, email, cycle, photoUrl);

  /*
  Método copyWith para clonar el objeto.
  */
  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StudentImplCopyWith<_$StudentImpl> get copyWith =>
      __$$StudentImplCopyWithImpl<_$StudentImpl>(this, _$identity);

  /*
  Conversión del objeto a JSON.
  */
  @override
  Map<String, dynamic> toJson() {
    return _$$StudentImplToJson(this);
  }
}

/*
------------------------------------------------------------------------------
INTERFAZ PRINCIPAL DEL MODELO STUDENT
------------------------------------------------------------------------------
Define el contrato que deben cumplir los objetos de tipo Student.
*/
abstract class _Student implements Student {
  const factory _Student(
      {required final String id,
      required final String fullName,
      required final String email,
      required final int cycle,
      final String? photoUrl}) = _$StudentImpl;

  factory _Student.fromJson(Map<String, dynamic> json) =
      _$StudentImpl.fromJson;

  @override
  String get id;
  @override
  String get fullName;
  @override
  String get email;
  @override
  int get cycle;
  @override
  String? get photoUrl;
  @override
  @JsonKey(ignore: true)
  _$$StudentImplCopyWith<_$StudentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}