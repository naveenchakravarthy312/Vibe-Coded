namespace Unity.Notifications.Android;

public struct AndroidNotificationChannel
{
	[CompilerGenerated]
	private string <Id>k__BackingField; //Field offset: 0x0
	[CompilerGenerated]
	private string <Name>k__BackingField; //Field offset: 0x8
	[CompilerGenerated]
	private string <Description>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	private string <Group>k__BackingField; //Field offset: 0x18
	[CompilerGenerated]
	private Importance <Importance>k__BackingField; //Field offset: 0x20
	[CompilerGenerated]
	private bool <CanBypassDnd>k__BackingField; //Field offset: 0x24
	[CompilerGenerated]
	private bool <CanShowBadge>k__BackingField; //Field offset: 0x25
	[CompilerGenerated]
	private bool <EnableLights>k__BackingField; //Field offset: 0x26
	[CompilerGenerated]
	private bool <EnableVibration>k__BackingField; //Field offset: 0x27
	[CompilerGenerated]
	private Int64[] <VibrationPattern>k__BackingField; //Field offset: 0x28
	[CompilerGenerated]
	private LockScreenVisibility <LockScreenVisibility>k__BackingField; //Field offset: 0x30

	public bool CanBypassDnd
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public bool CanShowBadge
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public string Description
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public bool Enabled
	{
		 get { } //Length: 16
	}

	public bool EnableLights
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public bool EnableVibration
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public string Group
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public string Id
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public Importance Importance
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public LockScreenVisibility LockScreenVisibility
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public string Name
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public Int64[] VibrationPattern
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public AndroidNotificationChannel(string id, string name, string description, Importance importance) { }

	[CompilerGenerated]
	[IsReadOnly]
	public bool get_CanBypassDnd() { }

	[CompilerGenerated]
	[IsReadOnly]
	public bool get_CanShowBadge() { }

	[CompilerGenerated]
	[IsReadOnly]
	public string get_Description() { }

	public bool get_Enabled() { }

	[CompilerGenerated]
	[IsReadOnly]
	public bool get_EnableLights() { }

	[CompilerGenerated]
	[IsReadOnly]
	public bool get_EnableVibration() { }

	[CompilerGenerated]
	[IsReadOnly]
	public string get_Group() { }

	[CompilerGenerated]
	[IsReadOnly]
	public string get_Id() { }

	[CompilerGenerated]
	[IsReadOnly]
	public Importance get_Importance() { }

	[CompilerGenerated]
	[IsReadOnly]
	public LockScreenVisibility get_LockScreenVisibility() { }

	[CompilerGenerated]
	[IsReadOnly]
	public string get_Name() { }

	[CompilerGenerated]
	[IsReadOnly]
	public Int64[] get_VibrationPattern() { }

	[CompilerGenerated]
	public void set_CanBypassDnd(bool value) { }

	[CompilerGenerated]
	public void set_CanShowBadge(bool value) { }

	[CompilerGenerated]
	public void set_Description(string value) { }

	[CompilerGenerated]
	public void set_EnableLights(bool value) { }

	[CompilerGenerated]
	public void set_EnableVibration(bool value) { }

	[CompilerGenerated]
	public void set_Group(string value) { }

	[CompilerGenerated]
	public void set_Id(string value) { }

	[CompilerGenerated]
	public void set_Importance(Importance value) { }

	[CompilerGenerated]
	public void set_LockScreenVisibility(LockScreenVisibility value) { }

	[CompilerGenerated]
	public void set_Name(string value) { }

	[CompilerGenerated]
	public void set_VibrationPattern(Int64[] value) { }

}

