//Type is in global namespace

[AddComponentMenu("Jun Tween/Tween Runtime")]
public class Jun_TweenRuntime : MonoBehaviour
{
	internal class OnFinish : UnityEvent
	{

		public OnFinish() { }

	}

	internal enum PlayType
	{
		Deful = 0,
		One = 1,
		Loop = 2,
		PingPong = 3,
	}

	[SerializeField]
	private OnFinish m_onFinish; //Field offset: 0x20
	public PlayType playType; //Field offset: 0x28
	public float animationTime; //Field offset: 0x2C
	public bool enablePlay; //Field offset: 0x30
	public bool awakePlay; //Field offset: 0x31
	public bool lgnoreTimeScale; //Field offset: 0x32
	public bool randomStartValue; //Field offset: 0x33
	[Range(0, 1)]
	public float startValue; //Field offset: 0x34
	private float playTimeNote; //Field offset: 0x38
	private bool isPing; //Field offset: 0x3C
	[HideInInspector]
	[Range(0, 1)]
	[SerializeField]
	private float _previewValue; //Field offset: 0x40
	[HideInInspector]
	[SerializeField]
	private List<Jun_Tween> tweens; //Field offset: 0x48
	private bool _isPlaying; //Field offset: 0x50
	private bool _isRewind; //Field offset: 0x51

	public float currentTimeValue
	{
		 get { } //Length: 180
	}

	public Jun_Tween firstTween
	{
		 get { } //Length: 124
	}

	public bool isPlaying
	{
		 get { } //Length: 8
	}

	public float previewValue
	{
		 get { } //Length: 8
		 set { } //Length: 80
	}

	public Jun_TweenRuntime() { }

	public void AddOnFinished(UnityAction call) { }

	private void Awake() { }

	public void ClearOnFinished() { }

	public float get_currentTimeValue() { }

	public Jun_Tween get_firstTween() { }

	public bool get_isPlaying() { }

	public float get_previewValue() { }

	public Jun_Tween GetTween(int index) { }

	private void Init() { }

	private void NoteTime() { }

	private void OnEnable() { }

	public void Play() { }

	private void PlayAnimation() { }

	public void PlayAtTime(float curveValue) { }

	public void Rewind() { }

	public void set_previewValue(float value) { }

	public void SetFirstTweenValue(Vector3 setFromVector, Vector3 setToVector) { }

	public void SetFirstTweenValue(Color setFromColor, Color setToColor) { }

	public void SetFirstTweenValue(float setFromFloat, float setToFloat) { }

	public void SetTweenValue(int index, Vector3 setFromVector, Vector3 setToVector) { }

	public void SetTweenValue(int index, Color setFromColor, Color setToColor) { }

	public void SetTweenValue(int index, float setFromFloat, float setToFloat) { }

	public override void StopPlay() { }

	private void Update() { }

}

