//Type is in global namespace

public class MaxSegmentCollection
{
	internal class MaxSegmentCollectionBuilder
	{
		internal readonly List<MaxSegment> segments; //Field offset: 0x10

		internal MaxSegmentCollectionBuilder() { }

		public MaxSegmentCollectionBuilder AddSegment(MaxSegment segment) { }

		public MaxSegmentCollection Build() { }

	}

	[SerializeField]
	private List<MaxSegment> segments; //Field offset: 0x10

	private MaxSegmentCollection(MaxSegmentCollectionBuilder maxSegmentCollectionBuilder) { }

	public static MaxSegmentCollectionBuilder Builder() { }

	public List<MaxSegment> GetSegments() { }

}

