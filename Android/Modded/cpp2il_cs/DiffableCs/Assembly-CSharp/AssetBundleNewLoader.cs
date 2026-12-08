//Type is in global namespace

public class AssetBundleNewLoader : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <DelayLoad>d__19 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public AssetBundleNewLoader <>4__this; //Field offset: 0x20

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		[DebuggerHidden]
		public <DelayLoad>d__19(int <>1__state) { }

		private override bool MoveNext() { }

		[DebuggerHidden]
		private override object System.Collections.Generic.IEnumerator<System.Object>.get_Current() { }

		[DebuggerHidden]
		private override object System.Collections.IEnumerator.get_Current() { }

		[DebuggerHidden]
		private override void System.Collections.IEnumerator.Reset() { }

		[DebuggerHidden]
		private override void System.IDisposable.Dispose() { }

	}

	[CompilerGenerated]
	private sealed class <DownloadBundle>d__21 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public string bundleName; //Field offset: 0x20
		public Action<UnityWebRequest> bundle; //Field offset: 0x28
		public AssetBundleNewLoader <>4__this; //Field offset: 0x30
		private string <bundleURL>5__2; //Field offset: 0x38
		private UnityWebRequest <manifest>5__3; //Field offset: 0x40
		private Hash128 <hashString>5__4; //Field offset: 0x48
		private UnityWebRequest <readedBundle>5__5; //Field offset: 0x58
		private UnityWebRequest <assetBundle>5__6; //Field offset: 0x60

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		[DebuggerHidden]
		public <DownloadBundle>d__21(int <>1__state) { }

		private override bool MoveNext() { }

		[DebuggerHidden]
		private override object System.Collections.Generic.IEnumerator<System.Object>.get_Current() { }

		[DebuggerHidden]
		private override object System.Collections.IEnumerator.get_Current() { }

		[DebuggerHidden]
		private override void System.Collections.IEnumerator.Reset() { }

		[DebuggerHidden]
		private override void System.IDisposable.Dispose() { }

	}

	[CompilerGenerated]
	private sealed class <WaitAndTryAgain>d__20 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public string bundle; //Field offset: 0x20
		public AssetBundleNewLoader <>4__this; //Field offset: 0x28

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		[DebuggerHidden]
		public <WaitAndTryAgain>d__20(int <>1__state) { }

		private override bool MoveNext() { }

		[DebuggerHidden]
		private override object System.Collections.Generic.IEnumerator<System.Object>.get_Current() { }

		[DebuggerHidden]
		private override object System.Collections.IEnumerator.get_Current() { }

		[DebuggerHidden]
		private override void System.Collections.IEnumerator.Reset() { }

		[DebuggerHidden]
		private override void System.IDisposable.Dispose() { }

	}

	public static AssetBundleNewLoader ins; //Field offset: 0x0
	private static bool isSceneDownloaded; //Field offset: 0x8
	public GameObject eventIcon; //Field offset: 0x20
	public Dictionary<String, TextAsset> Repositories; //Field offset: 0x28
	public GameObject[] Isometric; //Field offset: 0x30
	public GameObject[] TopDown; //Field offset: 0x38
	private Single[] progress; //Field offset: 0x40
	private int curTask; //Field offset: 0x48
	private bool isDownloading; //Field offset: 0x4C
	private bool canLoadEvent; //Field offset: 0x4D
	private bool eventClicked; //Field offset: 0x4E

	public AssetBundleNewLoader() { }

	[CompilerGenerated]
	private void <DownloadAndCacheCars>b__16_0(UnityWebRequest callBack) { }

	[CompilerGenerated]
	private void <DownloadAndCacheRepsitory>b__15_0(UnityWebRequest callBack) { }

	[CompilerGenerated]
	private void <DownloadAndCacheScene>b__17_0(UnityWebRequest callBack) { }

	private void Awake() { }

	[IteratorStateMachine(typeof(<DelayLoad>d__19))]
	private IEnumerator DelayLoad() { }

	private void DownloadAndCacheCars() { }

	private void DownloadAndCacheRepsitory() { }

	private void DownloadAndCacheScene() { }

	[IteratorStateMachine(typeof(<DownloadBundle>d__21))]
	private IEnumerator DownloadBundle(string bundleName, Action<UnityWebRequest> bundle) { }

	public void LoadEventScene() { }

	private void Start() { }

	public void StartLoading() { }

	public void Update() { }

	[IteratorStateMachine(typeof(<WaitAndTryAgain>d__20))]
	private IEnumerator WaitAndTryAgain(string bundle) { }

}

