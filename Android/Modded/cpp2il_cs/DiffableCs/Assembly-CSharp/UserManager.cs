//Type is in global namespace

public class UserManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <LoadFlagId>d__18 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public UserManager <>4__this; //Field offset: 0x20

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
		public <LoadFlagId>d__18(int <>1__state) { }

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
	private sealed class <LoadPofileId>d__17 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public UserManager <>4__this; //Field offset: 0x20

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
		public <LoadPofileId>d__17(int <>1__state) { }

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

	public static UserManager ins; //Field offset: 0x0
	public static string userName; //Field offset: 0x8
	public int profileId; //Field offset: 0x20
	public Sprite profileImage; //Field offset: 0x28
	public int flagId; //Field offset: 0x30
	public Sprite profileFlag; //Field offset: 0x38

	public UserManager() { }

	private void Awake() { }

	public string GenerateNewUserName() { }

	public int GetFlagId() { }

	public Sprite GetProfileFlag() { }

	public int GetProfileId() { }

	public Sprite GetProfileImage() { }

	public static string GetUserName() { }

	[IteratorStateMachine(typeof(<LoadFlagId>d__18))]
	public IEnumerator LoadFlagId() { }

	[IteratorStateMachine(typeof(<LoadPofileId>d__17))]
	public IEnumerator LoadPofileId() { }

	public void SaveUserNameAndProfileId() { }

	public void SetFlagInfo(Sprite pic, int index) { }

	public void SetProfileInfo(Sprite pic, int index) { }

	public void SetUsername(string username) { }

}

