public enum InitiateResult
{
	VersionZeroSuccess = 0,
	Fail_AllowNoFriends = 1,
	Success = 2,
	Fail = 3,
	Fail_NotHost = 4,
	Fail_AlreadyOnServer = 5,
	Fail_AlreadyConnecting = 6,
	Fail_MissmatchAppBuildID = 7,
	Fail_WrongPassword = 8,
	Fail_NotFriendWithHost = 9
}
