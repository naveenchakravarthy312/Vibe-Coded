namespace CloudOnce.Internal.Providers;

public sealed class DummyProvider : CloudProviderBase<DummyProvider>
{
	private CloudOnceEvents cloudOnceEvents; //Field offset: 0x30
	[CompilerGenerated]
	private ICloudStorageProvider <Storage>k__BackingField; //Field offset: 0x38

	public virtual bool CloudSaveEnabled
	{
		 get { } //Length: 8
		 set { } //Length: 4
	}

	public bool CloudSaveInitialized
	{
		 get { } //Length: 8
	}

	public virtual bool IsSignedIn
	{
		 get { } //Length: 8
	}

	public virtual string PlayerDisplayName
	{
		 get { } //Length: 64
	}

	public virtual string PlayerID
	{
		 get { } //Length: 64
	}

	public virtual Texture2D PlayerImage
	{
		 get { } //Length: 8
	}

	public virtual ICloudStorageProvider Storage
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public DummyProvider() { }

	public virtual bool get_CloudSaveEnabled() { }

	public bool get_CloudSaveInitialized() { }

	public virtual bool get_IsSignedIn() { }

	public virtual string get_PlayerDisplayName() { }

	public virtual string get_PlayerID() { }

	public virtual Texture2D get_PlayerImage() { }

	[CompilerGenerated]
	public virtual ICloudStorageProvider get_Storage() { }

	public virtual void Initialize(bool activateCloudSave = true, bool autoSignIn = true, bool autoCloudLoad = true) { }

	public void InternalInit(CloudOnceEvents events) { }

	public virtual void LoadUsers(String[] userIDs, Action<IUserProfile[]> callback) { }

	public virtual void set_CloudSaveEnabled(bool value) { }

	[CompilerGenerated]
	protected virtual void set_Storage(ICloudStorageProvider value) { }

	public virtual void SignIn(bool autoCloudLoad = true, UnityAction<Boolean> callback = null) { }

	public virtual void SignOut() { }

}

