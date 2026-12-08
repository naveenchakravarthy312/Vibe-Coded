namespace Firebase.Internal;

internal static class TaskCompletionSourceCompat
{

	public static void SetException(TaskCompletionSource<T> tcs, AggregateException exception) { }

	private static void SetExceptionInternal(TaskCompletionSource<T> tcs, AggregateException exception) { }

}

