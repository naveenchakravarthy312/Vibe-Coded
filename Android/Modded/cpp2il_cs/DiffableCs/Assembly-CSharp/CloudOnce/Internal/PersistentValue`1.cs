namespace CloudOnce.Internal;

public abstract class PersistentValue : IPersistent
{
	internal sealed class ValueLoaderDelegate : MulticastDelegate
	{

		public ValueLoaderDelegate(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(string key, T defaultValue, AsyncCallback callback, object object) { }

		public override T EndInvoke(IAsyncResult result) { }

		public override T Invoke(string key, T defaultValue) { }

	}

	internal sealed class ValueSetterDelegate : MulticastDelegate
	{

		public ValueSetterDelegate(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(string key, T value, PersistenceType persistenceType, AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke(string key, T value, PersistenceType persistenceType) { }

	}

	private T value; //Field offset: 0x0
	[CompilerGenerated]
	private string <Key>k__BackingField; //Field offset: 0x0
	[CompilerGenerated]
	private PersistenceType <PersistenceType>k__BackingField; //Field offset: 0x0
	[CompilerGenerated]
	private T <DefaultValue>k__BackingField; //Field offset: 0x0
	[CompilerGenerated]
	private ValueLoaderDelegate<T> <ValueLoader>k__BackingField; //Field offset: 0x0
	[CompilerGenerated]
	private ValueSetterDelegate<T> <ValueSetter>k__BackingField; //Field offset: 0x0

	public private T DefaultValue
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public private string Key
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public private PersistenceType PersistenceType
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public T Value
	{
		 get { } //Length: 8
		 set { } //Length: 56
	}

	private ValueLoaderDelegate<T> ValueLoader
	{
		[CompilerGenerated]
		private get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	private ValueSetterDelegate<T> ValueSetter
	{
		[CompilerGenerated]
		private get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	protected PersistentValue`1(string key, PersistenceType type, T value, T defaultValue, ValueLoaderDelegate<T> valueLoader, ValueSetterDelegate<T> valueSetter) { }

	public override void Flush() { }

	[CompilerGenerated]
	public T get_DefaultValue() { }

	[CompilerGenerated]
	public string get_Key() { }

	[CompilerGenerated]
	public PersistenceType get_PersistenceType() { }

	public T get_Value() { }

	[CompilerGenerated]
	private ValueLoaderDelegate<T> get_ValueLoader() { }

	[CompilerGenerated]
	private ValueSetterDelegate<T> get_ValueSetter() { }

	private bool IsValidSet(T newValue) { }

	public override void Load(bool force = false) { }

	public override void Reset() { }

	[CompilerGenerated]
	private void set_DefaultValue(T value) { }

	[CompilerGenerated]
	private void set_Key(string value) { }

	[CompilerGenerated]
	private void set_PersistenceType(PersistenceType value) { }

	public void set_Value(T value) { }

	[CompilerGenerated]
	private void set_ValueLoader(ValueLoaderDelegate<T> value) { }

	[CompilerGenerated]
	private void set_ValueSetter(ValueSetterDelegate<T> value) { }

}

