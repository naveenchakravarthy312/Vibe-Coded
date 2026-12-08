namespace UnityEngine.Android;

[NativeHeader("Modules/AndroidJNI/Public/AndroidApplication.bindings.h")]
[StaticAccessor("AndroidApplication", StaticAccessorType::DoubleColon (2))]
public static class AndroidApplication
{
	private static SynchronizationContext m_MainThreadSynchronizationContext; //Field offset: 0x0
	private static AndroidJavaObjectUnityOwned m_Activity; //Field offset: 0x8
	private static AndroidConfiguration m_CurrentConfiguration; //Field offset: 0x10
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private static Action<AndroidConfiguration> onConfigurationChanged; //Field offset: 0x18

	public static AndroidJavaObject currentActivity
	{
		 get { } //Length: 188
	}

	private static IntPtr CurrentActivityRaw
	{
		[ThreadSafe]
		private get { } //Length: 40
	}

	internal static IntPtr UnityPlayerRaw
	{
		[ThreadSafe]
		internal get { } //Length: 40
	}

	[RequiredByNativeCode(GenerateProxy = True)]
	private static void AcquireMainThreadSynchronizationContext() { }

	[RequiredByNativeCode(GenerateProxy = True)]
	private static void DispatchConfigurationChanged(bool notifySubscribers) { }

	public static AndroidJavaObject get_currentActivity() { }

	[ThreadSafe]
	private static IntPtr get_CurrentActivityRaw() { }

	[ThreadSafe]
	internal static IntPtr get_UnityPlayerRaw() { }

	[RequiredByNativeCode(GenerateProxy = True)]
	private static AndroidConfiguration GetCurrentConfiguration() { }

	[RequiredByNativeCode(GenerateProxy = True)]
	private static void SetCurrentConfiguration(AndroidConfiguration config) { }

}

