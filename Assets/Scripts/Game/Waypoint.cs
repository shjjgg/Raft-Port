using UnityEngine;

public class Waypoint : MonoBehaviour
{
	public enum WayPointID
	{
		UNDEFINED = 0,
		VARUNA_BOSS_INNER = 1,
		VARUNA_BOSS_OUTER = 2
	}

	public Waypoint previous;

	public Waypoint next;

	public Waypoint gateway;

	public WaypointHandler waypointHandler;

	public WayPointID waypointID;

	public void ConnectOtherWaypointAsGateway()
	{
		if (gateway != null)
		{
			gateway.gateway = this;
		}
	}

	public bool IsValidGateway(WayPointID ID)
	{
		if (gateway != null && gateway.waypointID == ID)
		{
			return true;
		}
		return false;
	}

	public void OnDrawGizmosSelected()
	{
		Gizmos.DrawCube(base.transform.position, new Vector3(0.5f, 0.5f, 0.5f));
		if (next != null)
		{
			Gizmos.color = Color.green;
			Gizmos.DrawLine(base.transform.position, next.transform.position);
		}
		if (previous != null)
		{
			Gizmos.color = Color.red;
			Gizmos.DrawLine(base.transform.position, previous.transform.position);
		}
		if (gateway != null)
		{
			Gizmos.color = Color.magenta;
			Gizmos.DrawLine(base.transform.position, gateway.transform.position);
		}
	}
}
