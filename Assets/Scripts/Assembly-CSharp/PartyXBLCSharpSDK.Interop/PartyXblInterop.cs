using System;
using System.Runtime.InteropServices;
using PartyCSharpSDK;

namespace PartyXBLCSharpSDK.Interop
{
internal class PartyXblInterop
{
	private const string ThunkDllName = "PartyXboxLiveWin32";

	internal static uint PartyXblStartProcessingStateChanges(PARTY_XBL_HANDLE handle, out uint stateChangeCount, out IntPtr stateChanges)
	{
		global::PartyStub.Log("PartyXblStartProcessingStateChanges");
		stateChangeCount = default;
		stateChanges = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyXblDestroyChatUser(PARTY_XBL_HANDLE handle, PARTY_XBL_CHAT_USER_HANDLE chatUser)
	{
		global::PartyStub.Log("PartyXblDestroyChatUser");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyXblInitialize(IntPtr partyHandle, byte[] titleId, out PARTY_XBL_HANDLE handle)
	{
		global::PartyStub.Log("PartyXblInitialize");
		handle = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyXblCompleteGetTokenAndSignatureRequest(PARTY_XBL_HANDLE handle, uint correlationId, byte succeeded, byte[] token, byte[] signature)
	{
		global::PartyStub.Log("PartyXblCompleteGetTokenAndSignatureRequest");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyXblLocalChatUserGetCrossNetworkCommunicationPrivacySetting(PARTY_XBL_CHAT_USER_HANDLE handle, out PARTY_XBL_CROSS_NETWORK_COMMUNICATION_PRIVACY_SETTING setting)
	{
		global::PartyStub.Log("PartyXblLocalChatUserGetCrossNetworkCommunicationPrivacySetting");
		setting = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyXblLocalChatUserGetAccessibilitySettings(PARTY_XBL_CHAT_USER_HANDLE handle, out PARTY_XBL_ACCESSIBILITY_SETTINGS settings)
	{
		global::PartyStub.Log("PartyXblLocalChatUserGetAccessibilitySettings");
		settings = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyXblCleanup(PARTY_XBL_HANDLE handle)
	{
		global::PartyStub.Log("PartyXblCleanup");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyXblGetChatUsers(PARTY_XBL_HANDLE handle, out uint chatUserCount, out IntPtr chatUsers)
	{
		global::PartyStub.Log("PartyXblGetChatUsers");
		chatUserCount = default;
		chatUsers = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyXblChatUserGetXboxUserId(PARTY_XBL_CHAT_USER_HANDLE handle, out ulong xboxUserId)
	{
		global::PartyStub.Log("PartyXblChatUserGetXboxUserId");
		xboxUserId = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyXblLoginToPlayFab(PARTY_XBL_CHAT_USER_HANDLE localChatUser, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyXblLoginToPlayFab");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyXblCreateRemoteChatUser(PARTY_XBL_HANDLE handle, ulong xboxUserId, out PARTY_XBL_CHAT_USER_HANDLE chatUser)
	{
		global::PartyStub.Log("PartyXblCreateRemoteChatUser");
		chatUser = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyXblSetThreadAffinityMask(PARTY_XBL_THREAD_ID threadId, ulong threadAffinityMask)
	{
		global::PartyStub.Log("PartyXblSetThreadAffinityMask");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyXblGetThreadAffinityMask(PARTY_XBL_THREAD_ID threadId, out ulong threadAffinityMask)
	{
		global::PartyStub.Log("PartyXblGetThreadAffinityMask");
		threadAffinityMask = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyXblChatUserIsLocal(PARTY_XBL_CHAT_USER_HANDLE handle, out byte isLocal)
	{
		global::PartyStub.Log("PartyXblChatUserIsLocal");
		isLocal = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyXblFinishProcessingStateChanges(PARTY_XBL_HANDLE handle, uint stateChangeCount, IntPtr stateChanges)
	{
		global::PartyStub.Log("PartyXblFinishProcessingStateChanges");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyXblChatUserSetCustomContext(PARTY_XBL_CHAT_USER_HANDLE handle, IntPtr customContext)
	{
		global::PartyStub.Log("PartyXblChatUserSetCustomContext");
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyXblChatUserGetCustomContext(PARTY_XBL_CHAT_USER_HANDLE handle, out IntPtr customContext)
	{
		global::PartyStub.Log("PartyXblChatUserGetCustomContext");
		customContext = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyXblGetErrorMessage(uint error, out UTF8StringPtr errorMessage)
	{
		global::PartyStub.Log("PartyXblGetErrorMessage");
		errorMessage = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyXblCreateLocalChatUser(PARTY_XBL_HANDLE handle, ulong xboxUserId, IntPtr asyncIdentifier, out PARTY_XBL_CHAT_USER_HANDLE localXboxLiveUser)
	{
		global::PartyStub.Log("PartyXblCreateLocalChatUser");
		localXboxLiveUser = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyXblLocalChatUserGetRequiredChatPermissionInfo(PARTY_XBL_CHAT_USER_HANDLE handle, PARTY_XBL_CHAT_USER_HANDLE targetChaUser, out PARTY_XBL_CHAT_PERMISSION_INFO chatPermissionInfo)
	{
		global::PartyStub.Log("PartyXblLocalChatUserGetRequiredChatPermissionInfo");
		chatPermissionInfo = default;
		return PartyError.UnsupportedPartyOption;
	}


	internal static uint PartyXblGetEntityIdsFromXboxLiveUserIds(PARTY_XBL_HANDLE handle, uint xboxLiveUserIdCount, ulong[] xboxLiveUserIds, PARTY_XBL_CHAT_USER_HANDLE localChatUser, IntPtr asyncIdentifier)
	{
		global::PartyStub.Log("PartyXblGetEntityIdsFromXboxLiveUserIds");
		return PartyError.UnsupportedPartyOption;
	}

}
}
