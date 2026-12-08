namespace UnityEngine.Purchasing.Extension;

internal class UnityUtil : IUtil
{
	private static readonly List<RuntimePlatform> s_PcControlledPlatforms; //Field offset: 0x0
	private IThreadUtils m_ThreadUtils; //Field offset: 0x10
	private IMonoBehaviourUtil m_MonoBehaviourUtils; //Field offset: 0x18

	public override string cloudProjectId
	{
		 get { } //Length: 80
	}

	public override DateTime currentTime
	{
		 get { } //Length: 80
	}

	public override string deviceModel
	{
		 get { } //Length: 8
	}

	public override string deviceName
	{
		 get { } //Length: 8
	}

	public override DeviceType deviceType
	{
		 get { } //Length: 8
	}

	public override string deviceUniqueIdentifier
	{
		 get { } //Length: 8
	}

	public override string gameVersion
	{
		 get { } //Length: 80
	}

	public override bool isEditor
	{
		 get { } //Length: 80
	}

	public override string operatingSystem
	{
		 get { } //Length: 8
	}

	public override string persistentDataPath
	{
		 get { } //Length: 80
	}

	public override RuntimePlatform platform
	{
		 get { } //Length: 80
	}

	public override float screenDpi
	{
		 get { } //Length: 8
	}

	public override int screenHeight
	{
		 get { } //Length: 8
	}

	public override string screenOrientation
	{
		 get { } //Length: 104
	}

	public override int screenWidth
	{
		 get { } //Length: 8
	}

	public override ulong sessionId
	{
		 get { } //Length: 100
	}

	public override string unityVersion
	{
		 get { } //Length: 80
	}

	public override string userId
	{
		 get { } //Length: 88
	}

	private static UnityUtil() { }

	[Preserve]
	public UnityUtil(IThreadUtils threadUtils, IMonoBehaviourUtil monoBehaviorUtil) { }

	public override string get_cloudProjectId() { }

	public override DateTime get_currentTime() { }

	public override string get_deviceModel() { }

	public override string get_deviceName() { }

	public override DeviceType get_deviceType() { }

	public override string get_deviceUniqueIdentifier() { }

	public override string get_gameVersion() { }

	public override bool get_isEditor() { }

	public override string get_operatingSystem() { }

	public override string get_persistentDataPath() { }

	public override RuntimePlatform get_platform() { }

	public override float get_screenDpi() { }

	public override int get_screenHeight() { }

	public override string get_screenOrientation() { }

	public override int get_screenWidth() { }

	public override ulong get_sessionId() { }

	public override string get_unityVersion() { }

	public override string get_userId() { }

	public override T[] GetAnyComponentsOfType() { }

	public override object GetWaitForSeconds(int seconds) { }

	public override bool IsClassOrSubclass(Type potentialBase, Type potentialDescendant) { }

	public static bool PcPlatform() { }

	[RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType::SubsystemRegistration (4))]
	private static void ResetStaticsOnLoad() { }

	public override void RunOnMainThread(Action runnable) { }

	private override object Uniject.IUtil.InitiateCoroutine(IEnumerator start) { }

	private override void Uniject.IUtil.InitiateCoroutine(IEnumerator start, int delay) { }

}

