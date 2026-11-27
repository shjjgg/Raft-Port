using UnityEngine;

public class ExclamationNotification : MonoBehaviour
{
	[SerializeField]
	private float maxSizeDistance = 1f;

	[SerializeField]
	private float minSizeDistance = 3f;

	[SerializeField]
	private float lerpSpeed = 5f;

	private Transform cameraTransform;

	private Vector3 localScaleStart;

	private void Awake()
	{
		localScaleStart = base.transform.localScale;
	}

	private void Update()
	{
		if (cameraTransform == null)
		{
			Network_Player value = ComponentManager<Network_Player>.Value;
			if (value != null)
			{
				cameraTransform = value.CameraTransform;
			}
			return;
		}
		float num = Vector3.Distance(base.transform.position, cameraTransform.position);
		float num2 = 1f;
		num2 = ((num > minSizeDistance) ? 0f : ((!(num < maxSizeDistance)) ? Helper.NormalizeValue(num, minSizeDistance, maxSizeDistance) : 1f));
		Vector3 vector = localScaleStart * num2;
		if (lerpSpeed < 0f)
		{
			base.transform.localScale = vector;
		}
		else
		{
			base.transform.localScale = Vector3.Lerp(base.transform.localScale, vector, Time.deltaTime * lerpSpeed);
		}
	}
}
