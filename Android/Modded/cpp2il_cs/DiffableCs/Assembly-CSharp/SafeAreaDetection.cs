//Type is in global namespace

public class SafeAreaDetection : MonoBehaviour
{
	internal sealed class SafeAreaChanged : MulticastDelegate
	{

		public SafeAreaChanged(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(Rect safeArea, AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke(Rect safeArea) { }

	}

	[CompilerGenerated]
	private static SafeAreaChanged OnSafeAreaChanged; //Field offset: 0x0
	private Rect _safeArea; //Field offset: 0x20

	public static event SafeAreaChanged OnSafeAreaChanged
	{
		[CompilerGenerated]
		 add { } //Length: 184
		[CompilerGenerated]
		 remove { } //Length: 184
	}

	public SafeAreaDetection() { }

	[CompilerGenerated]
	public static void add_OnSafeAreaChanged(SafeAreaChanged value) { }

	private void Awake() { }

	[CompilerGenerated]
	public static void remove_OnSafeAreaChanged(SafeAreaChanged value) { }

	private void Update() { }

}

