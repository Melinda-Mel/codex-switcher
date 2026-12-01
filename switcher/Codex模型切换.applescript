on run
	-- 读当前通道
	set currentInfo to "（未知）"
	try
		set currentInfo to do shell script "export PATH=\"$HOME/.local/bin:$PATH\"; cx now 2>/dev/null | head -1"
	end try

	set channelList to {"ChatGPT（默认）", "glm", "DeepSeek", "MiniMax", "Qwen"}
	set picked to choose from list channelList with title "Codex 模型切换" with prompt currentInfo & return & "第一步：选平台" default items {"ChatGPT（默认）"}
	if picked is false then return
	set pick to item 1 of picked

	if pick is "ChatGPT（默认）" then
		set cmd to "chatgpt"
		set tierLabel to "ChatGPT 默认"
	else
		-- 第二步：选快速档 / 旗舰档
		set tierList to {"fast 快速档（推荐·省额度）", "pro 旗舰档（推荐·最强）"}
		set tierPicked to choose from list tierList with title "选型号档位" with prompt pick & "：第二步，选推荐型号（切换后下拉框里还有其他备选）" default items {"fast 快速档（推荐·省额度）"}
		if tierPicked is false then return
		set tierChoice to item 1 of tierPicked

		if pick is "glm" then set cmd to "glm"
		if pick is "DeepSeek" then set cmd to "ds"
		if pick is "MiniMax" then set cmd to "mm"
		if pick is "Qwen" then set cmd to "qwen"

		if tierChoice contains "pro" then
			set cmd to cmd & " pro"
			set tierLabel to "旗舰档"
		else
			set cmd to cmd & " fast"
			set tierLabel to "快速档"
		end if
	end if

	do shell script "export PATH=\"$HOME/.local/bin:$PATH\"; cx " & cmd

	set restartChoice to display dialog "已切换到：" & pick & " · " & tierLabel & return & return & "重启 Codex 后生效。要现在自动重启吗？" & return & "（如有未完成的对话，请选「稍后自己重启」）" buttons {"稍后自己重启", "立即重启 Codex"} default button 2 with icon note

	if button returned of restartChoice is "立即重启 Codex" then
		try
			do shell script "killall ChatGPT 2>/dev/null; sleep 1; open -a ChatGPT"
		end try
	end if
end run
