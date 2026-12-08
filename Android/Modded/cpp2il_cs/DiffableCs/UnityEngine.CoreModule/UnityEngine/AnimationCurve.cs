namespace UnityEngine;

[DefaultMember("Item")]
[NativeHeader("Runtime/Math/AnimationCurve.bindings.h")]
[RequiredByNativeCode]
public class AnimationCurve : IEquatable<AnimationCurve>
{
	public static class BindingsMarshaller
	{

		public static IntPtr ConvertToNative(AnimationCurve animationCurve) { }

	}

	[VisibleToOtherModules(new IL2CPP_TYPE_STRING[] {"UnityEngine.ParticleSystemModule"})]
	internal IntPtr m_Ptr; //Field offset: 0x10
	private bool m_RequiresNativeCleanup; //Field offset: 0x18

	public AnimationCurve(Keyframe[] keys) { }

	[RequiredByNativeCode]
	public AnimationCurve() { }

	[VisibleToOtherModules(new IL2CPP_TYPE_STRING[] {"UnityEngine.ParticleSystemModule"})]
	internal AnimationCurve(IntPtr ptr, bool ownMemory) { }

	public virtual bool Equals(object o) { }

	public override bool Equals(AnimationCurve other) { }

	[ThreadSafe]
	public float Evaluate(float time) { }

	private static float Evaluate_Injected(IntPtr _unity_self, float time) { }

	protected virtual void Finalize() { }

	[FreeFunction("AnimationCurveBindings::GetHashCode", HasExplicitThis = True, IsThreadSafe = True)]
	public virtual int GetHashCode() { }

	private static int GetHashCode_Injected(IntPtr _unity_self) { }

	[FreeFunction("AnimationCurveBindings::Internal_Create", IsThreadSafe = True)]
	private static IntPtr Internal_Create(Keyframe[] keys) { }

	private static IntPtr Internal_Create_Injected(ref ManagedSpanWrapper keys) { }

	[FreeFunction("AnimationCurveBindings::Internal_Destroy", IsThreadSafe = True)]
	private static void Internal_Destroy(IntPtr ptr) { }

	[FreeFunction("AnimationCurveBindings::Internal_Equals", HasExplicitThis = True, IsThreadSafe = True)]
	private bool Internal_Equals(IntPtr other) { }

	private static bool Internal_Equals_Injected(IntPtr _unity_self, IntPtr other) { }

}

