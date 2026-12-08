namespace UnityEngine;

[NativeHeader("Modules/ParticleSystem/ScriptBindings/ParticleSystemModulesScriptBindings.h")]
[NativeHeader("ParticleSystemScriptingClasses.h")]
[NativeHeader("Modules/ParticleSystem/ParticleSystem.h")]
[NativeHeader("Modules/ParticleSystem/ParticleSystemGeometryJob.h")]
[NativeHeader("Modules/ParticleSystem/ScriptBindings/ParticleSystemScriptBindings.h")]
[NativeHeader("Modules/ParticleSystem/ScriptBindings/ParticleSystemScriptBindings.h")]
[NativeHeader("ParticleSystemScriptingClasses.h")]
[NativeHeader("Modules/ParticleSystem/ParticleSystem.h")]
[RequireComponent(typeof(Transform))]
[UsedByNativeCode]
public sealed class ParticleSystem : Component
{
	internal struct EmitParams
	{
		[NativeName("particle")]
		private Particle m_Particle; //Field offset: 0x0
		[NativeName("positionSet")]
		private bool m_PositionSet; //Field offset: 0x84
		[NativeName("velocitySet")]
		private bool m_VelocitySet; //Field offset: 0x85
		[NativeName("axisOfRotationSet")]
		private bool m_AxisOfRotationSet; //Field offset: 0x86
		[NativeName("rotationSet")]
		private bool m_RotationSet; //Field offset: 0x87
		[NativeName("rotationalSpeedSet")]
		private bool m_AngularVelocitySet; //Field offset: 0x88
		[NativeName("startSizeSet")]
		private bool m_StartSizeSet; //Field offset: 0x89
		[NativeName("startColorSet")]
		private bool m_StartColorSet; //Field offset: 0x8A
		[NativeName("randomSeedSet")]
		private bool m_RandomSeedSet; //Field offset: 0x8B
		[NativeName("startLifetimeSet")]
		private bool m_StartLifetimeSet; //Field offset: 0x8C
		[NativeName("meshIndexSet")]
		private bool m_MeshIndexSet; //Field offset: 0x8D
		[NativeName("applyShapeToPosition")]
		private bool m_ApplyShapeToPosition; //Field offset: 0x8E

	}

	internal struct MainModule
	{
		internal ParticleSystem m_ParticleSystem; //Field offset: 0x0

		public float duration
		{
			 get { } //Length: 60
		}

		public int maxParticles
		{
			 get { } //Length: 60
			[NativeThrows]
			 set { } //Length: 68
		}

		public ParticleSystemScalingMode scalingMode
		{
			 get { } //Length: 60
			[NativeThrows]
			 set { } //Length: 68
		}

		public ParticleSystemSimulationSpace simulationSpace
		{
			 get { } //Length: 60
		}

		public MinMaxGradient startColor
		{
			 get { } //Length: 156
			 set { } //Length: 128
		}

		[NativeName("StartColor")]
		private MinMaxGradientBlittable startColorBlittable
		{
			private get { } //Length: 120
			[NativeThrows]
			private set { } //Length: 68
		}

		public float startDelayMultiplier
		{
			[NativeThrows]
			 set { } //Length: 76
		}

		public MinMaxCurve startLifetime
		{
			 set { } //Length: 112
		}

		[NativeName("StartLifetime")]
		private MinMaxCurveBlittable startLifetimeBlittable
		{
			[NativeThrows]
			private set { } //Length: 68
		}

		internal MainModule(ParticleSystem particleSystem) { }

		public float get_duration() { }

		public int get_maxParticles() { }

		public ParticleSystemScalingMode get_scalingMode() { }

		public ParticleSystemSimulationSpace get_simulationSpace() { }

		public MinMaxGradient get_startColor() { }

		private MinMaxGradientBlittable get_startColorBlittable() { }

		private static void get_startColorBlittable_Injected(ref MainModule _unity_self, out MinMaxGradientBlittable ret) { }

		[NativeThrows]
		public void set_maxParticles(int value) { }

		[NativeThrows]
		public void set_scalingMode(ParticleSystemScalingMode value) { }

		public void set_startColor(MinMaxGradient value) { }

		[NativeThrows]
		private void set_startColorBlittable(MinMaxGradientBlittable value) { }

		private static void set_startColorBlittable_Injected(ref MainModule _unity_self, in MinMaxGradientBlittable value) { }

		[NativeThrows]
		public void set_startDelayMultiplier(float value) { }

		public void set_startLifetime(MinMaxCurve value) { }

		[NativeThrows]
		private void set_startLifetimeBlittable(MinMaxCurveBlittable value) { }

		private static void set_startLifetimeBlittable_Injected(ref MainModule _unity_self, in MinMaxCurveBlittable value) { }

	}

	internal struct MinMaxCurve
	{
		[SerializeField]
		internal ParticleSystemCurveMode m_Mode; //Field offset: 0x0
		[SerializeField]
		internal float m_CurveMultiplier; //Field offset: 0x4
		[SerializeField]
		internal AnimationCurve m_CurveMin; //Field offset: 0x8
		[SerializeField]
		internal AnimationCurve m_CurveMax; //Field offset: 0x10
		[SerializeField]
		internal float m_ConstantMin; //Field offset: 0x18
		[SerializeField]
		internal float m_ConstantMax; //Field offset: 0x1C

		public float constant
		{
			 get { } //Length: 8
		}

		public AnimationCurve curve
		{
			 get { } //Length: 8
		}

		public AnimationCurve curveMin
		{
			 get { } //Length: 8
		}

		public MinMaxCurve(float constant) { }

		public float get_constant() { }

		public AnimationCurve get_curve() { }

		public AnimationCurve get_curveMin() { }

		public static MinMaxCurve op_Implicit(float constant) { }

	}

	[NativeType(CodegenOptions::Custom (1), "MonoMinMaxCurve", Header = "Runtime/Scripting/ScriptingCommonStructDefinitions.h")]
	[RequiredByNativeCode]
	public struct MinMaxCurveBlittable
	{
		private ParticleSystemCurveMode m_Mode; //Field offset: 0x0
		private float m_CurveMultiplier; //Field offset: 0x4
		private IntPtr m_CurveMin; //Field offset: 0x8
		private IntPtr m_CurveMax; //Field offset: 0x10
		internal float m_ConstantMin; //Field offset: 0x18
		internal float m_ConstantMax; //Field offset: 0x1C

		internal static MinMaxCurveBlittable FromMixMaxCurve(in MinMaxCurve minMaxCurve) { }

		public static MinMaxCurve op_Implicit(MinMaxCurveBlittable minMaxCurveBlittable) { }

		public static MinMaxCurveBlittable op_Implicit(MinMaxCurve minMaxCurve) { }

		internal static MinMaxCurve ToMinMaxCurve(in MinMaxCurveBlittable minMaxCurveBlittable) { }

	}

	internal struct MinMaxGradient
	{
		[SerializeField]
		internal ParticleSystemGradientMode m_Mode; //Field offset: 0x0
		[SerializeField]
		internal Gradient m_GradientMin; //Field offset: 0x8
		[SerializeField]
		internal Gradient m_GradientMax; //Field offset: 0x10
		[SerializeField]
		internal Color m_ColorMin; //Field offset: 0x18
		[SerializeField]
		internal Color m_ColorMax; //Field offset: 0x28

		public Color color
		{
			 get { } //Length: 12
		}

		public MinMaxGradient(Color color) { }

		public MinMaxGradient(Gradient gradient) { }

		public Color get_color() { }

		public static MinMaxGradient op_Implicit(Color color) { }

	}

	[NativeType(CodegenOptions::Custom (1), "MonoMinMaxGradient", Header = "Runtime/Scripting/ScriptingCommonStructDefinitions.h")]
	[RequiredByNativeCode]
	public struct MinMaxGradientBlittable
	{
		private ParticleSystemGradientMode m_Mode; //Field offset: 0x0
		private IntPtr m_GradientMin; //Field offset: 0x8
		private IntPtr m_GradientMax; //Field offset: 0x10
		private Color m_ColorMin; //Field offset: 0x18
		private Color m_ColorMax; //Field offset: 0x28

		internal static MinMaxGradientBlittable FromMixMaxGradient(in MinMaxGradient minMaxGradient) { }

		public static MinMaxGradient op_Implicit(MinMaxGradientBlittable minMaxGradientBlittable) { }

		public static MinMaxGradientBlittable op_Implicit(MinMaxGradient minMaxGradient) { }

		internal static MinMaxGradient ToMinMaxGradient(in MinMaxGradientBlittable minMaxGradientBlittable) { }

	}

	[RequiredByNativeCode("particleSystemParticle", Optional = True)]
	internal struct Particle
	{
		private Vector3 m_Position; //Field offset: 0x0
		private Vector3 m_Velocity; //Field offset: 0xC
		private Vector3 m_AnimatedVelocity; //Field offset: 0x18
		private Vector3 m_InitialVelocity; //Field offset: 0x24
		private Vector3 m_AxisOfRotation; //Field offset: 0x30
		private Vector3 m_Rotation; //Field offset: 0x3C
		private Vector3 m_AngularVelocity; //Field offset: 0x48
		private Vector3 m_StartSize; //Field offset: 0x54
		private Color32 m_StartColor; //Field offset: 0x60
		private uint m_RandomSeed; //Field offset: 0x64
		private uint m_ParentRandomSeed; //Field offset: 0x68
		private float m_Lifetime; //Field offset: 0x6C
		private float m_StartLifetime; //Field offset: 0x70
		private int m_MeshIndex; //Field offset: 0x74
		private float m_EmitAccumulator0; //Field offset: 0x78
		private float m_EmitAccumulator1; //Field offset: 0x7C
		private uint m_Flags; //Field offset: 0x80

		public Vector3 angularVelocity3D
		{
			 set { } //Length: 56
		}

		[Obsolete("Please use Particle.remainingLifetime instead. (UnityUpgradable) -> UnityEngine.ParticleSystem/Particle.remainingLifetime", False)]
		public float lifetime
		{
			 set { } //Length: 8
		}

		public Vector3 position
		{
			 get { } //Length: 12
			 set { } //Length: 12
		}

		public uint randomSeed
		{
			 set { } //Length: 8
		}

		public float remainingLifetime
		{
			 get { } //Length: 8
			 set { } //Length: 8
		}

		public float rotation
		{
			 get { } //Length: 20
		}

		public Vector3 rotation3D
		{
			 get { } //Length: 44
			 set { } //Length: 56
		}

		public Color32 startColor
		{
			 set { } //Length: 8
		}

		public float startLifetime
		{
			 get { } //Length: 8
			 set { } //Length: 8
		}

		public float startSize
		{
			 set { } //Length: 12
		}

		public Vector3 velocity
		{
			 set { } //Length: 12
		}

		public Vector3 get_position() { }

		public float get_remainingLifetime() { }

		public float get_rotation() { }

		public Vector3 get_rotation3D() { }

		public float get_startLifetime() { }

		public Color32 GetCurrentColor(ParticleSystem system) { }

		public float GetCurrentSize(ParticleSystem system) { }

		public void set_angularVelocity3D(Vector3 value) { }

		public void set_lifetime(float value) { }

		public void set_position(Vector3 value) { }

		public void set_randomSeed(uint value) { }

		public void set_remainingLifetime(float value) { }

		public void set_rotation3D(Vector3 value) { }

		public void set_startColor(Color32 value) { }

		public void set_startLifetime(float value) { }

		public void set_startSize(float value) { }

		public void set_velocity(Vector3 value) { }

	}

	internal struct TextureSheetAnimationModule
	{
		internal ParticleSystem m_ParticleSystem; //Field offset: 0x0

		public ParticleSystemAnimationType animation
		{
			 get { } //Length: 60
		}

		public int cycleCount
		{
			 get { } //Length: 60
		}

		public bool enabled
		{
			 get { } //Length: 60
		}

		public MinMaxCurve frameOverTime
		{
			 get { } //Length: 116
		}

		[NativeName("FrameOverTime")]
		private MinMaxCurveBlittable frameOverTimeBlittable
		{
			private get { } //Length: 96
		}

		public int numTilesX
		{
			 get { } //Length: 60
		}

		public int numTilesY
		{
			 get { } //Length: 60
		}

		public int rowIndex
		{
			 get { } //Length: 60
		}

		public ParticleSystemAnimationRowMode rowMode
		{
			 get { } //Length: 60
		}

		[Obsolete("useRandomRow property is deprecated. Use rowMode instead.", False)]
		public bool useRandomRow
		{
			 get { } //Length: 72
		}

		internal TextureSheetAnimationModule(ParticleSystem particleSystem) { }

		public ParticleSystemAnimationType get_animation() { }

		public int get_cycleCount() { }

		public bool get_enabled() { }

		public MinMaxCurve get_frameOverTime() { }

		private MinMaxCurveBlittable get_frameOverTimeBlittable() { }

		private static void get_frameOverTimeBlittable_Injected(ref TextureSheetAnimationModule _unity_self, out MinMaxCurveBlittable ret) { }

		public int get_numTilesX() { }

		public int get_numTilesY() { }

		public int get_rowIndex() { }

		public ParticleSystemAnimationRowMode get_rowMode() { }

		public bool get_useRandomRow() { }

	}


	public MainModule main
	{
		 get { } //Length: 28
	}

	[Obsolete("maxParticles property is deprecated. Use main.maxParticles instead.", False)]
	public int maxParticles
	{
		 get { } //Length: 84
	}

	[Obsolete("scalingMode property is deprecated. Use main.scalingMode instead.", False)]
	public ParticleSystemScalingMode scalingMode
	{
		 get { } //Length: 84
		 set { } //Length: 100
	}

	[Obsolete("simulationSpace property is deprecated. Use main.simulationSpace instead.", False)]
	public ParticleSystemSimulationSpace simulationSpace
	{
		 get { } //Length: 84
	}

	[Obsolete("startDelay property is deprecated. Use main.startDelay or main.startDelayMultiplier instead.", False)]
	public float startDelay
	{
		 set { } //Length: 104
	}

	public TextureSheetAnimationModule textureSheetAnimation
	{
		 get { } //Length: 28
	}

	public ParticleSystem() { }

	[Obsolete("Emit with specific parameters is deprecated. Pass a ParticleSystem.EmitParams parameter instead, which allows you to override some/all of the emission properties", False)]
	public void Emit(Vector3 position, Vector3 velocity, float size, float lifetime, Color32 color) { }

	[Obsolete("Emit with a single particle structure is deprecated. Pass a ParticleSystem.EmitParams parameter instead, which allows you to override some/all of the emission properties", False)]
	public void Emit(Particle particle) { }

	[NativeName("SyncJobs()->EmitParticlesExternal")]
	public void Emit(EmitParams emitParams, int count) { }

	[RequiredByNativeCode]
	public void Emit(int count) { }

	private static void Emit_Injected(IntPtr _unity_self, in EmitParams emitParams, int count) { }

	[NativeName("SyncJobs()->Emit")]
	private void Emit_Internal(int count) { }

	private static void Emit_Internal_Injected(IntPtr _unity_self, int count) { }

	[NativeName("SyncJobs()->EmitParticleExternal")]
	private void EmitOld_Internal(ref Particle particle) { }

	private static void EmitOld_Internal_Injected(IntPtr _unity_self, ref Particle particle) { }

	public MainModule get_main() { }

	public int get_maxParticles() { }

	public ParticleSystemScalingMode get_scalingMode() { }

	public ParticleSystemSimulationSpace get_simulationSpace() { }

	public TextureSheetAnimationModule get_textureSheetAnimation() { }

	[FreeFunction(Name = "ParticleSystemScriptBindings::GetParticleCurrentColor", HasExplicitThis = True)]
	internal Color32 GetParticleCurrentColor(ref Particle particle) { }

	private static void GetParticleCurrentColor_Injected(IntPtr _unity_self, ref Particle particle, out Color32 ret) { }

	[FreeFunction(Name = "ParticleSystemScriptBindings::GetParticleCurrentSize", HasExplicitThis = True)]
	internal float GetParticleCurrentSize(ref Particle particle) { }

	private static float GetParticleCurrentSize_Injected(IntPtr _unity_self, ref Particle particle) { }

	public int GetParticles(out Particle[] particles, int size) { }

	public int GetParticles(out Particle[] particles) { }

	[FreeFunction(Name = "ParticleSystemScriptBindings::GetParticles", HasExplicitThis = True, ThrowsException = True)]
	public int GetParticles(out Particle[] particles, int size, int offset) { }

	private static int GetParticles_Injected(IntPtr _unity_self, out BlittableArrayWrapper particles, int size, int offset) { }

	[FreeFunction(Name = "ParticleSystemScriptBindings::Play", HasExplicitThis = True)]
	public void Play(bool withChildren) { }

	private static void Play_Injected(IntPtr _unity_self, bool withChildren) { }

	public void set_scalingMode(ParticleSystemScalingMode value) { }

	public void set_startDelay(float value) { }

	public void Simulate(float t, bool withChildren, bool restart) { }

	[FreeFunction(Name = "ParticleSystemScriptBindings::Simulate", HasExplicitThis = True)]
	public void Simulate(float t, bool withChildren, bool restart, bool fixedTimeStep) { }

	private static void Simulate_Injected(IntPtr _unity_self, float t, bool withChildren, bool restart, bool fixedTimeStep) { }

}

