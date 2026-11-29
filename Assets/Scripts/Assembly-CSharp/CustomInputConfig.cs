using System;
using UnityEngine;
using UnityEngine.InputSystem;
using UnityEngine.InputSystem.UI;

public class CustomInputConfig : SimpleMonoBehaviourSingleton<CustomInputConfig>
{
	[SerializeField]
	private InputSystemUIInputModule inputModule;

	[SerializeField]
	private PlayerInput playerInput;

	private string currentActionMap = "UI";

	public Action<bool> OnControlsChangedEvent;

	public bool Gamepad => playerInput != null && playerInput.currentControlScheme == "Gamepad";

	public PlayerInput PlayerInput => playerInput;

	public void OnEnable()
	{
		Input.simulateMouseWithTouches = false;
		ResolveRefs();
	}

	// Port: 场景里 _SC_Input 上的 InputSystemUIInputModule 与 PlayerInput 都是 m_Script:{fileID:0}
	// 的空壳，序列化字段拿不到。PortInputFix 会在运行时给 EventSystem 补一个
	// InputSystemUIInputModule，这里在每次用到前重新尝试取一次。
	private void ResolveRefs()
	{
		if (inputModule == null)
		{
			try
			{
				var es = UnityEngine.EventSystems.EventSystem.current;
				if (es != null) inputModule = es.GetComponent<InputSystemUIInputModule>();
				if (inputModule == null) inputModule = GetComponent<InputSystemUIInputModule>();
			}
			catch (Exception) { }
		}
	}

	public void Update()
	{
		try { Cursor.visible = !Gamepad && Helper.CursorVisible; } catch (Exception) { }
	}

	public void OnControlsChanged(PlayerInput playerInput)
	{
		OnControlsChangedEvent?.Invoke(Gamepad);
		if ((bool)ComponentManager<CanvasHelper>.Value)
		{
			ComponentManager<CanvasHelper>.Value.OnControlsChanged(Gamepad);
		}
	}

	public void EnableInput()
	{
		ResolveRefs();
		// Port: InputSystemUIInputModule / PlayerInput 在 IL2CPP 打包下可能未解析，
		// 缺任何一环都会让主菜单 Update 每帧抛 NRE 并中断整段逻辑，这里做空引用防御。
		if (inputModule == null || playerInput == null)
		{
			return;
		}
		if (!inputModule.enabled)
		{
			inputModule.SetEnabledSafe(value: true);
			playerInput.SwitchCurrentActionMap(currentActionMap);
		}
	}

	public void DisableInput()
	{
		ResolveRefs();
		if (inputModule == null || playerInput == null)
		{
			return;
		}
		if (inputModule.enabled)
		{
			inputModule.SetEnabledSafe(value: false);
			playerInput.SwitchCurrentActionMap("NoInput");
		}
	}

	public void SwitchCurrentActionMap(string actionMap)
	{
		if (inputModule == null || playerInput == null)
		{
			currentActionMap = actionMap;
			return;
		}
		if (inputModule.enabled)
		{
			if (currentActionMap != actionMap)
			{
				currentActionMap = actionMap;
				playerInput.SwitchCurrentActionMap(actionMap);
			}
		}
		else
		{
			currentActionMap = actionMap;
		}
	}

	public InputAction GetAction(string uiName, string playerName)
	{
		if (playerInput.currentActionMap.name == "Player")
		{
			return playerInput.actions[playerName];
		}
		return playerInput.actions[uiName];
	}

	public bool WasPressedThisFrame(InputAction action, string key)
	{
		if (Gamepad)
		{
			return action.WasPressedThisFrame();
		}
		return MyInput.GetButtonDown(key);
	}

	public bool WasPressedThisFrame(InputAction action, KeyCode key)
	{
		if (Gamepad)
		{
			return action.WasPressedThisFrame();
		}
		return Input.GetKeyDown(key);
	}

	public bool WasReleasedThisFrame(InputAction action, string key)
	{
		if (Gamepad)
		{
			return action.WasReleasedThisFrame();
		}
		return MyInput.GetButtonUp(key);
	}

	public bool IsPressed(InputAction action, string key)
	{
		if (Gamepad)
		{
			return action.IsPressed();
		}
		return MyInput.GetButton(key);
	}

	public bool IsPressed(InputAction action, KeyCode key)
	{
		if (Gamepad)
		{
			return action.IsPressed();
		}
		return Input.GetKey(key);
	}

	public float GetXAxis(InputAction action, string key)
	{
		if (Gamepad)
		{
			return action.ReadValue<Vector2>().x;
		}
		return Input.GetAxis(key);
	}
}
