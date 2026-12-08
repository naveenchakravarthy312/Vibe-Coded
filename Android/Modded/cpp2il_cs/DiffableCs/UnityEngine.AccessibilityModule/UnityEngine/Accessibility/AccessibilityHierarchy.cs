namespace UnityEngine.Accessibility;

public class AccessibilityHierarchy
{
	internal static readonly HashSet<Int32> usedNodeIds; //Field offset: 0x0
	internal readonly Dictionary<Int32, AccessibilityNode> nodes; //Field offset: 0x10
	internal List<AccessibilityNode> m_RootNodes; //Field offset: 0x18

	private static AccessibilityHierarchy() { }

	[CompilerGenerated]
	internal static AccessibilityNode <TryGetNodeAt>g__FindNodeContainingPoint|28_0(IList<AccessibilityNode> nodes, Vector2 pos) { }

	internal void FreeNative() { }

	public bool TryGetNode(int id, out AccessibilityNode node) { }

	public bool TryGetNodeAt(float horizontalPosition, float verticalPosition, out AccessibilityNode node) { }

}

