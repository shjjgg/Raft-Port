using UnityEngine;

[ExecuteAlways]
public class HeightTest : MonoBehaviour
{
	private void Update()
	{
		float y = Terrain.activeTerrain.SampleHeight(base.transform.position);
		Vector3 position = base.transform.position;
		position.y = y;
		base.transform.position = position;
	}
}
