namespace GooglePlayGames.OurUtils;

public class PlayGamesHelperObject : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass10_0
	{
		public IEnumerator action; //Field offset: 0x10

		public <>c__DisplayClass10_0() { }

		internal void <RunCoroutine>b__0() { }

	}

	private static PlayGamesHelperObject instance; //Field offset: 0x0
	private static bool sIsDummy; //Field offset: 0x8
	private static List<Action> sQueue; //Field offset: 0x10
	private static bool sQueueEmpty; //Field offset: 0x18
	private static List<Action`1<Boolean>> sPauseCallbackList; //Field offset: 0x20
	private static List<Action`1<Boolean>> sFocusCallbackList; //Field offset: 0x28
	private List<Action> localQueue; //Field offset: 0x20

	private static PlayGamesHelperObject() { }

	public PlayGamesHelperObject() { }

	public static void AddFocusCallback(Action<Boolean> callback) { }

	public static void AddPauseCallback(Action<Boolean> callback) { }

	public void Awake() { }

	public static void CreateObject() { }

	public void OnApplicationFocus(bool focused) { }

	public void OnApplicationPause(bool paused) { }

	public void OnDisable() { }

	public static bool RemoveFocusCallback(Action<Boolean> callback) { }

	public static bool RemovePauseCallback(Action<Boolean> callback) { }

	public static void RunCoroutine(IEnumerator action) { }

	public static void RunOnGameThread(Action action) { }

	public void Update() { }

}

