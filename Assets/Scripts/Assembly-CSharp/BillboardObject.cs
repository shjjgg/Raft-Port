using UnityEngine;

public class BillboardObject : MonoBehaviour
{
	[Range(0f, 100f)]
	[SerializeField]
	private float hideDistanceFromCamera;

	[SerializeField]
	private GameObject bilboardObject;

	[SerializeField]
	private Transform targetToLookAt;

	private void Update()
	{
		if (base.transform == null || targetToLookAt == null)
		{
			return;
		}
		base.transform.rotation = Quaternion.LookRotation(base.transform.position - targetToLookAt.position);
		if (hideDistanceFromCamera > 0f)
		{
			float num = Vector3.Distance(base.transform.position, targetToLookAt.position);
			if (bilboardObject.activeInHierarchy && num >= hideDistanceFromCamera)
			{
				bilboardObject.SetActive(value: false);
			}
			else if (!bilboardObject.activeInHierarchy && num < hideDistanceFromCamera)
			{
				bilboardObject.SetActive(value: true);
			}
		}
	}

	public void SetTarget(Transform targetToLookAt)
	{
		this.targetToLookAt = targetToLookAt;
	}
}
