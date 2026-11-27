using UnityEngine;

public class PromoRunner : MonoBehaviour
{
	public float movementSpeed;

	private void Start()
	{
	}

	private void Update()
	{
		base.transform.position += base.transform.forward * Time.deltaTime * movementSpeed;
	}
}
