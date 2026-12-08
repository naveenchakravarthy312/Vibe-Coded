namespace System.Threading.Tasks;

[Extension]
public static class TaskExtensions
{

	[Extension]
	public static Task<TResult> Unwrap(Task<Task`1<TResult>> task) { }

}

