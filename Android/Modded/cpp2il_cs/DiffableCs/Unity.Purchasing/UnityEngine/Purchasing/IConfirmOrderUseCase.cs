namespace UnityEngine.Purchasing;

[NullableContext(1)]
internal interface IConfirmOrderUseCase
{

	public void ConfirmOrder(PendingOrder order, Action<PendingOrder, Order> action) { }

}

