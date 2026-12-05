using UnityEngine;
using UnityEngine.EventSystems;

public class SelectableMenuItem : MonoBehaviour, ISelectHandler, IEventSystemHandler, IDeselectHandler
{
	[SerializeField]
	private GameObject selected;

	private bool keepActive;

	private GameObject ResolveSelected()
	{
		// Port: 场景导出后 parent 下的 "Selected" 子物体可能丢失，
		// 原版直接 .gameObject 会 NRE（Settings.Open 一次刷 26 条）。
		if (selected != null) return selected;
		Transform parent = base.transform.parent;
		if (parent != null)
		{
			Transform t = parent.Find("Selected");
			if (t != null)
			{
				selected = t.gameObject;
				return selected;
			}
		}
		// 仍找不到：建一个空占位，保证后续 SetActive 不炸（视觉上等于无高亮）
		selected = new GameObject("Selected");
		selected.transform.SetParent(base.transform.parent, false);
		selected.SetActive(false);
		return selected;
	}

	private void OnEnable()
	{
		ResolveSelected();
		if (EventSystem.current != null && EventSystem.current.currentSelectedGameObject == base.gameObject)
		{
			selected.SetActive(value: true);
		}
	}

	private void OnDisable()
	{
		if (selected != null) selected.SetActive(value: false);
	}

	public void OnSelect(BaseEventData eventData)
	{
		if (ResolveSelected() != null) selected.SetActive(value: true);
	}

	public void OnDeselect(BaseEventData eventData)
	{
		if (!keepActive && selected != null)
		{
			selected.SetActive(value: false);
		}
	}

	public void KeepActive()
	{
		if (ResolveSelected() != null) selected.SetActive(value: true);
		keepActive = true;
	}

	public void ReleaseActive()
	{
		keepActive = false;
	}

	public bool IsKeepActive()
	{
		return keepActive;
	}
}
