namespace UnityEngine.EventSystems;

public class BaseEventData : AbstractEventData
{
	private readonly EventSystem m_EventSystem; //Field offset: 0x18

	public BaseInputModule currentInputModule
	{
		 get { } //Length: 24
	}

	public GameObject selectedObject
	{
		 get { } //Length: 24
		 set { } //Length: 24
	}

	public BaseEventData(EventSystem eventSystem) { }

	public BaseInputModule get_currentInputModule() { }

	public GameObject get_selectedObject() { }

	public void set_selectedObject(GameObject value) { }

}

