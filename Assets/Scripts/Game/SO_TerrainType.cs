using System.Collections.Generic;
using UnityEngine;

[CreateAssetMenu(fileName = "SO_TerrainType", menuName = "Raft/Terrain/TerrainType")]
public class SO_TerrainType : ScriptableObject
{
	public enum BootlegTagIDs
	{
		TerrainID_GRASS = 0,
		TerrainID_DIRT = 1,
		TerrainID_ROCK = 2,
		TerrainID_SAND = 3,
		TerrainID_GRAVEL = 4,
		TerrainID_ALPHAMAP = 5,
		TerrainID_SANDDIRT = 6,
		TerrainID_STONE = 7,
		TerrainID_SNOW = 8,
		TerrainID_SHALLOWSNOW = 9,
		TerrainID_ICE = 10
	}

	public List<BootlegTagIDs> idsToConvert = new List<BootlegTagIDs>();

	public List<int> tagIdentifiers = new List<int>();

	public TerrainID terrainID;

	public bool hasCustomFriction;

	public int terrainWalkSoundID;

	[Range(0f, 1f)]
	public float normalMovementControll = 0.8f;

	public float externalVelocityAcceleration = 3.5f;

	public float externalVelocityGroundedDamping = 1f;

	public float maxExternalVelocity = 3f;

	public void Convert()
	{
		tagIdentifiers.Clear();
		foreach (BootlegTagIDs item in idsToConvert)
		{
			int hashCode = item.ToString().GetHashCode();
			tagIdentifiers.Add(hashCode);
		}
	}

	public bool HasHashCodeIdentifyer(int hashCode)
	{
		if (tagIdentifiers.Contains(hashCode))
		{
			return true;
		}
		return false;
	}
}
