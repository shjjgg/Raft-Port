using FMODUnity;
using UnityEngine;

public class PickupItem_Networked_DigPile : PickupItem_Networked
{
	private enum OnDigUpTrickOrTreatType
	{
		none = 0,
		spawn = 1
	}

	[SerializeField]
	private OnDigUpTrickOrTreatType trickOrTreatType = OnDigUpTrickOrTreatType.spawn;

	public GameObject spawnableObject;

	public EventReference er_spawnBug;

	public override void HandleOnPickedUp()
	{
		base.HandleOnPickedUp();
		OnDigUpTrickOrTreatType onDigUpTrickOrTreatType = trickOrTreatType;
		if (onDigUpTrickOrTreatType != OnDigUpTrickOrTreatType.none && onDigUpTrickOrTreatType == OnDigUpTrickOrTreatType.spawn)
		{
			Object.Instantiate(spawnableObject, base.transform.position, Quaternion.identity, null);
			RuntimeManager.PlayOneShot(er_spawnBug, base.transform.position);
		}
	}
}
