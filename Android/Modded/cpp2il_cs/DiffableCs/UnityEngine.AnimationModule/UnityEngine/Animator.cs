namespace UnityEngine;

[NativeHeader("Modules/Animation/ScriptBindings/AnimatorControllerParameter.bindings.h")]
[NativeHeader("Modules/Animation/Animator.h")]
[NativeHeader("Modules/Animation/ScriptBindings/Animator.bindings.h")]
[UsedByNativeCode]
public class Animator : Behaviour
{

	public bool hasBoundPlayables
	{
		[NativeMethod("HasBoundPlayables")]
		 get { } //Length: 120
	}

	public int layerCount
	{
		 get { } //Length: 120
	}

	public RuntimeAnimatorController runtimeAnimatorController
	{
		 set { } //Length: 180
	}

	public float speed
	{
		 set { } //Length: 136
	}

	public Animator() { }

	[NativeMethod("HasBoundPlayables")]
	public bool get_hasBoundPlayables() { }

	private static bool get_hasBoundPlayables_Injected(IntPtr _unity_self) { }

	public int get_layerCount() { }

	private static int get_layerCount_Injected(IntPtr _unity_self) { }

	internal int GetAnimatorClipInfoCount(int layerIndex, bool current) { }

	private static int GetAnimatorClipInfoCount_Injected(IntPtr _unity_self, int layerIndex, bool current) { }

	[FreeFunction(Name = "AnimatorBindings::GetAnimatorClipInfoInternal", HasExplicitThis = True)]
	private void GetAnimatorClipInfoInternal(int layerIndex, bool isCurrent, object clips) { }

	private static void GetAnimatorClipInfoInternal_Injected(IntPtr _unity_self, int layerIndex, bool isCurrent, object clips) { }

	private void GetAnimatorStateInfo(int layerIndex, StateInfoIndex stateInfoIndex, out AnimatorStateInfo info) { }

	private static void GetAnimatorStateInfo_Injected(IntPtr _unity_self, int layerIndex, StateInfoIndex stateInfoIndex, out AnimatorStateInfo info) { }

	public void GetCurrentAnimatorClipInfo(int layerIndex, List<AnimatorClipInfo> clips) { }

	public int GetCurrentAnimatorClipInfoCount(int layerIndex) { }

	public AnimatorStateInfo GetCurrentAnimatorStateInfo(int layerIndex) { }

	public string GetLayerName(int layerIndex) { }

	private static void GetLayerName_Injected(IntPtr _unity_self, int layerIndex, out ManagedSpanWrapper ret) { }

	public float GetLayerWeight(int layerIndex) { }

	private static float GetLayerWeight_Injected(IntPtr _unity_self, int layerIndex) { }

	public void GetNextAnimatorClipInfo(int layerIndex, List<AnimatorClipInfo> clips) { }

	public int GetNextAnimatorClipInfoCount(int layerIndex) { }

	public AnimatorStateInfo GetNextAnimatorStateInfo(int layerIndex) { }

	[FreeFunction(Name = "AnimatorBindings::Play", HasExplicitThis = True)]
	public void Play(int stateNameHash, int layer, float normalizedTime) { }

	public void Play(string stateName, int layer, float normalizedTime) { }

	public void Play(string stateName) { }

	private static void Play_Injected(IntPtr _unity_self, int stateNameHash, int layer, float normalizedTime) { }

	public void ResetTrigger(string name) { }

	[FreeFunction(Name = "AnimatorBindings::ResetTriggerString", HasExplicitThis = True)]
	private void ResetTriggerString(string name) { }

	private static void ResetTriggerString_Injected(IntPtr _unity_self, ref ManagedSpanWrapper name) { }

	public void set_runtimeAnimatorController(RuntimeAnimatorController value) { }

	private static void set_runtimeAnimatorController_Injected(IntPtr _unity_self, IntPtr value) { }

	public void set_speed(float value) { }

	private static void set_speed_Injected(IntPtr _unity_self, float value) { }

	public void SetTrigger(string name) { }

	[FreeFunction(Name = "AnimatorBindings::SetTriggerString", HasExplicitThis = True)]
	private void SetTriggerString(string name) { }

	private static void SetTriggerString_Injected(IntPtr _unity_self, ref ManagedSpanWrapper name) { }

	[NativeMethod(Name = "ScriptingStringToCRC32", IsThreadSafe = True)]
	public static int StringToHash(string name) { }

	private static int StringToHash_Injected(ref ManagedSpanWrapper name) { }

}

