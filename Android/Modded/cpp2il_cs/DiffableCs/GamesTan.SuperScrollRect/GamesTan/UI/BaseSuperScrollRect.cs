namespace GamesTan.UI;

public abstract class BaseSuperScrollRect : ScrollRect
{
	internal enum EScrollDir
	{
		Vertical = 0,
		Horizontal = 1,
	}

	public ISuperScrollRectDataProvider DataProvider; //Field offset: 0x130
	public bool IsGrid; //Field offset: 0x138
	public RectTransform CellPrefab; //Field offset: 0x140
	public Vector2 Padding; //Field offset: 0x148
	public Vector2 Spacing; //Field offset: 0x150
	public EScrollDir Direction; //Field offset: 0x158
	public int Segment; //Field offset: 0x15C
	private SuperScrollRectImpl _superScrollRectImpl; //Field offset: 0x160

	public List<ScrollRectCell> AllCells
	{
		 get { } //Length: 24
	}

	private void _OnValueChanged(Vector2 normalizedPos) { }

	protected BaseSuperScrollRect() { }

	public void ClearCache() { }

	public void DoAwake(ISuperScrollRectDataProvider dataProvider) { }

	public List<ScrollRectCell> get_AllCells() { }

	public void JumpTo(int cellIndex) { }

	public void ReloadData() { }

	public void SetRefreshSpeed(int maxUpdateCountPerFrame = 6) { }

}

