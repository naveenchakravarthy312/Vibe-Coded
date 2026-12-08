namespace UnityEngine;

[NativeHeader("Runtime/GfxDevice/GfxDeviceTypes.h")]
[NativeHeader("Runtime/Graphics/RenderTexture.h")]
[NativeHeader("Runtime/Camera/Camera.h")]
[NativeHeader("Runtime/Camera/RenderManager.h")]
[NativeHeader("Runtime/Shaders/Shader.h")]
[NativeHeader("Runtime/Misc/GameObjectUtility.h")]
[NativeHeader("Runtime/Graphics/CommandBuffer/RenderingCommandBuffer.h")]
[RequireComponent(typeof(Transform))]
[UsedByNativeCode]
public sealed class Camera : Behaviour
{
	internal sealed class CameraCallback : MulticastDelegate
	{

		public CameraCallback(object object, IntPtr method) { }

		public override void Invoke(Camera cam) { }

	}

	internal enum MonoOrStereoscopicEye
	{
		Left = 0,
		Right = 1,
		Mono = 2,
	}

	public const float kMinAperture = 0.7; //Field offset: 0x0
	public const float kMaxAperture = 32; //Field offset: 0x0
	public const int kMinBladeCount = 3; //Field offset: 0x0
	public const int kMaxBladeCount = 11; //Field offset: 0x0
	public static CameraCallback onPreCull; //Field offset: 0x0
	public static CameraCallback onPreRender; //Field offset: 0x8
	public static CameraCallback onPostRender; //Field offset: 0x10
	internal uint m_NonSerializedVersion; //Field offset: 0x18

	public static int allCamerasCount
	{
		 get { } //Length: 40
	}

	public CameraClearFlags clearFlags
	{
		 get { } //Length: 120
	}

	public int cullingMask
	{
		 get { } //Length: 120
	}

	public static Camera current
	{
		 get { } //Length: 4
	}

	private static Camera currentInternal
	{
		[FreeFunction("GetCurrentCameraPPtr")]
		private get { } //Length: 96
	}

	public float depth
	{
		 get { } //Length: 120
	}

	public int eventMask
	{
		 get { } //Length: 120
	}

	[NativeProperty("Far")]
	public float farClipPlane
	{
		 get { } //Length: 120
	}

	[NativeProperty("VerticalFieldOfView")]
	public float fieldOfView
	{
		 set { } //Length: 136
	}

	public static Camera main
	{
		[FreeFunction("FindMainCamera")]
		 get { } //Length: 96
	}

	[NativeProperty("Near")]
	public float nearClipPlane
	{
		 get { } //Length: 120
	}

	public float orthographicSize
	{
		 get { } //Length: 120
		 set { } //Length: 136
	}

	[NativeProperty("ScreenViewportRect")]
	public Rect pixelRect
	{
		 get { } //Length: 148
	}

	public int targetDisplay
	{
		 get { } //Length: 120
	}

	public RenderTexture targetTexture
	{
		 get { } //Length: 148
	}

	public Camera() { }

	[RequiredByNativeCode]
	private static void BumpNonSerializedVersion(Camera cam) { }

	[RequiredByNativeCode]
	private static void FireOnPostRender(Camera cam) { }

	[RequiredByNativeCode]
	private static void FireOnPreCull(Camera cam) { }

	[RequiredByNativeCode]
	private static void FireOnPreRender(Camera cam) { }

	public static int get_allCamerasCount() { }

	public CameraClearFlags get_clearFlags() { }

	private static CameraClearFlags get_clearFlags_Injected(IntPtr _unity_self) { }

	public int get_cullingMask() { }

	private static int get_cullingMask_Injected(IntPtr _unity_self) { }

	public static Camera get_current() { }

	[FreeFunction("GetCurrentCameraPPtr")]
	private static Camera get_currentInternal() { }

	private static IntPtr get_currentInternal_Injected() { }

	public float get_depth() { }

	private static float get_depth_Injected(IntPtr _unity_self) { }

	public int get_eventMask() { }

	private static int get_eventMask_Injected(IntPtr _unity_self) { }

	public float get_farClipPlane() { }

	private static float get_farClipPlane_Injected(IntPtr _unity_self) { }

	[FreeFunction("FindMainCamera")]
	public static Camera get_main() { }

	private static IntPtr get_main_Injected() { }

	public float get_nearClipPlane() { }

	private static float get_nearClipPlane_Injected(IntPtr _unity_self) { }

	public float get_orthographicSize() { }

	private static float get_orthographicSize_Injected(IntPtr _unity_self) { }

	public Rect get_pixelRect() { }

	private static void get_pixelRect_Injected(IntPtr _unity_self, out Rect ret) { }

	public int get_targetDisplay() { }

	private static int get_targetDisplay_Injected(IntPtr _unity_self) { }

	public RenderTexture get_targetTexture() { }

	private static IntPtr get_targetTexture_Injected(IntPtr _unity_self) { }

	public static int GetAllCameras(Camera[] cameras) { }

	[FreeFunction("CameraScripting::GetAllCamerasCount")]
	private static int GetAllCamerasCount() { }

	[FreeFunction("CameraScripting::GetAllCameras")]
	private static int GetAllCamerasImpl(out Camera[] cam) { }

	private static int GetAllCamerasImpl_Injected(out Camera[] cam) { }

	public Ray ScreenPointToRay(Vector3 pos) { }

	public Ray ScreenPointToRay(Vector3 pos, MonoOrStereoscopicEye eye) { }

	private Ray ScreenPointToRay(Vector2 pos, MonoOrStereoscopicEye eye) { }

	private static void ScreenPointToRay_Injected(IntPtr _unity_self, in Vector2 pos, MonoOrStereoscopicEye eye, out Ray ret) { }

	public Vector3 ScreenToViewportPoint(Vector3 position) { }

	private static void ScreenToViewportPoint_Injected(IntPtr _unity_self, in Vector3 position, out Vector3 ret) { }

	public Vector3 ScreenToWorldPoint(Vector3 position) { }

	public Vector3 ScreenToWorldPoint(Vector3 position, MonoOrStereoscopicEye eye) { }

	private static void ScreenToWorldPoint_Injected(IntPtr _unity_self, in Vector3 position, MonoOrStereoscopicEye eye, out Vector3 ret) { }

	public void set_fieldOfView(float value) { }

	private static void set_fieldOfView_Injected(IntPtr _unity_self, float value) { }

	public void set_orthographicSize(float value) { }

	private static void set_orthographicSize_Injected(IntPtr _unity_self, float value) { }

	[FreeFunction("CameraScripting::SetupCurrent")]
	public static void SetupCurrent(Camera cur) { }

	private static void SetupCurrent_Injected(IntPtr cur) { }

	public Vector3 WorldToScreenPoint(Vector3 position, MonoOrStereoscopicEye eye) { }

	public Vector3 WorldToScreenPoint(Vector3 position) { }

	private static void WorldToScreenPoint_Injected(IntPtr _unity_self, in Vector3 position, MonoOrStereoscopicEye eye, out Vector3 ret) { }

}

