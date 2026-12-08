namespace GooglePlayGames.BasicApi.Events;

public interface IEvent
{

	public ulong CurrentCount
	{
		 get { } //Length: 0
	}

	public string Description
	{
		 get { } //Length: 0
	}

	public string Id
	{
		 get { } //Length: 0
	}

	public string ImageUrl
	{
		 get { } //Length: 0
	}

	public string Name
	{
		 get { } //Length: 0
	}

	public EventVisibility Visibility
	{
		 get { } //Length: 0
	}

	public ulong get_CurrentCount() { }

	public string get_Description() { }

	public string get_Id() { }

	public string get_ImageUrl() { }

	public string get_Name() { }

	public EventVisibility get_Visibility() { }

}

