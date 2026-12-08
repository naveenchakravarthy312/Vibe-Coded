//Type is in global namespace

public class Jun_BezierCurve : MonoBehaviour
{
	[HideInInspector]
	[SerializeField]
	private List<Jun_BezierPoint> m_bezierPoints; //Field offset: 0x20
	[HideInInspector]
	[SerializeField]
	private float m_lenght; //Field offset: 0x28
	[SerializeField]
	private bool m_isClose; //Field offset: 0x2C
	[SerializeField]
	private bool m_isAuto; //Field offset: 0x2D
	private int sample; //Field offset: 0x30
	private bool isChange; //Field offset: 0x34

	public float curveLenght
	{
		 get { } //Length: 40
	}

	public bool isAuto
	{
		 get { } //Length: 8
		 set { } //Length: 16
	}

	public bool isClose
	{
		 get { } //Length: 8
		 set { } //Length: 16
	}

	public int pointCount
	{
		 get { } //Length: 72
	}

	public Jun_BezierCurve() { }

	public void AddPoint() { }

	private void ApproximateLenght() { }

	public float get_curveLenght() { }

	public bool get_isAuto() { }

	public bool get_isClose() { }

	public int get_pointCount() { }

	private float GetCurveLenght(Jun_BezierPoint point01, Jun_BezierPoint point02) { }

	public Jun_BezierPoint GetNextPoint(int index) { }

	private Vector3 GetPoint(Jun_BezierPoint point01, Jun_BezierPoint point02, float t) { }

	public Jun_BezierPoint GetPoint(int index) { }

	public Vector3 GetPointInCurve(float timeValue) { }

	public Jun_BezierPoint GetPrePoint(int index) { }

	public void IsChange() { }

	private void OnDrawGizmos() { }

	public void RemovePointAt(int index) { }

	public void set_isAuto(bool value) { }

	public void set_isClose(bool value) { }

}

