//Type is in global namespace

public class Jun_BezierPoint : MonoBehaviour
{
	internal enum PointType
	{
		None = 0,
		Broken = 1,
		Smooth = 2,
	}

	[SerializeField]
	private Vector3 m_handles01; //Field offset: 0x20
	[SerializeField]
	private Vector3 m_handles02; //Field offset: 0x2C
	[SerializeField]
	private PointType m_type; //Field offset: 0x38
	[HideInInspector]
	[SerializeField]
	private Jun_BezierCurve m_curve; //Field offset: 0x40

	public Jun_BezierCurve curve
	{
		 get { } //Length: 160
	}

	public PointType type
	{
		 get { } //Length: 8
		 set { } //Length: 56
	}

	public Vector3 worldHandles01
	{
		 get { } //Length: 80
		 set { } //Length: 108
	}

	public Vector3 worldHandles02
	{
		 get { } //Length: 80
		 set { } //Length: 108
	}

	public Jun_BezierPoint() { }

	public Jun_BezierCurve get_curve() { }

	public PointType get_type() { }

	public Vector3 get_worldHandles01() { }

	public Vector3 get_worldHandles02() { }

	private void OnValidate() { }

	public void set_type(PointType value) { }

	public void set_worldHandles01(Vector3 value) { }

	public void set_worldHandles02(Vector3 value) { }

}

