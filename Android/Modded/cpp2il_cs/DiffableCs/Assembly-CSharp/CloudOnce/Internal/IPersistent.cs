namespace CloudOnce.Internal;

public interface IPersistent
{

	public void Flush() { }

	public void Load(bool force = false) { }

	public void Reset() { }

}

