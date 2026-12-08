namespace UnityEngine.Purchasing;

[Nullable(0)]
[NullableContext(2)]
internal class StoreService : IStoreService
{
	[Nullable(1)]
	private readonly IStoreConnectUseCase m_StoreConnectUseCase; //Field offset: 0x10

	public override event Action OnStoreConnected
	{
		 add { } //Length: 172
		 remove { } //Length: 172
	}

	[Nullable(new IL2CPP_TYPE_U1[] {2, 1})]
	public override event Action<StoreConnectionFailureDescription> OnStoreDisconnected
	{
		 add { } //Length: 172
		 remove { } //Length: 172
	}

	public override IAppleStoreExtendedService Apple
	{
		 get { } //Length: 72
	}

	public override IGooglePlayStoreExtendedService Google
	{
		 get { } //Length: 72
	}

	[NullableContext(1)]
	internal StoreService(IStoreConnectUseCase connectUseCase) { }

	public override void add_OnStoreConnected(Action value) { }

	public override void add_OnStoreDisconnected(Action<StoreConnectionFailureDescription> value) { }

	[NullableContext(1)]
	public override Task Connect() { }

	public override IAppleStoreExtendedService get_Apple() { }

	public override IGooglePlayStoreExtendedService get_Google() { }

	public override void remove_OnStoreConnected(Action value) { }

	public override void remove_OnStoreDisconnected(Action<StoreConnectionFailureDescription> value) { }

	public override void SetStoreReconnectionRetryPolicyOnDisconnection(IRetryPolicy retryPolicy) { }

}

