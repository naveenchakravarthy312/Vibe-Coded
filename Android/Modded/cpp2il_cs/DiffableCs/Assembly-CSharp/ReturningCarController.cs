//Type is in global namespace

public class ReturningCarController : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <Move_Routine>d__3 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public Transform transform; //Field offset: 0x20
		public Vector3 from; //Field offset: 0x28
		public Vector3 to; //Field offset: 0x34
		public int slotIndex; //Field offset: 0x40
		public ReturningCarController <>4__this; //Field offset: 0x48
		private float <t>5__2; //Field offset: 0x50

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		[DebuggerHidden]
		public <Move_Routine>d__3(int <>1__state) { }

		private override bool MoveNext() { }

		[DebuggerHidden]
		private override object System.Collections.Generic.IEnumerator<System.Object>.get_Current() { }

		[DebuggerHidden]
		private override object System.Collections.IEnumerator.get_Current() { }

		[DebuggerHidden]
		private override void System.Collections.IEnumerator.Reset() { }

		[DebuggerHidden]
		private override void System.IDisposable.Dispose() { }

	}

	[CompilerGenerated]
	private sealed class <MoveToOtherSlot>d__4 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public Transform transform; //Field offset: 0x20
		public Vector3 from; //Field offset: 0x28
		public Vector3 to; //Field offset: 0x34
		public ReturningCarController <>4__this; //Field offset: 0x40
		private float <t>5__2; //Field offset: 0x48

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		[DebuggerHidden]
		public <MoveToOtherSlot>d__4(int <>1__state) { }

		private override bool MoveNext() { }

		[DebuggerHidden]
		private override object System.Collections.Generic.IEnumerator<System.Object>.get_Current() { }

		[DebuggerHidden]
		private override object System.Collections.IEnumerator.get_Current() { }

		[DebuggerHidden]
		private override void System.Collections.IEnumerator.Reset() { }

		[DebuggerHidden]
		private override void System.IDisposable.Dispose() { }

	}

	[CompilerGenerated]
	private sealed class <ReturningCar>d__2 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public ReturningCarController <>4__this; //Field offset: 0x20

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		[DebuggerHidden]
		public <ReturningCar>d__2(int <>1__state) { }

		private override bool MoveNext() { }

		[DebuggerHidden]
		private override object System.Collections.Generic.IEnumerator<System.Object>.get_Current() { }

		[DebuggerHidden]
		private override object System.Collections.IEnumerator.get_Current() { }

		[DebuggerHidden]
		private override void System.Collections.IEnumerator.Reset() { }

		[DebuggerHidden]
		private override void System.IDisposable.Dispose() { }

	}

	private Vector3 slotPosition; //Field offset: 0x20

	public ReturningCarController() { }

	[IteratorStateMachine(typeof(<Move_Routine>d__3))]
	public IEnumerator Move_Routine(Transform transform, Vector3 from, Vector3 to, int slotIndex) { }

	[IteratorStateMachine(typeof(<MoveToOtherSlot>d__4))]
	public IEnumerator MoveToOtherSlot(Transform transform, Vector3 from, Vector3 to) { }

	public void ReternCarToSlot(Vector3 slotPos) { }

	[IteratorStateMachine(typeof(<ReturningCar>d__2))]
	private IEnumerator ReturningCar() { }

}

