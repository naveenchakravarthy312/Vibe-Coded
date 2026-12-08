namespace UnityEngine;

[NativeHeader("Runtime/Input/TimeManager.h")]
[StaticAccessor("GetTimeManager()", StaticAccessorType::Dot (0))]
public class Time
{

	public static float deltaTime
	{
		 get { } //Length: 40
	}

	public static int frameCount
	{
		 get { } //Length: 40
	}

	[NativeProperty("Realtime")]
	public static float realtimeSinceStartup
	{
		 get { } //Length: 40
	}

	[NativeProperty("Realtime")]
	public static double realtimeSinceStartupAsDouble
	{
		 get { } //Length: 40
	}

	[NativeProperty("CurTime")]
	public static float time
	{
		 get { } //Length: 40
	}

	[NativeProperty("CurTime")]
	public static double timeAsDouble
	{
		 get { } //Length: 40
	}

	[NativeProperty("CurTimeRational")]
	public static RationalTime timeAsRational
	{
		 get { } //Length: 68
	}

	public static float unscaledDeltaTime
	{
		 get { } //Length: 40
	}

	public static float unscaledTime
	{
		 get { } //Length: 40
	}

	public static float get_deltaTime() { }

	public static int get_frameCount() { }

	public static float get_realtimeSinceStartup() { }

	public static double get_realtimeSinceStartupAsDouble() { }

	public static float get_time() { }

	public static double get_timeAsDouble() { }

	public static RationalTime get_timeAsRational() { }

	private static void get_timeAsRational_Injected(out RationalTime ret) { }

	public static float get_unscaledDeltaTime() { }

	public static float get_unscaledTime() { }

}

