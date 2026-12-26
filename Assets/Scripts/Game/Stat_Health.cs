using UnityEngine;

public class Stat_Health : Stat_Target
{
	[SerializeField]
	private float regenPerSecond;

	public void Heal()
	{
		base.Value = base.Max;
	}

	public void Regenerate()
	{
		int num = (base.MeetsWellBeing ? 1 : 3);
		base.Value += regenPerSecond * (float)num * Time.deltaTime;
	}

	public bool IsDead()
	{
		return base.Value <= 0f;
	}

	protected override void ChangeValue(float diff, float newValue)
	{
		base.ChangeValue(diff, newValue);
	}
}
