namespace Unity.Properties.Internal;

internal class Vector4PropertyBag : ContainerPropertyBag<Vector4>
{
	private class WProperty : Property<Vector4, Single>
	{

		public virtual bool IsReadOnly
		{
			 get { } //Length: 8
		}

		public virtual string Name
		{
			 get { } //Length: 64
		}

		public WProperty() { }

		public virtual bool get_IsReadOnly() { }

		public virtual string get_Name() { }

		public virtual float GetValue(ref Vector4 container) { }

		public virtual void SetValue(ref Vector4 container, float value) { }

	}

	private class XProperty : Property<Vector4, Single>
	{

		public virtual bool IsReadOnly
		{
			 get { } //Length: 8
		}

		public virtual string Name
		{
			 get { } //Length: 64
		}

		public XProperty() { }

		public virtual bool get_IsReadOnly() { }

		public virtual string get_Name() { }

		public virtual float GetValue(ref Vector4 container) { }

		public virtual void SetValue(ref Vector4 container, float value) { }

	}

	private class YProperty : Property<Vector4, Single>
	{

		public virtual bool IsReadOnly
		{
			 get { } //Length: 8
		}

		public virtual string Name
		{
			 get { } //Length: 64
		}

		public YProperty() { }

		public virtual bool get_IsReadOnly() { }

		public virtual string get_Name() { }

		public virtual float GetValue(ref Vector4 container) { }

		public virtual void SetValue(ref Vector4 container, float value) { }

	}

	private class ZProperty : Property<Vector4, Single>
	{

		public virtual bool IsReadOnly
		{
			 get { } //Length: 8
		}

		public virtual string Name
		{
			 get { } //Length: 64
		}

		public ZProperty() { }

		public virtual bool get_IsReadOnly() { }

		public virtual string get_Name() { }

		public virtual float GetValue(ref Vector4 container) { }

		public virtual void SetValue(ref Vector4 container, float value) { }

	}


	public Vector4PropertyBag() { }

}

