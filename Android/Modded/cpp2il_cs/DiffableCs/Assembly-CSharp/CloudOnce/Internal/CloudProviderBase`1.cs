namespace CloudOnce.Internal;

public abstract class CloudProviderBase : MonoBehaviour, ICloudProvider
{
	private static T s_instance; //Field offset: 0x0
	private float currentLoadTimer; //Field offset: 0x0
	[CompilerGenerated]
	private string <ServiceName>k__BackingField; //Field offset: 0x0

	public abstract bool CloudSaveEnabled
	{
		 get { } //Length: 0
		 set { } //Length: 0
	}

	public static T Instance
	{
		 get { } //Length: 1216
	}

	public abstract bool IsSignedIn
	{
		 get { } //Length: 0
	}

	public abstract string PlayerDisplayName
	{
		 get { } //Length: 0
	}

	public abstract string PlayerID
	{
		 get { } //Length: 0
	}

	public abstract Texture2D PlayerImage
	{
		 get { } //Length: 0
	}

	public override string ServiceName
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public abstract ICloudStorageProvider Storage
	{
		 get { } //Length: 0
		 set { } //Length: 0
	}

	protected CloudProviderBase`1() { }

	private void Awake() { }

	public abstract bool get_CloudSaveEnabled() { }

	public static T get_Instance() { }

	public abstract bool get_IsSignedIn() { }

	public abstract string get_PlayerDisplayName() { }

	public abstract string get_PlayerID() { }

	public abstract Texture2D get_PlayerImage() { }

	[CompilerGenerated]
	public override string get_ServiceName() { }

	public abstract ICloudStorageProvider get_Storage() { }

	public abstract void Initialize(bool activateCloudSave = true, bool autoSignIn = true, bool autoCloudLoad = true) { }

	public abstract void LoadUsers(String[] userIDs, Action<IUserProfile[]> callback) { }

	protected override void OnAwake() { }

	private void OnDestroy() { }

	protected override void OnOnDestroy() { }

	public abstract void set_CloudSaveEnabled(bool value) { }

	[CompilerGenerated]
	protected void set_ServiceName(string value) { }

	protected abstract void set_Storage(ICloudStorageProvider value) { }

	public abstract void SignIn(bool autoCloudLoad = true, UnityAction<Boolean> callback = null) { }

	public abstract void SignOut() { }

	private void Start() { }

	private void Update() { }

}

