using System;
using UnityEngine;

public class DropItem : MonoBehaviour
{
	[SerializeField]
	private Collider collider;

	[SerializeField]
	private float despawnTime = 20f;

	private void Awake()
	{
		if (GetComponent<WaterFloatSemih_Rigidbody>() != null)
		{
			WaterFloatSemih_Rigidbody component = GetComponent<WaterFloatSemih_Rigidbody>();
			component.OnHitWater = (Action)Delegate.Combine(component.OnHitWater, new Action(OnHitWater));
		}
		WorldShiftManager.OnWorldShift = (Action<Vector3>)Delegate.Combine(WorldShiftManager.OnWorldShift, new Action<Vector3>(OnWorldShift));
		UnityEngine.Object.Destroy(base.gameObject, despawnTime);
	}

	private void OnEnable()
	{
		if (collider != null)
		{
			collider.isTrigger = false;
		}
		if (base.gameObject != null)
		{
			base.gameObject.layer = LayerMask.NameToLayer("DropItem");
		}
	}

	private void OnDestroy()
	{
		NetworkIDManager.RemoveNetworkID(GetComponent<PickupItem_Networked>());
		WorldShiftManager.OnWorldShift = (Action<Vector3>)Delegate.Remove(WorldShiftManager.OnWorldShift, new Action<Vector3>(OnWorldShift));
	}

	private void OnCollisionEnter(Collision collision)
	{
		if (base.transform != null && base.transform.parent == null && Helper.ObjectIsOnLayer(collision.gameObject, LayerMasks.MASK_Block))
		{
			base.transform.SetParent(SingletonGeneric<GameManager>.Singleton.lockedPivot);
		}
	}

	private void OnWorldShift(Vector3 shift)
	{
		if (base.gameObject != null && base.gameObject.activeInHierarchy && base.transform != null && base.transform.parent == null)
		{
			base.transform.position -= shift;
		}
	}

	private void OnHitWater()
	{
		if (collider != null)
		{
			collider.isTrigger = true;
		}
		if (base.gameObject != null)
		{
			base.gameObject.layer = LayerMask.NameToLayer("Item");
		}
	}
}
