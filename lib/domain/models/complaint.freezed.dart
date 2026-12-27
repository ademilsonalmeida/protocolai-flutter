// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complaint.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Deadline {

 DeadlineKind get kind; String get legalBasis; DateTime get startsAt; DateTime get dueAt; DeadlineStatus get status; String? get contactId;
/// Create a copy of Deadline
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeadlineCopyWith<Deadline> get copyWith => _$DeadlineCopyWithImpl<Deadline>(this as Deadline, _$identity);

  /// Serializes this Deadline to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Deadline;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Deadline&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.legalBasis, _this.legalBasis) || other.legalBasis == _this.legalBasis)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.dueAt, _this.dueAt) || other.dueAt == _this.dueAt)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.contactId, _this.contactId) || other.contactId == _this.contactId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Deadline;
  return Object.hash(runtimeType,_this.kind,_this.legalBasis,_this.startsAt,_this.dueAt,_this.status,_this.contactId);
}

@override
String toString() {
  final _this = this as Deadline;
  return 'Deadline(kind: ${_this.kind}, legalBasis: ${_this.legalBasis}, startsAt: ${_this.startsAt}, dueAt: ${_this.dueAt}, status: ${_this.status}, contactId: ${_this.contactId})';
}


}

/// @nodoc
abstract mixin class $DeadlineCopyWith<$Res>  {
  factory $DeadlineCopyWith(Deadline value, $Res Function(Deadline) _then) = _$DeadlineCopyWithImpl;
@useResult
$Res call({
 DeadlineKind kind, String legalBasis, DateTime startsAt, DateTime dueAt, DeadlineStatus status, String? contactId
});




}
/// @nodoc
class _$DeadlineCopyWithImpl<$Res>
    implements $DeadlineCopyWith<$Res> {
  _$DeadlineCopyWithImpl(this._self, this._then);

  final Deadline _self;
  final $Res Function(Deadline) _then;

/// Create a copy of Deadline
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? legalBasis = null,Object? startsAt = null,Object? dueAt = null,Object? status = null,Object? contactId = freezed,}) {
  return _then(Deadline(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as DeadlineKind,legalBasis: null == legalBasis ? _self.legalBasis : legalBasis // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,dueAt: null == dueAt ? _self.dueAt : dueAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DeadlineStatus,contactId: freezed == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Deadline].
extension DeadlinePatterns on Deadline {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Deadline value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Deadline() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Deadline value)  $default,){
final _that = this;
switch (_that) {
case _Deadline():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Deadline value)?  $default,){
final _that = this;
switch (_that) {
case _Deadline() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DeadlineKind kind,  String legalBasis,  DateTime startsAt,  DateTime dueAt,  DeadlineStatus status,  String? contactId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Deadline() when $default != null:
return $default(_that.kind,_that.legalBasis,_that.startsAt,_that.dueAt,_that.status,_that.contactId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DeadlineKind kind,  String legalBasis,  DateTime startsAt,  DateTime dueAt,  DeadlineStatus status,  String? contactId)  $default,) {final _that = this;
switch (_that) {
case _Deadline():
return $default(_that.kind,_that.legalBasis,_that.startsAt,_that.dueAt,_that.status,_that.contactId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DeadlineKind kind,  String legalBasis,  DateTime startsAt,  DateTime dueAt,  DeadlineStatus status,  String? contactId)?  $default,) {final _that = this;
switch (_that) {
case _Deadline() when $default != null:
return $default(_that.kind,_that.legalBasis,_that.startsAt,_that.dueAt,_that.status,_that.contactId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@ApiDateConverter()
class _Deadline implements Deadline {
  const _Deadline({required this.kind, required this.legalBasis, required this.startsAt, required this.dueAt, required this.status, required this.contactId});
  factory _Deadline.fromJson(Map<String, dynamic> json) => _$DeadlineFromJson(json);

@override final  DeadlineKind kind;
@override final  String legalBasis;
@override final  DateTime startsAt;
@override final  DateTime dueAt;
@override final  DeadlineStatus status;
@override final  String? contactId;

/// Create a copy of Deadline
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeadlineCopyWith<_Deadline> get copyWith => __$DeadlineCopyWithImpl<_Deadline>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeadlineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Deadline&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.legalBasis, legalBasis) || other.legalBasis == legalBasis)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.dueAt, dueAt) || other.dueAt == dueAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.contactId, contactId) || other.contactId == contactId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,legalBasis,startsAt,dueAt,status,contactId);
}

@override
String toString() {
    return 'Deadline(kind: $kind, legalBasis: $legalBasis, startsAt: $startsAt, dueAt: $dueAt, status: $status, contactId: $contactId)';
}


}

/// @nodoc
abstract mixin class _$DeadlineCopyWith<$Res> implements $DeadlineCopyWith<$Res> {
  factory _$DeadlineCopyWith(_Deadline value, $Res Function(_Deadline) _then) = __$DeadlineCopyWithImpl;
@override @useResult
$Res call({
 DeadlineKind kind, String legalBasis, DateTime startsAt, DateTime dueAt, DeadlineStatus status, String? contactId
});




}
/// @nodoc
class __$DeadlineCopyWithImpl<$Res>
    implements _$DeadlineCopyWith<$Res> {
  __$DeadlineCopyWithImpl(this._self, this._then);

  final _Deadline _self;
  final $Res Function(_Deadline) _then;

/// Create a copy of Deadline
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? legalBasis = null,Object? startsAt = null,Object? dueAt = null,Object? status = null,Object? contactId = freezed,}) {
  return _then(_Deadline(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as DeadlineKind,legalBasis: null == legalBasis ? _self.legalBasis : legalBasis // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,dueAt: null == dueAt ? _self.dueAt : dueAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DeadlineStatus,contactId: freezed == contactId ? _self.contactId : contactId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Contact {

 String get id; ContactChannel get channel; DateTime get occurredAt; String? get protocolNumber; String? get attendantName; String? get notes; DateTime? get recordingRequestedAt;
/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactCopyWith<Contact> get copyWith => _$ContactCopyWithImpl<Contact>(this as Contact, _$identity);

  /// Serializes this Contact to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Contact;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Contact&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.channel, _this.channel) || other.channel == _this.channel)&&(identical(other.occurredAt, _this.occurredAt) || other.occurredAt == _this.occurredAt)&&(identical(other.protocolNumber, _this.protocolNumber) || other.protocolNumber == _this.protocolNumber)&&(identical(other.attendantName, _this.attendantName) || other.attendantName == _this.attendantName)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.recordingRequestedAt, _this.recordingRequestedAt) || other.recordingRequestedAt == _this.recordingRequestedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Contact;
  return Object.hash(runtimeType,_this.id,_this.channel,_this.occurredAt,_this.protocolNumber,_this.attendantName,_this.notes,_this.recordingRequestedAt);
}

@override
String toString() {
  final _this = this as Contact;
  return 'Contact(id: ${_this.id}, channel: ${_this.channel}, occurredAt: ${_this.occurredAt}, protocolNumber: ${_this.protocolNumber}, attendantName: ${_this.attendantName}, notes: ${_this.notes}, recordingRequestedAt: ${_this.recordingRequestedAt})';
}


}

/// @nodoc
abstract mixin class $ContactCopyWith<$Res>  {
  factory $ContactCopyWith(Contact value, $Res Function(Contact) _then) = _$ContactCopyWithImpl;
@useResult
$Res call({
 String id, ContactChannel channel, DateTime occurredAt, String? protocolNumber, String? attendantName, String? notes, DateTime? recordingRequestedAt
});




}
/// @nodoc
class _$ContactCopyWithImpl<$Res>
    implements $ContactCopyWith<$Res> {
  _$ContactCopyWithImpl(this._self, this._then);

  final Contact _self;
  final $Res Function(Contact) _then;

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? channel = null,Object? occurredAt = null,Object? protocolNumber = freezed,Object? attendantName = freezed,Object? notes = freezed,Object? recordingRequestedAt = freezed,}) {
  return _then(Contact(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as ContactChannel,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,protocolNumber: freezed == protocolNumber ? _self.protocolNumber : protocolNumber // ignore: cast_nullable_to_non_nullable
as String?,attendantName: freezed == attendantName ? _self.attendantName : attendantName // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,recordingRequestedAt: freezed == recordingRequestedAt ? _self.recordingRequestedAt : recordingRequestedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Contact].
extension ContactPatterns on Contact {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Contact value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Contact() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Contact value)  $default,){
final _that = this;
switch (_that) {
case _Contact():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Contact value)?  $default,){
final _that = this;
switch (_that) {
case _Contact() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  ContactChannel channel,  DateTime occurredAt,  String? protocolNumber,  String? attendantName,  String? notes,  DateTime? recordingRequestedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Contact() when $default != null:
return $default(_that.id,_that.channel,_that.occurredAt,_that.protocolNumber,_that.attendantName,_that.notes,_that.recordingRequestedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  ContactChannel channel,  DateTime occurredAt,  String? protocolNumber,  String? attendantName,  String? notes,  DateTime? recordingRequestedAt)  $default,) {final _that = this;
switch (_that) {
case _Contact():
return $default(_that.id,_that.channel,_that.occurredAt,_that.protocolNumber,_that.attendantName,_that.notes,_that.recordingRequestedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  ContactChannel channel,  DateTime occurredAt,  String? protocolNumber,  String? attendantName,  String? notes,  DateTime? recordingRequestedAt)?  $default,) {final _that = this;
switch (_that) {
case _Contact() when $default != null:
return $default(_that.id,_that.channel,_that.occurredAt,_that.protocolNumber,_that.attendantName,_that.notes,_that.recordingRequestedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@ApiDateConverter()
class _Contact implements Contact {
  const _Contact({required this.id, required this.channel, required this.occurredAt, required this.protocolNumber, required this.attendantName, required this.notes, required this.recordingRequestedAt});
  factory _Contact.fromJson(Map<String, dynamic> json) => _$ContactFromJson(json);

@override final  String id;
@override final  ContactChannel channel;
@override final  DateTime occurredAt;
@override final  String? protocolNumber;
@override final  String? attendantName;
@override final  String? notes;
@override final  DateTime? recordingRequestedAt;

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactCopyWith<_Contact> get copyWith => __$ContactCopyWithImpl<_Contact>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContactToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Contact&&(identical(other.id, id) || other.id == id)&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.protocolNumber, protocolNumber) || other.protocolNumber == protocolNumber)&&(identical(other.attendantName, attendantName) || other.attendantName == attendantName)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.recordingRequestedAt, recordingRequestedAt) || other.recordingRequestedAt == recordingRequestedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,channel,occurredAt,protocolNumber,attendantName,notes,recordingRequestedAt);
}

@override
String toString() {
    return 'Contact(id: $id, channel: $channel, occurredAt: $occurredAt, protocolNumber: $protocolNumber, attendantName: $attendantName, notes: $notes, recordingRequestedAt: $recordingRequestedAt)';
}


}

/// @nodoc
abstract mixin class _$ContactCopyWith<$Res> implements $ContactCopyWith<$Res> {
  factory _$ContactCopyWith(_Contact value, $Res Function(_Contact) _then) = __$ContactCopyWithImpl;
@override @useResult
$Res call({
 String id, ContactChannel channel, DateTime occurredAt, String? protocolNumber, String? attendantName, String? notes, DateTime? recordingRequestedAt
});




}
/// @nodoc
class __$ContactCopyWithImpl<$Res>
    implements _$ContactCopyWith<$Res> {
  __$ContactCopyWithImpl(this._self, this._then);

  final _Contact _self;
  final $Res Function(_Contact) _then;

/// Create a copy of Contact
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? channel = null,Object? occurredAt = null,Object? protocolNumber = freezed,Object? attendantName = freezed,Object? notes = freezed,Object? recordingRequestedAt = freezed,}) {
  return _then(_Contact(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as ContactChannel,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,protocolNumber: freezed == protocolNumber ? _self.protocolNumber : protocolNumber // ignore: cast_nullable_to_non_nullable
as String?,attendantName: freezed == attendantName ? _self.attendantName : attendantName // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,recordingRequestedAt: freezed == recordingRequestedAt ? _self.recordingRequestedAt : recordingRequestedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$Evidence {

 String get id; String get fileName; int get sizeInBytes; String get sha256; String? get description; DateTime get uploadedAt;
/// Create a copy of Evidence
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvidenceCopyWith<Evidence> get copyWith => _$EvidenceCopyWithImpl<Evidence>(this as Evidence, _$identity);

  /// Serializes this Evidence to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Evidence;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Evidence&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.fileName, _this.fileName) || other.fileName == _this.fileName)&&(identical(other.sizeInBytes, _this.sizeInBytes) || other.sizeInBytes == _this.sizeInBytes)&&(identical(other.sha256, _this.sha256) || other.sha256 == _this.sha256)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.uploadedAt, _this.uploadedAt) || other.uploadedAt == _this.uploadedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Evidence;
  return Object.hash(runtimeType,_this.id,_this.fileName,_this.sizeInBytes,_this.sha256,_this.description,_this.uploadedAt);
}

@override
String toString() {
  final _this = this as Evidence;
  return 'Evidence(id: ${_this.id}, fileName: ${_this.fileName}, sizeInBytes: ${_this.sizeInBytes}, sha256: ${_this.sha256}, description: ${_this.description}, uploadedAt: ${_this.uploadedAt})';
}


}

/// @nodoc
abstract mixin class $EvidenceCopyWith<$Res>  {
  factory $EvidenceCopyWith(Evidence value, $Res Function(Evidence) _then) = _$EvidenceCopyWithImpl;
@useResult
$Res call({
 String id, String fileName, int sizeInBytes, String sha256, String? description, DateTime uploadedAt
});




}
/// @nodoc
class _$EvidenceCopyWithImpl<$Res>
    implements $EvidenceCopyWith<$Res> {
  _$EvidenceCopyWithImpl(this._self, this._then);

  final Evidence _self;
  final $Res Function(Evidence) _then;

/// Create a copy of Evidence
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fileName = null,Object? sizeInBytes = null,Object? sha256 = null,Object? description = freezed,Object? uploadedAt = null,}) {
  return _then(Evidence(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,sizeInBytes: null == sizeInBytes ? _self.sizeInBytes : sizeInBytes // ignore: cast_nullable_to_non_nullable
as int,sha256: null == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,uploadedAt: null == uploadedAt ? _self.uploadedAt : uploadedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Evidence].
extension EvidencePatterns on Evidence {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Evidence value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Evidence() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Evidence value)  $default,){
final _that = this;
switch (_that) {
case _Evidence():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Evidence value)?  $default,){
final _that = this;
switch (_that) {
case _Evidence() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String fileName,  int sizeInBytes,  String sha256,  String? description,  DateTime uploadedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Evidence() when $default != null:
return $default(_that.id,_that.fileName,_that.sizeInBytes,_that.sha256,_that.description,_that.uploadedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String fileName,  int sizeInBytes,  String sha256,  String? description,  DateTime uploadedAt)  $default,) {final _that = this;
switch (_that) {
case _Evidence():
return $default(_that.id,_that.fileName,_that.sizeInBytes,_that.sha256,_that.description,_that.uploadedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String fileName,  int sizeInBytes,  String sha256,  String? description,  DateTime uploadedAt)?  $default,) {final _that = this;
switch (_that) {
case _Evidence() when $default != null:
return $default(_that.id,_that.fileName,_that.sizeInBytes,_that.sha256,_that.description,_that.uploadedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@ApiDateConverter()
class _Evidence implements Evidence {
  const _Evidence({required this.id, required this.fileName, required this.sizeInBytes, required this.sha256, required this.description, required this.uploadedAt});
  factory _Evidence.fromJson(Map<String, dynamic> json) => _$EvidenceFromJson(json);

@override final  String id;
@override final  String fileName;
@override final  int sizeInBytes;
@override final  String sha256;
@override final  String? description;
@override final  DateTime uploadedAt;

/// Create a copy of Evidence
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvidenceCopyWith<_Evidence> get copyWith => __$EvidenceCopyWithImpl<_Evidence>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvidenceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Evidence&&(identical(other.id, id) || other.id == id)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.sizeInBytes, sizeInBytes) || other.sizeInBytes == sizeInBytes)&&(identical(other.sha256, sha256) || other.sha256 == sha256)&&(identical(other.description, description) || other.description == description)&&(identical(other.uploadedAt, uploadedAt) || other.uploadedAt == uploadedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,fileName,sizeInBytes,sha256,description,uploadedAt);
}

@override
String toString() {
    return 'Evidence(id: $id, fileName: $fileName, sizeInBytes: $sizeInBytes, sha256: $sha256, description: $description, uploadedAt: $uploadedAt)';
}


}

/// @nodoc
abstract mixin class _$EvidenceCopyWith<$Res> implements $EvidenceCopyWith<$Res> {
  factory _$EvidenceCopyWith(_Evidence value, $Res Function(_Evidence) _then) = __$EvidenceCopyWithImpl;
@override @useResult
$Res call({
 String id, String fileName, int sizeInBytes, String sha256, String? description, DateTime uploadedAt
});




}
/// @nodoc
class __$EvidenceCopyWithImpl<$Res>
    implements _$EvidenceCopyWith<$Res> {
  __$EvidenceCopyWithImpl(this._self, this._then);

  final _Evidence _self;
  final $Res Function(_Evidence) _then;

/// Create a copy of Evidence
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fileName = null,Object? sizeInBytes = null,Object? sha256 = null,Object? description = freezed,Object? uploadedAt = null,}) {
  return _then(_Evidence(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,sizeInBytes: null == sizeInBytes ? _self.sizeInBytes : sizeInBytes // ignore: cast_nullable_to_non_nullable
as int,sha256: null == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,uploadedAt: null == uploadedAt ? _self.uploadedAt : uploadedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$ComplaintSummary {

 String get id; String get companyName; String get subject; ComplaintStatus get status; DateTime get registeredAt; Deadline? get nextDeadline;
/// Create a copy of ComplaintSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComplaintSummaryCopyWith<ComplaintSummary> get copyWith => _$ComplaintSummaryCopyWithImpl<ComplaintSummary>(this as ComplaintSummary, _$identity);

  /// Serializes this ComplaintSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ComplaintSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComplaintSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.companyName, _this.companyName) || other.companyName == _this.companyName)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.registeredAt, _this.registeredAt) || other.registeredAt == _this.registeredAt)&&(identical(other.nextDeadline, _this.nextDeadline) || other.nextDeadline == _this.nextDeadline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ComplaintSummary;
  return Object.hash(runtimeType,_this.id,_this.companyName,_this.subject,_this.status,_this.registeredAt,_this.nextDeadline);
}

@override
String toString() {
  final _this = this as ComplaintSummary;
  return 'ComplaintSummary(id: ${_this.id}, companyName: ${_this.companyName}, subject: ${_this.subject}, status: ${_this.status}, registeredAt: ${_this.registeredAt}, nextDeadline: ${_this.nextDeadline})';
}


}

/// @nodoc
abstract mixin class $ComplaintSummaryCopyWith<$Res>  {
  factory $ComplaintSummaryCopyWith(ComplaintSummary value, $Res Function(ComplaintSummary) _then) = _$ComplaintSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String companyName, String subject, ComplaintStatus status, DateTime registeredAt, Deadline? nextDeadline
});


$DeadlineCopyWith<$Res>? get nextDeadline;

}
/// @nodoc
class _$ComplaintSummaryCopyWithImpl<$Res>
    implements $ComplaintSummaryCopyWith<$Res> {
  _$ComplaintSummaryCopyWithImpl(this._self, this._then);

  final ComplaintSummary _self;
  final $Res Function(ComplaintSummary) _then;

/// Create a copy of ComplaintSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? companyName = null,Object? subject = null,Object? status = null,Object? registeredAt = null,Object? nextDeadline = freezed,}) {
  return _then(ComplaintSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ComplaintStatus,registeredAt: null == registeredAt ? _self.registeredAt : registeredAt // ignore: cast_nullable_to_non_nullable
as DateTime,nextDeadline: freezed == nextDeadline ? _self.nextDeadline : nextDeadline // ignore: cast_nullable_to_non_nullable
as Deadline?,
  ));
}
/// Create a copy of ComplaintSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeadlineCopyWith<$Res>? get nextDeadline {
    if (_self.nextDeadline == null) {
    return null;
  }

  return $DeadlineCopyWith<$Res>(_self.nextDeadline!, (value) {
    return _then(_self.copyWith(nextDeadline: value));
  });
}
}


/// Adds pattern-matching-related methods to [ComplaintSummary].
extension ComplaintSummaryPatterns on ComplaintSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComplaintSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComplaintSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComplaintSummary value)  $default,){
final _that = this;
switch (_that) {
case _ComplaintSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComplaintSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ComplaintSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String companyName,  String subject,  ComplaintStatus status,  DateTime registeredAt,  Deadline? nextDeadline)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ComplaintSummary() when $default != null:
return $default(_that.id,_that.companyName,_that.subject,_that.status,_that.registeredAt,_that.nextDeadline);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String companyName,  String subject,  ComplaintStatus status,  DateTime registeredAt,  Deadline? nextDeadline)  $default,) {final _that = this;
switch (_that) {
case _ComplaintSummary():
return $default(_that.id,_that.companyName,_that.subject,_that.status,_that.registeredAt,_that.nextDeadline);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String companyName,  String subject,  ComplaintStatus status,  DateTime registeredAt,  Deadline? nextDeadline)?  $default,) {final _that = this;
switch (_that) {
case _ComplaintSummary() when $default != null:
return $default(_that.id,_that.companyName,_that.subject,_that.status,_that.registeredAt,_that.nextDeadline);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@ApiDateConverter()
class _ComplaintSummary implements ComplaintSummary {
  const _ComplaintSummary({required this.id, required this.companyName, required this.subject, required this.status, required this.registeredAt, required this.nextDeadline});
  factory _ComplaintSummary.fromJson(Map<String, dynamic> json) => _$ComplaintSummaryFromJson(json);

@override final  String id;
@override final  String companyName;
@override final  String subject;
@override final  ComplaintStatus status;
@override final  DateTime registeredAt;
@override final  Deadline? nextDeadline;

/// Create a copy of ComplaintSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComplaintSummaryCopyWith<_ComplaintSummary> get copyWith => __$ComplaintSummaryCopyWithImpl<_ComplaintSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ComplaintSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComplaintSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.status, status) || other.status == status)&&(identical(other.registeredAt, registeredAt) || other.registeredAt == registeredAt)&&(identical(other.nextDeadline, nextDeadline) || other.nextDeadline == nextDeadline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,companyName,subject,status,registeredAt,nextDeadline);
}

@override
String toString() {
    return 'ComplaintSummary(id: $id, companyName: $companyName, subject: $subject, status: $status, registeredAt: $registeredAt, nextDeadline: $nextDeadline)';
}


}

/// @nodoc
abstract mixin class _$ComplaintSummaryCopyWith<$Res> implements $ComplaintSummaryCopyWith<$Res> {
  factory _$ComplaintSummaryCopyWith(_ComplaintSummary value, $Res Function(_ComplaintSummary) _then) = __$ComplaintSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String companyName, String subject, ComplaintStatus status, DateTime registeredAt, Deadline? nextDeadline
});


@override $DeadlineCopyWith<$Res>? get nextDeadline;

}
/// @nodoc
class __$ComplaintSummaryCopyWithImpl<$Res>
    implements _$ComplaintSummaryCopyWith<$Res> {
  __$ComplaintSummaryCopyWithImpl(this._self, this._then);

  final _ComplaintSummary _self;
  final $Res Function(_ComplaintSummary) _then;

/// Create a copy of ComplaintSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? companyName = null,Object? subject = null,Object? status = null,Object? registeredAt = null,Object? nextDeadline = freezed,}) {
  return _then(_ComplaintSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ComplaintStatus,registeredAt: null == registeredAt ? _self.registeredAt : registeredAt // ignore: cast_nullable_to_non_nullable
as DateTime,nextDeadline: freezed == nextDeadline ? _self.nextDeadline : nextDeadline // ignore: cast_nullable_to_non_nullable
as Deadline?,
  ));
}

/// Create a copy of ComplaintSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeadlineCopyWith<$Res>? get nextDeadline {
    if (_self.nextDeadline == null) {
    return null;
  }

  return $DeadlineCopyWith<$Res>(_self.nextDeadline!, (value) {
    return _then(_self.copyWith(nextDeadline: value));
  });
}
}


/// @nodoc
mixin _$Complaint {

 String get id; String get companyName; CompanySector get sector; ComplaintCategory get category; String get subject; String get description; ComplaintStatus get status; DateTime get registeredAt; DateTime? get answeredAt; String? get answerSummary; DateTime? get chargeSuspendedAt; DateTime? get historyRequestedAt; DateTime? get historyReceivedAt; DateTime? get resolvedAt; DateTime get updatedAt; bool get isCoveredByDecree; List<Deadline> get deadlines; List<Contact> get contacts; List<Evidence> get evidences;
/// Create a copy of Complaint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComplaintCopyWith<Complaint> get copyWith => _$ComplaintCopyWithImpl<Complaint>(this as Complaint, _$identity);

  /// Serializes this Complaint to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Complaint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Complaint&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.companyName, _this.companyName) || other.companyName == _this.companyName)&&(identical(other.sector, _this.sector) || other.sector == _this.sector)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.registeredAt, _this.registeredAt) || other.registeredAt == _this.registeredAt)&&(identical(other.answeredAt, _this.answeredAt) || other.answeredAt == _this.answeredAt)&&(identical(other.answerSummary, _this.answerSummary) || other.answerSummary == _this.answerSummary)&&(identical(other.chargeSuspendedAt, _this.chargeSuspendedAt) || other.chargeSuspendedAt == _this.chargeSuspendedAt)&&(identical(other.historyRequestedAt, _this.historyRequestedAt) || other.historyRequestedAt == _this.historyRequestedAt)&&(identical(other.historyReceivedAt, _this.historyReceivedAt) || other.historyReceivedAt == _this.historyReceivedAt)&&(identical(other.resolvedAt, _this.resolvedAt) || other.resolvedAt == _this.resolvedAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.isCoveredByDecree, _this.isCoveredByDecree) || other.isCoveredByDecree == _this.isCoveredByDecree)&&const DeepCollectionEquality().equals(other.deadlines, _this.deadlines)&&const DeepCollectionEquality().equals(other.contacts, _this.contacts)&&const DeepCollectionEquality().equals(other.evidences, _this.evidences));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Complaint;
  return Object.hashAll([runtimeType,_this.id,_this.companyName,_this.sector,_this.category,_this.subject,_this.description,_this.status,_this.registeredAt,_this.answeredAt,_this.answerSummary,_this.chargeSuspendedAt,_this.historyRequestedAt,_this.historyReceivedAt,_this.resolvedAt,_this.updatedAt,_this.isCoveredByDecree,const DeepCollectionEquality().hash(_this.deadlines),const DeepCollectionEquality().hash(_this.contacts),const DeepCollectionEquality().hash(_this.evidences)]);
}

@override
String toString() {
  final _this = this as Complaint;
  return 'Complaint(id: ${_this.id}, companyName: ${_this.companyName}, sector: ${_this.sector}, category: ${_this.category}, subject: ${_this.subject}, description: ${_this.description}, status: ${_this.status}, registeredAt: ${_this.registeredAt}, answeredAt: ${_this.answeredAt}, answerSummary: ${_this.answerSummary}, chargeSuspendedAt: ${_this.chargeSuspendedAt}, historyRequestedAt: ${_this.historyRequestedAt}, historyReceivedAt: ${_this.historyReceivedAt}, resolvedAt: ${_this.resolvedAt}, updatedAt: ${_this.updatedAt}, isCoveredByDecree: ${_this.isCoveredByDecree}, deadlines: ${_this.deadlines}, contacts: ${_this.contacts}, evidences: ${_this.evidences})';
}


}

/// @nodoc
abstract mixin class $ComplaintCopyWith<$Res>  {
  factory $ComplaintCopyWith(Complaint value, $Res Function(Complaint) _then) = _$ComplaintCopyWithImpl;
@useResult
$Res call({
 String id, String companyName, CompanySector sector, ComplaintCategory category, String subject, String description, ComplaintStatus status, DateTime registeredAt, DateTime? answeredAt, String? answerSummary, DateTime? chargeSuspendedAt, DateTime? historyRequestedAt, DateTime? historyReceivedAt, DateTime? resolvedAt, DateTime updatedAt, bool isCoveredByDecree, List<Deadline> deadlines, List<Contact> contacts, List<Evidence> evidences
});




}
/// @nodoc
class _$ComplaintCopyWithImpl<$Res>
    implements $ComplaintCopyWith<$Res> {
  _$ComplaintCopyWithImpl(this._self, this._then);

  final Complaint _self;
  final $Res Function(Complaint) _then;

/// Create a copy of Complaint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? companyName = null,Object? sector = null,Object? category = null,Object? subject = null,Object? description = null,Object? status = null,Object? registeredAt = null,Object? answeredAt = freezed,Object? answerSummary = freezed,Object? chargeSuspendedAt = freezed,Object? historyRequestedAt = freezed,Object? historyReceivedAt = freezed,Object? resolvedAt = freezed,Object? updatedAt = null,Object? isCoveredByDecree = null,Object? deadlines = null,Object? contacts = null,Object? evidences = null,}) {
  return _then(Complaint(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,sector: null == sector ? _self.sector : sector // ignore: cast_nullable_to_non_nullable
as CompanySector,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as ComplaintCategory,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ComplaintStatus,registeredAt: null == registeredAt ? _self.registeredAt : registeredAt // ignore: cast_nullable_to_non_nullable
as DateTime,answeredAt: freezed == answeredAt ? _self.answeredAt : answeredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,answerSummary: freezed == answerSummary ? _self.answerSummary : answerSummary // ignore: cast_nullable_to_non_nullable
as String?,chargeSuspendedAt: freezed == chargeSuspendedAt ? _self.chargeSuspendedAt : chargeSuspendedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,historyRequestedAt: freezed == historyRequestedAt ? _self.historyRequestedAt : historyRequestedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,historyReceivedAt: freezed == historyReceivedAt ? _self.historyReceivedAt : historyReceivedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,resolvedAt: freezed == resolvedAt ? _self.resolvedAt : resolvedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isCoveredByDecree: null == isCoveredByDecree ? _self.isCoveredByDecree : isCoveredByDecree // ignore: cast_nullable_to_non_nullable
as bool,deadlines: null == deadlines ? _self.deadlines : deadlines // ignore: cast_nullable_to_non_nullable
as List<Deadline>,contacts: null == contacts ? _self.contacts : contacts // ignore: cast_nullable_to_non_nullable
as List<Contact>,evidences: null == evidences ? _self.evidences : evidences // ignore: cast_nullable_to_non_nullable
as List<Evidence>,
  ));
}

}


/// Adds pattern-matching-related methods to [Complaint].
extension ComplaintPatterns on Complaint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Complaint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Complaint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Complaint value)  $default,){
final _that = this;
switch (_that) {
case _Complaint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Complaint value)?  $default,){
final _that = this;
switch (_that) {
case _Complaint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String companyName,  CompanySector sector,  ComplaintCategory category,  String subject,  String description,  ComplaintStatus status,  DateTime registeredAt,  DateTime? answeredAt,  String? answerSummary,  DateTime? chargeSuspendedAt,  DateTime? historyRequestedAt,  DateTime? historyReceivedAt,  DateTime? resolvedAt,  DateTime updatedAt,  bool isCoveredByDecree,  List<Deadline> deadlines,  List<Contact> contacts,  List<Evidence> evidences)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Complaint() when $default != null:
return $default(_that.id,_that.companyName,_that.sector,_that.category,_that.subject,_that.description,_that.status,_that.registeredAt,_that.answeredAt,_that.answerSummary,_that.chargeSuspendedAt,_that.historyRequestedAt,_that.historyReceivedAt,_that.resolvedAt,_that.updatedAt,_that.isCoveredByDecree,_that.deadlines,_that.contacts,_that.evidences);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String companyName,  CompanySector sector,  ComplaintCategory category,  String subject,  String description,  ComplaintStatus status,  DateTime registeredAt,  DateTime? answeredAt,  String? answerSummary,  DateTime? chargeSuspendedAt,  DateTime? historyRequestedAt,  DateTime? historyReceivedAt,  DateTime? resolvedAt,  DateTime updatedAt,  bool isCoveredByDecree,  List<Deadline> deadlines,  List<Contact> contacts,  List<Evidence> evidences)  $default,) {final _that = this;
switch (_that) {
case _Complaint():
return $default(_that.id,_that.companyName,_that.sector,_that.category,_that.subject,_that.description,_that.status,_that.registeredAt,_that.answeredAt,_that.answerSummary,_that.chargeSuspendedAt,_that.historyRequestedAt,_that.historyReceivedAt,_that.resolvedAt,_that.updatedAt,_that.isCoveredByDecree,_that.deadlines,_that.contacts,_that.evidences);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String companyName,  CompanySector sector,  ComplaintCategory category,  String subject,  String description,  ComplaintStatus status,  DateTime registeredAt,  DateTime? answeredAt,  String? answerSummary,  DateTime? chargeSuspendedAt,  DateTime? historyRequestedAt,  DateTime? historyReceivedAt,  DateTime? resolvedAt,  DateTime updatedAt,  bool isCoveredByDecree,  List<Deadline> deadlines,  List<Contact> contacts,  List<Evidence> evidences)?  $default,) {final _that = this;
switch (_that) {
case _Complaint() when $default != null:
return $default(_that.id,_that.companyName,_that.sector,_that.category,_that.subject,_that.description,_that.status,_that.registeredAt,_that.answeredAt,_that.answerSummary,_that.chargeSuspendedAt,_that.historyRequestedAt,_that.historyReceivedAt,_that.resolvedAt,_that.updatedAt,_that.isCoveredByDecree,_that.deadlines,_that.contacts,_that.evidences);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@ApiDateConverter()
class _Complaint extends Complaint {
  const _Complaint({required this.id, required this.companyName, required this.sector, required this.category, required this.subject, required this.description, required this.status, required this.registeredAt, required this.answeredAt, required this.answerSummary, required this.chargeSuspendedAt, required this.historyRequestedAt, required this.historyReceivedAt, required this.resolvedAt, required this.updatedAt, required this.isCoveredByDecree, required  List<Deadline> deadlines, required  List<Contact> contacts, required  List<Evidence> evidences}): _deadlines = deadlines,_contacts = contacts,_evidences = evidences,super._();
  factory _Complaint.fromJson(Map<String, dynamic> json) => _$ComplaintFromJson(json);

@override final  String id;
@override final  String companyName;
@override final  CompanySector sector;
@override final  ComplaintCategory category;
@override final  String subject;
@override final  String description;
@override final  ComplaintStatus status;
@override final  DateTime registeredAt;
@override final  DateTime? answeredAt;
@override final  String? answerSummary;
@override final  DateTime? chargeSuspendedAt;
@override final  DateTime? historyRequestedAt;
@override final  DateTime? historyReceivedAt;
@override final  DateTime? resolvedAt;
@override final  DateTime updatedAt;
@override final  bool isCoveredByDecree;
 final  List<Deadline> _deadlines;
@override List<Deadline> get deadlines {
  if (_deadlines is EqualUnmodifiableListView) return _deadlines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_deadlines);
}

 final  List<Contact> _contacts;
@override List<Contact> get contacts {
  if (_contacts is EqualUnmodifiableListView) return _contacts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contacts);
}

 final  List<Evidence> _evidences;
@override List<Evidence> get evidences {
  if (_evidences is EqualUnmodifiableListView) return _evidences;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_evidences);
}


/// Create a copy of Complaint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComplaintCopyWith<_Complaint> get copyWith => __$ComplaintCopyWithImpl<_Complaint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ComplaintToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Complaint&&(identical(other.id, id) || other.id == id)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.sector, sector) || other.sector == sector)&&(identical(other.category, category) || other.category == category)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status)&&(identical(other.registeredAt, registeredAt) || other.registeredAt == registeredAt)&&(identical(other.answeredAt, answeredAt) || other.answeredAt == answeredAt)&&(identical(other.answerSummary, answerSummary) || other.answerSummary == answerSummary)&&(identical(other.chargeSuspendedAt, chargeSuspendedAt) || other.chargeSuspendedAt == chargeSuspendedAt)&&(identical(other.historyRequestedAt, historyRequestedAt) || other.historyRequestedAt == historyRequestedAt)&&(identical(other.historyReceivedAt, historyReceivedAt) || other.historyReceivedAt == historyReceivedAt)&&(identical(other.resolvedAt, resolvedAt) || other.resolvedAt == resolvedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isCoveredByDecree, isCoveredByDecree) || other.isCoveredByDecree == isCoveredByDecree)&&const DeepCollectionEquality().equals(other.deadlines, _deadlines)&&const DeepCollectionEquality().equals(other.contacts, _contacts)&&const DeepCollectionEquality().equals(other.evidences, _evidences));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,companyName,sector,category,subject,description,status,registeredAt,answeredAt,answerSummary,chargeSuspendedAt,historyRequestedAt,historyReceivedAt,resolvedAt,updatedAt,isCoveredByDecree,const DeepCollectionEquality().hash(_deadlines),const DeepCollectionEquality().hash(_contacts),const DeepCollectionEquality().hash(_evidences)]);
}

@override
String toString() {
    return 'Complaint(id: $id, companyName: $companyName, sector: $sector, category: $category, subject: $subject, description: $description, status: $status, registeredAt: $registeredAt, answeredAt: $answeredAt, answerSummary: $answerSummary, chargeSuspendedAt: $chargeSuspendedAt, historyRequestedAt: $historyRequestedAt, historyReceivedAt: $historyReceivedAt, resolvedAt: $resolvedAt, updatedAt: $updatedAt, isCoveredByDecree: $isCoveredByDecree, deadlines: $deadlines, contacts: $contacts, evidences: $evidences)';
}


}

/// @nodoc
abstract mixin class _$ComplaintCopyWith<$Res> implements $ComplaintCopyWith<$Res> {
  factory _$ComplaintCopyWith(_Complaint value, $Res Function(_Complaint) _then) = __$ComplaintCopyWithImpl;
@override @useResult
$Res call({
 String id, String companyName, CompanySector sector, ComplaintCategory category, String subject, String description, ComplaintStatus status, DateTime registeredAt, DateTime? answeredAt, String? answerSummary, DateTime? chargeSuspendedAt, DateTime? historyRequestedAt, DateTime? historyReceivedAt, DateTime? resolvedAt, DateTime updatedAt, bool isCoveredByDecree, List<Deadline> deadlines, List<Contact> contacts, List<Evidence> evidences
});




}
/// @nodoc
class __$ComplaintCopyWithImpl<$Res>
    implements _$ComplaintCopyWith<$Res> {
  __$ComplaintCopyWithImpl(this._self, this._then);

  final _Complaint _self;
  final $Res Function(_Complaint) _then;

/// Create a copy of Complaint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? companyName = null,Object? sector = null,Object? category = null,Object? subject = null,Object? description = null,Object? status = null,Object? registeredAt = null,Object? answeredAt = freezed,Object? answerSummary = freezed,Object? chargeSuspendedAt = freezed,Object? historyRequestedAt = freezed,Object? historyReceivedAt = freezed,Object? resolvedAt = freezed,Object? updatedAt = null,Object? isCoveredByDecree = null,Object? deadlines = null,Object? contacts = null,Object? evidences = null,}) {
  return _then(_Complaint(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,sector: null == sector ? _self.sector : sector // ignore: cast_nullable_to_non_nullable
as CompanySector,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as ComplaintCategory,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ComplaintStatus,registeredAt: null == registeredAt ? _self.registeredAt : registeredAt // ignore: cast_nullable_to_non_nullable
as DateTime,answeredAt: freezed == answeredAt ? _self.answeredAt : answeredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,answerSummary: freezed == answerSummary ? _self.answerSummary : answerSummary // ignore: cast_nullable_to_non_nullable
as String?,chargeSuspendedAt: freezed == chargeSuspendedAt ? _self.chargeSuspendedAt : chargeSuspendedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,historyRequestedAt: freezed == historyRequestedAt ? _self.historyRequestedAt : historyRequestedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,historyReceivedAt: freezed == historyReceivedAt ? _self.historyReceivedAt : historyReceivedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,resolvedAt: freezed == resolvedAt ? _self.resolvedAt : resolvedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isCoveredByDecree: null == isCoveredByDecree ? _self.isCoveredByDecree : isCoveredByDecree // ignore: cast_nullable_to_non_nullable
as bool,deadlines: null == deadlines ? _self._deadlines : deadlines // ignore: cast_nullable_to_non_nullable
as List<Deadline>,contacts: null == contacts ? _self._contacts : contacts // ignore: cast_nullable_to_non_nullable
as List<Contact>,evidences: null == evidences ? _self._evidences : evidences // ignore: cast_nullable_to_non_nullable
as List<Evidence>,
  ));
}


}


/// @nodoc
mixin _$UpcomingDeadline {

 String get complaintId; String get companyName; String get subject; Deadline get deadline;
/// Create a copy of UpcomingDeadline
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpcomingDeadlineCopyWith<UpcomingDeadline> get copyWith => _$UpcomingDeadlineCopyWithImpl<UpcomingDeadline>(this as UpcomingDeadline, _$identity);

  /// Serializes this UpcomingDeadline to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UpcomingDeadline;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpcomingDeadline&&(identical(other.complaintId, _this.complaintId) || other.complaintId == _this.complaintId)&&(identical(other.companyName, _this.companyName) || other.companyName == _this.companyName)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.deadline, _this.deadline) || other.deadline == _this.deadline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UpcomingDeadline;
  return Object.hash(runtimeType,_this.complaintId,_this.companyName,_this.subject,_this.deadline);
}

@override
String toString() {
  final _this = this as UpcomingDeadline;
  return 'UpcomingDeadline(complaintId: ${_this.complaintId}, companyName: ${_this.companyName}, subject: ${_this.subject}, deadline: ${_this.deadline})';
}


}

/// @nodoc
abstract mixin class $UpcomingDeadlineCopyWith<$Res>  {
  factory $UpcomingDeadlineCopyWith(UpcomingDeadline value, $Res Function(UpcomingDeadline) _then) = _$UpcomingDeadlineCopyWithImpl;
@useResult
$Res call({
 String complaintId, String companyName, String subject, Deadline deadline
});


$DeadlineCopyWith<$Res> get deadline;

}
/// @nodoc
class _$UpcomingDeadlineCopyWithImpl<$Res>
    implements $UpcomingDeadlineCopyWith<$Res> {
  _$UpcomingDeadlineCopyWithImpl(this._self, this._then);

  final UpcomingDeadline _self;
  final $Res Function(UpcomingDeadline) _then;

/// Create a copy of UpcomingDeadline
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? complaintId = null,Object? companyName = null,Object? subject = null,Object? deadline = null,}) {
  return _then(UpcomingDeadline(
complaintId: null == complaintId ? _self.complaintId : complaintId // ignore: cast_nullable_to_non_nullable
as String,companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,deadline: null == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as Deadline,
  ));
}
/// Create a copy of UpcomingDeadline
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeadlineCopyWith<$Res> get deadline {
  
  return $DeadlineCopyWith<$Res>(_self.deadline, (value) {
    return _then(_self.copyWith(deadline: value));
  });
}
}


/// Adds pattern-matching-related methods to [UpcomingDeadline].
extension UpcomingDeadlinePatterns on UpcomingDeadline {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpcomingDeadline value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpcomingDeadline() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpcomingDeadline value)  $default,){
final _that = this;
switch (_that) {
case _UpcomingDeadline():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpcomingDeadline value)?  $default,){
final _that = this;
switch (_that) {
case _UpcomingDeadline() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String complaintId,  String companyName,  String subject,  Deadline deadline)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpcomingDeadline() when $default != null:
return $default(_that.complaintId,_that.companyName,_that.subject,_that.deadline);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String complaintId,  String companyName,  String subject,  Deadline deadline)  $default,) {final _that = this;
switch (_that) {
case _UpcomingDeadline():
return $default(_that.complaintId,_that.companyName,_that.subject,_that.deadline);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String complaintId,  String companyName,  String subject,  Deadline deadline)?  $default,) {final _that = this;
switch (_that) {
case _UpcomingDeadline() when $default != null:
return $default(_that.complaintId,_that.companyName,_that.subject,_that.deadline);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpcomingDeadline implements UpcomingDeadline {
  const _UpcomingDeadline({required this.complaintId, required this.companyName, required this.subject, required this.deadline});
  factory _UpcomingDeadline.fromJson(Map<String, dynamic> json) => _$UpcomingDeadlineFromJson(json);

@override final  String complaintId;
@override final  String companyName;
@override final  String subject;
@override final  Deadline deadline;

/// Create a copy of UpcomingDeadline
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpcomingDeadlineCopyWith<_UpcomingDeadline> get copyWith => __$UpcomingDeadlineCopyWithImpl<_UpcomingDeadline>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpcomingDeadlineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpcomingDeadline&&(identical(other.complaintId, complaintId) || other.complaintId == complaintId)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.deadline, deadline) || other.deadline == deadline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,complaintId,companyName,subject,deadline);
}

@override
String toString() {
    return 'UpcomingDeadline(complaintId: $complaintId, companyName: $companyName, subject: $subject, deadline: $deadline)';
}


}

/// @nodoc
abstract mixin class _$UpcomingDeadlineCopyWith<$Res> implements $UpcomingDeadlineCopyWith<$Res> {
  factory _$UpcomingDeadlineCopyWith(_UpcomingDeadline value, $Res Function(_UpcomingDeadline) _then) = __$UpcomingDeadlineCopyWithImpl;
@override @useResult
$Res call({
 String complaintId, String companyName, String subject, Deadline deadline
});


@override $DeadlineCopyWith<$Res> get deadline;

}
/// @nodoc
class __$UpcomingDeadlineCopyWithImpl<$Res>
    implements _$UpcomingDeadlineCopyWith<$Res> {
  __$UpcomingDeadlineCopyWithImpl(this._self, this._then);

  final _UpcomingDeadline _self;
  final $Res Function(_UpcomingDeadline) _then;

/// Create a copy of UpcomingDeadline
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? complaintId = null,Object? companyName = null,Object? subject = null,Object? deadline = null,}) {
  return _then(_UpcomingDeadline(
complaintId: null == complaintId ? _self.complaintId : complaintId // ignore: cast_nullable_to_non_nullable
as String,companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,deadline: null == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as Deadline,
  ));
}

/// Create a copy of UpcomingDeadline
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeadlineCopyWith<$Res> get deadline {
  
  return $DeadlineCopyWith<$Res>(_self.deadline, (value) {
    return _then(_self.copyWith(deadline: value));
  });
}
}

// dart format on
