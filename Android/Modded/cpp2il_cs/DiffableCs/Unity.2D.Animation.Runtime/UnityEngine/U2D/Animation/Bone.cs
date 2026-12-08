namespace UnityEngine.U2D.Animation;

[AddComponentMenu(null)]
internal class Bone : MonoBehaviour
{
	[HideInInspector]
	[SerializeField]
	private string m_Guid; //Field offset: 0x20

	public string guid
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public Bone() { }

	public string get_guid() { }

	public void set_guid(string value) { }

}

