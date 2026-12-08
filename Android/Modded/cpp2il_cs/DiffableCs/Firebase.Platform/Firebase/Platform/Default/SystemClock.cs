namespace Firebase.Platform.Default;

internal class SystemClock : IClockService
{
	public static readonly IClockService Instance; //Field offset: 0x0

	public override DateTime Now
	{
		 get { } //Length: 80
	}

	public override DateTime UtcNow
	{
		 get { } //Length: 80
	}

	private static SystemClock() { }

	protected SystemClock() { }

	public override DateTime get_Now() { }

	public override DateTime get_UtcNow() { }

}

