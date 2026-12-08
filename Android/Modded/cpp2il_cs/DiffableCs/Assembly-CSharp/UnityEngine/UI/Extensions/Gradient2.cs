namespace UnityEngine.UI.Extensions;

[AddComponentMenu("UI/Effects/Extensions/Gradient2")]
public class Gradient2 : BaseMeshEffect
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Func<UIVertex, Single> <>9__24_0; //Field offset: 0x8
		public static Func<UIVertex, Single> <>9__24_1; //Field offset: 0x10

		private static <>c() { }

		public <>c() { }

		internal float <ModifyMesh>b__24_0(UIVertex v) { }

		internal float <ModifyMesh>b__24_1(UIVertex v) { }

	}

	internal enum Blend
	{
		Override = 0,
		Add = 1,
		Multiply = 2,
	}

	internal enum Type
	{
		Horizontal = 0,
		Vertical = 1,
		Radial = 2,
		Diamond = 3,
	}

	[SerializeField]
	private Type _gradientType; //Field offset: 0x28
	[SerializeField]
	private Blend _blendMode; //Field offset: 0x2C
	[SerializeField]
	[Tooltip("Add vertices to display complex gradients. Turn off if your shape is already very complex, like text.")]
	private bool _modifyVertices; //Field offset: 0x30
	[Range(-1, 1)]
	[SerializeField]
	private float _offset; //Field offset: 0x34
	[Range(0.1, 10)]
	[SerializeField]
	private float _zoom; //Field offset: 0x38
	[SerializeField]
	private Gradient _effectGradient; //Field offset: 0x40

	public Blend BlendMode
	{
		 get { } //Length: 8
		 set { } //Length: 44
	}

	public Gradient EffectGradient
	{
		 get { } //Length: 8
		 set { } //Length: 56
	}

	public Type GradientType
	{
		 get { } //Length: 8
		 set { } //Length: 44
	}

	public bool ModifyVertices
	{
		 get { } //Length: 8
		 set { } //Length: 44
	}

	public float Offset
	{
		 get { } //Length: 8
		 set { } //Length: 68
	}

	public float Zoom
	{
		 get { } //Length: 8
		 set { } //Length: 72
	}

	public Gradient2() { }

	private Color BlendColor(Color colorA, Color colorB) { }

	private UIVertex CreateSplitVertex(UIVertex vertex1, UIVertex vertex2, float stop) { }

	private List<Single> FindStops(float zoomOffset, Rect bounds) { }

	public Blend get_BlendMode() { }

	public Gradient get_EffectGradient() { }

	public Type get_GradientType() { }

	public bool get_ModifyVertices() { }

	public float get_Offset() { }

	public float get_Zoom() { }

	private Rect GetBounds(List<UIVertex> vertices) { }

	private Single[] GetPositions(List<UIVertex> _vertexList, int index) { }

	public virtual void ModifyMesh(VertexHelper helper) { }

	public void set_BlendMode(Blend value) { }

	public void set_EffectGradient(Gradient value) { }

	public void set_GradientType(Type value) { }

	public void set_ModifyVertices(bool value) { }

	public void set_Offset(float value) { }

	public void set_Zoom(float value) { }

	private void SplitTrianglesAtGradientStops(List<UIVertex> _vertexList, Rect bounds, float zoomOffset, VertexHelper helper) { }

}

