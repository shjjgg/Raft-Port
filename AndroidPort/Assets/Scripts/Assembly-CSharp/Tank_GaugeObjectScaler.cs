using System;
using UnityEngine;

public class Tank_GaugeObjectScaler : MonoBehaviour
{
	[SerializeField]
	private Tank tank;

	[SerializeField]
	private ObjectScaler objectScaler;

	private void Awake()
	{
		if (tank != null && objectScaler != null)
		{
			Tank obj = tank;
			obj.OnTankAmountChange = (Action)Delegate.Combine(obj.OnTankAmountChange, new Action(OnTankAmountChanged));
		}
	}

	private void OnDestroy()
	{
		if (tank != null && objectScaler != null)
		{
			Tank obj = tank;
			obj.OnTankAmountChange = (Action)Delegate.Remove(obj.OnTankAmountChange, new Action(OnTankAmountChanged));
		}
	}

	private void OnTankAmountChanged()
	{
		objectScaler.SetNormalizedValue(tank.NormalizedTankAmount, instant: false);
	}
}
