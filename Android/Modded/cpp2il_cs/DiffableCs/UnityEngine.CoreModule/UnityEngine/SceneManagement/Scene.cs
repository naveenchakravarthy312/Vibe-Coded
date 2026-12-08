namespace UnityEngine.SceneManagement;

[NativeHeader("Runtime/Export/SceneManager/Scene.bindings.h")]
public struct Scene
{
	[HideInInspector]
	[SerializeField]
	private int m_Handle; //Field offset: 0x0

	public int buildIndex
	{
		 get { } //Length: 60
	}

	public int handle
	{
		 get { } //Length: 8
	}

	public string name
	{
		 get { } //Length: 8
	}

	public virtual bool Equals(object other) { }

	public int get_buildIndex() { }

	public int get_handle() { }

	public string get_name() { }

	[StaticAccessor("SceneBindings", StaticAccessorType::DoubleColon (2))]
	private static int GetBuildIndexInternal(int sceneHandle) { }

	public virtual int GetHashCode() { }

	[StaticAccessor("SceneBindings", StaticAccessorType::DoubleColon (2))]
	private static string GetNameInternal(int sceneHandle) { }

	private static void GetNameInternal_Injected(int sceneHandle, out ManagedSpanWrapper ret) { }

}

