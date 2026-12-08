namespace GooglePlayGames.BasicApi.SavedGame;

public sealed class ConflictCallback : MulticastDelegate
{

	public ConflictCallback(object object, IntPtr method) { }

	public override IAsyncResult BeginInvoke(IConflictResolver resolver, ISavedGameMetadata original, Byte[] originalData, ISavedGameMetadata unmerged, Byte[] unmergedData, AsyncCallback callback, object object) { }

	public override void EndInvoke(IAsyncResult result) { }

	public override void Invoke(IConflictResolver resolver, ISavedGameMetadata original, Byte[] originalData, ISavedGameMetadata unmerged, Byte[] unmergedData) { }

}

