namespace UnityEngine;

[NativeHeader("Runtime/Export/Scripting/AsyncOperation.bindings.h")]
[NativeHeader("Runtime/Misc/AsyncOperation.h")]
[RequiredByNativeCode]
public class AsyncOperation : YieldInstruction
{
	public static class BindingsMarshaller
	{

		public static AsyncOperation ConvertToManaged(IntPtr ptr) { }

		public static IntPtr ConvertToNative(AsyncOperation asyncOperation) { }

	}

	[VisibleToOtherModules(new IL2CPP_TYPE_STRING[] {"UnityEngine.AssetBundleModule"})]
	internal IntPtr m_Ptr; //Field offset: 0x10
	private Action<AsyncOperation> m_completeCallback; //Field offset: 0x18

	public event Action<AsyncOperation> completed
	{
		 add { } //Length: 220
		 remove { } //Length: 168
	}

	public bool isDone
	{
		[NativeMethod("IsDone")]
		 get { } //Length: 80
	}

	protected AsyncOperation(IntPtr ptr) { }

	public void add_completed(Action<AsyncOperation> value) { }

	protected virtual void Finalize() { }

	[NativeMethod("IsDone")]
	public bool get_isDone() { }

	private static bool get_isDone_Injected(IntPtr _unity_self) { }

	[NativeMethod(IsThreadSafe = True)]
	[StaticAccessor("AsyncOperationBindings", StaticAccessorType::DoubleColon (2))]
	private static void InternalDestroy(IntPtr ptr) { }

	[NativeMethod(IsThreadSafe = True)]
	[StaticAccessor("AsyncOperationBindings", StaticAccessorType::DoubleColon (2))]
	private static void InternalSetManagedObject(IntPtr ptr, AsyncOperation self) { }

	[RequiredByNativeCode]
	internal void InvokeCompletionEvent() { }

	public void remove_completed(Action<AsyncOperation> value) { }

}

