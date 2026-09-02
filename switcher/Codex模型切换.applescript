on run
	-- 读当前通道
	set currentInfo to "（未知）"
	try
		set currentInfo to do shell script "export PATH=\"$HOME/.local/bin:$PATH\"; cx now 2>/dev/null | head -1"
	end try

	set channelList to {"GPT（默认）", "智谱 GLM", "DeepSeek", "MiniMax", "通义千问"}
	set picked to choose from list channelList with title "Codex 模型切换" with prompt "当前：" & currentInfo & return & "选择要切换到的通道：" default items {"GPT（默认）"}
	if picked is false then return
	set pick to item 1 of picked

	set cmd to "gpt"
	if pick is "智谱 GLM" then set cmd to "glm"
	if pick is "DeepSeek" then set cmd to "ds"
	if pick is "MiniMax" then set cmd to "mm"
	if pick is "通义千问" then set cmd to "qwen"

	do shell script "export PATH=\"$HOME/.local/bin:$PATH\"; cx " & cmd

	set restartChoice to display dialog "已切换到：" & pick & return & return & "重启 Codex 后生效。要现在自动重启吗？" & return & "（如有未完成的对话，请选「稍后自己重启」）" buttons {"稍后自己重启", "立即重启 Codex"} default button 2 with icon note

	if button returned of restartChoice is "立即重启 Codex" then
		try
			do shell script "killall ChatGPT 2>/dev/null; sleep 1; open -a ChatGPT"
		end try
	end if
end run
