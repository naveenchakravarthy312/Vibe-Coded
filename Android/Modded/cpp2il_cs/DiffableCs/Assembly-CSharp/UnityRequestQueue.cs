//Type is in global namespace

public class UnityRequestQueue
{
	private static readonly UnityRequestQueue _instance; //Field offset: 0x0
	private static readonly object _requestsLock; //Field offset: 0x8
	public static readonly object _requestCallback; //Field offset: 0x10
	private Queue<RequestData> _requests; //Field offset: 0x10

	public static UnityRequestQueue Instance
	{
		 get { } //Length: 88
	}

	private static UnityRequestQueue() { }

	private UnityRequestQueue() { }

	public RequestData DequeueRequest() { }

	public void EnqueueRequest(RequestData request) { }

	public static UnityRequestQueue get_Instance() { }

	public void PrintQueueContent() { }

	public int QueueSize() { }

}

