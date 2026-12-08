namespace Firebase.Firestore.Internal;

internal static class Util
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass5_0
	{
		public Func<T, U> mapFunc; //Field offset: 0x0

		public <>c__DisplayClass5_0`2() { }

		internal U <MapResult>b__0(Task<T> completedTask) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass6_0
	{
		public U result; //Field offset: 0x0

		public <>c__DisplayClass6_0`1() { }

		internal U <MapResult>b__0(Task completedTask) { }

	}


	internal static void FlattenAndThrowException(Task completedTask) { }

	internal static Exception FlattenException(AggregateException aggregateException) { }

	internal static void HardAssert(bool condition, string message) { }

	internal static void HardFail(string message) { }

	internal static Task<U> MapResult(Task<T> task, Func<T, U> mapFunc) { }

	internal static Task<U> MapResult(Task task, U result) { }

	internal static T NotNull(T obj, string message = null) { }

	internal static void OnPInvokeManagedException(Exception exception, string methodName) { }

	internal static Task<T> TaskFromException(Exception exception) { }

	internal static void Unreachable() { }

}

