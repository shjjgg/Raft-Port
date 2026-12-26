using FMODUnity;
using UnityEngine;

public class WaterSplash : MonoBehaviour
{
	[SerializeField]
	private WaterPointGetter waterPointGetter;

	[SerializeField]
	private float customWaterLevel;

	[SerializeField]
	private ParticleSystem particleSystem;

	[SerializeField]
	private bool onWayDown = true;

	[SerializeField]
	private bool onWayUp = true;

	public EventReference field_upSound;

	public EventReference field_downSound;

	private float previousPosition;

	private void LateUpdate()
	{
		float waterPoint = customWaterLevel;
		if (waterPointGetter != null)
		{
			waterPoint = waterPointGetter.GetWaterPoint(base.transform.position);
		}
		if (onWayUp && base.transform.position.y >= waterPoint && previousPosition < waterPoint)
		{
			if (particleSystem != null)
			{
				particleSystem.Play();
			}
			RuntimeManager.PlayOneShot(field_upSound, base.transform.position);
		}
		if (onWayDown && base.transform.position.y <= waterPoint && previousPosition > waterPoint)
		{
			if (particleSystem != null)
			{
				particleSystem.Play();
			}
			RuntimeManager.PlayOneShot(field_downSound, base.transform.position);
		}
		previousPosition = base.transform.position.y;
	}
}
