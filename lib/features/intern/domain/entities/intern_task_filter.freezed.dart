// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'intern_task_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InternTaskFilter {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InternTaskFilter);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'InternTaskFilter()';
}


}

/// @nodoc
class $InternTaskFilterCopyWith<$Res>  {
$InternTaskFilterCopyWith(InternTaskFilter _, $Res Function(InternTaskFilter) __);
}


/// Adds pattern-matching-related methods to [InternTaskFilter].
extension InternTaskFilterPatterns on InternTaskFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AllInternTasks value)?  all,TResult Function( InternTasksWithStatus value)?  withStatus,TResult Function( InternTasksMatching value)?  matching,TResult Function( SubmittedInternTasks value)?  submitted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AllInternTasks() when all != null:
return all(_that);case InternTasksWithStatus() when withStatus != null:
return withStatus(_that);case InternTasksMatching() when matching != null:
return matching(_that);case SubmittedInternTasks() when submitted != null:
return submitted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AllInternTasks value)  all,required TResult Function( InternTasksWithStatus value)  withStatus,required TResult Function( InternTasksMatching value)  matching,required TResult Function( SubmittedInternTasks value)  submitted,}){
final _that = this;
switch (_that) {
case AllInternTasks():
return all(_that);case InternTasksWithStatus():
return withStatus(_that);case InternTasksMatching():
return matching(_that);case SubmittedInternTasks():
return submitted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AllInternTasks value)?  all,TResult? Function( InternTasksWithStatus value)?  withStatus,TResult? Function( InternTasksMatching value)?  matching,TResult? Function( SubmittedInternTasks value)?  submitted,}){
final _that = this;
switch (_that) {
case AllInternTasks() when all != null:
return all(_that);case InternTasksWithStatus() when withStatus != null:
return withStatus(_that);case InternTasksMatching() when matching != null:
return matching(_that);case SubmittedInternTasks() when submitted != null:
return submitted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  all,TResult Function( InternTaskStatus status)?  withStatus,TResult Function( String text)?  matching,TResult Function()?  submitted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AllInternTasks() when all != null:
return all();case InternTasksWithStatus() when withStatus != null:
return withStatus(_that.status);case InternTasksMatching() when matching != null:
return matching(_that.text);case SubmittedInternTasks() when submitted != null:
return submitted();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  all,required TResult Function( InternTaskStatus status)  withStatus,required TResult Function( String text)  matching,required TResult Function()  submitted,}) {final _that = this;
switch (_that) {
case AllInternTasks():
return all();case InternTasksWithStatus():
return withStatus(_that.status);case InternTasksMatching():
return matching(_that.text);case SubmittedInternTasks():
return submitted();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  all,TResult? Function( InternTaskStatus status)?  withStatus,TResult? Function( String text)?  matching,TResult? Function()?  submitted,}) {final _that = this;
switch (_that) {
case AllInternTasks() when all != null:
return all();case InternTasksWithStatus() when withStatus != null:
return withStatus(_that.status);case InternTasksMatching() when matching != null:
return matching(_that.text);case SubmittedInternTasks() when submitted != null:
return submitted();case _:
  return null;

}
}

}

/// @nodoc


class AllInternTasks implements InternTaskFilter {
  const AllInternTasks();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AllInternTasks);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'InternTaskFilter.all()';
}


}




/// @nodoc


class InternTasksWithStatus implements InternTaskFilter {
  const InternTasksWithStatus(this.status);
  

 final  InternTaskStatus status;

/// Create a copy of InternTaskFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InternTasksWithStatusCopyWith<InternTasksWithStatus> get copyWith => _$InternTasksWithStatusCopyWithImpl<InternTasksWithStatus>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InternTasksWithStatus&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status);
}

@override
String toString() {
    return 'InternTaskFilter.withStatus(status: $status)';
}


}

/// @nodoc
abstract mixin class $InternTasksWithStatusCopyWith<$Res> implements $InternTaskFilterCopyWith<$Res> {
  factory $InternTasksWithStatusCopyWith(InternTasksWithStatus value, $Res Function(InternTasksWithStatus) _then) = _$InternTasksWithStatusCopyWithImpl;
@useResult
$Res call({
 InternTaskStatus status
});




}
/// @nodoc
class _$InternTasksWithStatusCopyWithImpl<$Res>
    implements $InternTasksWithStatusCopyWith<$Res> {
  _$InternTasksWithStatusCopyWithImpl(this._self, this._then);

  final InternTasksWithStatus _self;
  final $Res Function(InternTasksWithStatus) _then;

/// Create a copy of InternTaskFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = null,}) {
  return _then(InternTasksWithStatus(
null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as InternTaskStatus,
  ));
}


}

/// @nodoc


class InternTasksMatching implements InternTaskFilter {
  const InternTasksMatching(this.text);
  

 final  String text;

/// Create a copy of InternTaskFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InternTasksMatchingCopyWith<InternTasksMatching> get copyWith => _$InternTasksMatchingCopyWithImpl<InternTasksMatching>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InternTasksMatching&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode {
    return Object.hash(runtimeType,text);
}

@override
String toString() {
    return 'InternTaskFilter.matching(text: $text)';
}


}

/// @nodoc
abstract mixin class $InternTasksMatchingCopyWith<$Res> implements $InternTaskFilterCopyWith<$Res> {
  factory $InternTasksMatchingCopyWith(InternTasksMatching value, $Res Function(InternTasksMatching) _then) = _$InternTasksMatchingCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class _$InternTasksMatchingCopyWithImpl<$Res>
    implements $InternTasksMatchingCopyWith<$Res> {
  _$InternTasksMatchingCopyWithImpl(this._self, this._then);

  final InternTasksMatching _self;
  final $Res Function(InternTasksMatching) _then;

/// Create a copy of InternTaskFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(InternTasksMatching(
null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SubmittedInternTasks implements InternTaskFilter {
  const SubmittedInternTasks();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmittedInternTasks);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'InternTaskFilter.submitted()';
}


}




// dart format on
