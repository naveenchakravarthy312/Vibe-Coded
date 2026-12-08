namespace UnityEngine;

[NativeHeader("Runtime/Misc/CachingManager.h")]
[StaticAccessor("GetCachingManager()", StaticAccessorType::Dot (0))]
public sealed class Caching
{

	public static bool ready
	{
		[NativeName("GetIsReady")]
		 get { } //Length: 40
	}

	[NativeName("GetIsReady")]
	public static bool get_ready() { }

	public static bool IsVersionCached(string url, Hash128 hash) { }

	[NativeName("IsCached")]
	internal static bool IsVersionCached(string url, string assetBundleName, Hash128 hash) { }

	private static bool IsVersionCached_Injected(ref ManagedSpanWrapper url, ref ManagedSpanWrapper assetBundleName, in Hash128 hash) { }

}

