using UnityEngine;

public class Unstuck_Point : MonoBehaviour
{
	private void OnEnable()
	{
		Unstuck_PointManager.AddPointToList(base.transform);
	}

	private void OnDisable()
	{
		Unstuck_PointManager.RemovePointFromList(base.transform);
	}

	public void OnDrawGizmosSelected()
	{
		Gizmos.color = Color.magenta;
		Gizmos.DrawSphere(base.transform.position, 3f);
	}
}
