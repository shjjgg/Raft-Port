using UnityEngine;

[CreateAssetMenu(fileName = "SteamUser", menuName = "Raft/Miscellaneous/SteamUser")]
public class SO_SteamUser : ScriptableObject
{
	public enum UserLevel
	{
		NONE = 0,
		TESTER = 1,
		DEVELOPER = 2
	}

	public ulong ID;

	public UserLevel userLevel;
}
