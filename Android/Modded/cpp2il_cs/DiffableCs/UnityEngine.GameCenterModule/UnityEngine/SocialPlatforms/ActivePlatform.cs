namespace UnityEngine.SocialPlatforms;

[Obsolete("ActivePlatform is deprecated and will be removed in a future release.", False)]
internal static class ActivePlatform
{
	private static ISocialPlatform _active; //Field offset: 0x0

	internal static ISocialPlatform Instance
	{
		internal get { } //Length: 120
		internal set { } //Length: 88
	}

	internal static ISocialPlatform get_Instance() { }

	private static ISocialPlatform SelectSocialPlatform() { }

	internal static void set_Instance(ISocialPlatform value) { }

}

