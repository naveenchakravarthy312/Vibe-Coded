namespace GooglePlayGames.BasicApi.Events;

public interface IEventsClient
{

	public void FetchAllEvents(DataSource source, Action<ResponseStatus, List`1<IEvent>> callback) { }

	public void FetchEvent(DataSource source, string eventId, Action<ResponseStatus, IEvent> callback) { }

	public void IncrementEvent(string eventId, uint stepsToIncrement) { }

}

