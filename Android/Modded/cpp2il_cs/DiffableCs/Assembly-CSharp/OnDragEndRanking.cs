//Type is in global namespace

public class OnDragEndRanking : MonoBehaviour, IEndDragHandler, IEventSystemHandler, IDragHandler
{
	public static OnDragEndRanking ins; //Field offset: 0x0
	public bool dragging; //Field offset: 0x20

	public OnDragEndRanking() { }

	private void Awake() { }

	public override void OnDrag(PointerEventData eventData) { }

	public override void OnEndDrag(PointerEventData eventData) { }

	private void Start() { }

	private void Update() { }

}

