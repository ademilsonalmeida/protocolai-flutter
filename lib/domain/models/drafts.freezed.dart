// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'drafts.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ComplaintDraft {

 String get companyName; CompanySector get sector; ComplaintCategory get category; String get subject; String get description; DateTime get registeredAt;
/// Create a copy of ComplaintDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComplaintDraftCopyWith<ComplaintDraft> get copyWith => _$ComplaintDraftCopyWithImpl<ComplaintDraft>(this as ComplaintDraft, _$identity);

  /// Serializes this ComplaintDraft to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ComplaintDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComplaintDraft&&(identical(other.companyName, _this.companyName) || other.companyName == _this.companyName)&&(identical(other.sector, _this.sector) || other.sector == _this.sector)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.registeredAt, _this.registeredAt) || other.registeredAt == _this.registeredAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ComplaintDraft;
  return Object.hash(runtimeType,_this.companyName,_this.sector,_this.category,_this.subject,_this.description,_this.registeredAt);
}

@override
String toString() {
  final _this = this as ComplaintDraft;
  return 'ComplaintDraft(companyName: ${_this.companyName}, sector: ${_this.sector}, category: ${_this.category}, subject: ${_this.subject}, description: ${_this.description}, registeredAt: ${_this.registeredAt})';
}


}

/// @nodoc
abstract mixin class $ComplaintDraftCopyWith<$Res>  {
  factory $ComplaintDraftCopyWith(ComplaintDraft value, $Res Function(ComplaintDraft) _then) = _$ComplaintDraftCopyWithImpl;
@useResult
$Res call({
 String companyName, CompanySector sector, ComplaintCategory category, String subject, String description, DateTime registeredAt
});




}
/// @nodoc
class _$ComplaintDraftCopyWithImpl<$Res>
    implements $ComplaintDraftCopyWith<$Res> {
  _$ComplaintDraftCopyWithImpl(this._self, this._then);

  final ComplaintDraft _self;
  final $Res Function(ComplaintDraft) _then;

/// Create a copy of ComplaintDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? companyName = null,Object? sector = null,Object? category = null,Object? subject = null,Object? description = null,Object? registeredAt = null,}) {
  return _then(ComplaintDraft(
companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,sector: null == sector ? _self.sector : sector // ignore: cast_nullable_to_non_nullable
as CompanySector,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as ComplaintCategory,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,registeredAt: null == registeredAt ? _self.registeredAt : registeredAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ComplaintDraft].
extension ComplaintDraftPatterns on ComplaintDraft {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComplaintDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComplaintDraft() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComplaintDraft value)  $default,){
final _that = this;
switch (_that) {
case _ComplaintDraft():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComplaintDraft value)?  $default,){
final _that = this;
switch (_that) {
case _ComplaintDraft() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String companyName,  CompanySector sector,  ComplaintCategory category,  String subject,  String description,  DateTime registeredAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ComplaintDraft() when $default != null:
return $default(_that.companyName,_that.sector,_that.category,_that.subject,_that.description,_that.registeredAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String companyName,  CompanySector sector,  ComplaintCategory category,  String subject,  String description,  DateTime registeredAt)  $default,) {final _that = this;
switch (_that) {
case _ComplaintDraft():
return $default(_that.companyName,_that.sector,_that.category,_that.subject,_that.description,_that.registeredAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String companyName,  CompanySector sector,  ComplaintCategory category,  String subject,  String description,  DateTime registeredAt)?  $default,) {final _that = this;
switch (_that) {
case _ComplaintDraft() when $default != null:
return $default(_that.companyName,_that.sector,_that.category,_that.subject,_that.description,_that.registeredAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@ApiDateConverter()
class _ComplaintDraft implements ComplaintDraft {
  const _ComplaintDraft({required this.companyName, required this.sector, required this.category, required this.subject, required this.description, required this.registeredAt});
  factory _ComplaintDraft.fromJson(Map<String, dynamic> json) => _$ComplaintDraftFromJson(json);

@override final  String companyName;
@override final  CompanySector sector;
@override final  ComplaintCategory category;
@override final  String subject;
@override final  String description;
@override final  DateTime registeredAt;

/// Create a copy of ComplaintDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComplaintDraftCopyWith<_ComplaintDraft> get copyWith => __$ComplaintDraftCopyWithImpl<_ComplaintDraft>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ComplaintDraftToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComplaintDraft&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.sector, sector) || other.sector == sector)&&(identical(other.category, category) || other.category == category)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.description, description) || other.description == description)&&(identical(other.registeredAt, registeredAt) || other.registeredAt == registeredAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,companyName,sector,category,subject,description,registeredAt);
}

@override
String toString() {
    return 'ComplaintDraft(companyName: $companyName, sector: $sector, category: $category, subject: $subject, description: $description, registeredAt: $registeredAt)';
}


}

/// @nodoc
abstract mixin class _$ComplaintDraftCopyWith<$Res> implements $ComplaintDraftCopyWith<$Res> {
  factory _$ComplaintDraftCopyWith(_ComplaintDraft value, $Res Function(_ComplaintDraft) _then) = __$ComplaintDraftCopyWithImpl;
@override @useResult
$Res call({
 String companyName, CompanySector sector, ComplaintCategory category, String subject, String description, DateTime registeredAt
});




}
/// @nodoc
class __$ComplaintDraftCopyWithImpl<$Res>
    implements _$ComplaintDraftCopyWith<$Res> {
  __$ComplaintDraftCopyWithImpl(this._self, this._then);

  final _ComplaintDraft _self;
  final $Res Function(_ComplaintDraft) _then;

/// Create a copy of ComplaintDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? companyName = null,Object? sector = null,Object? category = null,Object? subject = null,Object? description = null,Object? registeredAt = null,}) {
  return _then(_ComplaintDraft(
companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,sector: null == sector ? _self.sector : sector // ignore: cast_nullable_to_non_nullable
as CompanySector,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as ComplaintCategory,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,registeredAt: null == registeredAt ? _self.registeredAt : registeredAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$ContactDraft {

 ContactChannel get channel; DateTime get occurredAt; String? get protocolNumber; String? get attendantName; String? get notes;
/// Create a copy of ContactDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactDraftCopyWith<ContactDraft> get copyWith => _$ContactDraftCopyWithImpl<ContactDraft>(this as ContactDraft, _$identity);

  /// Serializes this ContactDraft to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ContactDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactDraft&&(identical(other.channel, _this.channel) || other.channel == _this.channel)&&(identical(other.occurredAt, _this.occurredAt) || other.occurredAt == _this.occurredAt)&&(identical(other.protocolNumber, _this.protocolNumber) || other.protocolNumber == _this.protocolNumber)&&(identical(other.attendantName, _this.attendantName) || other.attendantName == _this.attendantName)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ContactDraft;
  return Object.hash(runtimeType,_this.channel,_this.occurredAt,_this.protocolNumber,_this.attendantName,_this.notes);
}

@override
String toString() {
  final _this = this as ContactDraft;
  return 'ContactDraft(channel: ${_this.channel}, occurredAt: ${_this.occurredAt}, protocolNumber: ${_this.protocolNumber}, attendantName: ${_this.attendantName}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $ContactDraftCopyWith<$Res>  {
  factory $ContactDraftCopyWith(ContactDraft value, $Res Function(ContactDraft) _then) = _$ContactDraftCopyWithImpl;
@useResult
$Res call({
 ContactChannel channel, DateTime occurredAt, String? protocolNumber, String? attendantName, String? notes
});




}
/// @nodoc
class _$ContactDraftCopyWithImpl<$Res>
    implements $ContactDraftCopyWith<$Res> {
  _$ContactDraftCopyWithImpl(this._self, this._then);

  final ContactDraft _self;
  final $Res Function(ContactDraft) _then;

/// Create a copy of ContactDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? channel = null,Object? occurredAt = null,Object? protocolNumber = freezed,Object? attendantName = freezed,Object? notes = freezed,}) {
  return _then(ContactDraft(
channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as ContactChannel,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,protocolNumber: freezed == protocolNumber ? _self.protocolNumber : protocolNumber // ignore: cast_nullable_to_non_nullable
as String?,attendantName: freezed == attendantName ? _self.attendantName : attendantName // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactDraft].
extension ContactDraftPatterns on ContactDraft {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactDraft() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactDraft value)  $default,){
final _that = this;
switch (_that) {
case _ContactDraft():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactDraft value)?  $default,){
final _that = this;
switch (_that) {
case _ContactDraft() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ContactChannel channel,  DateTime occurredAt,  String? protocolNumber,  String? attendantName,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactDraft() when $default != null:
return $default(_that.channel,_that.occurredAt,_that.protocolNumber,_that.attendantName,_that.notes);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ContactChannel channel,  DateTime occurredAt,  String? protocolNumber,  String? attendantName,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _ContactDraft():
return $default(_that.channel,_that.occurredAt,_that.protocolNumber,_that.attendantName,_that.notes);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ContactChannel channel,  DateTime occurredAt,  String? protocolNumber,  String? attendantName,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _ContactDraft() when $default != null:
return $default(_that.channel,_that.occurredAt,_that.protocolNumber,_that.attendantName,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@ApiDateConverter()
class _ContactDraft implements ContactDraft {
  const _ContactDraft({required this.channel, required this.occurredAt, this.protocolNumber, this.attendantName, this.notes});
  factory _ContactDraft.fromJson(Map<String, dynamic> json) => _$ContactDraftFromJson(json);

@override final  ContactChannel channel;
@override final  DateTime occurredAt;
@override final  String? protocolNumber;
@override final  String? attendantName;
@override final  String? notes;

/// Create a copy of ContactDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactDraftCopyWith<_ContactDraft> get copyWith => __$ContactDraftCopyWithImpl<_ContactDraft>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContactDraftToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactDraft&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.protocolNumber, protocolNumber) || other.protocolNumber == protocolNumber)&&(identical(other.attendantName, attendantName) || other.attendantName == attendantName)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,channel,occurredAt,protocolNumber,attendantName,notes);
}

@override
String toString() {
    return 'ContactDraft(channel: $channel, occurredAt: $occurredAt, protocolNumber: $protocolNumber, attendantName: $attendantName, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$ContactDraftCopyWith<$Res> implements $ContactDraftCopyWith<$Res> {
  factory _$ContactDraftCopyWith(_ContactDraft value, $Res Function(_ContactDraft) _then) = __$ContactDraftCopyWithImpl;
@override @useResult
$Res call({
 ContactChannel channel, DateTime occurredAt, String? protocolNumber, String? attendantName, String? notes
});




}
/// @nodoc
class __$ContactDraftCopyWithImpl<$Res>
    implements _$ContactDraftCopyWith<$Res> {
  __$ContactDraftCopyWithImpl(this._self, this._then);

  final _ContactDraft _self;
  final $Res Function(_ContactDraft) _then;

/// Create a copy of ContactDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? channel = null,Object? occurredAt = null,Object? protocolNumber = freezed,Object? attendantName = freezed,Object? notes = freezed,}) {
  return _then(_ContactDraft(
channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as ContactChannel,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,protocolNumber: freezed == protocolNumber ? _self.protocolNumber : protocolNumber // ignore: cast_nullable_to_non_nullable
as String?,attendantName: freezed == attendantName ? _self.attendantName : attendantName // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PrintReading {

 String? get companyName; String? get protocolNumber; DateTime? get occurredAt; ContactChannel? get channel; String? get summary;
/// Create a copy of PrintReading
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrintReadingCopyWith<PrintReading> get copyWith => _$PrintReadingCopyWithImpl<PrintReading>(this as PrintReading, _$identity);

  /// Serializes this PrintReading to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PrintReading;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrintReading&&(identical(other.companyName, _this.companyName) || other.companyName == _this.companyName)&&(identical(other.protocolNumber, _this.protocolNumber) || other.protocolNumber == _this.protocolNumber)&&(identical(other.occurredAt, _this.occurredAt) || other.occurredAt == _this.occurredAt)&&(identical(other.channel, _this.channel) || other.channel == _this.channel)&&(identical(other.summary, _this.summary) || other.summary == _this.summary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PrintReading;
  return Object.hash(runtimeType,_this.companyName,_this.protocolNumber,_this.occurredAt,_this.channel,_this.summary);
}

@override
String toString() {
  final _this = this as PrintReading;
  return 'PrintReading(companyName: ${_this.companyName}, protocolNumber: ${_this.protocolNumber}, occurredAt: ${_this.occurredAt}, channel: ${_this.channel}, summary: ${_this.summary})';
}


}

/// @nodoc
abstract mixin class $PrintReadingCopyWith<$Res>  {
  factory $PrintReadingCopyWith(PrintReading value, $Res Function(PrintReading) _then) = _$PrintReadingCopyWithImpl;
@useResult
$Res call({
 String? companyName, String? protocolNumber, DateTime? occurredAt, ContactChannel? channel, String? summary
});




}
/// @nodoc
class _$PrintReadingCopyWithImpl<$Res>
    implements $PrintReadingCopyWith<$Res> {
  _$PrintReadingCopyWithImpl(this._self, this._then);

  final PrintReading _self;
  final $Res Function(PrintReading) _then;

/// Create a copy of PrintReading
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? companyName = freezed,Object? protocolNumber = freezed,Object? occurredAt = freezed,Object? channel = freezed,Object? summary = freezed,}) {
  return _then(PrintReading(
companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,protocolNumber: freezed == protocolNumber ? _self.protocolNumber : protocolNumber // ignore: cast_nullable_to_non_nullable
as String?,occurredAt: freezed == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,channel: freezed == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as ContactChannel?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PrintReading].
extension PrintReadingPatterns on PrintReading {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrintReading value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrintReading() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrintReading value)  $default,){
final _that = this;
switch (_that) {
case _PrintReading():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrintReading value)?  $default,){
final _that = this;
switch (_that) {
case _PrintReading() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? companyName,  String? protocolNumber,  DateTime? occurredAt,  ContactChannel? channel,  String? summary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrintReading() when $default != null:
return $default(_that.companyName,_that.protocolNumber,_that.occurredAt,_that.channel,_that.summary);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? companyName,  String? protocolNumber,  DateTime? occurredAt,  ContactChannel? channel,  String? summary)  $default,) {final _that = this;
switch (_that) {
case _PrintReading():
return $default(_that.companyName,_that.protocolNumber,_that.occurredAt,_that.channel,_that.summary);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? companyName,  String? protocolNumber,  DateTime? occurredAt,  ContactChannel? channel,  String? summary)?  $default,) {final _that = this;
switch (_that) {
case _PrintReading() when $default != null:
return $default(_that.companyName,_that.protocolNumber,_that.occurredAt,_that.channel,_that.summary);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@ApiDateConverter()
class _PrintReading implements PrintReading {
  const _PrintReading({required this.companyName, required this.protocolNumber, required this.occurredAt, required this.channel, required this.summary});
  factory _PrintReading.fromJson(Map<String, dynamic> json) => _$PrintReadingFromJson(json);

@override final  String? companyName;
@override final  String? protocolNumber;
@override final  DateTime? occurredAt;
@override final  ContactChannel? channel;
@override final  String? summary;

/// Create a copy of PrintReading
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrintReadingCopyWith<_PrintReading> get copyWith => __$PrintReadingCopyWithImpl<_PrintReading>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrintReadingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrintReading&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.protocolNumber, protocolNumber) || other.protocolNumber == protocolNumber)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.summary, summary) || other.summary == summary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,companyName,protocolNumber,occurredAt,channel,summary);
}

@override
String toString() {
    return 'PrintReading(companyName: $companyName, protocolNumber: $protocolNumber, occurredAt: $occurredAt, channel: $channel, summary: $summary)';
}


}

/// @nodoc
abstract mixin class _$PrintReadingCopyWith<$Res> implements $PrintReadingCopyWith<$Res> {
  factory _$PrintReadingCopyWith(_PrintReading value, $Res Function(_PrintReading) _then) = __$PrintReadingCopyWithImpl;
@override @useResult
$Res call({
 String? companyName, String? protocolNumber, DateTime? occurredAt, ContactChannel? channel, String? summary
});




}
/// @nodoc
class __$PrintReadingCopyWithImpl<$Res>
    implements _$PrintReadingCopyWith<$Res> {
  __$PrintReadingCopyWithImpl(this._self, this._then);

  final _PrintReading _self;
  final $Res Function(_PrintReading) _then;

/// Create a copy of PrintReading
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? companyName = freezed,Object? protocolNumber = freezed,Object? occurredAt = freezed,Object? channel = freezed,Object? summary = freezed,}) {
  return _then(_PrintReading(
companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,protocolNumber: freezed == protocolNumber ? _self.protocolNumber : protocolNumber // ignore: cast_nullable_to_non_nullable
as String?,occurredAt: freezed == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,channel: freezed == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as ContactChannel?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
