using System.Collections.Generic;

/// <summary>
/// PlayFab Party / PartyXbl 平台桩。
/// 原版通过 PartyWin32.dll / PartyXboxLiveWin32.dll 进入原生 SDK，Android 无对应库。
/// 所有入口统一返回 PartyError.UnsupportedPartyOption（4305，原 SDK 中唯一的“不支持”语义码）。
/// 该返回值非 0 = 失败，调用点全部只用 PartyError.SUCCEEDED/FAILED 判定，不会误判为成功。
/// </summary>
public static class PartyStub
{
	private static readonly HashSet<string> Seen = new HashSet<string>();

	public static void Log(string api)
	{
		if (Seen.Add(api))
		{
			UnityEngine.Debug.Log("[PartyStub] " + api + " -> unavailable (Android, no native Party SDK)");
		}
	}
}
