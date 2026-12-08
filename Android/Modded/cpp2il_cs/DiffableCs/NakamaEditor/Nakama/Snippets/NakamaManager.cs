namespace Nakama.Snippets;

public class NakamaManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Action<Task`1<ISession>> <>9__18_0; //Field offset: 0x8

		private static <>c() { }

		public <>c() { }

		internal void <Awake>b__18_0(Task<ISession> t) { }

	}

	private const string SessionPrefName = "nakama.session"; //Field offset: 0x0
	private const string SingletonName = "/[NakamaManager]"; //Field offset: 0x0
	private static readonly object Lock; //Field offset: 0x0
	private static NakamaManager _instance; //Field offset: 0x8
	[CompilerGenerated]
	private readonly IClient <Client>k__BackingField; //Field offset: 0x20
	[CompilerGenerated]
	private readonly ISocket <Socket>k__BackingField; //Field offset: 0x28
	[CompilerGenerated]
	private Task<ISession> <Session>k__BackingField; //Field offset: 0x30

	public IClient Client
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public static NakamaManager Instance
	{
		 get { } //Length: 756
	}

	public private Task<ISession> Session
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public ISocket Socket
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	private static NakamaManager() { }

	private NakamaManager() { }

	private Task<ISession> AuthenticateAsync() { }

	private void Awake() { }

	[CompilerGenerated]
	public IClient get_Client() { }

	public static NakamaManager get_Instance() { }

	[CompilerGenerated]
	public Task<ISession> get_Session() { }

	[CompilerGenerated]
	public ISocket get_Socket() { }

	private void OnApplicationQuit() { }

	[CompilerGenerated]
	private void set_Session(Task<ISession> value) { }

}

