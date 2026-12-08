namespace GooglePlayGames.BasicApi.SavedGame;

public struct SavedGameMetadataUpdate
{
	internal struct Builder
	{
		internal bool mDescriptionUpdated; //Field offset: 0x0
		internal string mNewDescription; //Field offset: 0x8
		internal bool mCoverImageUpdated; //Field offset: 0x10
		internal Byte[] mNewPngCoverImage; //Field offset: 0x18
		internal Nullable<TimeSpan> mNewPlayedTime; //Field offset: 0x20

		public SavedGameMetadataUpdate Build() { }

		public Builder WithUpdatedDescription(string description) { }

		public Builder WithUpdatedPlayedTime(TimeSpan newPlayedTime) { }

		public Builder WithUpdatedPngCoverImage(Byte[] newPngCoverImage) { }

	}

	private readonly bool mDescriptionUpdated; //Field offset: 0x0
	private readonly string mNewDescription; //Field offset: 0x8
	private readonly bool mCoverImageUpdated; //Field offset: 0x10
	private readonly Byte[] mNewPngCoverImage; //Field offset: 0x18
	private readonly Nullable<TimeSpan> mNewPlayedTime; //Field offset: 0x20

	public bool IsCoverImageUpdated
	{
		 get { } //Length: 8
	}

	public bool IsDescriptionUpdated
	{
		 get { } //Length: 8
	}

	public bool IsPlayedTimeUpdated
	{
		 get { } //Length: 60
	}

	public string UpdatedDescription
	{
		 get { } //Length: 8
	}

	public Nullable<TimeSpan> UpdatedPlayedTime
	{
		 get { } //Length: 12
	}

	public Byte[] UpdatedPngCoverImage
	{
		 get { } //Length: 8
	}

	private SavedGameMetadataUpdate(Builder builder) { }

	public bool get_IsCoverImageUpdated() { }

	public bool get_IsDescriptionUpdated() { }

	public bool get_IsPlayedTimeUpdated() { }

	public string get_UpdatedDescription() { }

	public Nullable<TimeSpan> get_UpdatedPlayedTime() { }

	public Byte[] get_UpdatedPngCoverImage() { }

}

