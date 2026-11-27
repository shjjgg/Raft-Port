using System;
using UnityEngine;

public class DamageBoxComponent : MonoBehaviour
{
	[SerializeField]
	private DamageBox damageBox;

	private void OnEnable()
	{
		if (damageBox != null)
		{
			DamageBox obj = damageBox;
			obj.OnDamage = (Action<Network_Player>)Delegate.Combine(obj.OnDamage, new Action<Network_Player>(OnDamageBoxDamagePlayer));
		}
	}

	private void OnDisable()
	{
		if (damageBox != null)
		{
			DamageBox obj = damageBox;
			obj.OnDamage = (Action<Network_Player>)Delegate.Remove(obj.OnDamage, new Action<Network_Player>(OnDamageBoxDamagePlayer));
		}
	}

	protected virtual void OnDamageBoxDamagePlayer(Network_Player player)
	{
	}
}
