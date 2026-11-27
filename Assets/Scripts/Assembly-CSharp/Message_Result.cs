using System;

[Serializable]
public class Message_Result : Message
{
	public bool result;

	public Message_Result(Messages type, bool result)
	{
		base.Type = type;
		this.result = result;
	}
}
