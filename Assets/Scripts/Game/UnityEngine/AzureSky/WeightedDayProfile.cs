namespace UnityEngine.AzureSky
{
	public struct WeightedDayProfile
	{
		public AzureSkyProfile profile;

		public float weight;

		public WeightedDayProfile(AzureSkyProfile profile, float weight)
		{
			this.profile = profile;
			this.weight = weight;
		}
	}
}
