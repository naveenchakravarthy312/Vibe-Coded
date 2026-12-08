namespace UnityEngine;

[NativeClass("UI::Canvas")]
[NativeHeader("Modules/UI/CanvasManager.h")]
[NativeHeader("Modules/UI/UIStructs.h")]
[NativeHeader("Modules/UI/Canvas.h")]
[RequireComponent(typeof(RectTransform))]
public sealed class Canvas : Behaviour
{
	internal sealed class WillRenderCanvases : MulticastDelegate
	{

		public WillRenderCanvases(object object, IntPtr method) { }

		public override void Invoke() { }

	}

	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private static WillRenderCanvases preWillRenderCanvases; //Field offset: 0x0
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private static WillRenderCanvases willRenderCanvases; //Field offset: 0x8
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private static Action<Int32> <externBeginRenderOverlays>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private static Action<Int32, Int32> <externRenderOverlaysBefore>k__BackingField; //Field offset: 0x18
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private static Action<Int32> <externEndRenderOverlays>k__BackingField; //Field offset: 0x20

	public static event WillRenderCanvases preWillRenderCanvases
	{
		[CompilerGenerated]
		 add { } //Length: 184
		[CompilerGenerated]
		 remove { } //Length: 184
	}

	public static event WillRenderCanvases willRenderCanvases
	{
		[CompilerGenerated]
		 add { } //Length: 188
		[CompilerGenerated]
		 remove { } //Length: 188
	}

	internal static Action<Int32> externBeginRenderOverlays
	{
		[CompilerGenerated]
		internal get { } //Length: 72
		[CompilerGenerated]
		[VisibleToOtherModules(new IL2CPP_TYPE_STRING[] {"UnityEngine.UIElementsModule"})]
		internal set { } //Length: 80
	}

	internal static Action<Int32> externEndRenderOverlays
	{
		[CompilerGenerated]
		internal get { } //Length: 72
		[CompilerGenerated]
		[VisibleToOtherModules(new IL2CPP_TYPE_STRING[] {"UnityEngine.UIElementsModule"})]
		internal set { } //Length: 80
	}

	internal static Action<Int32, Int32> externRenderOverlaysBefore
	{
		[CompilerGenerated]
		internal get { } //Length: 72
		[CompilerGenerated]
		[VisibleToOtherModules(new IL2CPP_TYPE_STRING[] {"UnityEngine.UIElementsModule"})]
		internal set { } //Length: 80
	}

	public bool isRootCanvas
	{
		 get { } //Length: 120
	}

	public bool overrideSorting
	{
		 get { } //Length: 120
		 set { } //Length: 128
	}

	public bool pixelPerfect
	{
		 get { } //Length: 120
	}

	public float referencePixelsPerUnit
	{
		 get { } //Length: 120
		 set { } //Length: 136
	}

	public Vector2 renderingDisplaySize
	{
		 get { } //Length: 136
	}

	public RenderMode renderMode
	{
		 get { } //Length: 120
	}

	public int renderOrder
	{
		 get { } //Length: 120
	}

	public Canvas rootCanvas
	{
		 get { } //Length: 148
	}

	public float scaleFactor
	{
		 get { } //Length: 120
		 set { } //Length: 136
	}

	public int sortingLayerID
	{
		 get { } //Length: 120
		 set { } //Length: 128
	}

	public int sortingOrder
	{
		 get { } //Length: 120
		 set { } //Length: 128
	}

	public int targetDisplay
	{
		 get { } //Length: 120
	}

	[NativeProperty("Camera", False, TargetType::Function (0))]
	public Camera worldCamera
	{
		 get { } //Length: 148
	}

	public Canvas() { }

	[CompilerGenerated]
	public static void add_preWillRenderCanvases(WillRenderCanvases value) { }

	[CompilerGenerated]
	public static void add_willRenderCanvases(WillRenderCanvases value) { }

	[RequiredByNativeCode]
	private static void BeginRenderExtraOverlays(int displayIndex) { }

	[RequiredByNativeCode]
	private static void EndRenderExtraOverlays(int displayIndex) { }

	public static void ForceUpdateCanvases() { }

	[CompilerGenerated]
	internal static Action<Int32> get_externBeginRenderOverlays() { }

	[CompilerGenerated]
	internal static Action<Int32> get_externEndRenderOverlays() { }

	[CompilerGenerated]
	internal static Action<Int32, Int32> get_externRenderOverlaysBefore() { }

	public bool get_isRootCanvas() { }

	private static bool get_isRootCanvas_Injected(IntPtr _unity_self) { }

	public bool get_overrideSorting() { }

	private static bool get_overrideSorting_Injected(IntPtr _unity_self) { }

	public bool get_pixelPerfect() { }

	private static bool get_pixelPerfect_Injected(IntPtr _unity_self) { }

	public float get_referencePixelsPerUnit() { }

	private static float get_referencePixelsPerUnit_Injected(IntPtr _unity_self) { }

	public Vector2 get_renderingDisplaySize() { }

	private static void get_renderingDisplaySize_Injected(IntPtr _unity_self, out Vector2 ret) { }

	public RenderMode get_renderMode() { }

	private static RenderMode get_renderMode_Injected(IntPtr _unity_self) { }

	public int get_renderOrder() { }

	private static int get_renderOrder_Injected(IntPtr _unity_self) { }

	public Canvas get_rootCanvas() { }

	private static IntPtr get_rootCanvas_Injected(IntPtr _unity_self) { }

	public float get_scaleFactor() { }

	private static float get_scaleFactor_Injected(IntPtr _unity_self) { }

	public int get_sortingLayerID() { }

	private static int get_sortingLayerID_Injected(IntPtr _unity_self) { }

	public int get_sortingOrder() { }

	private static int get_sortingOrder_Injected(IntPtr _unity_self) { }

	public int get_targetDisplay() { }

	private static int get_targetDisplay_Injected(IntPtr _unity_self) { }

	public Camera get_worldCamera() { }

	private static IntPtr get_worldCamera_Injected(IntPtr _unity_self) { }

	[FreeFunction("UI::GetDefaultUIMaterial")]
	public static Material GetDefaultCanvasMaterial() { }

	private static IntPtr GetDefaultCanvasMaterial_Injected() { }

	[FreeFunction("UI::GetETC1SupportedCanvasMaterial")]
	public static Material GetETC1SupportedCanvasMaterial() { }

	private static IntPtr GetETC1SupportedCanvasMaterial_Injected() { }

	[CompilerGenerated]
	public static void remove_preWillRenderCanvases(WillRenderCanvases value) { }

	[CompilerGenerated]
	public static void remove_willRenderCanvases(WillRenderCanvases value) { }

	[RequiredByNativeCode]
	private static void RenderExtraOverlaysBefore(int displayIndex, int sortingOrder) { }

	[RequiredByNativeCode]
	private static void SendPreWillRenderCanvases() { }

	[RequiredByNativeCode]
	private static void SendWillRenderCanvases() { }

	[CompilerGenerated]
	[VisibleToOtherModules(new IL2CPP_TYPE_STRING[] {"UnityEngine.UIElementsModule"})]
	internal static void set_externBeginRenderOverlays(Action<Int32> value) { }

	[CompilerGenerated]
	[VisibleToOtherModules(new IL2CPP_TYPE_STRING[] {"UnityEngine.UIElementsModule"})]
	internal static void set_externEndRenderOverlays(Action<Int32> value) { }

	[CompilerGenerated]
	[VisibleToOtherModules(new IL2CPP_TYPE_STRING[] {"UnityEngine.UIElementsModule"})]
	internal static void set_externRenderOverlaysBefore(Action<Int32, Int32> value) { }

	public void set_overrideSorting(bool value) { }

	private static void set_overrideSorting_Injected(IntPtr _unity_self, bool value) { }

	public void set_referencePixelsPerUnit(float value) { }

	private static void set_referencePixelsPerUnit_Injected(IntPtr _unity_self, float value) { }

	public void set_scaleFactor(float value) { }

	private static void set_scaleFactor_Injected(IntPtr _unity_self, float value) { }

	public void set_sortingLayerID(int value) { }

	private static void set_sortingLayerID_Injected(IntPtr _unity_self, int value) { }

	public void set_sortingOrder(int value) { }

	private static void set_sortingOrder_Injected(IntPtr _unity_self, int value) { }

	[FreeFunction("UI::CanvasManager::SetExternalCanvasEnabled")]
	[VisibleToOtherModules(new IL2CPP_TYPE_STRING[] {"UnityEngine.UIElementsModule"})]
	internal static void SetExternalCanvasEnabled(bool enabled) { }

}

