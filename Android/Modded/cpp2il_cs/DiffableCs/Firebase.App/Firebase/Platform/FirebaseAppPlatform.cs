namespace Firebase.Platform;

internal class FirebaseAppPlatform : IFirebaseAppPlatform
{
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private WeakReference <app>k__BackingField; //Field offset: 0x10

	private WeakReference app
	{
		[CompilerGenerated]
		private get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	internal FirebaseApp App
	{
		internal get { } //Length: 92
	}

	public override object AppObject
	{
		 get { } //Length: 156
	}

	public override Uri DatabaseUrl
	{
		 get { } //Length: 36
	}

	public override string Name
	{
		 get { } //Length: 28
	}

	internal FirebaseAppPlatform(FirebaseApp wrappedApp) { }

	[CompilerGenerated]
	private WeakReference get_app() { }

	internal FirebaseApp get_App() { }

	public override object get_AppObject() { }

	public override Uri get_DatabaseUrl() { }

	public override string get_Name() { }

	[CompilerGenerated]
	private void set_app(WeakReference value) { }

}

