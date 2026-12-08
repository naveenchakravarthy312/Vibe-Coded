namespace UnityEngine.Purchasing.Extension;

[Nullable(0)]
[NullableContext(1)]
internal class PurchaseCache : IPurchaseCache, IReadOnlyPurchaseCache
{
	private readonly ObservableCollection<Order> m_Orders; //Field offset: 0x10
	private ReadOnlyObservableCollection<Order> m_OrdersReadOnly; //Field offset: 0x18

	internal PurchaseCache() { }

	public override void Add(Order order) { }

	public override void Clear() { }

	public override ReadOnlyObservableCollection<Order> GetOrders() { }

	public override void Remove(Order order) { }

}

