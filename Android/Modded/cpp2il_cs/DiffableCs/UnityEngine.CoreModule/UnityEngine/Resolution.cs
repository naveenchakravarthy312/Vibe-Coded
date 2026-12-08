namespace UnityEngine;

[RequiredByNativeCode]
public struct Resolution
{
	private int m_Width; //Field offset: 0x0
	private int m_Height; //Field offset: 0x4
	private RefreshRate m_RefreshRate; //Field offset: 0x8

	[EditorBrowsable(EditorBrowsableState::Never (1))]
	[Obsolete("Resolution.refreshRate is obsolete. Use refreshRateRatio instead.", False)]
	public int refreshRate
	{
		 get { } //Length: 232
	}

	public int get_refreshRate() { }

	public virtual string ToString() { }

}

