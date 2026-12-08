namespace UnityEngine.Networking;

[NativeHeader("Modules/UnityWebRequestAssetBundle/Public/DownloadHandlerAssetBundle.h")]
public sealed class DownloadHandlerAssetBundle : DownloadHandler
{
	public static class BindingsMarshaller
	{

		public static IntPtr ConvertToNative(DownloadHandlerAssetBundle handler) { }

	}


	public AssetBundle assetBundle
	{
		 get { } //Length: 136
	}

	public DownloadHandlerAssetBundle(string url, Hash128 hash, uint crc) { }

	private static IntPtr CreateCached(DownloadHandlerAssetBundle obj, string url, string name, Hash128 hash, uint crc) { }

	private static IntPtr CreateCached_Injected(DownloadHandlerAssetBundle obj, ref ManagedSpanWrapper url, ref ManagedSpanWrapper name, in Hash128 hash, uint crc) { }

	public AssetBundle get_assetBundle() { }

	private static IntPtr get_assetBundle_Injected(IntPtr _unity_self) { }

	public static AssetBundle GetContent(UnityWebRequest www) { }

	protected virtual Byte[] GetData() { }

	protected virtual string GetText() { }

	private void InternalCreateAssetBundleCached(string url, string name, Hash128 hash, uint crc) { }

}

