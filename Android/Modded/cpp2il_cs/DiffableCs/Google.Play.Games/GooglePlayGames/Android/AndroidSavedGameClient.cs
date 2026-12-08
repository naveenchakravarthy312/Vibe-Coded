namespace GooglePlayGames.Android;

internal class AndroidSavedGameClient : ISavedGameClient
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass10_0
	{
		public Action<SavedGameRequestStatus, List`1<ISavedGameMetadata>> callback; //Field offset: 0x10
		public AndroidSavedGameClient <>4__this; //Field offset: 0x18

		public <>c__DisplayClass10_0() { }

		internal void <FetchAllSavedGames>b__0(AndroidJavaObject annotatedData) { }

		internal void <FetchAllSavedGames>b__1(AndroidJavaObject exception) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass12_0
	{
		public ConflictCallback conflictCallback; //Field offset: 0x10

		public <>c__DisplayClass12_0() { }

		internal void <ToOnGameThread>b__0(IConflictResolver resolver, ISavedGameMetadata original, Byte[] originalData, ISavedGameMetadata unmerged, Byte[] unmergedData) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass12_1
	{
		public IConflictResolver resolver; //Field offset: 0x10
		public ISavedGameMetadata original; //Field offset: 0x18
		public Byte[] originalData; //Field offset: 0x20
		public ISavedGameMetadata unmerged; //Field offset: 0x28
		public Byte[] unmergedData; //Field offset: 0x30
		public <>c__DisplayClass12_0 CS$<>8__locals1; //Field offset: 0x38

		public <>c__DisplayClass12_1() { }

		internal void <ToOnGameThread>b__1() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass16_0
	{
		public Action<T1, T2> toConvert; //Field offset: 0x0

		public <>c__DisplayClass16_0`2() { }

		internal void <ToOnGameThread>b__0(T1 val1, T2 val2) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass16_1
	{
		public T1 val1; //Field offset: 0x0
		public T2 val2; //Field offset: 0x0
		public <>c__DisplayClass16_0<T1, T2> CS$<>8__locals1; //Field offset: 0x0

		public <>c__DisplayClass16_1`2() { }

		internal void <ToOnGameThread>b__1() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass4_0
	{
		public ConflictResolutionStrategy resolutionStrategy; //Field offset: 0x10
		public Action<SavedGameRequestStatus, ISavedGameMetadata> completedCallback; //Field offset: 0x18

		public <>c__DisplayClass4_0() { }

		internal void <OpenWithAutomaticConflictResolution>b__0(IConflictResolver resolver, ISavedGameMetadata original, Byte[] originalData, ISavedGameMetadata unmerged, Byte[] unmergedData) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass6_0
	{
		public AndroidSavedGameClient <>4__this; //Field offset: 0x10
		public Action<SavedGameRequestStatus, ISavedGameMetadata> completedCallback; //Field offset: 0x18
		public string filename; //Field offset: 0x20
		public DataSource source; //Field offset: 0x28
		public ConflictResolutionStrategy resolutionStrategy; //Field offset: 0x2C
		public bool prefetchDataOnConflict; //Field offset: 0x30
		public ConflictCallback conflictCallback; //Field offset: 0x38
		public Action <>9__2; //Field offset: 0x40

		public <>c__DisplayClass6_0() { }

		internal void <InternalOpen>b__0(AndroidJavaObject dataOrConflict) { }

		internal void <InternalOpen>b__1(AndroidJavaObject exception) { }

		internal void <InternalOpen>b__2() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass9_0
	{
		public Action<SavedGameRequestStatus, ISavedGameMetadata> callback; //Field offset: 0x10
		public AndroidSavedGameClient <>4__this; //Field offset: 0x18

		public <>c__DisplayClass9_0() { }

		internal void <CommitUpdate>b__0(AndroidJavaObject snapshotMetadata) { }

		internal void <CommitUpdate>b__1(AndroidJavaObject exception) { }

	}

	private class AndroidConflictResolver : IConflictResolver
	{
		private readonly AndroidJavaObject mSnapshotsClient; //Field offset: 0x10
		private readonly AndroidJavaObject mConflict; //Field offset: 0x18
		private readonly AndroidSnapshotMetadata mOriginal; //Field offset: 0x20
		private readonly AndroidSnapshotMetadata mUnmerged; //Field offset: 0x28
		private readonly Action<SavedGameRequestStatus, ISavedGameMetadata> mCompleteCallback; //Field offset: 0x30
		private readonly Action mRetryFileOpen; //Field offset: 0x38
		private readonly AndroidSavedGameClient mAndroidSavedGameClient; //Field offset: 0x40

		internal AndroidConflictResolver(AndroidSavedGameClient androidSavedGameClient, AndroidJavaObject snapshotClient, AndroidJavaObject conflict, AndroidSnapshotMetadata original, AndroidSnapshotMetadata unmerged, Action<SavedGameRequestStatus, ISavedGameMetadata> completeCallback, Action retryOpen) { }

		[CompilerGenerated]
		private void <ChooseMetadata>b__9_0(AndroidJavaObject dataOrConflict) { }

		[CompilerGenerated]
		private void <ChooseMetadata>b__9_1(AndroidJavaObject exception) { }

		[CompilerGenerated]
		private void <ResolveConflict>b__8_0(AndroidJavaObject dataOrConflict) { }

		[CompilerGenerated]
		private void <ResolveConflict>b__8_1(AndroidJavaObject exception) { }

		public override void ChooseMetadata(ISavedGameMetadata chosenMetadata) { }

		public override void ResolveConflict(ISavedGameMetadata chosenMetadata, SavedGameMetadataUpdate metadataUpdate, Byte[] updatedData) { }

	}

	private static readonly Regex ValidFilenameRegex; //Field offset: 0x0
	private AndroidJavaObject mSnapshotsClient; //Field offset: 0x10
	private AndroidClient mAndroidClient; //Field offset: 0x18

	private static AndroidSavedGameClient() { }

	public AndroidSavedGameClient(AndroidClient androidClient) { }

	private static AndroidJavaObject AsMetadataChange(SavedGameMetadataUpdate update) { }

	public override void CommitUpdate(ISavedGameMetadata metadata, SavedGameMetadataUpdate updateForMetadata, Byte[] updatedBinaryData, Action<SavedGameRequestStatus, ISavedGameMetadata> callback) { }

	public override void Delete(ISavedGameMetadata metadata) { }

	public override void FetchAllSavedGames(DataSource source, Action<SavedGameRequestStatus, List`1<ISavedGameMetadata>> callback) { }

	private void InternalOpen(string filename, DataSource source, ConflictResolutionStrategy resolutionStrategy, bool prefetchDataOnConflict, ConflictCallback conflictCallback, Action<SavedGameRequestStatus, ISavedGameMetadata> completedCallback) { }

	internal static bool IsValidFilename(string filename) { }

	public override void OpenWithAutomaticConflictResolution(string filename, DataSource source, ConflictResolutionStrategy resolutionStrategy, Action<SavedGameRequestStatus, ISavedGameMetadata> completedCallback) { }

	public override void OpenWithManualConflictResolution(string filename, DataSource source, bool prefetchDataOnConflict, ConflictCallback conflictCallback, Action<SavedGameRequestStatus, ISavedGameMetadata> completedCallback) { }

	public override void ReadBinaryData(ISavedGameMetadata metadata, Action<SavedGameRequestStatus, Byte[]> completedCallback) { }

	public override void ShowSelectSavedGameUI(string uiTitle, uint maxDisplayedSavedGames, bool showCreateSaveUI, bool showDeleteSaveUI, Action<SelectUIStatus, ISavedGameMetadata> callback) { }

	private ConflictCallback ToOnGameThread(ConflictCallback conflictCallback) { }

	private static Action<T1, T2> ToOnGameThread(Action<T1, T2> toConvert) { }

}

