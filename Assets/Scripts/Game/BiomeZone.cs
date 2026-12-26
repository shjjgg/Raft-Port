using UnityEngine;

public class BiomeZone
{
	public enum BiomeZoneIdentifier
	{
		BIOME_NONE = 0,
		BIOME_Vasagatan = 1,
		BIOME_Balboa = 2,
		BIOME_Caravan = 3,
		BIOME_TEMPERANCE = 4
	}

	public BiomeZoneIdentifier zoneID;

	public Vector3 position;

	public float radius;

	public BiomeZone(BiomeZoneIdentifier zoneID, Vector3 position, float radius)
	{
		this.zoneID = zoneID;
		this.position = position;
		this.radius = radius;
	}
}
