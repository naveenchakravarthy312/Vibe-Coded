namespace UnityEngine.UIElements;

[MovedFrom(True, "UnityEditor.UIElements", "UnityEditor.UIElementsModule", null)]
public class PopupField : BasePopupField<T, T>
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass27_0
	{
		public T item; //Field offset: 0x0
		public PopupField<T> <>4__this; //Field offset: 0x0

		public <>c__DisplayClass27_0() { }

		internal void <AddMenuItems>b__0() { }

	}

	internal static readonly BindingId indexProperty; //Field offset: 0x0
	public static readonly string ussClassName; //Field offset: 0x0
	public static readonly string labelUssClassName; //Field offset: 0x0
	public static readonly string inputUssClassName; //Field offset: 0x0
	private int m_Index; //Field offset: 0x0

	[CreateProperty]
	public int index
	{
		 get { } //Length: 8
		 set { } //Length: 212
	}

	public virtual T value
	{
		 get { } //Length: 28
		 set { } //Length: 216
	}

	private static PopupField`1() { }

	public PopupField`1(string label = null) { }

	internal virtual void AddMenuItems(IGenericMenu menu) { }

	private void ChangeValueFromMenu(T menuItem) { }

	public int get_index() { }

	public virtual T get_value() { }

	internal virtual string GetListItemToDisplay(T value) { }

	internal virtual string GetValueToDisplay() { }

	public void set_index(int value) { }

	public virtual void set_value(T value) { }

	public virtual void SetValueWithoutNotify(T newValue) { }

}

