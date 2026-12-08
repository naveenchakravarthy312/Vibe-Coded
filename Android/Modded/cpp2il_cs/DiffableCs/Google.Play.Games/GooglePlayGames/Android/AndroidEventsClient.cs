namespace GooglePlayGames.Android;

internal class AndroidEventsClient : IEventsClient
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass2_0
	{
		public Action<ResponseStatus, List`1<IEvent>> callback; //Field offset: 0x10

		public <>c__DisplayClass2_0() { }

		internal void <FetchAllEvents>b__0(AndroidJavaObject annotatedData) { }

		internal void <FetchAllEvents>b__1(AndroidJavaObject exception) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass3_0
	{
		public Action<ResponseStatus, IEvent> callback; //Field offset: 0x10

		public <>c__DisplayClass3_0() { }

		internal void <FetchEvent>b__0(AndroidJavaObject annotatedData) { }

		internal void <FetchEvent>b__1(AndroidJavaObject exception) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass5_0
	{
		public Action<T1, T2> toConvert; //Field offset: 0x0

		public <>c__DisplayClass5_0`2() { }

		internal void <ToOnGameThread>b__0(T1 val1, T2 val2) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass5_1
	{
		public T1 val1; //Field offset: 0x0
		public T2 val2; //Field offset: 0x0
		public <>c__DisplayClass5_0<T1, T2> CS$<>8__locals1; //Field offset: 0x0

		public <>c__DisplayClass5_1`2() { }

		internal void <ToOnGameThread>b__1() { }

	}

	private AndroidJavaObject mEventsClient; //Field offset: 0x10

	public AndroidEventsClient() { }

	private static Event CreateEvent(AndroidJavaObject eventJava) { }

	public override void FetchAllEvents(DataSource source, Action<ResponseStatus, List`1<IEvent>> callback) { }

	public override void FetchEvent(DataSource source, string eventId, Action<ResponseStatus, IEvent> callback) { }

	public override void IncrementEvent(string eventId, uint stepsToIncrement) { }

	private static Action<T1, T2> ToOnGameThread(Action<T1, T2> toConvert) { }

}

