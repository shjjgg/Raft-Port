using Steamworks;

public class Achievement
{
	public AchievementType type;

	public bool achieved;

	public Achievement(AchievementType type)
	{
		this.type = type;
		if (SteamManager.Initialized) SteamUserStats.GetAchievement(type.ToString(), out achieved);
	}
}
