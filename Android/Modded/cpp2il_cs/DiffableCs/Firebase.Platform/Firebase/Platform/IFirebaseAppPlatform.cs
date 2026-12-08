namespace Firebase.Platform;

internal interface IFirebaseAppPlatform
{

	public object AppObject
	{
		 get { } //Length: 0
	}

	public Uri DatabaseUrl
	{
		 get { } //Length: 0
	}

	public string Name
	{
		 get { } //Length: 0
	}

	public object get_AppObject() { }

	public Uri get_DatabaseUrl() { }

	public string get_Name() { }

}

