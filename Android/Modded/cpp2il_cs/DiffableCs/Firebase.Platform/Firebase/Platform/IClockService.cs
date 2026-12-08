namespace Firebase.Platform;

internal interface IClockService
{

	public DateTime Now
	{
		 get { } //Length: 0
	}

	public DateTime UtcNow
	{
		 get { } //Length: 0
	}

	public DateTime get_Now() { }

	public DateTime get_UtcNow() { }

}

