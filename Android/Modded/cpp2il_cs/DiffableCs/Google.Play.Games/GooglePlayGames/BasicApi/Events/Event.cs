namespace GooglePlayGames.BasicApi.Events;

internal class Event : IEvent
{
	private string mId; //Field offset: 0x10
	private string mName; //Field offset: 0x18
	private string mDescription; //Field offset: 0x20
	private string mImageUrl; //Field offset: 0x28
	private ulong mCurrentCount; //Field offset: 0x30
	private EventVisibility mVisibility; //Field offset: 0x38

	public override ulong CurrentCount
	{
		 get { } //Length: 8
	}

	public override string Description
	{
		 get { } //Length: 8
	}

	public override string Id
	{
		 get { } //Length: 8
	}

	public override string ImageUrl
	{
		 get { } //Length: 8
	}

	public override string Name
	{
		 get { } //Length: 8
	}

	public override EventVisibility Visibility
	{
		 get { } //Length: 8
	}

	internal Event(string id, string name, string description, string imageUrl, ulong currentCount, EventVisibility visibility) { }

	public override ulong get_CurrentCount() { }

	public override string get_Description() { }

	public override string get_Id() { }

	public override string get_ImageUrl() { }

	public override string get_Name() { }

	public override EventVisibility get_Visibility() { }

}

