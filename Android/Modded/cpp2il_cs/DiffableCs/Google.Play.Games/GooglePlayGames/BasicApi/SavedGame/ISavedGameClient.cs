namespace GooglePlayGames.BasicApi.SavedGame;

public interface ISavedGameClient
{

	public void CommitUpdate(ISavedGameMetadata metadata, SavedGameMetadataUpdate updateForMetadata, Byte[] updatedBinaryData, Action<SavedGameRequestStatus, ISavedGameMetadata> callback) { }

	public void Delete(ISavedGameMetadata metadata) { }

	public void FetchAllSavedGames(DataSource source, Action<SavedGameRequestStatus, List`1<ISavedGameMetadata>> callback) { }

	public void OpenWithAutomaticConflictResolution(string filename, DataSource source, ConflictResolutionStrategy resolutionStrategy, Action<SavedGameRequestStatus, ISavedGameMetadata> callback) { }

	public void OpenWithManualConflictResolution(string filename, DataSource source, bool prefetchDataOnConflict, ConflictCallback conflictCallback, Action<SavedGameRequestStatus, ISavedGameMetadata> completedCallback) { }

	public void ReadBinaryData(ISavedGameMetadata metadata, Action<SavedGameRequestStatus, Byte[]> completedCallback) { }

	public void ShowSelectSavedGameUI(string uiTitle, uint maxDisplayedSavedGames, bool showCreateSaveUI, bool showDeleteSaveUI, Action<SelectUIStatus, ISavedGameMetadata> callback) { }

}

