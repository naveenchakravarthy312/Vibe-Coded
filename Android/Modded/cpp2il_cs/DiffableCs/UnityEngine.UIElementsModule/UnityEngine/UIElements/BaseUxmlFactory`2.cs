namespace UnityEngine.UIElements;

[Obsolete("BaseUxmlFactory<TCreatedType, TTraits> is deprecated and will be removed. Use UxmlElementAttribute instead.", False)]
public abstract class BaseUxmlFactory
{
	internal TTraits m_Traits; //Field offset: 0x0

	public override string uxmlName
	{
		 get { } //Length: 76
	}

	public override string uxmlNamespace
	{
		 get { } //Length: 108
	}

	public override string uxmlQualifiedName
	{
		 get { } //Length: 80
	}

	public override Type uxmlType
	{
		 get { } //Length: 56
	}

	protected BaseUxmlFactory`2() { }

	public override bool AcceptsAttributeBag(IUxmlAttributes bag, CreationContext cc) { }

	public override string get_uxmlName() { }

	public override string get_uxmlNamespace() { }

	public override string get_uxmlQualifiedName() { }

	public override Type get_uxmlType() { }

}

