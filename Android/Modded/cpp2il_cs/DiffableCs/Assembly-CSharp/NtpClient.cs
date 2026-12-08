//Type is in global namespace

public class NtpClient : IDisposable
{
	private readonly string _server; //Field offset: 0x10
	private Socket _socket; //Field offset: 0x18
	private bool disposedValue; //Field offset: 0x20

	public NtpClient() { }

	public NtpClient(string server) { }

	protected override void Dispose(bool disposing) { }

	public override void Dispose() { }

	public DateTime GetNetworkTime() { }

	private uint SwapEndianness(ulong x) { }

}

