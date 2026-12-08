namespace Nakama;

public interface IApiValidatedPurchase
{

	public string CreateTime
	{
		 get { } //Length: 0
	}

	public ValidatedPurchaseEnvironment Environment
	{
		 get { } //Length: 0
	}

	public string ProductId
	{
		 get { } //Length: 0
	}

	public string ProviderResponse
	{
		 get { } //Length: 0
	}

	public string PurchaseTime
	{
		 get { } //Length: 0
	}

	public ValidatedPurchaseStore Store
	{
		 get { } //Length: 0
	}

	public string TransactionId
	{
		 get { } //Length: 0
	}

	public string UpdateTime
	{
		 get { } //Length: 0
	}

	public string get_CreateTime() { }

	public ValidatedPurchaseEnvironment get_Environment() { }

	public string get_ProductId() { }

	public string get_ProviderResponse() { }

	public string get_PurchaseTime() { }

	public ValidatedPurchaseStore get_Store() { }

	public string get_TransactionId() { }

	public string get_UpdateTime() { }

}

