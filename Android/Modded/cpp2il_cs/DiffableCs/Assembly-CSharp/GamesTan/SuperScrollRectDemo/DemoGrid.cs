namespace GamesTan.SuperScrollRectDemo;

public class DemoGrid : ShopGuiController
{
	[Header("Layout Setting")]
	public Toggle IsVertical; //Field offset: 0xC8
	public Toggle IsGrid; //Field offset: 0xD0
	public InputField GridSegments; //Field offset: 0xD8
	[Header("Spacing")]
	public InputField SpacingX; //Field offset: 0xE0
	public InputField SpacingY; //Field offset: 0xE8
	[Header("JumpTo")]
	public InputField InputJumpTo; //Field offset: 0xF0
	public Button BtnGoto; //Field offset: 0xF8
	[Header("RefreshSpeed")]
	public InputField InputRefreshSpeed; //Field offset: 0x100
	public Button BtnRefreshSpeed; //Field offset: 0x108
	[Header("Cache")]
	public Button BtnClearCache; //Field offset: 0x110

	public DemoGrid() { }

	[CompilerGenerated]
	private void <DoAwake>b__11_0(bool isOn) { }

	[CompilerGenerated]
	private void <DoAwake>b__11_1(bool isOn) { }

	[CompilerGenerated]
	private void <DoAwake>b__11_2(string message) { }

	[CompilerGenerated]
	private void <DoAwake>b__11_3(string message) { }

	[CompilerGenerated]
	private void <DoAwake>b__11_4(string message) { }

	[CompilerGenerated]
	private void <DoAwake>b__11_5() { }

	[CompilerGenerated]
	private void <DoAwake>b__11_6() { }

	[CompilerGenerated]
	private void <DoAwake>b__11_7() { }

	protected virtual void DoAwake() { }

	private void Update() { }

}

