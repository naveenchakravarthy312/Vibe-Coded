namespace UnityEngine;

[RequireComponent(typeof(Transform))]
[StaticAccessor("AudioSourceBindings", StaticAccessorType::DoubleColon (2))]
public sealed class AudioSource : AudioBehaviour
{

	public AudioClip clip
	{
		 set { } //Length: 4
	}

	public AudioResource resource
	{
		 set { } //Length: 180
	}

	public AudioSource() { }

	[ExcludeFromDocs]
	public void Play() { }

	private static void PlayHelper(AudioSource source, ulong delay) { }

	private static void PlayHelper_Injected(IntPtr source, ulong delay) { }

	[ExcludeFromDocs]
	public void PlayOneShot(AudioClip clip) { }

	public void PlayOneShot(AudioClip clip, float volumeScale) { }

	private static void PlayOneShotHelper(AudioSource source, AudioClip clip, float volumeScale) { }

	private static void PlayOneShotHelper_Injected(IntPtr source, IntPtr clip, float volumeScale) { }

	public void set_clip(AudioClip value) { }

	public void set_resource(AudioResource value) { }

	private static void set_resource_Injected(IntPtr _unity_self, IntPtr value) { }

	private void Stop(bool stopOneShots) { }

	public void Stop() { }

	private static void Stop_Injected(IntPtr _unity_self, bool stopOneShots) { }

}

