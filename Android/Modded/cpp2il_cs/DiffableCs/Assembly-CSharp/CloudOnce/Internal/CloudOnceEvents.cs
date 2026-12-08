namespace CloudOnce.Internal;

public class CloudOnceEvents
{
	[CompilerGenerated]
	private UnityAction OnInitializeComplete; //Field offset: 0x10
	[CompilerGenerated]
	private UnityAction<Boolean> OnSignedInChanged; //Field offset: 0x18
	[CompilerGenerated]
	private UnityAction OnSignInFailed; //Field offset: 0x20
	[CompilerGenerated]
	private UnityAction<Texture2D> OnPlayerImageDownloaded; //Field offset: 0x28
	[CompilerGenerated]
	private UnityAction<Boolean> OnCloudSaveComplete; //Field offset: 0x30
	[CompilerGenerated]
	private UnityAction<Boolean> OnCloudLoadComplete; //Field offset: 0x38
	[CompilerGenerated]
	private UnityAction<String[]> OnNewCloudValues; //Field offset: 0x40

	public event UnityAction<Boolean> OnCloudLoadComplete
	{
		[CompilerGenerated]
		 add { } //Length: 176
		[CompilerGenerated]
		 remove { } //Length: 176
	}

	public event UnityAction<Boolean> OnCloudSaveComplete
	{
		[CompilerGenerated]
		 add { } //Length: 176
		[CompilerGenerated]
		 remove { } //Length: 176
	}

	public event UnityAction OnInitializeComplete
	{
		[CompilerGenerated]
		 add { } //Length: 156
		[CompilerGenerated]
		 remove { } //Length: 156
	}

	public event UnityAction<String[]> OnNewCloudValues
	{
		[CompilerGenerated]
		 add { } //Length: 176
		[CompilerGenerated]
		 remove { } //Length: 176
	}

	public event UnityAction<Texture2D> OnPlayerImageDownloaded
	{
		[CompilerGenerated]
		 add { } //Length: 176
		[CompilerGenerated]
		 remove { } //Length: 176
	}

	public event UnityAction<Boolean> OnSignedInChanged
	{
		[CompilerGenerated]
		 add { } //Length: 176
		[CompilerGenerated]
		 remove { } //Length: 176
	}

	public event UnityAction OnSignInFailed
	{
		[CompilerGenerated]
		 add { } //Length: 156
		[CompilerGenerated]
		 remove { } //Length: 156
	}

	public CloudOnceEvents() { }

	[CompilerGenerated]
	public void add_OnCloudLoadComplete(UnityAction<Boolean> value) { }

	[CompilerGenerated]
	public void add_OnCloudSaveComplete(UnityAction<Boolean> value) { }

	[CompilerGenerated]
	public void add_OnInitializeComplete(UnityAction value) { }

	[CompilerGenerated]
	public void add_OnNewCloudValues(UnityAction<String[]> value) { }

	[CompilerGenerated]
	public void add_OnPlayerImageDownloaded(UnityAction<Texture2D> value) { }

	[CompilerGenerated]
	public void add_OnSignedInChanged(UnityAction<Boolean> value) { }

	[CompilerGenerated]
	public void add_OnSignInFailed(UnityAction value) { }

	public void RaiseOnCloudLoadComplete(bool success) { }

	public void RaiseOnCloudSaveComplete(bool success) { }

	public void RaiseOnInitializeComplete() { }

	public void RaiseOnNewCloudValues(String[] changedKeys) { }

	public void RaiseOnPlayerImageDownloaded(Texture2D playerImage) { }

	public void RaiseOnSignedInChanged(bool isSignedIn) { }

	public void RaiseOnSignInFailed() { }

	[CompilerGenerated]
	public void remove_OnCloudLoadComplete(UnityAction<Boolean> value) { }

	[CompilerGenerated]
	public void remove_OnCloudSaveComplete(UnityAction<Boolean> value) { }

	[CompilerGenerated]
	public void remove_OnInitializeComplete(UnityAction value) { }

	[CompilerGenerated]
	public void remove_OnNewCloudValues(UnityAction<String[]> value) { }

	[CompilerGenerated]
	public void remove_OnPlayerImageDownloaded(UnityAction<Texture2D> value) { }

	[CompilerGenerated]
	public void remove_OnSignedInChanged(UnityAction<Boolean> value) { }

	[CompilerGenerated]
	public void remove_OnSignInFailed(UnityAction value) { }

}

