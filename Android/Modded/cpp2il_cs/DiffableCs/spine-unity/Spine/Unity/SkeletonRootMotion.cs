namespace Spine.Unity;

[HelpURL("http://esotericsoftware.com/spine-unity#SkeletonRootMotion")]
public class SkeletonRootMotion : SkeletonRootMotionBase
{
	private const int DefaultAnimationTrackFlags = -1; //Field offset: 0x0
	public int animationTrackFlags; //Field offset: 0x88
	private AnimationState animationState; //Field offset: 0x90
	private Canvas canvas; //Field offset: 0x98

	protected virtual float AdditionalScale
	{
		 get { } //Length: 132
	}

	public SkeletonRootMotion() { }

	private void ApplyMixAlphaToDelta(ref Vector2 currentDelta, TrackEntry next, TrackEntry track) { }

	protected virtual Vector2 CalculateAnimationsMovementDelta() { }

	protected virtual float get_AdditionalScale() { }

	public virtual Vector2 GetRemainingRootMotion(int trackIndex) { }

	public virtual RootMotionInfo GetRootMotionInfo(int trackIndex) { }

	protected virtual void Reset() { }

	protected virtual void Start() { }

}

