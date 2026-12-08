namespace UnityEngine.Purchasing.UseCases.Interfaces;

[NullableContext(1)]
internal interface IFetchStorefrontUseCase
{

	public void FetchStorefront(Action<AppleStorefront> successCallback, Action<String> errorCallback) { }

}

