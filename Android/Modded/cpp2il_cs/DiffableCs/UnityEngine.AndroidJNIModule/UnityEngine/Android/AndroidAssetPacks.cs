namespace UnityEngine.Android;

[NativeHeader("Modules/AndroidJNI/Public/AndroidAssetPacksBindingsHelpers.h")]
[StaticAccessor("AndroidAssetPacksBindingsHelpers", StaticAccessorType::DoubleColon (2))]
public static class AndroidAssetPacks
{
	private class AssetPackManagerDownloadStatusCallback : AndroidJavaProxy
	{
		[CompilerGenerated]
		private sealed class <>c
		{
			public static readonly <>c <>9; //Field offset: 0x0
			public static Func<String, String> <>9__2_0; //Field offset: 0x8
			public static Func<String, AndroidAssetPackStatus> <>9__2_1; //Field offset: 0x10

			private static <>c() { }

			public <>c() { }

			internal string <.ctor>b__2_0(string ap) { }

			internal AndroidAssetPackStatus <.ctor>b__2_1(string ap) { }

		}

		private Action<AndroidAssetPackInfo> m_Callback; //Field offset: 0x20
		private Dictionary<String, AndroidAssetPackStatus> m_AssetPacks; //Field offset: 0x28

		public AssetPackManagerDownloadStatusCallback(Action<AndroidAssetPackInfo> callback, String[] assetPacks) { }

		[Preserve]
		private void onStatusUpdate(string assetPackName, int assetPackStatus, long assetPackSize, long assetPackBytesDownloaded, int assetPackTransferProgress, int assetPackErrorCode) { }

	}

	private class AssetPackManagerMobileDataConfirmationCallback : AndroidJavaProxy
	{
		private Action<AndroidAssetPackUseMobileDataRequestResult> m_Callback; //Field offset: 0x20

		public AssetPackManagerMobileDataConfirmationCallback(Action<AndroidAssetPackUseMobileDataRequestResult> callback) { }

		[Preserve]
		private void onMobileDataConfirmationResult(bool allowed) { }

	}

	private class AssetPackManagerStatusQueryCallback : AndroidJavaProxy
	{
		private Action<UInt64, AndroidAssetPackState[]> m_Callback; //Field offset: 0x20
		private List<String> m_AssetPackNames; //Field offset: 0x28
		private List<AndroidAssetPackState> m_States; //Field offset: 0x30
		private long m_Size; //Field offset: 0x38

		public AssetPackManagerStatusQueryCallback(Action<UInt64, AndroidAssetPackState[]> callback, String[] assetPacks) { }

		[Preserve]
		private void onStatusResult(long totalBytes, String[] assetPackNames, Int32[] assetPackStatuses, Int32[] assetPackErrorCodes) { }

	}

	private static AndroidJavaObject s_JavaPlayAssetDeliveryWrapper; //Field offset: 0x0
	private static bool s_ApiMissing; //Field offset: 0x8

	private static AndroidJavaObject GetAssetPackManager() { }

}

