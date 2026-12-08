namespace Spine;

public class PathConstraintPositionTimeline : CurveTimeline
{
	public const int ENTRIES = 2; //Field offset: 0x0
	protected const int PREV_TIME = -2; //Field offset: 0x0
	protected const int PREV_VALUE = -1; //Field offset: 0x0
	protected const int VALUE = 1; //Field offset: 0x0
	internal int pathConstraintIndex; //Field offset: 0x18
	internal Single[] frames; //Field offset: 0x20

	public Single[] Frames
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public int PathConstraintIndex
	{
		 get { } //Length: 8
		 set { } //Length: 88
	}

	public virtual int PropertyId
	{
		 get { } //Length: 16
	}

	public PathConstraintPositionTimeline(int frameCount) { }

	public virtual void Apply(Skeleton skeleton, float lastTime, float time, ExposedList<Event> firedEvents, float alpha, MixBlend blend, MixDirection direction) { }

	public Single[] get_Frames() { }

	public int get_PathConstraintIndex() { }

	public virtual int get_PropertyId() { }

	public void set_Frames(Single[] value) { }

	public void set_PathConstraintIndex(int value) { }

	public void SetFrame(int frameIndex, float time, float position) { }

}

