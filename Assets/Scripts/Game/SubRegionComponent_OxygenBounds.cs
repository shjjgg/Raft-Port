using UnityEngine;

public class SubRegionComponent_OxygenBounds : SubregionComponent
{
	[SerializeField]
	private float surfaceOffset;

	[SerializeField]
	private Transform optionalVisualWaterRemover;

	public float SurfacePointY => base.transform.position.y + surfaceOffset;

	public override void AddSubregionComponent()
	{
		GetComponent<Subregion>().subregionComponents.Add(typeof(SubRegionComponent_OxygenBounds), this);
	}

	private void OnDrawGizmosSelected()
	{
		Gizmos.color = Color.white;
		Gizmos.DrawLine(base.transform.position, base.transform.position + Vector3.up * surfaceOffset);
	}

	private void AdjustVisualWaterRemover()
	{
		if (optionalVisualWaterRemover != null)
		{
			optionalVisualWaterRemover.transform.position = base.transform.position + base.transform.up * 0.35f;
			optionalVisualWaterRemover.transform.eulerAngles = base.transform.eulerAngles;
			if (optionalVisualWaterRemover.parent == base.transform)
			{
				optionalVisualWaterRemover.localScale = Vector3.one;
			}
		}
	}
}
