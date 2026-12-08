namespace CloudOnce.Internal.Providers;

public interface ICloudProvider
{

	public bool CloudSaveEnabled
	{
		 get { } //Length: 0
		 set { } //Length: 0
	}

	public bool IsSignedIn
	{
		 get { } //Length: 0
	}

	public string PlayerDisplayName
	{
		 get { } //Length: 0
	}

	public string PlayerID
	{
		 get { } //Length: 0
	}

	public Texture2D PlayerImage
	{
		 get { } //Length: 0
	}

	public string ServiceName
	{
		 get { } //Length: 0
	}

	public ICloudStorageProvider Storage
	{
		 get { } //Length: 0
	}

	public bool get_CloudSaveEnabled() { }

	public bool get_IsSignedIn() { }

	public string get_PlayerDisplayName() { }

	public string get_PlayerID() { }

	public Texture2D get_PlayerImage() { }

	public string get_ServiceName() { }

	public ICloudStorageProvider get_Storage() { }

	public void Initialize(bool activateCloudSave = true, bool autoSignIn = true, bool autoCloudLoad = true) { }

	public void LoadUsers(String[] userIDs, Action<IUserProfile[]> callback) { }

	public void set_CloudSaveEnabled(bool value) { }

	public void SignIn(bool autoCloudLoad = true, UnityAction<Boolean> callback = null) { }

	public void SignOut() { }

}

