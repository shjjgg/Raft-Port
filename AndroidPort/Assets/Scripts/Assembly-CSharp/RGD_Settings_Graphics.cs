using System;
using System.Runtime.Serialization;
using UnityEngine;

[Serializable]
public class RGD_Settings_Graphics : SerializableBehaviour
{
	public int overallQuality;

	public int waterQuality;

	public int resolutionIndex;

	public int resolutionWidth;

	public int resolutionHeight;

	public int resolutionRefreshRate;

	public int vsync;

	public bool ambientOcclusion;

	public bool antialiasing;

	public int textureQuality;

	public ShadowQuality shadowType;

	public ShadowResolution shadowResolution;

	public int fullscreenDropdownIndex;

	public int shadowCascades;

	public float shadowDistance;

	public int fpsIndex;

	public int FOVValue;

	public int reflectionDropDownValue;

	public float brightness;

	public RGD_Settings_Graphics()
	{
		SetDefaults(default(StreamingContext));
	}

	public override void GetObjectData(SerializationInfo info, StreamingContext sc)
	{
		base.GetObjectData(info, sc);
		info.AddValue("Quality", overallQuality);
		info.AddValue("WaterQuality", waterQuality);
		info.AddValue("ResolutionWidth", resolutionWidth);
		info.AddValue("ResolutionHeight", resolutionHeight);
		info.AddValue("ResolutionRefreshRate", resolutionRefreshRate);
		info.AddValue("VSync", vsync);
		info.AddValue("AmbientOcclusion", ambientOcclusion);
		info.AddValue("Antialiasing", antialiasing);
		info.AddValue("TextureQuality", textureQuality);
		info.AddValue("ShadowType", shadowType);
		info.AddValue("ShadowCascade", shadowCascades);
		info.AddValue("ShadowDistance", shadowDistance);
		info.AddValue("ShadowResolution", shadowResolution);
		info.AddValue("FPSIndex", fpsIndex);
		info.AddValue("ResolutionIndex", resolutionIndex);
		info.AddValue("FOVValue", FOVValue);
		info.AddValue("ReflectionType", reflectionDropDownValue);
		info.AddValue("FullscreenModeIndex", fullscreenDropdownIndex);
		info.AddValue("Brightness", brightness);
	}

	public RGD_Settings_Graphics(SerializationInfo info, StreamingContext sc)
		: base(info, sc)
	{
		SerializationInfoEnumerator enumerator = info.GetEnumerator();
		while (enumerator.MoveNext())
		{
			SerializationEntry current = enumerator.Current;
			switch (current.Name)
			{
			case "Quality":
				overallQuality = (int)current.Value;
				break;
			case "ResolutionWidth":
				resolutionWidth = (int)current.Value;
				break;
			case "ResolutionHeight":
				resolutionHeight = (int)current.Value;
				break;
			case "ResolutionRefreshRate":
				resolutionRefreshRate = (int)current.Value;
				break;
			case "VSync":
				vsync = (int)current.Value;
				break;
			case "AmbientOcclusion":
				ambientOcclusion = (bool)current.Value;
				break;
			case "Antialiasing":
				antialiasing = (bool)current.Value;
				break;
			case "WaterQuality":
				waterQuality = (int)current.Value;
				break;
			case "TextureQuality":
				textureQuality = (int)current.Value;
				break;
			case "ShadowType":
				shadowType = (ShadowQuality)current.Value;
				break;
			case "ShadowCascade":
				shadowCascades = (int)current.Value;
				break;
			case "ShadowDistance":
				shadowDistance = (float)current.Value;
				break;
			case "ShadowResolution":
				shadowResolution = (ShadowResolution)current.Value;
				break;
			case "FPSIndex":
				fpsIndex = (int)current.Value;
				break;
			case "ResolutionIndex":
				resolutionIndex = (int)current.Value;
				break;
			case "FOVValue":
				FOVValue = (int)current.Value;
				break;
			case "ReflectionType":
				reflectionDropDownValue = (int)current.Value;
				break;
			case "FullscreenModeIndex":
				fullscreenDropdownIndex = (int)current.Value;
				break;
			case "Brightness":
				brightness = (float)current.Value;
				break;
			}
		}
	}

	protected override void SetDefaults(StreamingContext sc)
	{
		base.SetDefaults(sc);
		overallQuality = 2;
		waterQuality = 2;
		vsync = 0;
		resolutionWidth = -1;
		resolutionHeight = -1;
		resolutionRefreshRate = -1;
		ambientOcclusion = true;
		antialiasing = true;
		textureQuality = 1;
		shadowType = ShadowQuality.All;
		shadowCascades = 4;
		shadowDistance = 100f;
		shadowResolution = ShadowResolution.High;
		fpsIndex = 1;
		resolutionIndex = -1;
		FOVValue = 50;
		reflectionDropDownValue = 1;
		fullscreenDropdownIndex = 1;
		brightness = 0f;
	}
}
