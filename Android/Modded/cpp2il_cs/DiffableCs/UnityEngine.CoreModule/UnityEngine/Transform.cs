namespace UnityEngine;

[NativeHeader("Configuration/UnityConfigure.h")]
[NativeHeader("Runtime/Transform/Transform.h")]
[NativeHeader("Runtime/Transform/ScriptBindings/TransformScriptBindings.h")]
[RequiredByNativeCode]
public class Transform : Component, IEnumerable
{
	private class Enumerator : IEnumerator
	{
		private Transform outer; //Field offset: 0x10
		private int currentIndex; //Field offset: 0x18

		public override object Current
		{
			 get { } //Length: 28
		}

		internal Enumerator(Transform outer) { }

		public override object get_Current() { }

		public override bool MoveNext() { }

		public override void Reset() { }

	}


	public int childCount
	{
		[NativeMethod("GetChildrenCount")]
		 get { } //Length: 112
	}

	public Vector3 eulerAngles
	{
		 set { } //Length: 48
	}

	public Vector3 forward
	{
		 get { } //Length: 124
	}

	public Vector3 localEulerAngles
	{
		 get { } //Length: 48
		 set { } //Length: 48
	}

	public Vector3 localPosition
	{
		 get { } //Length: 144
		 set { } //Length: 136
	}

	public Quaternion localRotation
	{
		 get { } //Length: 140
		 set { } //Length: 136
	}

	public Vector3 localScale
	{
		 get { } //Length: 144
		 set { } //Length: 136
	}

	public Matrix4x4 localToWorldMatrix
	{
		 get { } //Length: 160
	}

	public Vector3 lossyScale
	{
		[NativeMethod("GetWorldScaleLossy")]
		 get { } //Length: 144
	}

	public Transform parent
	{
		 get { } //Length: 4
		 set { } //Length: 172
	}

	internal Transform parentInternal
	{
		internal get { } //Length: 4
		internal set { } //Length: 8
	}

	public Vector3 position
	{
		 get { } //Length: 144
		 set { } //Length: 136
	}

	public Quaternion rotation
	{
		 get { } //Length: 140
		 set { } //Length: 136
	}

	public Vector3 up
	{
		 get { } //Length: 124
	}

	public Matrix4x4 worldToLocalMatrix
	{
		 get { } //Length: 160
	}

	protected Transform() { }

	public Transform Find(string n) { }

	[FreeFunction(HasExplicitThis = True)]
	private Transform FindRelativeTransformWithPath(string path, bool isActiveOnly) { }

	private static IntPtr FindRelativeTransformWithPath_Injected(IntPtr _unity_self, ref ManagedSpanWrapper path, bool isActiveOnly) { }

	[NativeMethod("GetChildrenCount")]
	public int get_childCount() { }

	private static int get_childCount_Injected(IntPtr _unity_self) { }

	public Vector3 get_forward() { }

	public Vector3 get_localEulerAngles() { }

	public Vector3 get_localPosition() { }

	private static void get_localPosition_Injected(IntPtr _unity_self, out Vector3 ret) { }

	public Quaternion get_localRotation() { }

	private static void get_localRotation_Injected(IntPtr _unity_self, out Quaternion ret) { }

	public Vector3 get_localScale() { }

	private static void get_localScale_Injected(IntPtr _unity_self, out Vector3 ret) { }

	public Matrix4x4 get_localToWorldMatrix() { }

	private static void get_localToWorldMatrix_Injected(IntPtr _unity_self, out Matrix4x4 ret) { }

	[NativeMethod("GetWorldScaleLossy")]
	public Vector3 get_lossyScale() { }

	private static void get_lossyScale_Injected(IntPtr _unity_self, out Vector3 ret) { }

	public Transform get_parent() { }

	internal Transform get_parentInternal() { }

	public Vector3 get_position() { }

	private static void get_position_Injected(IntPtr _unity_self, out Vector3 ret) { }

	public Quaternion get_rotation() { }

	private static void get_rotation_Injected(IntPtr _unity_self, out Quaternion ret) { }

	public Vector3 get_up() { }

	public Matrix4x4 get_worldToLocalMatrix() { }

	private static void get_worldToLocalMatrix_Injected(IntPtr _unity_self, out Matrix4x4 ret) { }

	[FreeFunction("GetChild", HasExplicitThis = True)]
	[NativeThrows]
	public Transform GetChild(int index) { }

	private static IntPtr GetChild_Injected(IntPtr _unity_self, int index) { }

	public override IEnumerator GetEnumerator() { }

	private Transform GetParent() { }

	private static IntPtr GetParent_Injected(IntPtr _unity_self) { }

	public Vector3 InverseTransformDirection(Vector3 direction) { }

	private static void InverseTransformDirection_Injected(IntPtr _unity_self, in Vector3 direction, out Vector3 ret) { }

	public Vector3 InverseTransformPoint(Vector3 position) { }

	private static void InverseTransformPoint_Injected(IntPtr _unity_self, in Vector3 position, out Vector3 ret) { }

	public Vector3 InverseTransformVector(Vector3 vector) { }

	private static void InverseTransformVector_Injected(IntPtr _unity_self, in Vector3 vector, out Vector3 ret) { }

	[FreeFunction("Internal_IsChildOrSameTransform", HasExplicitThis = True)]
	public bool IsChildOf(Transform parent) { }

	private static bool IsChildOf_Injected(IntPtr _unity_self, IntPtr parent) { }

	public void set_eulerAngles(Vector3 value) { }

	public void set_localEulerAngles(Vector3 value) { }

	public void set_localPosition(Vector3 value) { }

	private static void set_localPosition_Injected(IntPtr _unity_self, in Vector3 value) { }

	public void set_localRotation(Quaternion value) { }

	private static void set_localRotation_Injected(IntPtr _unity_self, in Quaternion value) { }

	public void set_localScale(Vector3 value) { }

	private static void set_localScale_Injected(IntPtr _unity_self, in Vector3 value) { }

	public void set_parent(Transform value) { }

	internal void set_parentInternal(Transform value) { }

	public void set_position(Vector3 value) { }

	private static void set_position_Injected(IntPtr _unity_self, in Vector3 value) { }

	public void set_rotation(Quaternion value) { }

	private static void set_rotation_Injected(IntPtr _unity_self, in Quaternion value) { }

	public void SetAsFirstSibling() { }

	private static void SetAsFirstSibling_Injected(IntPtr _unity_self) { }

	public void SetAsLastSibling() { }

	private static void SetAsLastSibling_Injected(IntPtr _unity_self) { }

	public void SetParent(Transform p) { }

	[FreeFunction("SetParent", HasExplicitThis = True)]
	public void SetParent(Transform parent, bool worldPositionStays) { }

	private static void SetParent_Injected(IntPtr _unity_self, IntPtr parent, bool worldPositionStays) { }

	public void SetPositionAndRotation(Vector3 position, Quaternion rotation) { }

	private static void SetPositionAndRotation_Injected(IntPtr _unity_self, in Vector3 position, in Quaternion rotation) { }

	public void SetSiblingIndex(int index) { }

	private static void SetSiblingIndex_Injected(IntPtr _unity_self, int index) { }

	public Vector3 TransformPoint(Vector3 position) { }

	private static void TransformPoint_Injected(IntPtr _unity_self, in Vector3 position, out Vector3 ret) { }

	public Vector3 TransformVector(Vector3 vector) { }

	private static void TransformVector_Injected(IntPtr _unity_self, in Vector3 vector, out Vector3 ret) { }

}

