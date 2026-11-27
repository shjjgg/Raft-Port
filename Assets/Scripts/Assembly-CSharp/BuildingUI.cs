using UnityEngine;

public class BuildingUI : MonoBehaviour
{
	public CostCollection cost;

	[SerializeField]
	private bool bilboard = true;

	private static Transform player;

	private bool isVisible;

	public bool IsVisible
	{
		get
		{
			return isVisible;
		}
		private set
		{
			isVisible = value;
		}
	}

	protected virtual void Start()
	{
		if (player == null)
		{
			player = Object.FindObjectOfType<Player>().transform;
		}
	}

	protected virtual void Update()
	{
		if (IsVisible && bilboard)
		{
			base.transform.rotation = Quaternion.LookRotation(base.transform.position - player.position);
		}
	}

	public virtual void Show()
	{
		if (CanvasHelper.ActiveMenu == MenuType.None)
		{
			base.gameObject.SetActive(value: true);
			IsVisible = true;
		}
	}

	public void Hide()
	{
		base.gameObject.SetActive(value: false);
		IsVisible = false;
	}
}
