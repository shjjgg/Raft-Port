using System;
using UnityEngine;

public class TabButton_ColorScheme : TabButton
{
	[SerializeField]
	private CharacterBox characterBox;

	public override void OnPointerClick()
	{
		base.OnPointerClick();
		ApplyColorScheme();
	}

	public void ApplyColorScheme()
	{
		// P4.3.4: 角色 SO / 模型 prefab 在资产拆分后存在断连，逐项判空，避免菜单 NRE。
		try
		{
			if (characterBox == null) return;
			SO_Character characterFromIndex = CharacterManager.GetCharacterFromIndex(characterBox.lastValidModelIndex);
			if (characterFromIndex == null) return;
			if (characterFromIndex.modelPrefab == null || characterFromIndex.modelPrefab.outfits == null) return;
			if (characterBox.tabGroupCharacter == null || characterBox.tabGroupCharacter.tabButtons == null) return;

			TabButton_Character tabButton_Character =
				characterBox.tabGroupCharacter.tabButtons[characterBox.lastValidModelIndex] as TabButton_Character;
			if (tabButton_Character == null || !tabButton_Character.IsInteractable) return;

			if (tabIndex < 0 || tabIndex >= characterFromIndex.modelPrefab.outfits.Length) return;
			Outfit outfit = characterFromIndex.modelPrefab.outfits[tabIndex];
			if (outfit != null)
			{
				outfit.ApplyOutfit(tabButton_Character.bodyMesh, null, tabButton_Character.hairMeshes);
			}
		}
		catch (Exception e)
		{
			Debug.LogWarning("[RaftPort] ApplyColorScheme guard: " + e.Message);
		}
	}
}
