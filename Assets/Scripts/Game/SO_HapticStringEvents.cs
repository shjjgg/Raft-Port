using System;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;

[CreateAssetMenu(fileName = "SO_HapticStringEvents", menuName = "SO_HapticStringEvents")]
public class SO_HapticStringEvents : ScriptableObject
{
	[Serializable]
	public struct Entry
	{
		public int hapticEvent;

		public HapticAudio hapticAudio;
	}

	private Dictionary<int, HapticAudio> dictionary;

	[SerializeField]
	private Entry[] hapticEvents;

	public void Initialize(GameObject gameObject)
	{
		RaftPort.PortLog.Stage("HAPTIC_INIT_BEGIN", "count=" + (hapticEvents != null ? hapticEvents.Length : -1));
		Entry[] array = hapticEvents;
		for (int i = 0; i < array.Length; i++)
		{
			Entry entry = array[i];
			try
			{
				entry.hapticAudio.CreateAudioSources();
			}
			catch (Exception value)
			{
				RaftPort.PortLog.Warn("HAPTIC_INIT_ERR i=" + i + " " + value.GetType().Name + ": " + value.Message);
				Console.WriteLine(value);
			}
		}
		if (dictionary == null)
		{
			dictionary = hapticEvents.ToDictionary((Entry x) => x.hapticEvent, (Entry x) => x.hapticAudio);
		}
		RaftPort.PortLog.Stage("HAPTIC_INIT_END", "count=" + (hapticEvents != null ? hapticEvents.Length : -1));
	}

	public void StopAll()
	{
		Entry[] array = hapticEvents;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].hapticAudio.Stop();
		}
	}

	public bool GetHapticAudio(HapticEvent name, out HapticAudio hapticAudio)
	{
		if (dictionary == null)
		{
			hapticAudio = null;
			return false;
		}
		return dictionary.TryGetValue((int)name, out hapticAudio);
	}
}
