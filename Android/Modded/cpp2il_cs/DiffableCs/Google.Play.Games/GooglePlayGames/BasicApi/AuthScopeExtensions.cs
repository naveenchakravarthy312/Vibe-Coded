namespace GooglePlayGames.BasicApi;

[Extension]
public static class AuthScopeExtensions
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0

		private static <>c() { }

		public <>c() { }

		internal AuthScope <.cctor>b__4_0(KeyValuePair<String, AuthScope> pair) { }

		internal string <.cctor>b__4_1(KeyValuePair<String, AuthScope> pair) { }

	}

	private static readonly Dictionary<String, AuthScope> _stringToEnumMap; //Field offset: 0x0
	private static readonly Dictionary<AuthScope, String> _enumToStringMap; //Field offset: 0x8

	private static AuthScopeExtensions() { }

	public static AuthScope FromValue(string value) { }

	[Extension]
	public static string GetValue(AuthScope authScope) { }

}

