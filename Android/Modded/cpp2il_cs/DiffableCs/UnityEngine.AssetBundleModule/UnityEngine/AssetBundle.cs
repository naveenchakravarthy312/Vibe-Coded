namespace UnityEngine;

[ExcludeFromPreset]
[NativeHeader("Modules/AssetBundle/Public/AssetBundleLoadFromMemoryAsyncOperation.h")]
[NativeHeader("Modules/AssetBundle/Public/AssetBundleLoadFromManagedStreamAsyncOperation.h")]
[NativeHeader("Modules/AssetBundle/Public/AssetBundleLoadAssetOperation.h")]
[NativeHeader("Runtime/Scripting/ScriptingExportUtility.h")]
[NativeHeader("Runtime/Scripting/ScriptingUtility.h")]
[NativeHeader("AssetBundleScriptingClasses.h")]
[NativeHeader("Modules/AssetBundle/Public/AssetBundleSaveAndLoadHelper.h")]
[NativeHeader("Modules/AssetBundle/Public/AssetBundleUtility.h")]
[NativeHeader("Modules/AssetBundle/Public/AssetBundleLoadAssetUtility.h")]
[NativeHeader("Modules/AssetBundle/Public/AssetBundleLoadFromFileAsyncOperation.h")]
public class AssetBundle : object
{

	[NativeMethod("GetAllAssetNames")]
	public String[] GetAllAssetNames() { }

	private static String[] GetAllAssetNames_Injected(IntPtr _unity_self) { }

	public T LoadAsset(string name) { }

	[TypeInferenceRule(TypeInferenceRules::TypeReferencedBySecondArgument (1))]
	public object LoadAsset(string name, Type type) { }

	[NativeMethod("LoadAsset_Internal")]
	[NativeThrows]
	[TypeInferenceRule(TypeInferenceRules::TypeReferencedBySecondArgument (1))]
	private object LoadAsset_Internal(string name, Type type) { }

	private static IntPtr LoadAsset_Internal_Injected(IntPtr _unity_self, ref ManagedSpanWrapper name, Type type) { }

	[FreeFunction("UnloadAllAssetBundles")]
	public static void UnloadAllAssetBundles(bool unloadAllObjects) { }

}

