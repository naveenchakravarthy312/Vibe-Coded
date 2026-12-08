//Type is in global namespace

public class SoundManager : MonoBehaviour
{
	public static SoundManager ins; //Field offset: 0x0
	private static bool muteMusic; //Field offset: 0x8
	private static bool muteSoundFx; //Field offset: 0x9
	public AudioClip[] backgroundMusicArray; //Field offset: 0x20
	public AudioSource backgroundMusicSource; //Field offset: 0x28

	private static SoundManager() { }

	public SoundManager() { }

	private void Awake() { }

	public static bool GetMusicState() { }

	public static bool GetSoundState() { }

	public void LoadSoundState() { }

	public void MuteMusic() { }

	public void PlayMusicByIndex(int index) { }

	public void SaveMusicState() { }

	public void SaveSoundState() { }

	public void SetMusicState(bool state, bool doSave = true) { }

	public void SetSoundState(bool state, bool doSave = true) { }

}

