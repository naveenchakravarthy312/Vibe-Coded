//Type is in global namespace

[ExecuteInEditMode]
[RequireComponent(typeof(LineRenderer))]
public class Jun_BezierCurveLineRender : MonoBehaviour
{
	public Jun_BezierCurve bezierCurve; //Field offset: 0x20
	[Range(0.01, 2)]
	public float pointDistance; //Field offset: 0x28
	private LineRenderer lineRender; //Field offset: 0x30
	private Vector3 pos; //Field offset: 0x38

	public Jun_BezierCurveLineRender() { }

	private void Awake() { }

	private void DrawLine() { }

	private void OnEnable() { }

	private void OnValidate() { }

	private void Update() { }

}

