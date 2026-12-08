namespace NakamaOnline;

public class ServerInfo
{
	public string scheme; //Field offset: 0x10
	public string host; //Field offset: 0x18
	public string serverKey; //Field offset: 0x20
	public int port; //Field offset: 0x28
	public int clientTimeOut; //Field offset: 0x2C

	public ServerInfo() { }

}

