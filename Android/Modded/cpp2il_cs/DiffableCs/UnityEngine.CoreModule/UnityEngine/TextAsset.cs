namespace UnityEngine;

[NativeHeader("Runtime/Scripting/TextAsset.h")]
public class TextAsset : object
{
	public enum CreateOptions
	{
		None = 0,
		CreateNativeObject = 1,
	}

	private static class EncodingUtility
	{
		internal static readonly KeyValuePair<Byte[], Encoding>[] encodingLookup; //Field offset: 0x0
		internal static readonly Encoding targetEncoding; //Field offset: 0x8

		private static EncodingUtility() { }

	}


	public Byte[] bytes
	{
		 get { } //Length: 112
	}

	public string text
	{
		 get { } //Length: 60
	}

	public TextAsset() { }

	internal TextAsset(CreateOptions options, string text) { }

	internal static string DecodeString(Byte[] bytes) { }

	public Byte[] get_bytes() { }

	private static Byte[] get_bytes_Injected(IntPtr _unity_self) { }

	public string get_text() { }

	private static void Internal_CreateInstance(TextAsset self, string text) { }

	private static void Internal_CreateInstance_Injected(TextAsset self, ref ManagedSpanWrapper text) { }

	public virtual string ToString() { }

}

