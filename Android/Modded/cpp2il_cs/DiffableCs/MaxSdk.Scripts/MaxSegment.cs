//Type is in global namespace

public class MaxSegment
{
	[SerializeField]
	private int key; //Field offset: 0x10
	[SerializeField]
	private List<Int32> values; //Field offset: 0x18

	public MaxSegment(int key, List<Int32> values) { }

	public int GetKey() { }

	public List<Int32> GetValues() { }

}

