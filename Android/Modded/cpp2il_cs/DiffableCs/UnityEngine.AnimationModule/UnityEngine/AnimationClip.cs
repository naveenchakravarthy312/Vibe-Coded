namespace UnityEngine;

[NativeHeader("Modules/Animation/ScriptBindings/AnimationClip.bindings.h")]
[NativeType("Modules/Animation/AnimationClip.h")]
public sealed class AnimationClip : Motion
{

	[NativeProperty("Length", False, TargetType::Function (0))]
	public float length
	{
		 get { } //Length: 120
	}

	public AnimationClip() { }

	public float get_length() { }

	private static float get_length_Injected(IntPtr _unity_self) { }

	[FreeFunction("AnimationClipBindings::Internal_CreateAnimationClip")]
	private static void Internal_CreateAnimationClip(AnimationClip self) { }

}

