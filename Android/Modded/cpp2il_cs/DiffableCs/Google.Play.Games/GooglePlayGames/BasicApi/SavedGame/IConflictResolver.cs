namespace GooglePlayGames.BasicApi.SavedGame;

public interface IConflictResolver
{

	public void ChooseMetadata(ISavedGameMetadata chosenMetadata) { }

	public void ResolveConflict(ISavedGameMetadata chosenMetadata, SavedGameMetadataUpdate metadataUpdate, Byte[] updatedData) { }

}

