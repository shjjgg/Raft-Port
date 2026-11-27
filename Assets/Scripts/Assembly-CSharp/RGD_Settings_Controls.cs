using System;
using System.Runtime.Serialization;

[Serializable]
public class RGD_Settings_Controls : SerializableBehaviour
{
	public float cursorSensitivity;

	public float stickSensitivity;

	public float mouseSensitivity;

	public bool invertMouseY;

	public bool invertStickY;

	public bool toggleRun;

	public bool toggleCrouch;

	public float vibrationStrength;

	public Keybind[] keybinds;

	public RGD_Settings_Controls()
	{
		SetDefaults(default(StreamingContext));
	}

	public override void GetObjectData(SerializationInfo info, StreamingContext sc)
	{
		base.GetObjectData(info, sc);
		info.AddValue("CursorSensitivity", cursorSensitivity);
		info.AddValue("StickSensitivity", stickSensitivity);
		info.AddValue("MouseSensitivity", mouseSensitivity);
		info.AddValue("InvertMouseY", invertMouseY);
		info.AddValue("InvertStickY", invertStickY);
		info.AddValue("Keybinds", keybinds);
		info.AddValue("ToggleRun", toggleRun);
		info.AddValue("ToggleCrouch", toggleCrouch);
		info.AddValue("VibrationStrength", vibrationStrength);
	}

	public RGD_Settings_Controls(SerializationInfo info, StreamingContext sc)
		: base(info, sc)
	{
		SerializationInfoEnumerator enumerator = info.GetEnumerator();
		while (enumerator.MoveNext())
		{
			SerializationEntry current = enumerator.Current;
			switch (current.Name)
			{
			case "CursorSensitivity":
				cursorSensitivity = (float)current.Value;
				break;
			case "StickSensitivity":
				stickSensitivity = (float)current.Value;
				break;
			case "MouseSensitivity":
				mouseSensitivity = (float)current.Value;
				break;
			case "InvertMouseY":
				invertMouseY = (bool)current.Value;
				break;
			case "InvertStickY":
				invertStickY = (bool)current.Value;
				break;
			case "Keybinds":
				keybinds = (Keybind[])current.Value;
				break;
			case "ToggleRun":
				toggleRun = (bool)current.Value;
				break;
			case "ToggleCrouch":
				toggleCrouch = (bool)current.Value;
				break;
			case "VibrationStrength":
				vibrationStrength = (float)current.Value;
				break;
			}
		}
	}

	protected override void SetDefaults(StreamingContext sc)
	{
		cursorSensitivity = 50f;
		stickSensitivity = 50f;
		mouseSensitivity = 1f;
		vibrationStrength = 10f;
		invertMouseY = false;
		invertStickY = false;
		keybinds = null;
		toggleRun = false;
		toggleCrouch = true;
	}
}
