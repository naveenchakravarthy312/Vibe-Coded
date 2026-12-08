//Type is in global namespace

public class Jun_Tween
{
	[HideInInspector]
	[SerializeField]
	private Jun_TweenType _tweenType; //Field offset: 0x10
	[HideInInspector]
	[SerializeField]
	private bool _isSelf; //Field offset: 0x14
	[HideInInspector]
	[SerializeField]
	private Transform _tweenObject; //Field offset: 0x18
	[HideInInspector]
	[SerializeField]
	private AnimationCurve _curve; //Field offset: 0x20
	[HideInInspector]
	[SerializeField]
	private float _minAnimationTime; //Field offset: 0x28
	[HideInInspector]
	[SerializeField]
	private float _maxAnimationTime; //Field offset: 0x2C
	[HideInInspector]
	[SerializeField]
	[Space(10)]
	private bool _isLocal; //Field offset: 0x30
	private bool _isPlaying; //Field offset: 0x31
	[HideInInspector]
	[SerializeField]
	private Vector3 _fromVector; //Field offset: 0x34
	[HideInInspector]
	[SerializeField]
	private Vector3 _toVector; //Field offset: 0x40
	[HideInInspector]
	[SerializeField]
	private Color _fromColor; //Field offset: 0x4C
	[HideInInspector]
	[SerializeField]
	private Color _toColor; //Field offset: 0x5C
	[HideInInspector]
	[SerializeField]
	private float _fromFloat; //Field offset: 0x6C
	[HideInInspector]
	[SerializeField]
	private float _toFloat; //Field offset: 0x70
	private MaskableGraphic maskableGraphic; //Field offset: 0x78
	private Renderer render; //Field offset: 0x80
	private SpriteRenderer spriteRender; //Field offset: 0x88
	private ParticleSystem particleSystem; //Field offset: 0x90
	private Camera tweenCamera; //Field offset: 0x98
	[HideInInspector]
	[SerializeField]
	private Jun_BezierCurve _bezierCurve; //Field offset: 0xA0

	public Color fromColor
	{
		 get { } //Length: 12
		 set { } //Length: 12
	}

	public float fromValue
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public Vector3 fromVector
	{
		 get { } //Length: 12
		 set { } //Length: 12
	}

	public bool isPlaying
	{
		 get { } //Length: 8
	}

	public bool isSelf
	{
		 get { } //Length: 8
	}

	public float maxAnimationTime
	{
		 get { } //Length: 8
	}

	public float minAnimationTime
	{
		 get { } //Length: 8
	}

	public Color toColor
	{
		 get { } //Length: 12
		 set { } //Length: 12
	}

	public float toValue
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public Vector3 toVector
	{
		 get { } //Length: 12
		 set { } //Length: 12
	}

	public Jun_Tween() { }

	public Color get_fromColor() { }

	public float get_fromValue() { }

	public Vector3 get_fromVector() { }

	public bool get_isPlaying() { }

	public bool get_isSelf() { }

	public float get_maxAnimationTime() { }

	public float get_minAnimationTime() { }

	public Color get_toColor() { }

	public float get_toValue() { }

	public Vector3 get_toVector() { }

	public void Init(Transform transObj) { }

	public void Play() { }

	public void PlayAtTime(float curveValue) { }

	public void set_fromColor(Color value) { }

	public void set_fromValue(float value) { }

	public void set_fromVector(Vector3 value) { }

	public void set_toColor(Color value) { }

	public void set_toValue(float value) { }

	public void set_toVector(Vector3 value) { }

	public void SetValue(float setFromFloat, float setToFloat) { }

	public void SetValue(Vector3 setFromVector, Vector3 setToVector) { }

	public void SetValue(Color setFromColor, Color setToColor) { }

}

