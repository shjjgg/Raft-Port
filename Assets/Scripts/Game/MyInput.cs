using System.Collections.Generic;
using UnityEngine;

public class MyInput : MonoBehaviour
{
	public static Dictionary<string, Keybind> Keybinds = new Dictionary<string, Keybind>();

	public static bool CanGetInput => CanvasHelper.ActiveMenu != MenuType.PauseMenu;

	public static bool GetButtonDown(string identifier)
	{
		if (!CanGetInput)
		{
			return false;
		}
		if (RaftPort.TouchInputState.GetButtonDown(identifier))
		{
			return true;
		}
		Keybind keybind = IdentifierToKeybind(identifier);
		if (keybind == null)
		{
			return false;
		}
		if (keybind.MainKey == KeyCode.None || !(Input.GetKeyDown(keybind.MainKey) || RaftPort.TouchInputState.KeyDown(keybind.MainKey)))
		{
			if (keybind.AltKey != KeyCode.None)
			{
				return (Input.GetKeyDown(keybind.AltKey) || RaftPort.TouchInputState.KeyDown(keybind.AltKey));
			}
			return false;
		}
		return true;
	}

	public static bool GetButtonUp(string identifier)
	{
		if (!CanGetInput)
		{
			return false;
		}
		if (RaftPort.TouchInputState.GetButtonUp(identifier))
		{
			return true;
		}
		Keybind keybind = IdentifierToKeybind(identifier);
		if (keybind == null)
		{
			return false;
		}
		if (keybind.MainKey == KeyCode.None || !(Input.GetKeyUp(keybind.MainKey) || RaftPort.TouchInputState.KeyUp(keybind.MainKey)))
		{
			if (keybind.AltKey != KeyCode.None)
			{
				return (Input.GetKeyUp(keybind.AltKey) || RaftPort.TouchInputState.KeyUp(keybind.AltKey));
			}
			return false;
		}
		return true;
	}

	public static bool GetButton(string identifier)
	{
		if (!CanGetInput)
		{
			return false;
		}
		if (RaftPort.TouchInputState.GetButton(identifier))
		{
			return true;
		}
		Keybind keybind = IdentifierToKeybind(identifier);
		if (keybind == null)
		{
			return false;
		}
		if (keybind.MainKey == KeyCode.None || !(Input.GetKey(keybind.MainKey) || RaftPort.TouchInputState.KeyHeld(keybind.MainKey)))
		{
			if (keybind.AltKey != KeyCode.None)
			{
				return (Input.GetKey(keybind.AltKey) || RaftPort.TouchInputState.KeyHeld(keybind.AltKey));
			}
			return false;
		}
		return true;
	}

	public static float GetAxis(string identifier)
	{
		if (!CanGetInput)
		{
			return 0f;
		}
		float tAxis = RaftPort.TouchInputState.GetAxis(identifier);
		if (Mathf.Abs(tAxis) > 0.001f)
		{
			return tAxis;
		}
		Keybind keybind = IdentifierToKeybind(identifier);
		if (keybind == null)
		{
			return 0f;
		}
		if (keybind.MainKey != KeyCode.None && (Input.GetKey(keybind.MainKey) || RaftPort.TouchInputState.KeyHeld(keybind.MainKey)))
		{
			return 1f;
		}
		if (keybind.AltKey != KeyCode.None && (Input.GetKey(keybind.AltKey) || RaftPort.TouchInputState.KeyHeld(keybind.AltKey)))
		{
			return -1f;
		}
		return 0f;
	}

	private static Keybind IdentifierToKeybind(string identifier)
	{
		if (Keybinds == null || Keybinds.Count <= 0)
		{
			return null;
		}
		if (Keybinds.ContainsKey(identifier))
		{
			return Keybinds[identifier];
		}
		Debug.LogWarning("Can't find keybind with identifier [" + identifier + "]");
		return null;
	}
}
