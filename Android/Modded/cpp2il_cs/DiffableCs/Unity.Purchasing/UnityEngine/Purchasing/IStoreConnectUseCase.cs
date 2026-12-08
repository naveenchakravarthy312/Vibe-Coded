namespace UnityEngine.Purchasing;

[NullableContext(2)]
internal interface IStoreConnectUseCase
{

	public event Action OnStoreConnection
	{
		[CompilerGenerated]
		 add { } //Length: 0
		[CompilerGenerated]
		 remove { } //Length: 0
	}

	[Nullable(new IL2CPP_TYPE_U1[] {2, 1})]
	public event Action<StoreConnectionFailureDescription> OnStoreDisconnection
	{
		[CompilerGenerated]
		 add { } //Length: 0
		[CompilerGenerated]
		 remove { } //Length: 0
	}

	[CompilerGenerated]
	public void add_OnStoreConnection(Action value) { }

	[CompilerGenerated]
	public void add_OnStoreDisconnection(Action<StoreConnectionFailureDescription> value) { }

	[NullableContext(1)]
	public Task Connect() { }

	[CompilerGenerated]
	public void remove_OnStoreConnection(Action value) { }

	[CompilerGenerated]
	public void remove_OnStoreDisconnection(Action<StoreConnectionFailureDescription> value) { }

	[NullableContext(1)]
	public void SetStoreReconnectionRetryPolicyOnDisconnection(IRetryPolicy retryPolicy) { }

}

