namespace Spine.Unity;

public abstract class SkeletonRootMotionBase : MonoBehaviour
{
	internal struct RootMotionInfo
	{
		public Vector2 start; //Field offset: 0x0
		public Vector2 current; //Field offset: 0x8
		public Vector2 mid; //Field offset: 0x10
		public Vector2 end; //Field offset: 0x18
		public bool timeIsPastMid; //Field offset: 0x20

	}

	[SerializeField]
	[SpineBone(null, null, True, False)]
	protected string rootMotionBoneName; //Field offset: 0x20
	public bool transformPositionX; //Field offset: 0x28
	public bool transformPositionY; //Field offset: 0x29
	public float rootMotionScaleX; //Field offset: 0x2C
	public float rootMotionScaleY; //Field offset: 0x30
	public float rootMotionTranslateXPerY; //Field offset: 0x34
	public float rootMotionTranslateYPerX; //Field offset: 0x38
	[Header("Optional")]
	public Rigidbody2D rigidBody2D; //Field offset: 0x40
	public Rigidbody rigidBody; //Field offset: 0x48
	protected ISkeletonComponent skeletonComponent; //Field offset: 0x50
	protected Bone rootMotionBone; //Field offset: 0x58
	protected int rootMotionBoneIndex; //Field offset: 0x60
	protected List<Bone> topLevelBones; //Field offset: 0x68
	protected Vector2 initialOffset; //Field offset: 0x70
	protected Vector2 tempSkeletonDisplacement; //Field offset: 0x78
	protected Vector2 rigidbodyDisplacement; //Field offset: 0x80

	protected override float AdditionalScale
	{
		 get { } //Length: 8
	}

	public bool UsesRigidbody
	{
		 get { } //Length: 152
	}

	protected SkeletonRootMotionBase() { }

	public void AdjustRootMotionToDistance(Vector2 distanceToTarget, int trackIndex = 0, bool adjustX = true, bool adjustY = true, float minX = 0, float maxX = 3.4028235E+38, float minY = 0, float maxY = 3.4028235E+38, bool allowXTranslation = false, bool allowYTranslation = false) { }

	private void ApplyRootMotion(Vector2 skeletonDelta, Vector2 parentBoneScale) { }

	protected abstract Vector2 CalculateAnimationsMovementDelta() { }

	private void ClearEffectiveBoneOffsets(Vector2 parentBoneScale) { }

	protected void FindRigidbodyComponent() { }

	protected override void FixedUpdate() { }

	private void GatherTopLevelBones() { }

	protected override float get_AdditionalScale() { }

	public bool get_UsesRigidbody() { }

	public Vector2 GetAnimationRootMotion(float startTime, float endTime, Animation animation) { }

	public Vector2 GetAnimationRootMotion(Animation animation) { }

	public RootMotionInfo GetAnimationRootMotionInfo(Animation animation, float currentTime) { }

	public abstract Vector2 GetRemainingRootMotion(int trackIndex = 0) { }

	public abstract RootMotionInfo GetRootMotionInfo(int trackIndex = 0) { }

	private Vector2 GetScaleAffectingRootMotion() { }

	private Vector2 GetScaleAffectingRootMotion(out Vector2 parentBoneScale) { }

	private Vector2 GetSkeletonSpaceMovementDelta(Vector2 boneLocalDelta, out Vector2 parentBoneScale) { }

	private Vector2 GetTimelineMovementDelta(float startTime, float endTime, TranslateTimeline timeline, Animation animation) { }

	private void HandleUpdateLocal(ISkeletonAnimation animatedSkeletonComponent) { }

	protected override void OnDisable() { }

	protected override void Reset() { }

	private void SetEffectiveBoneOffsetsTo(Vector2 displacementSkeletonSpace, Vector2 parentBoneScale) { }

	public void SetRootMotionBone(string name) { }

	protected override void Start() { }

}

