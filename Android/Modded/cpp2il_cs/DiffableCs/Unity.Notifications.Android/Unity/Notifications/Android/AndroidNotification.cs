namespace Unity.Notifications.Android;

public struct AndroidNotification
{
	[CompilerGenerated]
	private string <Title>k__BackingField; //Field offset: 0x0
	[CompilerGenerated]
	private string <Text>k__BackingField; //Field offset: 0x8
	[CompilerGenerated]
	private string <SmallIcon>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	private DateTime <FireTime>k__BackingField; //Field offset: 0x18
	[CompilerGenerated]
	private string <LargeIcon>k__BackingField; //Field offset: 0x20
	[CompilerGenerated]
	private NotificationStyle <Style>k__BackingField; //Field offset: 0x28
	[CompilerGenerated]
	private int <Number>k__BackingField; //Field offset: 0x2C
	[CompilerGenerated]
	private bool <ShouldAutoCancel>k__BackingField; //Field offset: 0x30
	[CompilerGenerated]
	private bool <UsesStopwatch>k__BackingField; //Field offset: 0x31
	[CompilerGenerated]
	private string <Group>k__BackingField; //Field offset: 0x38
	[CompilerGenerated]
	private bool <GroupSummary>k__BackingField; //Field offset: 0x40
	[CompilerGenerated]
	private GroupAlertBehaviours <GroupAlertBehaviour>k__BackingField; //Field offset: 0x44
	[CompilerGenerated]
	private string <SortKey>k__BackingField; //Field offset: 0x48
	[CompilerGenerated]
	private string <IntentData>k__BackingField; //Field offset: 0x50
	[CompilerGenerated]
	private bool <ShowTimestamp>k__BackingField; //Field offset: 0x58
	[CompilerGenerated]
	private bool <ShowCustomTimestamp>k__BackingField; //Field offset: 0x59
	private Color m_Color; //Field offset: 0x5C
	private TimeSpan m_RepeatInterval; //Field offset: 0x70
	private DateTime m_CustomTimestamp; //Field offset: 0x78
	private bool m_SilentInForeground; //Field offset: 0x80
	private Nullable<BigPictureStyle> m_BigPictureStyle; //Field offset: 0x88

	public Nullable<BigPictureStyle> BigPicture
	{
		 get { } //Length: 32
		 set { } //Length: 140
	}

	public Nullable<Color> Color
	{
		 get { } //Length: 100
		 set { } //Length: 128
	}

	public DateTime CustomTimestamp
	{
		 get { } //Length: 8
		 set { } //Length: 16
	}

	public DateTime FireTime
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

	public GroupAlertBehaviours GroupAlertBehaviour
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public bool GroupSummary
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public string IntentData
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public string LargeIcon
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public int Number
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public Nullable<TimeSpan> RepeatInterval
	{
		 get { } //Length: 96
		 set { } //Length: 128
	}

	public bool ShouldAutoCancel
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	internal bool ShowCustomTimestamp
	{
		[CompilerGenerated]
		[IsReadOnly]
		internal get { } //Length: 8
		[CompilerGenerated]
		internal set { } //Length: 8
	}

	public bool ShowInForeground
	{
		 get { } //Length: 16
		 set { } //Length: 12
	}

	public bool ShowTimestamp
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public string SmallIcon
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public string SortKey
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public NotificationStyle Style
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public string Text
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public string Title
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public bool UsesStopwatch
	{
		[CompilerGenerated]
		[IsReadOnly]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public AndroidNotification(string title, string text, DateTime fireTime, TimeSpan repeatInterval, string smallIcon) { }

	public AndroidNotification(string title, string text, DateTime fireTime) { }

	public AndroidNotification(string title, string text, DateTime fireTime, TimeSpan repeatInterval) { }

	public Nullable<BigPictureStyle> get_BigPicture() { }

	public Nullable<Color> get_Color() { }

	public DateTime get_CustomTimestamp() { }

	[CompilerGenerated]
	[IsReadOnly]
	public DateTime get_FireTime() { }

	[CompilerGenerated]
	[IsReadOnly]
	public string get_Group() { }

	[CompilerGenerated]
	[IsReadOnly]
	public GroupAlertBehaviours get_GroupAlertBehaviour() { }

	[CompilerGenerated]
	[IsReadOnly]
	public bool get_GroupSummary() { }

	[CompilerGenerated]
	[IsReadOnly]
	public string get_IntentData() { }

	[CompilerGenerated]
	[IsReadOnly]
	public string get_LargeIcon() { }

	[CompilerGenerated]
	[IsReadOnly]
	public int get_Number() { }

	public Nullable<TimeSpan> get_RepeatInterval() { }

	[CompilerGenerated]
	[IsReadOnly]
	public bool get_ShouldAutoCancel() { }

	[CompilerGenerated]
	[IsReadOnly]
	internal bool get_ShowCustomTimestamp() { }

	public bool get_ShowInForeground() { }

	[CompilerGenerated]
	[IsReadOnly]
	public bool get_ShowTimestamp() { }

	[CompilerGenerated]
	[IsReadOnly]
	public string get_SmallIcon() { }

	[CompilerGenerated]
	[IsReadOnly]
	public string get_SortKey() { }

	[CompilerGenerated]
	[IsReadOnly]
	public NotificationStyle get_Style() { }

	[CompilerGenerated]
	[IsReadOnly]
	public string get_Text() { }

	[CompilerGenerated]
	[IsReadOnly]
	public string get_Title() { }

	[CompilerGenerated]
	[IsReadOnly]
	public bool get_UsesStopwatch() { }

	public void set_BigPicture(Nullable<BigPictureStyle> value) { }

	public void set_Color(Nullable<Color> value) { }

	public void set_CustomTimestamp(DateTime value) { }

	[CompilerGenerated]
	public void set_FireTime(DateTime value) { }

	[CompilerGenerated]
	public void set_Group(string value) { }

	[CompilerGenerated]
	public void set_GroupAlertBehaviour(GroupAlertBehaviours value) { }

	[CompilerGenerated]
	public void set_GroupSummary(bool value) { }

	[CompilerGenerated]
	public void set_IntentData(string value) { }

	[CompilerGenerated]
	public void set_LargeIcon(string value) { }

	[CompilerGenerated]
	public void set_Number(int value) { }

	public void set_RepeatInterval(Nullable<TimeSpan> value) { }

	[CompilerGenerated]
	public void set_ShouldAutoCancel(bool value) { }

	[CompilerGenerated]
	internal void set_ShowCustomTimestamp(bool value) { }

	public void set_ShowInForeground(bool value) { }

	[CompilerGenerated]
	public void set_ShowTimestamp(bool value) { }

	[CompilerGenerated]
	public void set_SmallIcon(string value) { }

	[CompilerGenerated]
	public void set_SortKey(string value) { }

	[CompilerGenerated]
	public void set_Style(NotificationStyle value) { }

	[CompilerGenerated]
	public void set_Text(string value) { }

	[CompilerGenerated]
	public void set_Title(string value) { }

	[CompilerGenerated]
	public void set_UsesStopwatch(bool value) { }

}

