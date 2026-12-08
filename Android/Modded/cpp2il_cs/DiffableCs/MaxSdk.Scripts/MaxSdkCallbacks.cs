//Type is in global namespace

public static class MaxSdkCallbacks
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass15_0
	{
		public Action<T> evt; //Field offset: 0x0
		public T param; //Field offset: 0x0

		public <>c__DisplayClass15_0`1() { }

		internal void <InvokeEvent>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass16_0
	{
		public Action<T1, T2> evt; //Field offset: 0x0
		public T1 param1; //Field offset: 0x0
		public T2 param2; //Field offset: 0x0

		public <>c__DisplayClass16_0`2() { }

		internal void <InvokeEvent>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass17_0
	{
		public Action<T1, T2, T3> evt; //Field offset: 0x0
		public T1 param1; //Field offset: 0x0
		public T2 param2; //Field offset: 0x0
		public T3 param3; //Field offset: 0x0

		public <>c__DisplayClass17_0`3() { }

		internal void <InvokeEvent>b__0() { }

	}

	internal static class AppOpen
	{
		internal static Action<String, AdInfo> onAdLoadedEvent; //Field offset: 0x0
		internal static Action<String, ErrorInfo> onAdLoadFailedEvent; //Field offset: 0x8
		internal static Action<String, AdInfo> onAdDisplayedEvent; //Field offset: 0x10
		internal static Action<String, ErrorInfo, AdInfo> onAdDisplayFailedEvent; //Field offset: 0x18
		internal static Action<String, AdInfo> onAdClickedEvent; //Field offset: 0x20
		internal static Action<String, AdInfo> onAdRevenuePaidEvent; //Field offset: 0x28
		internal static Action<String, AdInfo, AdInfo> onExpiredAdReloadedEvent; //Field offset: 0x30
		internal static Action<String, AdInfo> onAdHiddenEvent; //Field offset: 0x38

		public static event Action<String, AdInfo> OnAdClickedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo> OnAdDisplayedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, ErrorInfo, AdInfo> OnAdDisplayFailedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo> OnAdHiddenEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo> OnAdLoadedEvent
		{
			 add { } //Length: 268
			 remove { } //Length: 268
		}

		public static event Action<String, ErrorInfo> OnAdLoadFailedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo> OnAdRevenuePaidEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo, AdInfo> OnExpiredAdReloadedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static void add_OnAdClickedEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdDisplayedEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdDisplayFailedEvent(Action<String, ErrorInfo, AdInfo> value) { }

		public static void add_OnAdHiddenEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdLoadedEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdLoadFailedEvent(Action<String, ErrorInfo> value) { }

		public static void add_OnAdRevenuePaidEvent(Action<String, AdInfo> value) { }

		public static void add_OnExpiredAdReloadedEvent(Action<String, AdInfo, AdInfo> value) { }

		public static void remove_OnAdClickedEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdDisplayedEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdDisplayFailedEvent(Action<String, ErrorInfo, AdInfo> value) { }

		public static void remove_OnAdHiddenEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdLoadedEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdLoadFailedEvent(Action<String, ErrorInfo> value) { }

		public static void remove_OnAdRevenuePaidEvent(Action<String, AdInfo> value) { }

		public static void remove_OnExpiredAdReloadedEvent(Action<String, AdInfo, AdInfo> value) { }

	}

	internal static class Banner
	{
		internal static Action<String, AdInfo> onAdLoadedEvent; //Field offset: 0x0
		internal static Action<String, ErrorInfo> onAdLoadFailedEvent; //Field offset: 0x8
		internal static Action<String, AdInfo> onAdClickedEvent; //Field offset: 0x10
		internal static Action<String, AdInfo> onAdRevenuePaidEvent; //Field offset: 0x18
		internal static Action<String, String, AdInfo> onAdReviewCreativeIdGeneratedEvent; //Field offset: 0x20
		internal static Action<String, AdInfo> onAdExpandedEvent; //Field offset: 0x28
		internal static Action<String, AdInfo> onAdCollapsedEvent; //Field offset: 0x30

		public static event Action<String, AdInfo> OnAdClickedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo> OnAdCollapsedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo> OnAdExpandedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo> OnAdLoadedEvent
		{
			 add { } //Length: 268
			 remove { } //Length: 268
		}

		public static event Action<String, ErrorInfo> OnAdLoadFailedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo> OnAdRevenuePaidEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, String, AdInfo> OnAdReviewCreativeIdGeneratedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static void add_OnAdClickedEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdCollapsedEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdExpandedEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdLoadedEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdLoadFailedEvent(Action<String, ErrorInfo> value) { }

		public static void add_OnAdRevenuePaidEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdReviewCreativeIdGeneratedEvent(Action<String, String, AdInfo> value) { }

		public static void remove_OnAdClickedEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdCollapsedEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdExpandedEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdLoadedEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdLoadFailedEvent(Action<String, ErrorInfo> value) { }

		public static void remove_OnAdRevenuePaidEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdReviewCreativeIdGeneratedEvent(Action<String, String, AdInfo> value) { }

	}

	internal static class Interstitial
	{
		internal static Action<String, AdInfo> onAdLoadedEvent; //Field offset: 0x0
		internal static Action<String, ErrorInfo> onAdLoadFailedEvent; //Field offset: 0x8
		internal static Action<String, AdInfo> onAdDisplayedEvent; //Field offset: 0x10
		internal static Action<String, ErrorInfo, AdInfo> onAdDisplayFailedEvent; //Field offset: 0x18
		internal static Action<String, AdInfo> onAdClickedEvent; //Field offset: 0x20
		internal static Action<String, AdInfo> onAdRevenuePaidEvent; //Field offset: 0x28
		internal static Action<String, AdInfo, AdInfo> onExpiredAdReloadedEvent; //Field offset: 0x30
		internal static Action<String, String, AdInfo> onAdReviewCreativeIdGeneratedEvent; //Field offset: 0x38
		internal static Action<String, AdInfo> onAdHiddenEvent; //Field offset: 0x40

		public static event Action<String, AdInfo> OnAdClickedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo> OnAdDisplayedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, ErrorInfo, AdInfo> OnAdDisplayFailedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo> OnAdHiddenEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo> OnAdLoadedEvent
		{
			 add { } //Length: 268
			 remove { } //Length: 268
		}

		public static event Action<String, ErrorInfo> OnAdLoadFailedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo> OnAdRevenuePaidEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, String, AdInfo> OnAdReviewCreativeIdGeneratedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo, AdInfo> OnExpiredAdReloadedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static void add_OnAdClickedEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdDisplayedEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdDisplayFailedEvent(Action<String, ErrorInfo, AdInfo> value) { }

		public static void add_OnAdHiddenEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdLoadedEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdLoadFailedEvent(Action<String, ErrorInfo> value) { }

		public static void add_OnAdRevenuePaidEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdReviewCreativeIdGeneratedEvent(Action<String, String, AdInfo> value) { }

		public static void add_OnExpiredAdReloadedEvent(Action<String, AdInfo, AdInfo> value) { }

		public static void remove_OnAdClickedEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdDisplayedEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdDisplayFailedEvent(Action<String, ErrorInfo, AdInfo> value) { }

		public static void remove_OnAdHiddenEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdLoadedEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdLoadFailedEvent(Action<String, ErrorInfo> value) { }

		public static void remove_OnAdRevenuePaidEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdReviewCreativeIdGeneratedEvent(Action<String, String, AdInfo> value) { }

		public static void remove_OnExpiredAdReloadedEvent(Action<String, AdInfo, AdInfo> value) { }

	}

	internal static class MRec
	{
		internal static Action<String, AdInfo> onAdLoadedEvent; //Field offset: 0x0
		internal static Action<String, ErrorInfo> onAdLoadFailedEvent; //Field offset: 0x8
		internal static Action<String, AdInfo> onAdClickedEvent; //Field offset: 0x10
		internal static Action<String, AdInfo> onAdRevenuePaidEvent; //Field offset: 0x18
		internal static Action<String, String, AdInfo> onAdReviewCreativeIdGeneratedEvent; //Field offset: 0x20
		internal static Action<String, AdInfo> onAdExpandedEvent; //Field offset: 0x28
		internal static Action<String, AdInfo> onAdCollapsedEvent; //Field offset: 0x30

		public static event Action<String, AdInfo> OnAdClickedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo> OnAdCollapsedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo> OnAdExpandedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo> OnAdLoadedEvent
		{
			 add { } //Length: 268
			 remove { } //Length: 268
		}

		public static event Action<String, ErrorInfo> OnAdLoadFailedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo> OnAdRevenuePaidEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, String, AdInfo> OnAdReviewCreativeIdGeneratedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static void add_OnAdClickedEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdCollapsedEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdExpandedEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdLoadedEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdLoadFailedEvent(Action<String, ErrorInfo> value) { }

		public static void add_OnAdRevenuePaidEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdReviewCreativeIdGeneratedEvent(Action<String, String, AdInfo> value) { }

		public static void remove_OnAdClickedEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdCollapsedEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdExpandedEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdLoadedEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdLoadFailedEvent(Action<String, ErrorInfo> value) { }

		public static void remove_OnAdRevenuePaidEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdReviewCreativeIdGeneratedEvent(Action<String, String, AdInfo> value) { }

	}

	internal static class Rewarded
	{
		internal static Action<String, AdInfo> onAdLoadedEvent; //Field offset: 0x0
		internal static Action<String, ErrorInfo> onAdLoadFailedEvent; //Field offset: 0x8
		internal static Action<String, AdInfo> onAdDisplayedEvent; //Field offset: 0x10
		internal static Action<String, ErrorInfo, AdInfo> onAdDisplayFailedEvent; //Field offset: 0x18
		internal static Action<String, AdInfo> onAdClickedEvent; //Field offset: 0x20
		internal static Action<String, AdInfo> onAdRevenuePaidEvent; //Field offset: 0x28
		internal static Action<String, AdInfo, AdInfo> onExpiredAdReloadedEvent; //Field offset: 0x30
		internal static Action<String, String, AdInfo> onAdReviewCreativeIdGeneratedEvent; //Field offset: 0x38
		internal static Action<String, Reward, AdInfo> onAdReceivedRewardEvent; //Field offset: 0x40
		internal static Action<String, AdInfo> onAdHiddenEvent; //Field offset: 0x48

		public static event Action<String, AdInfo> OnAdClickedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo> OnAdDisplayedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, ErrorInfo, AdInfo> OnAdDisplayFailedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo> OnAdHiddenEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo> OnAdLoadedEvent
		{
			 add { } //Length: 268
			 remove { } //Length: 268
		}

		public static event Action<String, ErrorInfo> OnAdLoadFailedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, Reward, AdInfo> OnAdReceivedRewardEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo> OnAdRevenuePaidEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, String, AdInfo> OnAdReviewCreativeIdGeneratedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static event Action<String, AdInfo, AdInfo> OnExpiredAdReloadedEvent
		{
			 add { } //Length: 252
			 remove { } //Length: 252
		}

		public static void add_OnAdClickedEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdDisplayedEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdDisplayFailedEvent(Action<String, ErrorInfo, AdInfo> value) { }

		public static void add_OnAdHiddenEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdLoadedEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdLoadFailedEvent(Action<String, ErrorInfo> value) { }

		public static void add_OnAdReceivedRewardEvent(Action<String, Reward, AdInfo> value) { }

		public static void add_OnAdRevenuePaidEvent(Action<String, AdInfo> value) { }

		public static void add_OnAdReviewCreativeIdGeneratedEvent(Action<String, String, AdInfo> value) { }

		public static void add_OnExpiredAdReloadedEvent(Action<String, AdInfo, AdInfo> value) { }

		public static void remove_OnAdClickedEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdDisplayedEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdDisplayFailedEvent(Action<String, ErrorInfo, AdInfo> value) { }

		public static void remove_OnAdHiddenEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdLoadedEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdLoadFailedEvent(Action<String, ErrorInfo> value) { }

		public static void remove_OnAdReceivedRewardEvent(Action<String, Reward, AdInfo> value) { }

		public static void remove_OnAdRevenuePaidEvent(Action<String, AdInfo> value) { }

		public static void remove_OnAdReviewCreativeIdGeneratedEvent(Action<String, String, AdInfo> value) { }

		public static void remove_OnExpiredAdReloadedEvent(Action<String, AdInfo, AdInfo> value) { }

	}

	private static Action<SdkConfiguration> onSdkInitializedEvent; //Field offset: 0x0
	private static Action<Boolean> onApplicationStateChangedEvent; //Field offset: 0x8

	public static event Action<Boolean> OnApplicationStateChangedEvent
	{
		 add { } //Length: 252
		 remove { } //Length: 252
	}

	public static event Action<SdkConfiguration> OnSdkInitializedEvent
	{
		 add { } //Length: 268
		 remove { } //Length: 268
	}

	public static void add_OnApplicationStateChangedEvent(Action<Boolean> value) { }

	public static void add_OnSdkInitializedEvent(Action<SdkConfiguration> value) { }

	private static bool CanInvokeEvent(Delegate evt) { }

	public static void ForwardEvent(string eventPropsStr) { }

	private static void InvokeEvent(Action evt, string eventName, bool keepInBackground) { }

	private static void InvokeEvent(Action<T> evt, T param, string eventName, bool keepInBackground) { }

	private static void InvokeEvent(Action<T1, T2> evt, T1 param1, T2 param2, string eventName, bool keepInBackground) { }

	private static void InvokeEvent(Action<T1, T2, T3> evt, T1 param1, T2 param2, T3 param3, string eventName, bool keepInBackground) { }

	private static void LogSubscribedToEvent(string eventName) { }

	private static void LogUnsubscribedToEvent(string eventName) { }

	public static void remove_OnApplicationStateChangedEvent(Action<Boolean> value) { }

	public static void remove_OnSdkInitializedEvent(Action<SdkConfiguration> value) { }

	private static bool ShouldInvokeInBackground(bool keepInBackground) { }

}

