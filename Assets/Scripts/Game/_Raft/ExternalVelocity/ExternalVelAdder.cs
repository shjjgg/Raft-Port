using UnityEngine;

namespace _Raft.ExternalVelocity
{
	public class ExternalVelAdder : MonoBehaviour
	{
		protected enum VelocityMode
		{
			Set = 0,
			Add = 1
		}

		protected enum ForceFallOffMode
		{
			Fixed = 0,
			DistanceToBounds = 1,
			DistanceToCenter = 2
		}

		protected enum ClampSetting
		{
			None = 0,
			Clamped = 1
		}

		public string entityTag = "Player";

		[SerializeField]
		protected VelocityMode velocityMode = VelocityMode.Add;

		[SerializeField]
		private ForceFallOffMode forceFallOffMode;

		[SerializeField]
		private Vector3 fixedVelocity;

		[SerializeField]
		private ClampSetting velocityClamping;

		[SerializeField]
		private float clampedLenght = 5f;

		[SerializeField]
		private Vector3 forceMultiplier = Vector3.one;

		protected void AddVelocity(Collider col, VelocityMode velMode)
		{
			if (!col.CompareTag(entityTag))
			{
				return;
			}
			Network_Player component = col.GetComponent<Network_Player>();
			if (!(component != null))
			{
				return;
			}
			switch (velMode)
			{
			case VelocityMode.Set:
				component.PersonController.SetExternalVelocity(base.transform.InverseTransformDirection(CalculateForce(col, forceFallOffMode)));
				break;
			case VelocityMode.Add:
			{
				Vector3 vector = base.transform.InverseTransformDirection(CalculateForce(col, forceFallOffMode));
				if (velocityClamping == ClampSetting.Clamped)
				{
					float num = Vector3.ClampMagnitude(component.PersonController.externalVelocity + vector, clampedLenght).magnitude - component.PersonController.externalVelocity.magnitude;
					vector = vector.normalized * num;
				}
				component.PersonController.AddExternalVelocity(vector);
				break;
			}
			}
		}

		protected Vector3 CalculateForce(Collider col, ForceFallOffMode forcefallOffMode)
		{
			switch (forceFallOffMode)
			{
			case ForceFallOffMode.Fixed:
				return fixedVelocity;
			case ForceFallOffMode.DistanceToBounds:
			{
				Vector3 vector = col.ClosestPointOnBounds(base.transform.position);
				return Vector3.Scale((vector - base.transform.position).normalized, forceMultiplier) * Vector3.Distance(base.transform.position, vector);
			}
			case ForceFallOffMode.DistanceToCenter:
				return Vector3.Scale((col.transform.position - base.transform.position).normalized, forceMultiplier) * Vector3.Distance(base.transform.position, col.transform.position);
			default:
				return fixedVelocity;
			}
		}

		private bool IsForceFixed()
		{
			return forceFallOffMode == ForceFallOffMode.Fixed;
		}

		private bool IsClamped()
		{
			return velocityClamping == ClampSetting.Clamped;
		}
	}
}
