using UltimateWater;
using UnityEngine;

public class Stat_Oxygen : Stat
{
	[SerializeField]
	private float oxygenLostPerSecond = 1f;

	[SerializeField]
	private PersonController personController;

	private void Update()
	{
		if (GameModeValueManager.IsPlayerInvurnerable)
		{
			if (base.Value != base.Max)
			{
				base.Value = base.Max;
			}
		}
		else
		{
			if (personController == null)
			{
				return;
			}
			if (personController.SubmersionState != SubmersionState.Full || personController.HasRaftAsParent || personController.airPillar)
			{
				if (base.Value != base.Max)
				{
					base.Value = Mathf.Lerp(base.Value, base.Max, Time.deltaTime);
					if (base.NormalValue > 0.99f)
					{
						base.Value = base.Max;
					}
				}
			}
			else
			{
				float num = ((Stat_WellBeing.Factor == WellBeing.Bad) ? (oxygenLostPerSecond * Stat_WellBeing.oxygenLostMultiplier) : oxygenLostPerSecond);
				base.Value -= num * Time.deltaTime;
			}
		}
	}

	public void SetOxygenLostPerSecond(float perSecond)
	{
		oxygenLostPerSecond = perSecond;
	}

	public float GetOxygenLostPerSecond()
	{
		return oxygenLostPerSecond;
	}
}
