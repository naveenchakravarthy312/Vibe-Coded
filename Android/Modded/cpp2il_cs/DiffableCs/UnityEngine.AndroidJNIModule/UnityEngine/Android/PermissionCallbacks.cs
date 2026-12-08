namespace UnityEngine.Android;

public class PermissionCallbacks : AndroidJavaProxy
{
	private enum Result
	{
		Dismissed = 0,
		Granted = 1,
		Denied = 2,
		DeniedDontAskAgain = 3,
	}

	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private Action<String> PermissionGranted; //Field offset: 0x20
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private Action<String> PermissionDenied; //Field offset: 0x28
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private Action<String> PermissionDeniedAndDontAskAgain; //Field offset: 0x30
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private Action<String> PermissionRequestDismissed; //Field offset: 0x38

	public event Action<String> PermissionDenied
	{
		[CompilerGenerated]
		 add { } //Length: 176
		[CompilerGenerated]
		 remove { } //Length: 176
	}

	[Obsolete("Unreliable. Query ShouldShowRequestPermissionRationale and use PermissionDenied event.", False)]
	public event Action<String> PermissionDeniedAndDontAskAgain
	{
		[CompilerGenerated]
		 add { } //Length: 176
		[CompilerGenerated]
		 remove { } //Length: 176
	}

	public event Action<String> PermissionGranted
	{
		[CompilerGenerated]
		 add { } //Length: 176
		[CompilerGenerated]
		 remove { } //Length: 176
	}

	public event Action<String> PermissionRequestDismissed
	{
		[CompilerGenerated]
		 add { } //Length: 176
		[CompilerGenerated]
		 remove { } //Length: 176
	}

	public PermissionCallbacks() { }

	[CompilerGenerated]
	public void add_PermissionDenied(Action<String> value) { }

	[CompilerGenerated]
	public void add_PermissionDeniedAndDontAskAgain(Action<String> value) { }

	[CompilerGenerated]
	public void add_PermissionGranted(Action<String> value) { }

	[CompilerGenerated]
	public void add_PermissionRequestDismissed(Action<String> value) { }

	public virtual IntPtr Invoke(string methodName, IntPtr javaArgs) { }

	private void onPermissionResult(IntPtr javaArgs) { }

	[CompilerGenerated]
	public void remove_PermissionDenied(Action<String> value) { }

	[CompilerGenerated]
	public void remove_PermissionDeniedAndDontAskAgain(Action<String> value) { }

	[CompilerGenerated]
	public void remove_PermissionGranted(Action<String> value) { }

	[CompilerGenerated]
	public void remove_PermissionRequestDismissed(Action<String> value) { }

}

