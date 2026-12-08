namespace Firebase.Extensions;

[Extension]
public static class TaskExtension
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass0_0
	{
		public Action<Task> continuation; //Field offset: 0x10

		public <>c__DisplayClass0_0() { }

		internal Task<Boolean> <ContinueWithOnMainThread>b__0(Task t) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass0_1
	{
		public Task t; //Field offset: 0x10
		public <>c__DisplayClass0_0 CS$<>8__locals1; //Field offset: 0x18

		public <>c__DisplayClass0_1() { }

		internal bool <ContinueWithOnMainThread>b__1() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass1_0
	{
		public Action<Task> continuation; //Field offset: 0x10

		public <>c__DisplayClass1_0() { }

		internal Task<Boolean> <ContinueWithOnMainThread>b__0(Task t) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass1_1
	{
		public Task t; //Field offset: 0x10
		public <>c__DisplayClass1_0 CS$<>8__locals1; //Field offset: 0x18

		public <>c__DisplayClass1_1() { }

		internal bool <ContinueWithOnMainThread>b__1() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass2_0
	{
		public Func<Task, TResult> continuation; //Field offset: 0x0

		public <>c__DisplayClass2_0`1() { }

		internal Task<TResult> <ContinueWithOnMainThread>b__0(Task t) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass2_1
	{
		public Task t; //Field offset: 0x0
		public <>c__DisplayClass2_0<TResult> CS$<>8__locals1; //Field offset: 0x0

		public <>c__DisplayClass2_1`1() { }

		internal TResult <ContinueWithOnMainThread>b__1() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass3_0
	{
		public Func<Task, TResult> continuation; //Field offset: 0x0

		public <>c__DisplayClass3_0`1() { }

		internal Task<TResult> <ContinueWithOnMainThread>b__0(Task t) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass3_1
	{
		public Task t; //Field offset: 0x0
		public <>c__DisplayClass3_0<TResult> CS$<>8__locals1; //Field offset: 0x0

		public <>c__DisplayClass3_1`1() { }

		internal TResult <ContinueWithOnMainThread>b__1() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass4_0
	{
		public Action<Task`1<T>> continuation; //Field offset: 0x0

		public <>c__DisplayClass4_0`1() { }

		internal Task<Boolean> <ContinueWithOnMainThread>b__0(Task<T> t) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass4_1
	{
		public Task<T> t; //Field offset: 0x0
		public <>c__DisplayClass4_0<T> CS$<>8__locals1; //Field offset: 0x0

		public <>c__DisplayClass4_1`1() { }

		internal bool <ContinueWithOnMainThread>b__1() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass5_0
	{
		public Func<Task`1<T>, TResult> continuation; //Field offset: 0x0

		public <>c__DisplayClass5_0`2() { }

		internal Task<TResult> <ContinueWithOnMainThread>b__0(Task<T> t) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass5_1
	{
		public Task<T> t; //Field offset: 0x0
		public <>c__DisplayClass5_0<TResult, T> CS$<>8__locals1; //Field offset: 0x0

		public <>c__DisplayClass5_1`2() { }

		internal TResult <ContinueWithOnMainThread>b__1() { }

	}


	[Extension]
	public static Task ContinueWithOnMainThread(Task task, Action<Task> continuation) { }

	[Extension]
	public static Task ContinueWithOnMainThread(Task task, Action<Task> continuation, CancellationToken cancellationToken) { }

	[Extension]
	public static Task<TResult> ContinueWithOnMainThread(Task task, Func<Task, TResult> continuation) { }

	[Extension]
	public static Task<TResult> ContinueWithOnMainThread(Task task, Func<Task, TResult> continuation, CancellationToken cancellationToken) { }

	[Extension]
	public static Task ContinueWithOnMainThread(Task<T> task, Action<Task`1<T>> continuation) { }

	[Extension]
	public static Task<TResult> ContinueWithOnMainThread(Task<T> task, Func<Task`1<T>, TResult> continuation) { }

}

