namespace UnityEngine;

[DefaultMember("Item")]
[NativeHeader("Modules/Animation/Animation.h")]
public sealed class Animation : Behaviour, IEnumerable
{
	private sealed class Enumerator : IEnumerator
	{
		private Animation m_Outer; //Field offset: 0x10
		private int m_CurrentIndex; //Field offset: 0x18

		public override object Current
		{
			 get { } //Length: 28
		}

		internal Enumerator(Animation outer) { }

		public override object get_Current() { }

		public override bool MoveNext() { }

		public override void Reset() { }

	}


	public override IEnumerator GetEnumerator() { }

	[FreeFunction("AnimationBindings::GetStateAtIndex", HasExplicitThis = True, ThrowsException = True)]
	internal AnimationState GetStateAtIndex(int index) { }

	private static AnimationState GetStateAtIndex_Injected(IntPtr _unity_self, int index) { }

	[NativeName("GetAnimationStateCount")]
	internal int GetStateCount() { }

	private static int GetStateCount_Injected(IntPtr _unity_self) { }

}

