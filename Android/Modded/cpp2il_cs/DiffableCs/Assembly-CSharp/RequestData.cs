//Type is in global namespace

public struct RequestData
{
	public string url; //Field offset: 0x0
	public RequestType type; //Field offset: 0x8
	public List<IMultipartFormSection> postFields; //Field offset: 0x10
	public Dictionary<String, String> customHeaders; //Field offset: 0x18
	public Action<Dictionary`2<Int32, String>> callBack; //Field offset: 0x20
	public int timeout; //Field offset: 0x28

}

