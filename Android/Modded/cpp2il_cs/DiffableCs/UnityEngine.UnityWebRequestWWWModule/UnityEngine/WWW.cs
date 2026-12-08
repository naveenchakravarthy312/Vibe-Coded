namespace UnityEngine;

[Obsolete("Use UnityWebRequest, a fully featured replacement which is more efficient and has additional features")]
public class WWW : CustomYieldInstruction, IDisposable
{
	private UnityWebRequest _uwr; //Field offset: 0x10

	public string error
	{
		 get { } //Length: 272
	}

	public bool isDone
	{
		 get { } //Length: 24
	}

	public virtual bool keepWaiting
	{
		 get { } //Length: 44
	}

	public WWW(string url) { }

	public override void Dispose() { }

	public static string EscapeURL(string s) { }

	public static string EscapeURL(string s, Encoding e) { }

	public string get_error() { }

	public bool get_isDone() { }

	public virtual bool get_keepWaiting() { }

}

