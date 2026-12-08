namespace UnityEngine;

[NativeHeader("Runtime/Graphics/Texture.h")]
[NativeHeader("Runtime/Streaming/TextureStreamingManager.h")]
[UsedByNativeCode]
public class Texture : object
{
	public static readonly int GenerateAllMips; //Field offset: 0x0

	internal ColorSpace activeTextureColorSpace
	{
		[VisibleToOtherModules(new IL2CPP_TYPE_STRING[] {"UnityEngine.UIElementsModule", "Unity.UIElements"})]
		internal get { } //Length: 24
	}

	public int anisoLevel
	{
		 get { } //Length: 156
		 set { } //Length: 172
	}

	public FilterMode filterMode
	{
		 get { } //Length: 156
		 set { } //Length: 172
	}

	public override int height
	{
		 get { } //Length: 4
		 set { } //Length: 56
	}

	public override bool isReadable
	{
		 get { } //Length: 156
	}

	public float mipMapBias
	{
		 set { } //Length: 172
	}

	public Vector2 texelSize
	{
		[NativeName("GetTexelSize")]
		 get { } //Length: 180
	}

	public override int width
	{
		 get { } //Length: 4
		 set { } //Length: 56
	}

	public TextureWrapMode wrapMode
	{
		[NativeName("GetWrapModeU")]
		 get { } //Length: 156
	}

	public TextureWrapMode wrapModeU
	{
		 get { } //Length: 156
		 set { } //Length: 172
	}

	public TextureWrapMode wrapModeV
	{
		 get { } //Length: 156
		 set { } //Length: 172
	}

	public TextureWrapMode wrapModeW
	{
		 get { } //Length: 156
		 set { } //Length: 172
	}

	private static Texture() { }

	protected Texture() { }

	internal UnityException CreateNativeArrayLengthOverflowException() { }

	internal UnityException CreateNonReadableException(Texture t) { }

	[VisibleToOtherModules(new IL2CPP_TYPE_STRING[] {"UnityEngine.UIElementsModule", "Unity.UIElements"})]
	internal ColorSpace get_activeTextureColorSpace() { }

	public int get_anisoLevel() { }

	private static int get_anisoLevel_Injected(IntPtr _unity_self) { }

	public FilterMode get_filterMode() { }

	private static FilterMode get_filterMode_Injected(IntPtr _unity_self) { }

	public override int get_height() { }

	public override bool get_isReadable() { }

	private static bool get_isReadable_Injected(IntPtr _unity_self) { }

	[NativeName("GetTexelSize")]
	public Vector2 get_texelSize() { }

	private static void get_texelSize_Injected(IntPtr _unity_self, out Vector2 ret) { }

	public override int get_width() { }

	[NativeName("GetWrapModeU")]
	public TextureWrapMode get_wrapMode() { }

	private static TextureWrapMode get_wrapMode_Injected(IntPtr _unity_self) { }

	public TextureWrapMode get_wrapModeU() { }

	private static TextureWrapMode get_wrapModeU_Injected(IntPtr _unity_self) { }

	public TextureWrapMode get_wrapModeV() { }

	private static TextureWrapMode get_wrapModeV_Injected(IntPtr _unity_self) { }

	public TextureWrapMode get_wrapModeW() { }

	private static TextureWrapMode get_wrapModeW_Injected(IntPtr _unity_self) { }

	[ThreadSafe]
	private int GetDataHeight() { }

	private static int GetDataHeight_Injected(IntPtr _unity_self) { }

	[ThreadSafe]
	private int GetDataWidth() { }

	private static int GetDataWidth_Injected(IntPtr _unity_self) { }

	internal TextureColorSpace GetTextureColorSpace(bool linear) { }

	internal TextureColorSpace GetTextureColorSpace(GraphicsFormat format) { }

	[NativeMethod("GetActiveTextureColorSpace")]
	private int Internal_GetActiveTextureColorSpace() { }

	private static int Internal_GetActiveTextureColorSpace_Injected(IntPtr _unity_self) { }

	public void set_anisoLevel(int value) { }

	private static void set_anisoLevel_Injected(IntPtr _unity_self, int value) { }

	public void set_filterMode(FilterMode value) { }

	private static void set_filterMode_Injected(IntPtr _unity_self, FilterMode value) { }

	public override void set_height(int value) { }

	public void set_mipMapBias(float value) { }

	private static void set_mipMapBias_Injected(IntPtr _unity_self, float value) { }

	public override void set_width(int value) { }

	public void set_wrapModeU(TextureWrapMode value) { }

	private static void set_wrapModeU_Injected(IntPtr _unity_self, TextureWrapMode value) { }

	public void set_wrapModeV(TextureWrapMode value) { }

	private static void set_wrapModeV_Injected(IntPtr _unity_self, TextureWrapMode value) { }

	public void set_wrapModeW(TextureWrapMode value) { }

	private static void set_wrapModeW_Injected(IntPtr _unity_self, TextureWrapMode value) { }

	internal bool ValidateFormat(GraphicsFormat format, GraphicsFormatUsage usage) { }

	internal bool ValidateFormat(TextureFormat format) { }

}

