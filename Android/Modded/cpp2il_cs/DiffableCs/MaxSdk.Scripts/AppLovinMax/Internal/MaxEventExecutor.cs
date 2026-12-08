namespace AppLovinMax.Internal;

public class MaxEventExecutor : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass6_0
	{
		public UnityEvent unityEvent; //Field offset: 0x10

		public <>c__DisplayClass6_0() { }

		internal void <InvokeOnMainThread>b__0() { }

	}

	private struct MaxAction
	{
		public readonly Action ActionToExecute; //Field offset: 0x0
		public readonly string EventName; //Field offset: 0x8

		public MaxAction(Action actionToExecute, string nameOfEvent) { }

	}

	private static MaxEventExecutor _instance; //Field offset: 0x0
	private static readonly List<MaxAction> AdEventsQueue; //Field offset: 0x8
	private static bool _adEventsQueueEmpty; //Field offset: 0x10

	private static MaxEventExecutor() { }

	public MaxEventExecutor() { }

	public void Disable() { }

	public static void ExecuteOnMainThread(Action action, string eventName) { }

	public static void InitializeIfNeeded() { }

	public static void InvokeOnMainThread(UnityEvent unityEvent, string eventName) { }

	public void Update() { }

}

