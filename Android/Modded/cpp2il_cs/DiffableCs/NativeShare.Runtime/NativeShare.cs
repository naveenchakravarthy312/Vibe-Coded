//Type is in global namespace

public class NativeShare
{
	internal enum ShareResult
	{
		Unknown = 0,
		Shared = 1,
		NotShared = 2,
	}

	internal sealed class ShareResultCallback : MulticastDelegate
	{

		public ShareResultCallback(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(ShareResult result, string shareTarget, AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke(ShareResult result, string shareTarget) { }

	}

	private static AndroidJavaClass m_ajc; //Field offset: 0x0
	private static AndroidJavaObject m_context; //Field offset: 0x8
	private string subject; //Field offset: 0x10
	private string text; //Field offset: 0x18
	private string title; //Field offset: 0x20
	private string url; //Field offset: 0x28
	private readonly List<String> emailRecipients; //Field offset: 0x30
	private readonly List<String> targetPackages; //Field offset: 0x38
	private readonly List<String> targetClasses; //Field offset: 0x40
	private readonly List<String> files; //Field offset: 0x48
	private readonly List<String> mimes; //Field offset: 0x50
	private ShareResultCallback callback; //Field offset: 0x58

	private static AndroidJavaClass AJC
	{
		private get { } //Length: 180
	}

	private static AndroidJavaObject Context
	{
		private get { } //Length: 464
	}

	public NativeShare() { }

	public NativeShare AddEmailRecipient(string emailAddress) { }

	public NativeShare AddFile(string filePath, string mime = null) { }

	public NativeShare AddFile(Texture2D texture, string createdFileName = "Image.png") { }

	public NativeShare AddTarget(string androidPackageName, string androidClassName = null) { }

	private string CombineURLWithText() { }

	public static bool FindTarget(out string androidPackageName, out string androidClassName, string packageNameRegex, string classNameRegex = null) { }

	private static AndroidJavaClass get_AJC() { }

	private static AndroidJavaObject get_Context() { }

	private Byte[] GetTextureBytes(Texture2D texture, bool isJpeg) { }

	private Byte[] GetTextureBytesFromCopy(Texture2D texture, bool isJpeg) { }

	private string GetURLWithScheme() { }

	public NativeShare SetCallback(ShareResultCallback callback) { }

	public NativeShare SetSubject(string subject) { }

	public NativeShare SetText(string text) { }

	public NativeShare SetTitle(string title) { }

	public NativeShare SetUrl(string url) { }

	public void Share() { }

	public static bool TargetExists(string androidPackageName, string androidClassName = null) { }

}

