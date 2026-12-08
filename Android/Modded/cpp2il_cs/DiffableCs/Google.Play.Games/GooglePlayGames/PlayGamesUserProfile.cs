namespace GooglePlayGames;

public class PlayGamesUserProfile : IUserProfile
{
	[CompilerGenerated]
	private sealed class <LoadImage>d__23 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public PlayGamesUserProfile <>4__this; //Field offset: 0x20
		private UnityWebRequest <www>5__2; //Field offset: 0x28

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
		public <LoadImage>d__23(int <>1__state) { }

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

	private string mDisplayName; //Field offset: 0x10
	private string mPlayerId; //Field offset: 0x18
	private string mAvatarUrl; //Field offset: 0x20
	private bool mIsFriend; //Field offset: 0x28
	private bool mImageLoading; //Field offset: 0x29
	private Texture2D mImage; //Field offset: 0x30

	public string AvatarURL
	{
		 get { } //Length: 8
	}

	public string gameId
	{
		 get { } //Length: 8
	}

	public override string id
	{
		 get { } //Length: 8
	}

	public override Texture2D image
	{
		 get { } //Length: 296
	}

	public override bool isFriend
	{
		 get { } //Length: 8
	}

	public override UserState state
	{
		 get { } //Length: 8
	}

	public override string userName
	{
		 get { } //Length: 8
	}

	internal PlayGamesUserProfile(string displayName, string playerId, string avatarUrl) { }

	internal PlayGamesUserProfile(string displayName, string playerId, string avatarUrl, bool isFriend) { }

	public virtual bool Equals(object obj) { }

	public string get_AvatarURL() { }

	public string get_gameId() { }

	public override string get_id() { }

	public override Texture2D get_image() { }

	public override bool get_isFriend() { }

	public override UserState get_state() { }

	public override string get_userName() { }

	public virtual int GetHashCode() { }

	[IteratorStateMachine(typeof(<LoadImage>d__23))]
	internal IEnumerator LoadImage() { }

	protected void ResetIdentity(string displayName, string playerId, string avatarUrl) { }

	private void setAvatarUrl(string avatarUrl) { }

	public virtual string ToString() { }

}

