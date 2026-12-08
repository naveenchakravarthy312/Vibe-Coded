namespace GooglePlayGames.Android;

internal class AndroidSnapshotMetadata : ISavedGameMetadata
{
	private AndroidJavaObject mJavaSnapshot; //Field offset: 0x10
	private AndroidJavaObject mJavaMetadata; //Field offset: 0x18
	private AndroidJavaObject mJavaContents; //Field offset: 0x20

	public override string CoverImageURL
	{
		 get { } //Length: 216
	}

	public override string Description
	{
		 get { } //Length: 216
	}

	public override string Filename
	{
		 get { } //Length: 216
	}

	public override bool IsOpen
	{
		 get { } //Length: 232
	}

	public AndroidJavaObject JavaContents
	{
		 get { } //Length: 8
	}

	public AndroidJavaObject JavaMetadata
	{
		 get { } //Length: 8
	}

	public AndroidJavaObject JavaSnapshot
	{
		 get { } //Length: 8
	}

	public override DateTime LastModifiedTimestamp
	{
		 get { } //Length: 220
	}

	public override TimeSpan TotalTimePlayed
	{
		 get { } //Length: 272
	}

	public AndroidSnapshotMetadata(AndroidJavaObject javaSnapshot) { }

	public AndroidSnapshotMetadata(AndroidJavaObject javaMetadata, AndroidJavaObject javaContents) { }

	public override string get_CoverImageURL() { }

	public override string get_Description() { }

	public override string get_Filename() { }

	public override bool get_IsOpen() { }

	public AndroidJavaObject get_JavaContents() { }

	public AndroidJavaObject get_JavaMetadata() { }

	public AndroidJavaObject get_JavaSnapshot() { }

	public override DateTime get_LastModifiedTimestamp() { }

	public override TimeSpan get_TotalTimePlayed() { }

}

