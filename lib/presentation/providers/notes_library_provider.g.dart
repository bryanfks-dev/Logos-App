// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notes_library_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NotesLibraryController)
final notesLibraryControllerProvider = NotesLibraryControllerProvider._();

final class NotesLibraryControllerProvider
    extends $NotifierProvider<NotesLibraryController, NotesLibraryState> {
  NotesLibraryControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notesLibraryControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notesLibraryControllerHash();

  @$internal
  @override
  NotesLibraryController create() => NotesLibraryController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NotesLibraryState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NotesLibraryState>(value),
    );
  }
}

String _$notesLibraryControllerHash() =>
    r'a8311fa9310414bb32b24ec2f6d9d6a87879f6b7';

abstract class _$NotesLibraryController extends $Notifier<NotesLibraryState> {
  NotesLibraryState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NotesLibraryState, NotesLibraryState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NotesLibraryState, NotesLibraryState>,
              NotesLibraryState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
