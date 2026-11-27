using System;
using UnityEngine;

public class DamageArea_OnOff : MonoBehaviour
{
	public bool useWaterTimer = true;

	public DamageArea_DamageOnce[] areas;

	public Intervaller intervaller;

	private void Awake()
	{
		if (intervaller == null)
		{
			Debug.Log("Intervaller Is Null, assign it", base.gameObject);
			return;
		}
		Intervaller obj = intervaller;
		obj.OnIntervalActivate = (Action)Delegate.Combine(obj.OnIntervalActivate, new Action(Activate));
		Intervaller obj2 = intervaller;
		obj2.OnIntervalDeactivate = (Action)Delegate.Combine(obj2.OnIntervalDeactivate, new Action(Disable));
	}

	private void Activate()
	{
		SetAreasActive(value: true);
	}

	private void Disable()
	{
		SetAreasActive(value: false);
	}

	private void SetAreasActive(bool value)
	{
		DamageArea_DamageOnce[] array = areas;
		foreach (DamageArea_DamageOnce obj in array)
		{
			obj.SetAreaActive(value);
			obj.ClearEntitiesFromArea();
			obj.ClearAffectedEnemiesFromArea();
		}
	}
}
