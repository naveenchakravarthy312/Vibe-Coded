namespace UnityEngine.Purchasing.Extension;

[NullableContext(1)]
internal interface IPurchaseCache : IReadOnlyPurchaseCache
{

	public void Add(Order order) { }

	public void Clear() { }

	public void Remove(Order order) { }

}

