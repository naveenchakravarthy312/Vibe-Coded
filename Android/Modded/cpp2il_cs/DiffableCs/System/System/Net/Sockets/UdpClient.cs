namespace System.Net.Sockets;

public class UdpClient : IDisposable
{
	private const int MaxUDPSize = 65536; //Field offset: 0x0
	private Socket m_ClientSocket; //Field offset: 0x10
	private bool m_Active; //Field offset: 0x18
	private Byte[] m_Buffer; //Field offset: 0x20
	private AddressFamily m_Family; //Field offset: 0x28
	private bool m_CleanedUp; //Field offset: 0x2C
	private bool m_IsBroadcast; //Field offset: 0x2D

	public Socket Client
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public UdpClient() { }

	public UdpClient(AddressFamily family) { }

	public UdpClient(IPEndPoint localEP) { }

	private void CheckForBroadcast(IPAddress ipAddress) { }

	public void Close() { }

	private void createClientSocket() { }

	public override void Dispose() { }

	protected override void Dispose(bool disposing) { }

	private void FreeResources() { }

	public Socket get_Client() { }

	private static bool IsBroadcast(IPAddress address) { }

	public Byte[] Receive(ref IPEndPoint remoteEP) { }

	public int Send(Byte[] dgram, int bytes, string hostname, int port) { }

	public void set_Client(Socket value) { }

}

