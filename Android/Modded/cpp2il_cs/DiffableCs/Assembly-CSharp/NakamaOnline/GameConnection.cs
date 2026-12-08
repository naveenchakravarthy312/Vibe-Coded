namespace NakamaOnline;

[CreateAssetMenu(fileName = "GameConnection", menuName = "NakamaOnline/GameConnection")]
public class GameConnection : ScriptableObject
{
	private IClient _client; //Field offset: 0x18
	[CompilerGenerated]
	private ISession <Session>k__BackingField; //Field offset: 0x20
	[CompilerGenerated]
	private IApiAccount <Account>k__BackingField; //Field offset: 0x28
	private ISocket _socket; //Field offset: 0x30

	public IApiAccount Account
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public IClient Client
	{
		 get { } //Length: 8
	}

	public ISession Session
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public ISocket Socket
	{
		 get { } //Length: 8
	}

	public GameConnection() { }

	[CompilerGenerated]
	public IApiAccount get_Account() { }

	public IClient get_Client() { }

	[CompilerGenerated]
	public ISession get_Session() { }

	public ISocket get_Socket() { }

	public void Init(IClient client, ISocket socket, IApiAccount account, ISession session) { }

	[CompilerGenerated]
	public void set_Account(IApiAccount value) { }

	[CompilerGenerated]
	public void set_Session(ISession value) { }

}

