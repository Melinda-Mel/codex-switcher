on run
	-- 读当前通道
	set currentInfo to "（未知）"
	try
		set currentInfo to do shell script "export PATH=\"$HOME/.local/bin:$PATH\"; cx now 2>/dev/null | head -1"
	end try

	set channelList to {"ChatGPT（默认）", "glm", "DeepSeek", "MiniMax", "Qwen", "Claude"}
	set picked to choose from list channelList with title "Codex 模型切换" with prompt currentInfo & return & "第一步：选平台" default items {"ChatGPT（默认）"}
	if picked is false then return
	set pick to item 1 of picked

	if pick is "ChatGPT（默认）" then
		set cmd to "chatgpt"
		set tierLabel to "ChatGPT 默认"
	else if pick is "Claude" then
		-- Claude 三个型号，直接显示型号名
		set fastName to "claude-sonnet-5-5"
		set midName to "claude-opus-5-5"
		set proName to "claude-fable-5-2"
		set tierList to {fastName, midName, proName}
		set tierPicked to choose from list tierList with title "选型号" with prompt pick & "：第二步，选型号" default items {fastName}
		if tierPicked is false then return
		set tierChoice to item 1 of tierPicked
		if tierChoice is proName then
			set cmd to "claude 3"
			set tierLabel to proName
		else if tierChoice is midName then
			set cmd to "claude 2"
			set tierLabel to midName
		else
			set cmd to "claude 1"
			set tierLabel to fastName
		end if
	else
		-- 每家显示自己的真实型号名
		if pick is "glm" then
			set fastName to "glm-5.3-flash"
			set proName to "glm-5.3"
			set cmdBase to "glm"
		else if pick is "DeepSeek" then
			set fastName to "DeepSeek V4.1 Flash"
			set proName to "DeepSeek V4 Pro"
			set cmdBase to "ds"
		else if pick is "MiniMax" then
			set fastName to "MiniMax M3.1 Flash"
			set proName to "MiniMax M3"
			set cmdBase to "mm"
		else
			set fastName to "qwen3-coder-flash"
			set proName to "qwen3-coder-plus"
			set cmdBase to "qwen"
		end if

		set tierList to {fastName, proName}
		set tierPicked to choose from list tierList with title "选型号" with prompt pick & "：第二步，选型号" default items {fastName}
		if tierPicked is false then return
		set tierChoice to item 1 of tierPicked
		if tierChoice is proName then
			set cmd to cmdBase & " pro"
			set tierLabel to proName
		else
			set cmd to cmdBase & " fast"
			set tierLabel to fastName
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
