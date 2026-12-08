namespace GooglePlayGames.BasicApi.SavedGame;

public interface ISavedGameMetadata
{

	public string CoverImageURL
	{
		 get { } //Length: 0
	}

	public string Description
	{
		 get { } //Length: 0
	}

	public string Filename
	{
		 get { } //Length: 0
	}

	public bool IsOpen
	{
		 get { } //Length: 0
	}

	public DateTime LastModifiedTimestamp
	{
		 get { } //Length: 0
	}

	public TimeSpan TotalTimePlayed
	{
		 get { } //Length: 0
	}

	public string get_CoverImageURL() { }

	public string get_Description() { }

	public string get_Filename() { }

	public bool get_IsOpen() { }

	public DateTime get_LastModifiedTimestamp() { }

	public TimeSpan get_TotalTimePlayed() { }

}

