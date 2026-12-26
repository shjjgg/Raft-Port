using UnityEngine;

public class AreaZone : MonoBehaviour
{
	[SerializeField]
	private Color gizmoColor;

	[SerializeField]
	private EnvironmentProbeBoundsType boundsType;

	[SerializeField]
	private Collider collider;

	public Vector3 BoxCenterWorld => base.transform.position + base.transform.up * (base.transform.localScale.y / 2f) + base.transform.right * (base.transform.localScale.x / 2f) + base.transform.forward * (base.transform.localScale.z / 2f);

	private float MinDistance => base.transform.localScale.x;

	public float GetNormalizedDistanceToPoint(Vector3 point)
	{
		float minDistance = MinDistance;
		switch (boundsType)
		{
		case EnvironmentProbeBoundsType.Sphere:
			if (!(Vector3.Distance(base.transform.position, point) <= minDistance))
			{
				return 0f;
			}
			return 1f;
		case EnvironmentProbeBoundsType.Cylinder:
		{
			float num = point.y - base.transform.position.y;
			if (num < 0f || num > base.transform.localScale.y)
			{
				return 0f;
			}
			if (!(base.transform.position.DistanceXZ(point) <= minDistance))
			{
				return 0f;
			}
			return 1f;
		}
		case EnvironmentProbeBoundsType.Box:
			if (!Helper.IsPointInOABB(point, base.transform, Vector3.one / 2f))
			{
				return 0f;
			}
			return 1f;
		case EnvironmentProbeBoundsType.Collider:
			if (!Helper.IsPointInCollider(point, collider))
			{
				return 0f;
			}
			return 1f;
		case EnvironmentProbeBoundsType.Hemisphere:
		{
			float num = point.y - base.transform.position.y;
			if (num < 0f || num > base.transform.localScale.y)
			{
				return 0f;
			}
			if (!(Vector3.Distance(base.transform.position, point) <= minDistance))
			{
				return 0f;
			}
			return 1f;
		}
		default:
			return 0f;
		}
	}

	public Vector3 GetCenterOfArea()
	{
		switch (boundsType)
		{
		case EnvironmentProbeBoundsType.Sphere:
		case EnvironmentProbeBoundsType.Hemisphere:
			return base.transform.position;
		case EnvironmentProbeBoundsType.Cylinder:
			return base.transform.position + base.transform.up * (base.transform.localScale.y / 2f);
		case EnvironmentProbeBoundsType.Box:
			return base.transform.position + base.transform.up * (base.transform.localScale.y / 2f) + base.transform.right * (base.transform.localScale.x / 2f) + base.transform.forward * (base.transform.localScale.z / 2f);
		case EnvironmentProbeBoundsType.Collider:
			if (collider == null)
			{
				return base.transform.position;
			}
			return collider.bounds.center;
		default:
			return base.transform.position;
		}
	}

	public Vector3 GetTopCenterOfArea()
	{
		switch (boundsType)
		{
		case EnvironmentProbeBoundsType.Sphere:
			return base.transform.position + base.transform.up * MinDistance;
		case EnvironmentProbeBoundsType.Cylinder:
			return base.transform.position + base.transform.up * base.transform.localScale.y;
		case EnvironmentProbeBoundsType.Box:
			return base.transform.position + base.transform.up * base.transform.localScale.y + base.transform.right * (base.transform.localScale.x / 2f) + base.transform.forward * (base.transform.localScale.z / 2f);
		case EnvironmentProbeBoundsType.Collider:
			if (collider == null)
			{
				return base.transform.position;
			}
			return collider.bounds.center;
		default:
			return base.transform.position;
		}
	}

	private bool IsBoundsTypeCollider()
	{
		return boundsType == EnvironmentProbeBoundsType.Collider;
	}
}
