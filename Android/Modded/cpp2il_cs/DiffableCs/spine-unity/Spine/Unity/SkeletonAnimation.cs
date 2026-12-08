namespace Spine.Unity;

[AddComponentMenu("Spine/SkeletonAnimation")]
[ExecuteAlways]
[HelpURL("http://esotericsoftware.com/spine-unity#SkeletonAnimation-Component")]
public class SkeletonAnimation : SkeletonRenderer, ISkeletonAnimation, IAnimationStateComponent
{
	public AnimationState state; //Field offset: 0xE8
	private bool wasUpdatedAfterInit; //Field offset: 0xF0
	[CompilerGenerated]
	private UpdateBonesDelegate _BeforeApply; //Field offset: 0xF8
	[CompilerGenerated]
	private UpdateBonesDelegate _UpdateLocal; //Field offset: 0x100
	[CompilerGenerated]
	private UpdateBonesDelegate _UpdateWorld; //Field offset: 0x108
	[CompilerGenerated]
	private UpdateBonesDelegate _UpdateComplete; //Field offset: 0x110
	[SerializeField]
	[SpineAnimation(null, null, True, False)]
	private string _animationName; //Field offset: 0x118
	public bool loop; //Field offset: 0x120
	public float timeScale; //Field offset: 0x124

	protected event UpdateBonesDelegate _BeforeApply
	{
		[CompilerGenerated]
		 add { } //Length: 156
		[CompilerGenerated]
		 remove { } //Length: 156
	}

	protected event UpdateBonesDelegate _UpdateComplete
	{
		[CompilerGenerated]
		 add { } //Length: 156
		[CompilerGenerated]
		 remove { } //Length: 156
	}

	protected event UpdateBonesDelegate _UpdateLocal
	{
		[CompilerGenerated]
		 add { } //Length: 156
		[CompilerGenerated]
		 remove { } //Length: 156
	}

	protected event UpdateBonesDelegate _UpdateWorld
	{
		[CompilerGenerated]
		 add { } //Length: 156
		[CompilerGenerated]
		 remove { } //Length: 156
	}

	public event UpdateBonesDelegate BeforeApply
	{
		 add { } //Length: 4
		 remove { } //Length: 4
	}

	public override event UpdateBonesDelegate UpdateComplete
	{
		 add { } //Length: 4
		 remove { } //Length: 4
	}

	public override event UpdateBonesDelegate UpdateLocal
	{
		 add { } //Length: 4
		 remove { } //Length: 4
	}

	public override event UpdateBonesDelegate UpdateWorld
	{
		 add { } //Length: 4
		 remove { } //Length: 4
	}

	public string AnimationName
	{
		 get { } //Length: 72
		 set { } //Length: 244
	}

	public override AnimationState AnimationState
	{
		 get { } //Length: 40
	}

	public SkeletonAnimation() { }

	[CompilerGenerated]
	protected void add__BeforeApply(UpdateBonesDelegate value) { }

	[CompilerGenerated]
	protected void add__UpdateComplete(UpdateBonesDelegate value) { }

	[CompilerGenerated]
	protected void add__UpdateLocal(UpdateBonesDelegate value) { }

	[CompilerGenerated]
	protected void add__UpdateWorld(UpdateBonesDelegate value) { }

	public void add_BeforeApply(UpdateBonesDelegate value) { }

	public override void add_UpdateComplete(UpdateBonesDelegate value) { }

	public override void add_UpdateLocal(UpdateBonesDelegate value) { }

	public override void add_UpdateWorld(UpdateBonesDelegate value) { }

	public static SkeletonAnimation AddToGameObject(GameObject gameObject, SkeletonDataAsset skeletonDataAsset, bool quiet = false) { }

	protected void ApplyAnimation() { }

	public virtual void ClearState() { }

	public string get_AnimationName() { }

	public override AnimationState get_AnimationState() { }

	public virtual void Initialize(bool overwrite, bool quiet = false) { }

	public virtual void LateUpdate() { }

	public static SkeletonAnimation NewSkeletonAnimationGameObject(SkeletonDataAsset skeletonDataAsset, bool quiet = false) { }

	[CompilerGenerated]
	protected void remove__BeforeApply(UpdateBonesDelegate value) { }

	[CompilerGenerated]
	protected void remove__UpdateComplete(UpdateBonesDelegate value) { }

	[CompilerGenerated]
	protected void remove__UpdateLocal(UpdateBonesDelegate value) { }

	[CompilerGenerated]
	protected void remove__UpdateWorld(UpdateBonesDelegate value) { }

	public void remove_BeforeApply(UpdateBonesDelegate value) { }

	public override void remove_UpdateComplete(UpdateBonesDelegate value) { }

	public override void remove_UpdateLocal(UpdateBonesDelegate value) { }

	public override void remove_UpdateWorld(UpdateBonesDelegate value) { }

	public void set_AnimationName(string value) { }

	private void Update() { }

	public void Update(float deltaTime) { }

	protected void UpdateAnimationStatus(float deltaTime) { }

}

