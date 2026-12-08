namespace System.ComponentModel;

internal sealed class ExtendedPropertyDescriptor : PropertyDescriptor
{
	private readonly ReflectPropertyDescriptor _extenderInfo; //Field offset: 0x88
	private readonly IExtenderProvider _provider; //Field offset: 0x90

	public virtual Type ComponentType
	{
		 get { } //Length: 32
	}

	public virtual string DisplayName
	{
		 get { } //Length: 456
	}

	public virtual bool IsReadOnly
	{
		 get { } //Length: 228
	}

	public virtual Type PropertyType
	{
		 get { } //Length: 32
	}

	public ExtendedPropertyDescriptor(ReflectPropertyDescriptor extenderInfo, Type receiverType, IExtenderProvider provider, Attribute[] attributes) { }

	public virtual bool CanResetValue(object comp) { }

	public virtual Type get_ComponentType() { }

	public virtual string get_DisplayName() { }

	public virtual bool get_IsReadOnly() { }

	public virtual Type get_PropertyType() { }

	public virtual object GetValue(object comp) { }

	public virtual void ResetValue(object comp) { }

	public virtual void SetValue(object component, object value) { }

	public virtual bool ShouldSerializeValue(object comp) { }

}

