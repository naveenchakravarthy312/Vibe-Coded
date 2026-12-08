//Type is in global namespace

public class MaxCmpService
{
	private static readonly MaxCmpService _instance; //Field offset: 0x0
	private static Action<MaxCmpError> _onCompletedAction; //Field offset: 0x8
	private static readonly AndroidJavaClass MaxUnityPluginClass; //Field offset: 0x10

	public bool HasSupportedCmp
	{
		 get { } //Length: 256
	}

	internal static MaxCmpService Instance
	{
		internal get { } //Length: 88
	}

	private static MaxCmpService() { }

	private MaxCmpService() { }

	public bool get_HasSupportedCmp() { }

	internal static MaxCmpService get_Instance() { }

	internal static void NotifyCompletedIfNeeded(Dictionary<String, Object> errorProps) { }

	public void ShowCmpForExistingUser(Action<MaxCmpError> onCompletedAction) { }

}

