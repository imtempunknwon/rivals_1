if getgenv().Library then
    getgenv().Library:Unload()
end

local Library; do
    local ServiceCache = {};
    getgenv().Services = setmetatable({}, {
        __index = function(Self, Index)
            if not ServiceCache[Index] then
                ServiceCache[Index] = cloneref(game:GetService(Index));
            end;

            return ServiceCache[Index];
        end
    });

    local Keys = {
        [Enum.KeyCode.LeftShift] = "LShift",
        [Enum.KeyCode.RightShift] = "RShift",
        [Enum.KeyCode.LeftControl] = "LCtrl",
        [Enum.KeyCode.RightControl] = "RCtrl",
        [Enum.KeyCode.LeftAlt] = "LAlt",
        [Enum.KeyCode.RightAlt] = "RAlt",
        [Enum.KeyCode.Insert] = "Ins",
        [Enum.KeyCode.Delete] = "Del",
        [Enum.KeyCode.Home] = "Home",
        [Enum.KeyCode.End] = "End",
        [Enum.KeyCode.PageUp] = "PgUp",
        [Enum.KeyCode.PageDown] = "PgDn",
        [Enum.KeyCode.Backspace] = "Back",
        [Enum.KeyCode.Return] = "Enter",
        [Enum.KeyCode.CapsLock] = "Caps",
        [Enum.KeyCode.Tab] = "Tab",
        [Enum.KeyCode.Space] = "Space",
        [Enum.KeyCode.Escape] = "Esc",
        [Enum.KeyCode.One] = "1",
        [Enum.KeyCode.Two] = "2",
        [Enum.KeyCode.Three] = "3",
        [Enum.KeyCode.Four] = "4",
        [Enum.KeyCode.Five] = "5",
        [Enum.KeyCode.Six] = "6",
        [Enum.KeyCode.Seven] = "7",
        [Enum.KeyCode.Eight] = "8",
        [Enum.KeyCode.Nine] = "9",
        [Enum.KeyCode.Zero] = "0",
        [Enum.KeyCode.KeypadOne] = "Num1",
        [Enum.KeyCode.KeypadTwo] = "Num2",
        [Enum.KeyCode.KeypadThree] = "Num3",
        [Enum.KeyCode.KeypadFour] = "Num4",
        [Enum.KeyCode.KeypadFive] = "Num5",
        [Enum.KeyCode.KeypadSix] = "Num6",
        [Enum.KeyCode.KeypadSeven] = "Num7",
        [Enum.KeyCode.KeypadEight] = "Num8",
        [Enum.KeyCode.KeypadNine] = "Num9",
        [Enum.KeyCode.KeypadZero] = "Num0",
        [Enum.KeyCode.Minus] = "-",
        [Enum.KeyCode.Equals] = "=",
        [Enum.KeyCode.Tilde] = "~",
        [Enum.KeyCode.LeftBracket] = "[",
        [Enum.KeyCode.RightBracket] = "]",
        [Enum.KeyCode.RightParenthesis] = ")",
        [Enum.KeyCode.LeftParenthesis] = "(",
        [Enum.KeyCode.Semicolon] = ";",
        [Enum.KeyCode.Quote] = "'",
        [Enum.KeyCode.BackSlash] = "\\",
        [Enum.KeyCode.Comma] = ",",
        [Enum.KeyCode.Period] = ".",
        [Enum.KeyCode.Slash] = "/",
        [Enum.KeyCode.Asterisk] = "*",
        [Enum.KeyCode.Plus] = "+",
        [Enum.KeyCode.Backquote] = "`",
        [Enum.UserInputType.MouseButton1] = "MB1",
        [Enum.UserInputType.MouseButton2] = "MB2",
        [Enum.UserInputType.MouseButton3] = "MB3",
        [Enum.UserInputType.Touch] = "Tap",
    }

    local Modifiers = {
        [Enum.KeyCode.LeftControl] = true,
        [Enum.KeyCode.RightControl] = true,
        [Enum.KeyCode.LeftShift] = true,
        [Enum.KeyCode.RightShift] = true,
        [Enum.KeyCode.LeftAlt] = true,
        [Enum.KeyCode.RightAlt] = true,
    }

    local Camera = Services.Workspace.CurrentCamera
    local LocalPlayer = Services.Players.LocalPlayer
    local GuiInset = Services.GuiService:GetGuiInset().Y
    local Mobile = Services.UserInputService.TouchEnabled and not Services.UserInputService.KeyboardEnabled
    local Hui = gethui and gethui() or Services.CoreGui

    local NumSeq = NumberSequence.new
    local ColorSeq = ColorSequence.new

    local NumKey = NumberSequenceKeypoint.new
    local ColorKey = ColorSequenceKeypoint.new

    local Pos = UDim2.new
    local Offset = UDim2.fromOffset
    local Vec = Vector2.new
    local White = Color3.fromRGB(255, 255, 255)

    local Fonts = {
        SemiBold = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
        Medium = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal),
    }

    local Images = {
        Search = "rbxassetid://80186959930090",
        Chevron = "rbxassetid://116462862502988",
        Arrow = "rbxassetid://109614583945453",
        Close = "rbxassetid://83582143495297",
        Cursor = "rbxassetid://76631660114196",
        Checker = "rbxassetid://119103041204024",
        Placeholder = "rbxasset://textures/ui/GuiImagePlaceholder.png",
        Scroll = "rbxasset://textures/ui/Scroll/scroll-middle.png",
        Filter = "rbxassetid://108231609038421",
        Lock = "rbxassetid://108087955148385",
        LockSmall = "rbxassetid://85840758377453",
        Calendar = "rbxassetid://77323668044190",
        Like = "rbxassetid://89807054935210",
        Download = "rbxassetid://86242975996739",
        File = "rbxassetid://80940443538770",
        Tag = "rbxassetid://109580260660242",
        Crown = "rbxassetid://135340032470967",
        CrownSmall = "rbxassetid://99114199496913",
        Left = "rbxassetid://139946818746948",
        Right = "rbxassetid://105194661492493",
        X = "rbxassetid://129214446259227",
        Plus = "rbxassetid://85039641460794",
        SortUp = "rbxassetid://94402930960373",
        SortBoth = "rbxassetid://75757583898118",
        Gear = "rbxassetid://81173289325030",
        Glow = "rbxassetid://110204605000367",
    }

    local Gradients = {
        Element = ColorSeq{ColorKey(0, White), ColorKey(1, Color3.fromRGB(227, 223, 229))},
        Button = ColorSeq{ColorKey(0, White), ColorKey(1, Color3.fromRGB(227, 227, 227))},
        Panel = ColorSeq{ColorKey(0, White), ColorKey(1, Color3.fromRGB(215, 215, 215))},
        Fill = ColorSeq{ColorKey(0, White), ColorKey(1, Color3.fromRGB(176, 176, 176))},
        Bar = ColorSeq{ColorKey(0, White), ColorKey(1, Color3.fromRGB(135, 135, 135))},
        Page = ColorSeq{ColorKey(0, White), ColorKey(1, Color3.fromRGB(204, 204, 204))},
        Picker = ColorSeq{ColorKey(0, White), ColorKey(1, Color3.fromRGB(219, 219, 219))},
        Cursor = ColorSeq{ColorKey(0, White), ColorKey(1, Color3.fromRGB(99, 108, 117))},
        Hue = ColorSeq{ColorKey(0, Color3.fromRGB(255, 0, 0)), ColorKey(0.167, Color3.fromRGB(255, 255, 0)), ColorKey(0.333, Color3.fromRGB(0, 255, 0)), ColorKey(0.5, Color3.fromRGB(0, 255, 255)), ColorKey(0.667, Color3.fromRGB(0, 0, 255)), ColorKey(0.833, Color3.fromRGB(255, 0, 255)), ColorKey(1, Color3.fromRGB(255, 0, 0))},
        HeaderFade = NumSeq{NumKey(0, 0.97), NumKey(1, 1)},
        LineCenter = NumSeq{NumKey(0, 1), NumKey(0.25, 0), NumKey(0.75, 0), NumKey(1, 1)},
        LineLeft = NumSeq{NumKey(0, 0), NumKey(0.6, 0), NumKey(1, 1)},
        TextFade = NumSeq{NumKey(0, 0), NumKey(0.85, 0), NumKey(1, 1)},
    }

    local PageBleed, PageFadeSize = 10, 24
    local SolidFade, FlatColor = NumSeq(0), ColorSeq(White)

    local function ResolveSetIdentity()
        return (type(setthreadidentity) == "function" and setthreadidentity)
            or (type(setidentity) == "function" and setidentity)
            or (type(setthreadcontext) == "function" and setthreadcontext)
    end

    local function ResolveGetIdentity()
        return (type(getthreadidentity) == "function" and getthreadidentity)
            or (type(getidentity) == "function" and getidentity)
            or (type(getthreadcontext) == "function" and getthreadcontext)
    end

    local function WithPluginIdentity(Fn, ...)
        local SetIdent = ResolveSetIdentity()
        local GetIdent = ResolveGetIdentity()
        local OldIdent = type(GetIdent) == "function" and GetIdent() or 2
        if type(SetIdent) == "function" then
            pcall(SetIdent, 8)
        end
        local Packed = table.pack(pcall(Fn, ...))
        if type(SetIdent) == "function" then
            pcall(SetIdent, OldIdent)
        end
        return table.unpack(Packed, 1, Packed.n)
    end

    local function FireCallback(Callback, ...)
        if type(Callback) ~= "function" then return end
        -- Element callbacks often touch HiddenUI Instances; signal/config threads are identity 2.
        local ok, err = WithPluginIdentity(Callback, ...)
        if not ok then
            local text = tostring(err)
            if string.find(text, "lacking capability", 1, true) == nil then
                warn("[solix-ui] " .. text)
            end
        end
    end

    Library = {
        Directory = "solixhub",
        Folders = {"/Configs", "/Themes", "/Fonts", "/Luas", "/Assets"},
        Logo = "rbxassetid://126242837118656",
        LogoLayers = {Base = nil, Accent = nil},
        LogoFiles = {
            Base = {Name = "LogoBase.png", Data = "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAYAAADDPmHLAAATYUlEQVR4Ae3BDXDU5Z0H8O/veZ7/f1+ySUgCCSUkkAJadGCqWLWeqFiPs73ROtVspVZEfKFTZ9De+Ha9uWMXvbvpXZ3rDC29YNtI1R7N0iq9axF8ITktjbBUoAjhXRISXoQVstkku/t/nt/tzpE5Ke3VKmyy8nw+sCzLsizLsizLsizLsizLsizLsizLsizLsizLsizLsizLsizLsoqTxHmqpaUFl156qZwyZQri8TjOVwrnmebmZqqtrS3/1Kc+Na++vn7K6tWrvwEgg/OUwnmipaWFLrzwwmn19fUPHD169CsbN248sHv37quj0WgGI0RLSwsaGxtBRCgUhY8xZsaSJUvcW2655aby8vKvE9GsjRs3Und3dw+Amx5//PETGCGampoQDocRiURQSISPofXr15Pf7x+fc1coFFrg9/tr9+/fT+3t7RgcHDwZDAZndXR0vBWNRjHcFi1ahLxoNIrhIPExEY/HoZSSK1asuKGhoeHbdXV13ykpKZnteV7Z66+/Th0dHTDGpEtKSm4Nh8NvzJo1C8MtEomgsbERX/7ylwnDhFDkmpqaaPLkyTXTp0+/LxAIzAsGgw3MTMg5duwY2tvbMTAwgGw2q3PuDAaD/xEOhzHcmpubMW/ePBAR3ocAMAqIUITi8ThWrFih7rvvvpnV1dULSkpKbpFS+pAjhAAzo6urC2+++Sa01sjz+Xzf9Dzvn8PhMKz/QygiLS0tVFlZOWbatGl3lJSUfC0QCEyhHLwPM2PXrl3YunUrjDHIcxxn6dq1ax9YtmwZhhszY9asWWhtbcVIoDDCvf3223j22WfV/ffff31lZeW9wWDwZqWUD+/DzCAipNNpxONxdHV1QUoJIQSklL/o7Ox8aNmyZRhuzAwiwkhCGKHWrVtHrutOvvDCC+cGAoG7AoHAeACE92FmDDly5Ag2btyIdDoNZgYzQwjRPjg4eMPcuXNTGGaRSASRSAQjjcII0tTUhGw26/viF794c1lZ2ddKSkquIyKBU5gZRIQ8ZkZeJpPB9u3bceDAAeQppaC1hhBivxDiS+FwOIVh1NLSgsbGRhARRiKFEeKJJ55QN9988/zy8vK/8/l8dZSDU5gZzIw8ZkYeM6OzsxMdHR3IZDKQUoKZQUTIedfzvNm33nrrIQyTxsZGxGIxNDY2gogwUhGGWVNTE6655pqLa2trfxgKhS4HQMhhZuQZY5DNZsHMkFJCSolEIoE9e/agt7cXWmsYY8DMyBNCDHieNzubzb4RDocxHJgZS5cuxQMPPICRjjCMmJm6u7vvrq6u/q5SKoBTjDEwxsAYA2aGMQZD3n77bRw4cAChUAjMDK01tNYQQkAI4THz7T/+8Y9/FovFMBxaWloQDodRLBSGyZ133inefffdp8aOHfsg5SCHmaG1BjMjj4jAzBBCgJmxc+dOdHV1gYiQx8wwxoCIkKe1fiidTv8sFothuITDYQLAKBICw6CxsZH+Laeqquoh+l/QWiObzcIYA2ZGHjODiJB35MgR7N69G8YYaK2RSqWQyWSQJ4SAz+f710QisTQcDuOjYGacTxQKLB6Po66u7psVFRULcYrneWBmvB8zY0gymcTmzZshhAAzQwgBYwyEECAiSCmfX79+/ePRaJTxETQ1NWGI67oyk8lo/PkkAA9FglBAixYtwrx582bV1taulVIq5GitYYzBEGYGESGPmZHJZPCb3/wGqVQKQ5gZeUIIlJSUvJpMJv/6tttuS+NDamxsxMUXX4xIJILzjUIBXXnllWU1NTXNKoeZobWGMQZDmBl5zIwh8Xgc/f39ICJIKcHM4BxjzH6l1H8dO3bs7++44440PoRFixYhEomAiBCLxXCWSAAaRUKiQOLxOKZOnfoPoVDoJuQYY2CMwRBmBhFhiNYaGzZswIkTJyClhFKKiahDKbVscHDwb5577rlvXnTRRavnzJmTxofAzPD5fKivr8dZxigiCgVy4sSJ0dOmTXsQOcwMrTWYGXlEBCICMyPP8zxs3rwZyWSSAWx1XffF/v7+lVu3bt1WVVWFhQsXIm/VqlX4MBobG5F31VVX4RwgAIwiQSiAlpYWXHfddX87atSofxJCwBgDYwyYGcwMIgIRgYhw9OhRtLW1YXBwMOnz+W46duzYf8+cOZMvu+wyfFTMDMrB/2KcGwSAUSQUCiAWi9GNN954FxHBGAOtNYYQEfI8z8Pvfvc77Nq1C57nIefJO++8sw1nSUtLC1pbW5HDOLcYRUShAB5++OHJruteYIzB+zEziAipVApvvPEGent74bougsFgdyKR+C7OghkzZuCTn/wkwuEwrDMpFMCECROuJCIQEbTWYGYM6e/vxyuvvAJmhuu6kFLCcZzvXXDBBf04CzZt2kSbNm1iFA4BYBQJgXNsy5Yt5LruxVprYmYYY8DMyGNmHDp0CK7rwu/3w3VdOI7Dvb29K2bNmoWzobGxkVFYjCKicI5Nnz6dE4nERM/zcOLECfT19WFgYAC9vb3o6+uD1hpKKRARjDHI6dm2bds7OEtisRgKjAAwioRCARw4cACu66KkpASjR48GMyOTySBPKYWTJ09i3759SKVS8Dxv19SpU1HEBACNIiFw7lFOenBwEIlEAplMBul0GsYYMDO01hg9ejQuueQSTJo0CaWlpZ+tqalZ+OSTTxKsc07iHJs4cSIFg8FPZzKZaz3PQ0VFBfKICMwMYwyUUnBdF5WVlaiqqlJCiBunTJkyrbGx8dWGhoaBtrY2FBFGEZE4x1atWoX58+eXKqXmaK3hui78fj/ymBlEhDzHcZDnOA4qKytRWlo6ddy4cXdMnTp18+zZs/c///zzsM4+iQK47rrrjo4ZM+YbKkdKiVAoBGZGHhGBmSGEgJQSQ1zXhd/vLwuFQl8dPXq0//LLL389FotpWGeVRAE8+OCD6crKymsymcykeDyOzs5OjBs3DkopMDOICFprKKVARGBmGGNgjIGUUvh8vpkNDQ03zp07t+222247vnz5clhnh0QBTJw4EaFQaN+2bdtuTKVSpYlEAjt27EBZWRkqKythjAEzI5vNwnVdEBGGGGMgpYTjOLWhUOiuUCjUM2fOnK3Lli2D9dFJFEBbWxuee+65rg0bNjxDRKVSykuNMaKrqwtHjx5FVVUVHMcBMyObzcJ1XQghQERgZnieB2aGUspXUlJySygUmvyFL3zh1ebm5nQ0GoX14UkUSDQaxerVqwfmz5//K631a8aYy4wxNclkEh0dHXBdF1VVVcjLZrNQSoGIMISZwcygHMdxpo8dO/a2np6eDbfcckv38uXLMVyYGZFIBESE1tZWFBuJAovFYpgxY0anEKLZcZyMlPKzzKwOHz6M7u5ujBo1Cn6/H9lsFlJKSCkxhJmhtYYQAlLKqlAoNLesrGygoqJiw2uvvcY4iyKRCFpbW2nRokVoa2vD7xEAGDnRaBTRaJRaW1vp/vvvx6ZNm1BMCMMoHo+jvb19qud530+n09dqraG1xsUXX4xLLrkEUkoEAgH4/X4wM5gZQ6SUcBwHRISBgYFX9u7de9eePXt6wuEwrA+OMAI89NBDor6+/t5sNvstY8wo5JSXl+OKK65ARUUF/H4/QqEQ3o+ZQURwXRdEBK31u0ePHp3LzGsaGhoY1gciMQK0t7fzPffcsymdTv9ESjnZGHNBOp2mvXv3whiDyspKeJ4H13VBRCAiMDPytNYgIgghSnK+QkRlM2bMaFu5cqWG9SdJjBCxWAyrV6/ubWho+OmYMWP2SCk/J6X0JxIJJBIJlJWVwfM8OI4DIQSGMDM8zwMRQUpJPp/vs5MmTbpx3rx5rXfddVdi2bJlYGZEo1FYZ5IYYeLxON97771b+/r6Vvj9/k8z88T+/n50dnaCmeH3++G6LqSUICIMMcYgT0oJKeW40tLSeUqpA0899dQ2IsK1116LAwcOwDqdxAgUi8WwZs2aE1dfffVzoVCozxgzE4A6evQoUqkUysrKIKWE4zjIIyLkMTO01iAiCCF8oVDoS/39/dW33377uscff9wDQLBOIzGCvfrqq/zwww+vTyQSa5VS1zJz1YkTJ3Do0CGUl5dDKQXXdfF+xhh4ngchBKSUJKX8jBDi5kwm8/0NGzbAOp3ECLd8+XJcdtllPVLK5UqpOmaelslkqLOzE47joKysDK7r4vdprdHX14eDBw+it7fXP3/+/G/BOoNEEWhra8OaNWsyn/jEJ16sr69PMPP1nuep7u5uDA4OYuzYsXBdF0O01kin0+jt7UUymYQQIt3U1PQtWGcQKCI/+tGPeOrUqUuMMbNc1+1RSmHPnj1Yu3YtkskktNZIp9PIZDLIIyIopSClxFlE+BiRKDLLly/HlVdeeXDMmDE/11rPNsaMyWazKC8vRzAYxBAigud5SKfTYOaBRCLxL9u3b0cBEIqIQBGKRqN48803DxhjXpZSoqSkBGPGjIEQAnnMDGYGM+MUvvvuu1EgjCIiUKRuuOEGBINB5ff7MXHiRPj9fhhjwMzIY2YYY5AnhEBfXx+sMykUqWQyCZ/PJxzHQU1NDaSUMMYgj5khhIBSCkQEIoL1hykUqcrKSjiOo/x+P0KhEIgIRAQiwu/jnIqKClhnUihSo0aNAjNTWVkZfD4fhBAQQoCZkcfMMMYgTwjBfr8f1pkUitTkyZPR39/vl1JCKQUiAhEhzxiDPCLCKQTrDxIoUuPHj0cgEBCu60JKCSICM4OZQUQQQoCIwMzQWnMgEIB1JoUi5vf7iZmRx8zQWkMIASJCHhEhj3KSySSsMwkUMSEECSEghECeEAJ5WmsYY6C1BjODcvbt2wfrTAJFatmyZSCiSsdxIKWElBJ5zAwiQh4RgYiQ5/P5YJ1JoQitXr06ePnll/+goqJitjEGWmukUikMISLkMTOGnDx5EtaZFIrMW2+9VT958uSVgUDgM8iRUsIYg0QigWw2CykllFJwHAdSSiilIKWkvr4+WGdSKBLxeBxlZWV/0dDQ8LyUcgJymBme56GrqwuZTAZ5mUwGg4ODyGQy2LJlC6qrqzFhwgSxePFiAsCwTiNRBNavX081NTX31tXV/VQpVYVTtNY4ePAgMpkMhjAztNZ4/fXXcfz4cSQSCRw5cmSl4zgvbN++HdbpFEa4p59+2pk0adJ3qqqqvi6EQB4zI5vN4uDBg8hms2BmEBGYGcYYtLe3o7e3F1JKCCFeTCQS98ZiMYZ1BoURbO3atVVXXHHFT0pLS2czM5gZRIT+/n709PRgiBACxhgwMzZt2oREIgGlFIQQLySTyTmLFy9Ow/qDFEYgZsbOnTsvqqure9Hv909BDhGBmdHb24sjR45Aaw0pJYQQYGak02l0dHTg8OHDICIEAoE2IrrjscceS8P6oxRGmJaWFnR1dd3U0NDwrOM45TiFmXH8+HEcP34cQggIIUBEOHbsGLZt24Z33nkHSimUlJSAiNqz2exNjzzyyACs/5fCCPLoo4/SzJkzH6mqqvpHlcPMICIYY3Do0CH09fWBmcHM6OzsxNatW3H8+HHkERE8z0M2m33bcZybH3300SSsP0lhhFi6dKkbDoe/V1lZeQ8AQg4RIZvN4uDBg0in0+jv78f+/fuxa9cuJJNJGGPAzCAiuK6bcl23RSn1xGOPPfYurA9EYQRobW2tuPTSS38aDAb/EjnMjLzBwUF0d3fj8OHD2L17N/bv3488YwyICEIIFkLsdxznadd1f1BaWnps4cKFsD44hWG2ZcuW8ZMmTVoTDAYvYmYwM4wxOHnyJN566y1s3rwZyWQSxhgMEUKw4zjtAL49MDDwn+PGjcsuWLAA1p9PYZi0tLRg+vTpF9bX17/kOM5EZgYRQWuN9957Dy+99BJ27NgBIQSICFprCCEGHcdpCQQCS6urqzfMmzePiQgfEAFgWKchDANmxu7duy+rq6tb7fP5RjMzmBmZTAYnT57ECy+8gJ6eHhhjoLWG3+9/V2u91HXdH+zbt6/7mWeeYfz5CADDOg2hwNatW4fa2tqr6uvrf+k4zijkaK3heR46OzuxcuVKDAwMwBjDjuO8HQgElmitn7/gggtS4XAYHwEBYPxxBIBxnlEooKamJkycOPH6mpqaVVLKEDMjm80im83it7/9LdasWQMi0kKI1aWlpUtSqdQrkyZNMuFwGGeBAKDxxzHOQ4QCWbduHcaPH39tfX39r5RSQc/z4HkeBgcH8eKLL2Lnzp0JpdQz5eXlP+zv798RjUYZZ5cDIAvrNAoFwMzYs2fPtePHj/+llDKYzWaRF4/H+de//vUOY8y/+3y+5vHjx/ctWLAA5wjDOgPhHFu3bh0mTJhwfW1t7S+IqGRgYAB79+7Vmzdv/tU777yzNJFIvDxt2jS9YMECWIWncA7F43FUVVV9rrq6elUqlQru27fvva1btz7f1dX13VGjRu1cvHgxCkgB8GCdRuEcYWb09PT8leM4P9+wYcPezZs3L02lUj8pLS3tXbRoEYaBgXUGwjnAzNixY8f1hw4d+urLL7/cfOTIkfWf//zndTgcxnCJRCKIRCIoEALAKAIK58iOHTu2tba2zl+yZAnympubMZwikQgKiGFZlmVZlmVZlmVZlmVZlmVZlmVZlmVZlmVZlmVZlmVZhfI/nCK8qlu3bXMAAAAASUVORK5CYII="},
            Accent = {Name = "LogoAccent.png", Data = "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAYAAADDPmHLAAAUoElEQVR4Ae3BbYyd5ZnY8f913fdzzrx6jDGEQCBGJFUxEiiCIkgC2EqpwpeokWXTRSkfVgpFza7UrLYgtSpTo1AlVd62QQWVDzSrSJWcWol2kUiI0uCQYJIMCdDYDsEuHuOA33D8MnjmnOe+rqvnEVhCK6UVY/AZM8/vR6vVarVarVar1Wq1Wq1Wq9VqtVqtVqvVarVarVar1Wq1Wq1Wq9VqtVqtVqvVarXONYnWkhER3HjjjZPf+c53+pwlSmtJeOyxx0ZeffXVh84777zLOIuU1tA999xzH1q/fv1Tr7/++vqvfe1rOzmLMq2hiQhefvnlGy6++OL/eeDAgUt+//vff/Xee++NLVu2cLZkWkPx2muvceLEiX9x2WWX/bderzc5MzNDv9//+2uvvZazKdM66370ox+lbrf7n8fGxr4IyLPPPsv8/Pyx/fv3/5KzTDkHRQTvxAc/+EEBhCVg+/btH/jkJz/5/cnJyb8CZO/evbzyyiuUUn74mc98ZoGzTGidFVu3bmX9+vX/eGRk5Ic558tEBDNj27ZtvPbaa1RV9ee7d+9+dHp6mrMp03rPRQQnT57856Ojo/9dRKYiglIKhw4dotfrMWDHjh17Ynp6mrMt03pP/eAHP0hvvPHGPaOjo5uBioG6riml8PLLL1PXNQO/Xr9+/R8YgkzrPfPiiy+uXLNmzbdTSp9hoJRCr9ejsbCwwKlTp+j1eojID/bt28cwZFrvuu9+97usXbt2/Zo1ax5V1Q8zUNc1/X4fd6dx/PhxOp0O/X4/ROTvP/3pTzMMmda77sYbb7zrwgsv/C8ppW5E0O/3qeuaiEBVcXeOHDmCu2Nmc88999zzDIkyRJs3b+b95uKLL84rVqz4OtCt65pTp05R1zURgbvj7vT7fcyMRs55fvXq1TVDogzB1q1b+dCHPiTT09MsNRHBjh07/skDDzzQZREmJiZwdzEz6rrGzHB33B13p5RCRJBSIiIYMIZIGYINGzawf//+YIl5+OGHO0eOHJkupfzw8ccf77MIL774YvE3ERG4O+5ORBARNNwdESHnTEpJGSKlxf333y8vvfTSdZ/73Od+GRH/8fnnn5ennnoqWITLLrusSikpA+6OuxMRmBnujrujqlRVRSkFVRWGKHMOu+6660gp8Ytf/ILF+v73vz9+0003/fupqam/NrPqiSeeQFV927ZtAgTv0IUXXliAUFUaZoaqclpEUNc1EUFKiW63K2vWrGFYMuegrVu3smHDBmZmZlisRx55hHUDl1566SPdbvcj7s6OHTs4deoUEXHi9ddfZzH279+fAWHA3YkIzAwRISIQEVJKpJRolFL8wx/+MMOSOYdcd911MjMzExs2bGCxIoJt27ZNXXPNNf9pcnLyX6lqquuaY8eOcfjwYcyMTqcTLNLY2FgMEBFEBBFBIyKICFSViMDMKKXg7jI7O8uwKOeQmZmZ4Axs2bKFV1555bYbbrjhf69cufJfi0g6fvw4Bw8eZH5+nqqqqKoKEWGxTp48Ge4eA6gqDXfHzIgIGmbGwsICEUHOWe68806GJbOERQQiwpnaunUrF1100QVr16792tTU1OcAmZ+f5+TJk/T7fSKChrtTSiGlFCxSv9+XAcwMd8fdcXcaIoK7o6pUVYWI0Lj//vsZlswSJiKcqR07djA1NbVx9erVD1ZVdaGZceLECU6dOkVEcJqqYmZEBCklYZFWrVolgAzg7pgZZoaqIiKICBGBmRERpJTklltuYVgy72MRwZNPPvkX+/bt+5u5uTntdDpce+21lFKICEQEESEiaOScyTmTc2axTp486UCICCKCqtIQEUQEVcXMaKgqMTA7O8uwKGfB+Pi4MAQiwrp16x78+c9/fuurr756+JprrkFVMTPMjFIKZkZE4O6klFBVzCxYpImJCZU30YgIVBURoVFKISIQEdwdM2OYlLPgjTfeCIZERPjsZz/7v26++eb/MzU1hZnh7rg7ZoaZ4e5EBA13JyJYrFJKADGAu2Nm1HWNmWFmmBkNVaVRVZXeeeedDIuyDDz99NNccMEFaQBVJSIQERruTkQgIrg7IsKZuOiii0xEaEQEZoa7Y2a4OxFBXdf0ej3cHRuYnZ1lWJQlat26dbxbjh49Kp1OJ4kIDRGhoaqklMg5k1Ki3+9jZoiI7tmzhzMlIjQiAlVFRBARRIRGt9ul0+koQ6QsUU8++STvskpEiAgigoigISK4OxFBRNCoqkpYpJdeeilFBI2IICKICCICEUFEMDNUFXfHzOTb3/42w5JZBj7xiU8gIioimBmlFHLOuDtv1+l0GBsbY8CvuOIKFuPSSy8VQBmICESERkQQEUQE7k6v16PX65FSUoZIOUds3bqVxTp+/DgiomZGKYWIICKICMwMd8fMaLg77s5irVmzRt5Co5RCRNAwMyICEcHMUFUGfM2aNQyLco7YsGEDZyIiEgMpJRpmRkQQETRKKZRS6PV61HUdLJKIMCAMmBkRgbsjIjTMDHcnpURDBvbu3cuwZJaBK6+8kpRSTikhIjTcnYaqEhGICL1ej4gg58xi1XUtZhYiQkNVERHMDBHhtFIKEYGIJIZIOQddccUVwjuwa9cu3B0RoZRCKYWIoOHumBm9Xo+cMyMjI3Q6Hd2zZw+LsbCw4GYW7s5p7o67U0qhISKklGi4uzFEmXPQnj17gnfg8ssvJw1EBI2IwMwQERoRgapSVRURwejoaL7hhhv4UzZt2iQ333wzV199NTfddBOPPPIId911Vwxw6623iqoSEUQEEUFEEBGoKg0RQVWp6xpVleuvvz4YkswyMDc3x4BEBGaGmSEiiAgigohQ1zV1XRMR/PGPf4y6rv/R9u3bp84777wVY2NjU0C3qqqJTqczCYyXUlZ1u900Nzc3vmnTpvE77rijquu6+t73vvehqqpG+v0+pRTquqaqKlJKuDsRQURQ1zU5Z9w9fvnLXwoQDEFmCdi0aRNbtmzhTEQEIsKfIm9CRGi4OyklGnVd4+5UVYWZcckll1x61VVX7brgggtIKUlEoKrEAAOqKgOICG/n7oyOjqKqqCrujoggIogIqkpEYGY0IgJVZZgyS8DGjRvZsmULZ0JE+P8Q3qKquDulFESEiKCUwgUXXMDll1/OJZdcgqpKRGBmRASlFEopMoC7Y2ZEBGaGuyMilFKICMyMiKDX6yEiRATuTkQgIogI7o6qYmbOEClLwMaNG4kI3g0RwT909dVXIyJZRBARzAx3p2FmlFIQEcyMU6dOsWvXLl544QV27drFiy++yO7du5mdnWX//v3Mzs7y8ssvs2/fPl555RVee+01Dhw4wKFDhzhy5AiHDx/m6NGjnDhxAjMjpYSqEhG4Ow1VRVUppTAgDJGyRIgI7wYR4aqrruLtpqamMLN09OhRTp06xdullEgpkXOm0e/3iQhyzogIIoKIUErBzIgIVJWUEqrK26kqVVVRVRU5Z3LOiAinpZRomBlmxltkzZo1DIvyPrRjxw7+gdizZ8//OHjwIGZGQ1U5TVVpRAQiQkNEUFUigrqucXfcnYggIogI3B1VJeeMqiIiiAgpJVSVRkTg7jTcHXenERE0Op2O3HnnnQyL8j539913IyK89NJLfzU3N/d7VUVVeTsRQVUREUQEVUVVMTMigkZEEBFEBO6OuyMiNCKCiCAiUFVUFRGhERFEBO5ORBARNFJKiAjuHrOzswyL8j738MMP07j55psN+HVKiVIK7o6qcpqqIiI03J26rjEz3B0RQURolFIwMxoigplRSqGua/r9PidOnODAgQMcOHAAESEiOE1ESCmhqkQEZkYpxRmizDLx61//mlJKv9PpUEohpURKiZQS7o6ZcfLkSXbu3Em/36fX66GqNMyMuq7p9/uUUhAR6rpmYWGBuq5RVcyMXq9Hv9+n3+/zsY99jDvuuIOIQERwdxoRgbvj7ogIA7Jt2zaGJbNM/OY3vwnggJmxatUqcs64O2ZGRFDXNbt27eKFF15gbm6OnHOklHB3zAxVJedMVVWklKjrWlSVTqfDQJjZG1VVnRSRfq/Xu+RTn/pU7nQ69Ho9VJWGuyMiNFSViMDdgyHKLBPT09N8/vOf71100UVMTEwgIrg7jZQS7k6/3+e8885DRF7tdrv/ISLqnLNFRK2qxyNiLufcE5FaRF4XkX6v17MTJ070pqam5r/+9a/73XffLVNTUwcvvfTSC0SERr/fJ6WEqhIRuDvujoiQc1aGKLOMHDt2rAzQMDNUlZwzEUG322V0dJTR0VEGjoyPjz86PT0dvAPf+MY3GIgHH3wwdbtd5ufnqeuaRkSgqpgZpRTquqZRSvG9e/cyLMoy0ul0xN0xM9wdESEiyDlTVRWqiohQVZWySF/4whfSRz/60ZxSQlURERoiQkRwWkQQEaSUlCFSzlFbt27lnSqlxAAigoiQUiKlhIgQEaSUSCkxNjaWd+zYwWKMj4/r6tWrM28REVSViMDMiAhyzrg7pRQG4pZbbmFYMueoDRs28E6llFBVGqpKI6VESgkRIaVEVVWISLBIa9euTatXr+6qKqqKquLuRATujoigqogIqkpVVXl2dpZhUZaRTqdDRKCqiAiqiqoiIqSU6HQ6pJTodDr59ttvZzHOP/98HRkZSQy4O+6Ou2NmuDvuTkTg7jTMzPfu3cuwZJYRMxMGVBVVRVUxM1QVEaHf7+Pu+MChQ4dYjImJCe12u7g7pRQWFhZwd1SVnDMiQl3X1HVNSgl3D4ZIWUZUFVUl54yIYGaoKo2IwN1xd7rdbrrwwgtZjPn5eeUtZoa703B36rqmlIK7IyKYGf1+PxiizDKSUpKRkRFEBBFBVUkpoaqUUuh0OoyMjODuxiLNz89rRBARRATuTkqJRkRQSqFhZrxFGCJlGUkpISKoKiklUkpEBBFBSolut0vOmZSScAYigoggIogISimUUmiklHB3FhYWcHfMzBmizDLi7uLuVFVFzhl3R0QQERoRQUqJlJKwSDlnVJWIwN0xM0SElBLuTkSQc6aqKhpmxjApy4iI0Ol0iAgigpQSIoKI0KjrGlUlBg4dOsRimJkyEBFEBKqKiHBaRFBKwd0REdLA2rVrgyHJLCPz8/Ph7qSUEBFEhIggIhARcs7Udc2AP/XUUyxWRBARpJRoRAQRQUqJhrtjZtR1jar67t27BQiGQDmHbN26lTNRVZXknBERVBURQVVpuDu9Xo+UEiMjI+n2229nMeq6VhFBRHB3GiklVBUzIyJo5JxJKTGga9euDYZEOYds2LCBMzE+Pq45Z0SEhrsTEZRSaHS7XdwdMwvOgIggIogIDTPD3TmtlEJd10QEEVF27twpDImyDGzevDlv3ryZnPOKlBLuTkQQEUQEqkrD3UkpISIslrsnEaFhZpgZ7k4pBTPD3VFVTlPV8fvuuy8YEmUZuPXWW8vMzEwqpfzTbrdLSomGiCAiiAgigogQEbh77Nixg8VQVdydiKDh7pgZEUFEUErBzMg5k1IipcQwKUtURBARvBs+/vGPk1L6nKpeWVUVb6eqNESEfr+PqiIi8dvf/pbFMDPhLWaGu+PulFKICBoRQcPdKaUsPPjggwxLZokSEc7URz7yEXbv3k1jxYoVq92dUgqnqSqNiKCUgqrSyDnL7bffzpYtW3inVDVFBBFBw92JCBpmRs4ZM6Pf7yMimJkzRMr72O7duzlNRGhEBBHB26kqZkZEkHNGVVmseBPujpkREUQEKSUadV3j7ogIqsqAMETKMjEyMoKqoqqICCLCae5OSomcMw1VFRZJVRMDIoKqIiKoKiJCRGBmNLrdLqqKiKSjR48KQ6K8j1x33XX8KePj40xOThIRmBnuTsPdMTPMjIig0+kwOjqqLFJKSd0dM0NVUVUiglIKjaqqaEQEDRFRhkh5n4gIZmZm+FNyznQ6HXLOiAgRQSmFUgqqyuHDh/nd737H7OwsR48effWxxx5jkYS3RATuzmmqiojwhz/8gZmZGXbu3Mnu3bv/9pZbbgmGJPM+ISL8v0xOTjI1NUXOGXdHVRER3J19+/bxs5/9DDNjZGTkuYWFhY2PPvposAgpJVFVGiKCqmJmiAiNgwcPMjMzQ0TQ6/UeAb64bt06hkU5R9122228Ex/4wAdkxYoVqCruTkRQSuHkyZPMzMzg7nS73Z+tWLHinz3wwAOHWCR5E42UEqqKqhIRHDx4kGeffZacMxMTE3+3atWqv/zqV79aGCLlHLFp0ybe7vHHH+edGB8fZ2JigtHRURpmxvHjx/nxj3/M/Pw8k5OTP5yamvr0fffdd5gzkHNOdV3j7pgZEUHOmV6vx/bt25mfn2dsbOyx0dHRTZs3b+4xZJlzxJYtWzgT559/PlVVoaqYGb1ej5/+9KecOnWK0dHRv52amrrr3nvv7XGGVBVVJSIopVDXNfPz8zzzzDM0ut3u33W73U3T09M9loDMMrFy5UqJCLrdLm+88QZPPPEEc3NzrFy58m/c/a/vvffewrtA34SIkHOm1+vxk5/8hPn5eVatWvW9VatW/dk999zTY4lQlomxsTGdmJgQBrZt28bCwoKNjY19cc2aNf/my1/+cuFdoqo0VJW5uTmefvppSil0Op2Hc86b7rnnnh5LiLJMjI2Nxfj4OLt27eLIkSOnqqr6s8nJyW/eddddvMuEgZQSTz75JP1+nxUrVvxXM/uLL33pS4UlRlkGNm/eLO4+WkqJZ5555rVut3vbDTfc8N3p6WnebSMjIwrErl27OHjwoHc6nS8fO3bsLx966CFjCVKG4MYbbxTOorVr18aKFSv627dvf35ycnLdypUrf7px40beC1VVaVVV/OpXv/Kqqv7twsLCv3vooYecJUoZgu3btwdn0caNGzl69OgzO3fu/NQDDzzw++npad4r/X4/nn/++fmDBw/++fXXX//1b37zm8ESpryHrrnmGr71rW+xFFx55ZU/+cpXvnKU99j8/Hxvfn7+X05MTHx748aNtJaZzZs3ExG0Wq1Wq9VqtVqtVqvVarVarVar1Wq1Wq1Wq9VqtVqtVqvVarVaZ83/BQ6Rb9Ih2h8eAAAAAElFTkSuQmCC"},
        },
        Debug = false,
        Mobile = Mobile,

        ConfigFlags = {},
        PremiumFlags = {},
        FlagCount = 0;
        Connections = {},
        Threads = {},

        Notifications = {},
        NotificationWidth = 260,
        NotificationOrigin = "Top Left",
        NotificationOrigins = {"Top Left", "Top Center", "Top Right", "Bottom Left", "Bottom Center", "Bottom Right"},

        Keybinds = {},
        Spectators = {},
        Marquees = {},
        MarqueeDelta = 0,
        AnimatedColorpickers = {},
        ColorpickerDelta = 0,
        LiveThemes = {},
        FontListeners = {},
        LoadedFaces = {},
        FontSizes = {["Tahoma"] = 12, ["Minecraftia"] = 10, ["ProggyClean"] = 12, ["Silkscreen"] = 9, ["04B 30"] = 11, ["Kiwi Soda"] = 12, ["Malam Poek"] = 12, ["Starborn"] = 12},
        RichLabels = setmetatable({}, {__mode = "k"}),

        EasingStyle = Enum.EasingStyle.Exponential,
        TweeningSpeed = 0.4,
        Listeners = {},
        EasingStyleNames = {"Linear", "Cubic", "Quad", "Quart", "Quint", "Sine", "Exponential", "Back", "Bounce", "Elastic", "Circular"},

        WatermarkRate = 2,
        OptimisedDragging = true,
        OptimisedResizing = true,
        LoadedLuas = {},
        CustomCursor = true,
        Premium = false,
        Paid = false,
        PremiumText = "Go to <accent>https://solixhub.com/free</accent> to buy a key for just $1.99 to get access to this feature.",
        PaidText = "Go to <accent>https://solixhub.com/free</accent> to buy a key for just $1.99 to get access to this feature.",

        Dragging = false;
        Drags = {};
        DragSnapThreshold = 10;
        DragSnapTargets = {};
        DefaultMenuLayouts = {};
        Bin = {};
        Configs = {},
        FillPool = {},
        Previews = {},
        Elements = {},
        TextObjects = setmetatable({}, {__mode = "k"}),
        FontExempt = setmetatable({}, {__mode = "k"}),
        FontCache = {},
        TextSizes = setmetatable({}, {__mode = "k"}),
        FontSizeOffset = 0,
        PreviewDelta = 0,

        ThemeRefreshHandlers = {},
    };

    Library.__index = Library;
    -- Keep this marker in sync with solixrivals CDN gate (solix_ui_build_20).
    Library.SolixUiBuild = "solix_ui_build_20"
    Library._solix_ui_build = "solix_ui_build_20"
    getgenv().Library = Library

    for _, Path in Library.Folders do
        makefolder(Library.Directory .. Path)
    end

    if not isfile(Library.Directory .. "/Autoload.txt") then
        writefile(Library.Directory .. "/Autoload.txt", "")
    end

    if not isfile(Library.Directory .. "/ThemeAutoload.txt") then
        writefile(Library.Directory .. "/ThemeAutoload.txt", "")
    end

    local FlagsCache = {}

    Flags = setmetatable({}, {
        __index = function(_,Key)
            return {
                Get = function()
                    return FlagsCache[Key]
                end,

                Set = function(_, Value)
                    local Old = FlagsCache[Key]

                    if Old ~= Value then
                        FlagsCache[Key] = Value

                        if Library.Listeners[Key] then
                            for _,Function in Library.Listeners[Key] do
                                Function(Value)
                            end
                        end
                    end
                end,

                OnChanged = function(_,Function)
                    Library.Listeners[Key] = Library.Listeners[Key] or {}
                    table.insert(Library.Listeners[Key], Function)
                end
            }
        end,

        __newindex = function(self, Key, Value)
            local Old = FlagsCache[Key]

            if Old ~= Value then
                FlagsCache[Key] = Value

                if Library.Listeners[Key] then
                    for _,Function in Library.Listeners[Key] do
                        Function(Value)
                    end
                end
            end
        end
    })

    PremiumFlags = Library.PremiumFlags

    local ConfigFlags = Library.ConfigFlags

    local Themes = {
        Preset = {
            ["Background"] = Color3.fromRGB(14, 13, 14),
            ["SectionBackground"] = Color3.fromRGB(22, 20, 24),
            ["OtherBackgrounds"] = Color3.fromRGB(36, 32, 39),
            ["LowContrast"] = Color3.fromRGB(33, 29, 36),
            ["Outline"] = Color3.fromRGB(41, 37, 45),
            ["HighContrast"] = Color3.fromRGB(78, 72, 84),

            ["Inactive"] = Color3.fromRGB(118, 116, 122),
            ["Unselected"] = Color3.fromRGB(165, 164, 165),
            ["Placeholder"] = Color3.fromRGB(185, 185, 185),
            ["TextColor"] = Color3.fromRGB(255, 255, 255),

            ["Accent"] = Color3.fromRGB(209, 37, 109),

            ["Warning"] = Color3.fromRGB(255, 196, 64),
            ["Danger"] = Color3.fromRGB(255, 72, 72),
        },
        Order = {"Accent", "Background", "SectionBackground", "OtherBackgrounds", "LowContrast", "Outline", "HighContrast", "Inactive", "Unselected", "Placeholder", "TextColor", "Warning", "Danger"},
        Utility = {},
    }

    local Preset = Themes.Preset

    do
        for Theme in Preset do
            Themes.Utility[Theme] = {}
        end

        Library.ColorsEqual = function(self, A, B)
            if not A or not B then
                return false
            end

            local Ar, Ag, Ab = self:Color3ToRGB(A)
            local Br, Bg, Bb = self:Color3ToRGB(B)

            return Ar == Br and Ag == Bg and Ab == Bb
        end

        Library.Themify = function(self, Theme, Property)
            local Utility = Themes.Utility[Theme]

            if not (Utility and self.Instance) then
                return self
            end

            Utility[Property] = Utility[Property] or {}

            if not table.find(Utility[Property], self.Instance) then
                table.insert(Utility[Property], self.Instance)
            end

            return self
        end

        Library.RegisterThemeRefresh = function(self, Handler)
            table.insert(self.ThemeRefreshHandlers, Handler)
        end

        Library.RefreshChangingTheme = function(self)
            for _, Handler in self.ThemeRefreshHandlers do
                Handler()
            end
        end
    end

    do
        do
            Library.Color3ToRGB = function(self, Color)
                local r = math.round(Color.R * 255)
                local g = math.round(Color.G * 255)
                local b = math.round(Color.B * 255)
                return r, g, b
            end

            Library.ConvertEnum = function(self, enum)
                if typeof(enum) == "EnumItem" then
                    return enum
                end

                local TypeName, ItemName = string.match(tostring(enum), "([%w_]+)%.([%w_]+)$")

                if not TypeName then
                    return nil
                end

                for _, EnumType in Enum:GetEnums() do
                    if tostring(EnumType) ~= TypeName then
                        continue
                    end

                    for _, Item in EnumType:GetEnumItems() do
                        if Item.Name == ItemName then
                            return Item
                        end
                    end
                end

                return nil
            end

            Library.Round = function(self, num, float)
                num = tonumber(num)
                float = tonumber(float)

                if num == nil or num ~= num then
                    return 0
                end

                if float == nil or float ~= float or float == 0 then
                    float = 1
                end

                local Multiplier = 1 / float
                local Rounded = math.floor(num * Multiplier + 0.5) / Multiplier

                if Rounded ~= Rounded then
                    return num
                end

                return Rounded
            end

            Library.Lerp = function(self, Start, Finish, Alpha)
                return Start + (Finish - Start) * Alpha
            end

            Library.GetMousePosition = function(self)
                local Location = Services.UserInputService:GetMouseLocation()

                return Vec(Location.X, Location.Y - GuiInset)
            end

            Library.Rich = function(self, Text)
                Text = tostring(Text or "")

                for Tag, Key in {accent = "Accent", text = "TextColor", dim = "Unselected", warning = "Warning", danger = "Danger"} do
                    Text = string.gsub(Text, "<" .. Tag .. ">(.-)</" .. Tag .. ">", function(Inner)
                        return string.format('<font color="#%s">%s</font>', Preset[Key]:ToHex(), Inner)
                    end)
                end

                return Text
            end

            Library.SetRich = function(self, Label, Text)
                local Instance = Label.Instance or Label

                Library.RichLabels[Instance] = Text
                Instance.Text = Library:Rich(Text)
            end

            Library.ColorToRgbString = function(self, Color, Alpha)
                local r, g, b = self:Color3ToRGB(Color)

                if Alpha then
                    return string.format("%d, %d, %d, %s", r, g, b, tostring(math.round(Alpha * 100) / 100))
                end

                return string.format("%d, %d, %d", r, g, b)
            end

            Library.ColorFromString = function(self, Text)
                local Hex = string.gsub(string.gsub(Text, "%s", ""), "^#", "")

                if (#Hex == 6 or #Hex == 8) and not string.find(Hex, "%X") then
                    return Color3.fromHex(string.sub(Hex, 1, 6)), #Hex == 8 and tonumber(string.sub(Hex, 7, 8), 16) / 255 or nil
                end

                local Values = {}

                for Number in string.gmatch(Text, "[%d%.]+") do
                    Values[#Values + 1] = tonumber(Number) or 0
                end

                if #Values < 3 or #Values > 4 then
                    return nil
                end

                return Color3.fromRGB(math.clamp(Values[1], 0, 255), math.clamp(Values[2], 0, 255), math.clamp(Values[3], 0, 255)), Values[4] and math.clamp(Values[4], 0, 1)
            end

            Library.SplitText = function(self, Text)
                local Characters = {}

                for _, Code in utf8.codes(Text) do
                    Characters[#Characters + 1] = utf8.char(Code)
                end

                return Characters
            end
        end

        do
            Library.Create = function(self, Class, Options)
                Options = Options or {}

                local Info = setmetatable({Instance = Instance.new(Class)}, Library)
                local Object = Info.Instance

                for Property, Value in Options do
                    if Property ~= "Parent" and Property ~= "Localize" then
                        Object[Property] = Value
                    end
                end

                if Object:IsA("GuiObject") then
                    if not Options.BackgroundColor3 then
                        Object.BackgroundColor3 = White
                    end

                    if not Options.BorderSizePixel then
                        Object.BorderSizePixel = 0
                    end
                end

                if Object:IsA("GuiButton") then
                    Object.AutoButtonColor = false
                end

                if Class == "TextButton" and not Options.Text then
                    Object.Text = ""
                end

                if Class == "ScrollingFrame" and not Options.ScrollBarImageColor3 then
                    Object.ScrollBarImageColor3 = Preset.Accent
                    Info:Themify("Accent", "ScrollBarImageColor3")
                end

                if Class == "TextLabel" or Class == "TextBox" or Class == "TextButton" then
                    if Options.RichText == nil then
                        Object.RichText = true
                    end

                    local Face = Options.FontFace or Fonts.SemiBold

                    if Face == Fonts.SemiBold or Face == Fonts.Medium then
                        Library.TextObjects[Object] = Face == Fonts.Medium and "Medium" or "SemiBold"
                        Face = Library.MenuFonts and Library.MenuFonts[Library.TextObjects[Object]] or Face
                    end

                    Object.FontFace = Face

                    Library.TextSizes[Object] = Options.TextSize or 15
                    Object.TextSize = Library.TextSizes[Object] + Library.FontSizeOffset

                    if not Options.TextColor3 then
                        Object.TextColor3 = Preset.TextColor
                        Info:Themify("TextColor", "TextColor3")
                    end

                    if Options.Localize ~= false then
                        Library:Localize(Object)
                    end
                end

                if Class == "ScreenGui" then
                    Object.ResetOnSpawn = false
                end

                Object.Name = "\0"

                if Options.Parent then
                    Object.Parent = Options.Parent
                end

                table.insert(self.Bin, Object)

                return Info
            end

            local function make_entry(zh, ko, es, ru)
                return {zh = zh, ko = ko, es = es, ru = ru}
            end

            local Localization = {
                Locale = "en",
                ForcedLocale = nil,
                SupportedLocales = {"en", "zh", "ko", "es", "ru"},
                Registry = setmetatable({}, {__mode = "k"}),
                CustomStrings = {zh = {}, ko = {}, es = {}, ru = {}},
                BuiltInStrings = {
                    ["Unload"] = make_entry("卸载", "언로드", "Descargar", "Выгрузить"),
                    ["Reset Positions"] = make_entry("重置位置", "위치 초기화", "Restablecer posiciones", "Сбросить позиции"),
                    ["Menu Setting"] = make_entry("菜单设置", "메뉴 설정", "Ajustes del menú", "Настройки меню"),
                    ["Menu Keybind"] = make_entry("菜单快捷键", "메뉴 키", "Tecla del menú", "Клавиша меню"),
                    ["Background Transparency"] = make_entry("背景透明度", "배경 투명도", "Transparencia del fondo", "Прозрачность фона"),
                    ["Show Watermark"] = make_entry("显示水印", "워터마크 표시", "Mostrar marca de agua", "Показать водяной знак"),
                    ["Show Keybind List"] = make_entry("显示按键列表", "키바인드 목록", "Mostrar lista de atajos", "Показать список клавиш"),
                    ["Show Menu Button"] = make_entry("显示菜单按钮", "메뉴 버튼 표시", "Mostrar botón del menú", "Показать кнопку меню"),
                    ["Background Darken"] = make_entry("背景变暗", "배경 어둡게", "Oscurecer fondo", "Затемнение фона"),
                    ["Background Effect"] = make_entry("背景效果", "배경 효과", "Efecto de fondo", "Эффект фона"),
                    ["Safe Mode"] = make_entry("安全模式", "안전 모드", "Modo seguro", "Безопасный режим"),
                    ["Auto Save Config"] = make_entry("自动保存配置", "자동 저장", "Guardar config auto", "Автосохранение"),
                    ["Language"] = make_entry("语言", "언어", "Idioma", "Язык"),
                    ["Themes"] = make_entry("主题", "테마", "Temas", "Темы"),
                    ["Configurations"] = make_entry("配置", "구성", "Configuraciones", "Конфигурации"),
                    ["Configs"] = make_entry("配置", "구성", "Configs", "Конфиги"),
                    ["Menu"] = make_entry("菜单", "메뉴", "Menú", "Меню"),
                    ["General"] = make_entry("常规", "일반", "General", "Общее"),
                    ["Appearance"] = make_entry("外观", "외관", "Apariencia", "Внешний вид"),
                    ["Colors"] = make_entry("颜色", "색상", "Colores", "Цвета"),
                    ["Manage"] = make_entry("管理", "관리", "Gestionar", "Управление"),
                    ["Settings"] = make_entry("设置", "설정", "Ajustes", "Настройки"),
                    ["None"] = make_entry("无", "없음", "Ninguno", "Нет"),
                    ["Snow"] = make_entry("雪", "눈", "Nieve", "Снег"),
                    ["Rain"] = make_entry("雨", "비", "Lluvia", "Дождь"),
                    ["Servers"] = make_entry("服务器", "서버", "Servidores", "Серверы"),
                    ["Fonts"] = make_entry("字体", "글꼴", "Fuentes", "Шрифты"),
                    ["Premium"] = make_entry("高级", "프리미엄", "Premium", "Премиум"),
                    ["Auto"] = make_entry("自动", "자동", "Automático", "Авто"),
                    ["English"] = make_entry("英语", "영어", "Inglés", "Английский"),
                    ["Chinese"] = make_entry("中文", "중국어", "Chino", "Китайский"),
                    ["Korean"] = make_entry("韩语", "한국어", "Coreano", "Корейский"),
                    ["Spanish"] = make_entry("西班牙语", "스페인어", "Español", "Испанский"),
                    ["Russian"] = make_entry("俄语", "러시아어", "Ruso", "Русский"),
                    ["Search.."] = make_entry("搜索..", "검색..", "Buscar..", "Поиск.."),
                    ["Are you sure?"] = make_entry("确定吗？", "확실합니까?", "¿Estás seguro?", "Вы уверены?"),
                    ["Yes"] = make_entry("是", "예", "Sí", "Да"),
                    ["No"] = make_entry("否", "아니오", "No", "Нет"),
                },
            }

            Library.Localization = Localization
            Library.LanguagePreset = "Auto"
            Library.LanguageNames = {"Auto", "English", "Chinese", "Korean", "Spanish", "Russian"}
            Library.LanguageToCode = {Auto = "Auto", English = "en", Chinese = "zh", Korean = "ko", Spanish = "es", Russian = "ru"}

            Library.NormalizeLocaleId = function(self, Locale)
                if type(Locale) ~= "string" then
                    return "en"
                end

                Locale = string.lower(Locale)

                for _, Code in {"zh", "ko", "es", "ru"} do
                    if string.find(Locale, Code, 1, true) then
                        return Code
                    end
                end

                return "en"
            end

            Library.GetLanguage = function(self)
                return Localization.ForcedLocale or Localization.Locale
            end

            Library.ShouldTranslate = function(self, Text)
                if type(Text) ~= "string" or Text == "" or Text == "..." or #Text == 1 then
                    return false
                end

                if string.find(Text, "rbxassetid:", 1, true) or string.find(Text, "<font", 1, true) or string.find(Text, "<Font", 1, true) then
                    return false
                end

                return not string.match(Text, "^%b[]$") and not string.match(Text, "^[%d%.%-%+%%%s:/]+$")
            end

            Library.LookupTranslation = function(self, Text)
                local Locale = Library:GetLanguage()

                if type(Text) ~= "string" or Locale == "en" then
                    return Text
                end

                local Custom = Localization.CustomStrings[Locale]

                if Custom and Custom[Text] then
                    return Custom[Text]
                end

                local Entry = Localization.BuiltInStrings[Text]

                return Entry and Entry[Locale] or nil
            end

            Library.Translate = function(self, Text)
                if self ~= Library then
                    Text = self
                end

                if type(Text) ~= "string" or Text == "" or Library:GetLanguage() == "en" then
                    return Text
                end

                if #Text > 10 and string.sub(Text, -10) == " (Premium)" then
                    return (Library:LookupTranslation(string.sub(Text, 1, -11)) or string.sub(Text, 1, -11)) .. " (" .. (Library:LookupTranslation("Premium") or "Premium") .. ")"
                end

                return Library:LookupTranslation(Text) or Text
            end

            Library.TranslateText = function(self, Text)
                return Library:ShouldTranslate(Text) and Library:Translate(Text) or Text
            end

            Library.Localize = function(self, Object)
                local Property = Object:IsA("TextBox") and "PlaceholderText" or "Text"
                local Entry = {Property = Property}
                local SetIdent = (type(setthreadidentity) == "function" and setthreadidentity)
                    or (type(setidentity) == "function" and setidentity)
                    or (type(setthreadcontext) == "function" and setthreadcontext)
                local GetIdent = (type(getthreadidentity) == "function" and getthreadidentity)
                    or (type(getidentity) == "function" and getidentity)
                    or (type(getthreadcontext) == "function" and getthreadcontext)

                local Apply = function()
                    -- PropertyChangedSignal runs at identity 2; HiddenUI Instance access needs Plugin (≥3/8).
                    local OldIdent = type(GetIdent) == "function" and GetIdent() or 2
                    if type(SetIdent) == "function" then
                        pcall(SetIdent, 8)
                    end

                    local Ok, Err = pcall(function()
                        local Text = Object[Property]

                        if Text == Entry.Shown then
                            return
                        end

                        Entry.Source = Text
                        Entry.Shown = Library:TranslateText(Text)

                        if Entry.Shown ~= Text then
                            Object[Property] = Entry.Shown
                        end
                    end)

                    if type(SetIdent) == "function" then
                        pcall(SetIdent, OldIdent)
                    end

                    if Ok ~= true and type(Err) == "string" and string.find(Err, "lacking capability", 1, true) == nil then
                        warn(Err)
                    end
                end

                Object.AutoLocalize = false
                Localization.Registry[Object] = Entry

                Apply()
                Object:GetPropertyChangedSignal(Property):Connect(Apply)
            end

            Library.RefreshTranslations = function(self)
                local SetIdent = (type(setthreadidentity) == "function" and setthreadidentity)
                    or (type(setidentity) == "function" and setidentity)
                    or (type(setthreadcontext) == "function" and setthreadcontext)
                local GetIdent = (type(getthreadidentity) == "function" and getthreadidentity)
                    or (type(getidentity) == "function" and getidentity)
                    or (type(getthreadcontext) == "function" and getthreadcontext)
                local OldIdent = type(GetIdent) == "function" and GetIdent() or 2
                if type(SetIdent) == "function" then
                    pcall(SetIdent, 8)
                end

                for Object, Entry in Localization.Registry do
                    local Ok = pcall(function()
                        local Text = Object[Entry.Property]

                        if Text ~= Entry.Shown then
                            Entry.Source = Text
                        end

                        if Entry.Source ~= nil then
                            Entry.Shown = Library:TranslateText(Entry.Source)
                            Object[Entry.Property] = Entry.Shown
                        end
                    end)
                end

                if type(SetIdent) == "function" then
                    pcall(SetIdent, OldIdent)
                end
            end

            Library.SetLanguage = function(self, Code)
                if self ~= Library then
                    Code = self
                end

                Localization.ForcedLocale = (Code ~= nil and Code ~= "Auto") and Library:NormalizeLocaleId(Code) or nil
                Library:RefreshTranslations()
            end

            Library.ApplyLanguagePreset = function(self, Preset)
                Preset = Library.LanguageToCode[Preset] and Preset or "Auto"
                Library.LanguagePreset = Preset

                writefile(Library.Directory .. "/Language.txt", Preset)
                Library:SetLanguage(Library.LanguageToCode[Preset])
            end

            Library.AddStrings = function(self, Locale, Strings)
                if type(Locale) ~= "string" or type(Strings) ~= "table" then
                    return
                end

                Locale = Library:NormalizeLocaleId(Locale)
                Localization.CustomStrings[Locale] = Localization.CustomStrings[Locale] or {}

                for Key, Value in Strings do
                    if type(Key) == "string" and type(Value) == "string" then
                        Localization.CustomStrings[Locale][Key] = Value
                    end
                end
            end

            Library.LoadTable = function(self, Data)
                if type(Data) ~= "table" then
                    return false
                end

                for Locale, Strings in Data do
                    Library:AddStrings(Locale, Strings)
                end

                Library:RefreshTranslations()

                return true
            end

            Library.LoadTranslations = function(self, Url)
                local Ok, Data = pcall(function()
                    return Services.HttpService:JSONDecode(game:HttpGet(Url))
                end)

                return Ok and Library:LoadTable(Data) or false
            end

            Library.ClearCustomStrings = function(self)
                Localization.CustomStrings = {zh = {}, ko = {}, es = {}, ru = {}}
                Library:RefreshTranslations()
            end

            do
                local Ok, Locale = pcall(function()
                    return Services.LocalizationService.RobloxLocaleId
                end)

                if Ok then
                    Localization.Locale = Library:NormalizeLocaleId(Locale)
                end

                local Path = Library.Directory .. "/Language.txt"
                local Saved = isfile(Path) and string.match(readfile(Path), "^%s*(.-)%s*$") or "Auto"

                Library.LanguagePreset = Library.LanguageToCode[Saved] and Saved or "Auto"
                Localization.ForcedLocale = Library.LanguagePreset ~= "Auto" and Library.LanguageToCode[Library.LanguagePreset] or nil
            end

            Library.DecodeBase64 = function(self, Data)
                local Alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
                local Values = {}
                local Bytes = {}
                local Bits, Count = 0, 0

                for Index = 1, 64 do
                    Values[string.byte(Alphabet, Index)] = Index - 1
                end

                for Index = 1, #Data do
                    local Value = Values[string.byte(Data, Index)]

                    if Value then
                        Bits = Bits * 64 + Value
                        Count += 6

                        if Count >= 8 then
                            Count -= 8
                            Bytes[#Bytes + 1] = string.char(math.floor(Bits / 2 ^ Count) % 256)
                            Bits %= 2 ^ Count
                        end
                    end
                end

                return table.concat(Bytes)
            end

            Library.GetLogoLayers = function(self)
                local Layers = Library.LogoLayers

                if Layers.Base and Layers.Accent then
                    return Layers
                end

                if not getcustomasset then
                    return nil
                end

                local Ok = pcall(function()
                    for Key, File in Library.LogoFiles do
                        local Path = Library.Directory .. "/Assets/" .. File.Name
                        local Data = Library:DecodeBase64(File.Data)

                        if not isfile(Path) or readfile(Path) ~= Data then
                            writefile(Path, Data)
                        end

                        Layers[Key] = getcustomasset(Path)
                    end
                end)

                if not (Ok and Layers.Base and Layers.Accent) then
                    Layers.Base, Layers.Accent = nil, nil

                    return nil
                end

                return Layers
            end

            Library.ApplyLogo = function(self, Image)
                local Layers = Image == Library.Logo and Library:GetLogoLayers()

                if not Layers then
                    return self
                end

                self.Instance.Image = Layers.Base
                Library:Create("ImageLabel", {Parent = self.Instance; Image = Layers.Accent; ImageColor3 = Preset.Accent; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0)}):Themify("Accent", "ImageColor3")

                return self
            end

            Library.Box = function(self, Data)
                Data = Data or {}

                local Parent = self.Instance
                local Items = {}

                Items.UICorner = Library:Create("UICorner", {Parent = Parent; CornerRadius = UDim.new(0, Data.Corner or 4)})

                if Data.Gradient ~= false then
                    Items.UIGradient = Library:Create("UIGradient", {Parent = Parent; Rotation = Data.Rotation or 90; Color = Data.Gradient or Gradients.Element})
                end

                if Data.Shadow ~= false then
                    Items.UIShadow = Library:Create("UIShadow", {Parent = Parent; BlurRadius = UDim.new(0, Data.Blur or 20); Transparency = Data.Shadow or 0.86})
                end

                if Data.Stroke ~= false then
                    Items.Stroke = Library:Create("UIStroke", {Parent = Parent; ApplyStrokeMode = Enum.ApplyStrokeMode.Border; BorderOffset = UDim.new(0, -1); Color = Preset.Outline; Transparency = Data.Stroke or 0.5}):Themify("Outline", "Color")
                end

                if Data.Inline ~= false and Data.Stroke ~= false then
                    Items.Inline = Library:Create("UIStroke", {Parent = Parent; ApplyStrokeMode = Enum.ApplyStrokeMode.Border; BorderOffset = UDim.new(0, -2); Color = Preset.Outline; Transparency = 0.88}):Themify("Outline", "Color")
                end

                return Items
            end

            Library.Panel = function(self, Data)
                Data = Data or {}

                local Parent = self.Instance
                local Items = {}

                Items.UICorner = Library:Create("UICorner", {Parent = Parent; CornerRadius = UDim.new(0, Data.Corner or 6)})
                Items.UIGradient = Library:Create("UIGradient", {Parent = Parent; Rotation = 90; Color = Gradients.Panel})
                Items.UIStroke = Library:Create("UIStroke", {Parent = Parent; ApplyStrokeMode = Data.Border and Enum.ApplyStrokeMode.Border or Enum.ApplyStrokeMode.Contextual; Color = Preset.Outline; Transparency = 0.5}):Themify("Outline", "Color")
                Items.UIShadow = Library:Create("UIShadow", {Parent = Parent; BlurRadius = UDim.new(0, 20); Transparency = 0.82})

                return Items
            end

            Library.SearchBox = function(self, Data)
                local Items = {}

                Items.Search = Library:Create("Frame", {Parent = self.Instance; LayoutOrder = Data.LayoutOrder or 0; Size = Data.Size or Pos(1, 0, 0, 34); BackgroundColor3 = Preset[Data.Background or "SectionBackground"]}):Themify(Data.Background or "SectionBackground", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.Search.Instance; CornerRadius = UDim.new(0, 4)})
                Library:Create("UIListLayout", {Parent = Items.Search.Instance; Padding = UDim.new(0, 10); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Library:Create("UIPadding", {Parent = Items.Search.Instance; PaddingLeft = UDim.new(0, 11)})
                Items.IconHolder = Library:Create("Frame", {Parent = Items.Search.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(0, 14, 1, 0)})
                Items.Icon = Library:Create("ImageLabel", {Parent = Items.IconHolder.Instance; Image = Images.Search; ImageColor3 = Preset.Unselected; BackgroundTransparency = 1; AnchorPoint = Vec(0, 0.5); Position = Pos(0, 0, 0.5, 0); Size = Offset(14, 14)}):Themify("Unselected", "ImageColor3"):Themify("Accent", "ImageColor3")
                Items.Input = Library:Create("TextBox", {Parent = Items.Search.Instance; LayoutOrder = 2; ClearTextOnFocus = false; PlaceholderText = Data.Placeholder or "Search..."; PlaceholderColor3 = Preset.Placeholder; Text = ""; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; Size = Pos(0, 0, 1, 0); ClipsDescendants = true; RichText = false}):Themify("Placeholder", "PlaceholderColor3")
                Library:Create("UIFlexItem", {Parent = Items.Input.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Library:Create("UIPadding", {Parent = Items.Input.Instance; PaddingBottom = UDim.new(0, 2); PaddingRight = UDim.new(0, 10)})
                Library:Create("UIFlexItem", {Parent = Items.Search.Instance; FlexMode = Data.Fill and Enum.UIFlexMode.Fill or Enum.UIFlexMode.None})
                Library:Create("UIShadow", {Parent = Items.Search.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.82})
                Library:Create("UIStroke", {Parent = Items.Search.Instance; ApplyStrokeMode = Enum.ApplyStrokeMode.Border; BorderOffset = UDim.new(0, -1); Color = Preset.Outline; Transparency = 0.75}):Themify("Outline", "Color")
                Library:Create("UIGradient", {Parent = Items.Search.Instance; Rotation = 90; Color = Gradients.Button})

                local Focused = false

                local Update = function(Immediate)
                    Items.Icon:Apply({ImageColor3 = Focused and Preset.Accent or Preset.Unselected}, Immediate)
                end

                Items.Search:OnClick(function()
                    Items.Input.Instance:CaptureFocus()
                end)

                Library:Connect(Items.Input.Instance.Focused, function()
                    Focused = true
                    Update()
                end)

                Library:Connect(Items.Input.Instance.FocusLost, function()
                    Focused = false
                    Update()
                end)

                Library:RegisterThemeRefresh(function()
                    Update(true)
                end)

                if Data.Callback then
                    Items.Input:OnPropertyChange("Text", function()
                        Data.Callback(Items.Input.Instance.Text)
                    end)
                end

                return Items
            end

            Library.AccentBox = function(self)
                local Parent = self.Instance

                Library:Create("UICorner", {Parent = Parent; CornerRadius = UDim.new(0, 4)})
                Library:Create("UIShadow", {Parent = Parent; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                Library:Create("UIGradient", {Parent = Parent; Rotation = 90; Color = Gradients.Fill})
                self.Glow = Library:Create("UIShadow", {Parent = Parent; BlurRadius = UDim.new(0, 10); Color = Preset.Accent; Transparency = 0.85}):Themify("Accent", "Color")

                return self
            end

            Library.CenterContent = function(self, Content)
                local Update = function()
                    local Size = self.Instance.AbsoluteSize
                    local ContentSize = Content.Instance.AbsoluteSize

                    Content.Instance.Position = Offset(math.ceil((Size.X - ContentSize.X) / 2), math.ceil((Size.Y - ContentSize.Y) / 2))
                end

                self:OnPropertyChange("AbsoluteSize", Update)
                Content:OnPropertyChange("AbsoluteSize", Update)

                Update()

                return self
            end

            Library.CreateActionButton = function(self, Data)
                Data = Data or {}

                local Button = Library:Create("TextButton", {Parent = self.Instance; LayoutOrder = Data.LayoutOrder or 0; BackgroundColor3 = Data.Accent and Preset.Accent or Preset.OtherBackgrounds; Size = Data.Size or Pos(0, 0, 1, 0)}):Themify(Data.Accent and "Accent" or "OtherBackgrounds", "BackgroundColor3")

                if Data.Accent then
                    Button:AccentBox()
                else
                    Button.Box = Button:Box()
                end

                Button.Content = Library:Create("Frame", {Parent = Button.Instance; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY})
                Library:Create("UIListLayout", {Parent = Button.Content.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Library:Create("UIPadding", {Parent = Button.Content.Instance; PaddingRight = UDim.new(0, 1)})
                Button.Title = Library:Create("TextLabel", {Parent = Button.Content.Instance; LayoutOrder = 2; Text = Data.Text or ""; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; RichText = false}):Themify("Accent", "TextColor3")
                Library:Create("UIPadding", {Parent = Button.Title.Instance; PaddingBottom = UDim.new(0, 1)})

                Button:CenterContent(Button.Content)

                Button.Press = function()
                    if Data.Accent then
                        Button.PressIdx = (Button.PressIdx or 0) + 1

                        local Idx = Button.PressIdx

                        Button.Glow:Tween({Transparency = 0.55}, TweenInfo.new(Library.TweeningSpeed * 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)).Completed:Connect(function()
                            if Button.PressIdx == Idx then
                                Button.Glow:Tween({Transparency = 0.85})
                            end
                        end)

                        return
                    end

                    local Fill = Library:GetFill()
                    local Outline = Button.Instance

                    Fill.Title.Instance.Text = Button.Title.Instance.Text
                    Fill.Title.Instance.Size = Offset(Outline.AbsoluteSize.X, Outline.AbsoluteSize.Y)
                    Fill.Frame.Instance.Size = Pos(1, 0, 1, 0)
                    Fill.Frame.Instance.Parent = Outline

                    Fill.Frame:Tween({Size = Pos(0, 0, 1, 0)}, TweenInfo.new(Library.TweeningSpeed * 1.25, Library.EasingStyle, Enum.EasingDirection.InOut)).Completed:Connect(function()
                        if not Fill.Frame.Instance.Parent then
                            return
                        end

                        Fill.Frame.Instance.Parent = Library.Other.Instance

                        table.insert(Library.FillPool, Fill)
                    end)
                end

                if Data.Callback then
                    Button:OnClick(function()
                        Button.Press()
                        Data.Callback()
                    end)
                end

                return Button
            end

            local LayoutToFlag = function(Object)
                return {
                    X = Object.Position.X.Offset,
                    Y = Object.Position.Y.Offset,
                    XScale = Object.Position.X.Scale,
                    YScale = Object.Position.Y.Scale,
                    Width = Object.Size.X.Offset,
                    Height = Object.Size.Y.Offset,
                    WidthScale = Object.Size.X.Scale,
                    HeightScale = Object.Size.Y.Scale,
                    AnchorX = Object.AnchorPoint.X,
                    AnchorY = Object.AnchorPoint.Y,
                }
            end

            Library.CheckLayoutFlag = function(self, Flag, Instance, Clamp)
                FlagsCache[Flag] = FlagsCache[Flag] or LayoutToFlag(Instance)
                Library.DefaultMenuLayouts[Flag] = Library.DefaultMenuLayouts[Flag] or LayoutToFlag(Instance)

                if ConfigFlags[Flag] then
                    return
                end

                ConfigFlags[Flag] = function(Value)
                    if type(Value) ~= "table" then
                        return
                    end

                    if Value.AnchorX and Value.AnchorY then
                        Instance.AnchorPoint = Vec(Value.AnchorX, Value.AnchorY)
                    end

                    if (Value.Width or 0) > 0 and (Value.Height or 0) > 0 then
                        Instance.Size = UDim2.new(Value.WidthScale or Instance.Size.X.Scale, Value.Width, Value.HeightScale or Instance.Size.Y.Scale, Value.Height)
                    end

                    if Value.X and Value.Y then
                        local Position = UDim2.new(Value.XScale or Instance.Position.X.Scale, Value.X, Value.YScale or Instance.Position.Y.Scale, Value.Y)

                        Instance.Position = Clamp and Clamp(Position) or Position
                    end

                    FlagsCache[Flag] = LayoutToFlag(Instance)
                end
            end

            Library.GetOutlineCorner = function(self, Gui, Inset)
                local Corner = Gui:FindFirstChildOfClass("UICorner")

                if Corner and Inset == 0 then
                    return Corner.CornerRadius
                end

                local Size = Gui.AbsoluteSize - Vec(Inset * 2, Inset * 2)

                for _, Object in Gui:GetDescendants() do
                    if Object:IsA("UICorner") and Object.Parent:IsA("GuiObject") and (Object.Parent.AbsoluteSize - Size).Magnitude < 2 then
                        return Object.CornerRadius
                    end
                end

                return Corner and Corner.CornerRadius or UDim.new(0, 0)
            end

            Library.GetOutline = function(self, Parent, Gui, Inset)
                if not Library.ResizeOutline then
                    Library.ResizeOutline = Library:Create("Frame", {Parent = Parent; Visible = false; BackgroundTransparency = 1; ZIndex = 99999})
                    Library.ResizeOutlineCorner = Library:Create("UICorner", {Parent = Library.ResizeOutline.Instance; CornerRadius = UDim.new(0, 6)})
                    Library:Create("UIStroke", {Parent = Library.ResizeOutline.Instance; Color = Preset.Accent; Thickness = 1}):Themify("Accent", "Color")
                end

                Library.ResizeOutline.Instance.Parent = Parent

                if Gui then
                    Library.ResizeOutlineCorner.Instance.CornerRadius = Library:GetOutlineCorner(Gui, Inset or 0)
                end

                return Library.ResizeOutline
            end

            Library.OutlineInfo = function(self)
                return TweenInfo.new(Library.TweeningSpeed * 0.5, Library.EasingStyle, Enum.EasingDirection.Out)
            end

            Library.Resizify = function(self, Flag, Minimum)
                local Gui = self.Instance

                Minimum = Minimum or Offset(math.max(50, Gui.Size.X.Offset - 100), math.max(50, Gui.Size.Y.Offset - 100))

                if Flag then
                    self:CheckLayoutFlag(Flag, Gui)
                end

                local Resizing = false
                local CurrentSide = nil

                local StartMouse = nil
                local StartPosition = nil
                local StartSize = nil
                local Target = nil

                local EdgeThickness = 4

                local MakeEdge = function(Position, Size)
                    return Library:Create("TextButton", {Parent = Gui; Size = Size; Position = Position; BackgroundTransparency = 1; ZIndex = 99999})
                end

                local Edges = {
                    {Button = MakeEdge(Pos(0, 0, 0, 0), Pos(0, EdgeThickness, 1, 0)), Side = "L"},
                    {Button = MakeEdge(Pos(1, -EdgeThickness, 0, 0), Pos(0, EdgeThickness, 1, 0)), Side = "R"},
                    {Button = MakeEdge(Pos(0, 0, 0, 0), Pos(1, 0, 0, EdgeThickness)), Side = "T"},
                    {Button = MakeEdge(Pos(0, 0, 1, -EdgeThickness), Pos(1, 0, 0, EdgeThickness)), Side = "B"},
                    {Button = MakeEdge(Pos(0, 0, 1, -12), Offset(12, 12)), Side = "BL"},
                    {Button = MakeEdge(Pos(1, -12, 1, -12), Offset(12, 12)), Side = "BR"},
                    {Button = MakeEdge(Pos(0, 0, 0, 0), Offset(12, 12)), Side = "TL"},
                    {Button = MakeEdge(Pos(1, -12, 0, 0), Offset(12, 12)), Side = "TR"},
                }

                local GetOutline = function()
                    return Library:GetOutline(Gui.Parent, Gui, 0).Instance
                end

                local BeginResizing = function(Side)
                    Resizing = true
                    CurrentSide = Side

                    StartMouse = Services.UserInputService:GetMouseLocation()
                    StartPosition = Vec(Gui.Position.X.Offset, Gui.Position.Y.Offset)
                    StartSize = Vec(Gui.Size.X.Offset, Gui.Size.Y.Offset)
                    Target = nil

                    if Library.OptimisedResizing then
                        local Outline = GetOutline()

                        Outline.Parent = Gui.Parent
                        Outline.AnchorPoint = Gui.AnchorPoint
                        Outline.Position = Gui.Position
                        Outline.Size = Gui.Size
                        Outline.Visible = true
                    end
                end

                local EndResizing = function()
                    Resizing = false
                    CurrentSide = nil

                    if Library.ResizeOutline then
                        Library.ResizeOutline.Instance.Visible = false
                    end

                    if Target then
                        Gui.Position = Target.Position
                        Gui.Size = Target.Size
                    end

                    if Flag then
                        FlagsCache[Flag] = LayoutToFlag(Gui)
                    end
                end

                for _, Value in Edges do
                    Value.Button:OnDrag(nil, function(Dragging)
                        if not Dragging then
                            return
                        end

                        BeginResizing(Value.Side)
                    end)
                end

                Library:Connect(Services.UserInputService.InputEnded, function(Input)
                    if not Resizing then return end

                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                        EndResizing()
                    end
                end)

                Library:Connect(Services.RunService.RenderStepped, function()
                    if not (Resizing and CurrentSide) then
                        return
                    end

                    local MouseLocation = Services.UserInputService:GetMouseLocation()
                    local dx = MouseLocation.X - StartMouse.X
                    local dy = MouseLocation.Y - StartMouse.Y

                    local x, y = StartPosition.X, StartPosition.Y
                    local w, h = StartSize.X, StartSize.Y
                    local Anchor = Gui.AnchorPoint

                    if string.find(CurrentSide, "L") then
                        x = StartPosition.X + dx * (1 - Anchor.X)
                        w = StartSize.X - dx
                    elseif string.find(CurrentSide, "R") then
                        x = StartPosition.X + dx * Anchor.X
                        w = StartSize.X + dx
                    end

                    if string.find(CurrentSide, "T") then
                        y = StartPosition.Y + dy * (1 - Anchor.Y)
                        h = StartSize.Y - dy
                    elseif string.find(CurrentSide, "B") then
                        y = StartPosition.Y + dy * Anchor.Y
                        h = StartSize.Y + dy
                    end

                    if w < Minimum.X.Offset then
                        if string.find(CurrentSide, "L") then
                            x -= (Minimum.X.Offset - w) * (1 - Anchor.X)
                        else
                            x -= (Minimum.X.Offset - w) * Anchor.X
                        end

                        w = Minimum.X.Offset
                    end

                    if h < Minimum.Y.Offset then
                        if string.find(CurrentSide, "T") then
                            y -= (Minimum.Y.Offset - h) * (1 - Anchor.Y)
                        else
                            y -= (Minimum.Y.Offset - h) * Anchor.Y
                        end

                        h = Minimum.Y.Offset
                    end

                    local Position = Pos(Gui.Position.X.Scale, math.round(x), Gui.Position.Y.Scale, math.round(y))
                    local Size = Offset(math.round(w), math.round(h))

                    if Library.OptimisedResizing then
                        if not Target or Target.Position ~= Position or Target.Size ~= Size then
                            GetOutline()
                            Library.ResizeOutline:Tween({Position = Position, Size = Size}, Library:OutlineInfo())
                        end

                        Target = {Position = Position, Size = Size}
                    else
                        Target = nil
                        Gui.Position = Position
                        Gui.Size = Size
                    end
                end)

                return self
            end

            Library.IsPointInside = function(self, Position)
                local InstancePosition = self.Instance.AbsolutePosition
                local InstanceSize = self.Instance.AbsoluteSize

                return Position.X >= InstancePosition.X
                    and Position.X <= InstancePosition.X + InstanceSize.X
                    and Position.Y >= InstancePosition.Y
                    and Position.Y <= InstancePosition.Y + InstanceSize.Y
            end

            Library.IsDragSnapTargetVisible = function(_, Instance)
                if not Instance.Parent or not Instance.Visible then
                    return false
                end

                if Instance:IsA("CanvasGroup") and Instance.GroupTransparency >= 1 then
                    return false
                end

                if Instance.Parent == Library.MenuGroup.Instance and not Library.MenuGroup.Instance.Visible then
                    return false
                end

                return true
            end

            Library.GetDragAbsoluteBounds = function(_, Instance, Position)
                local Parent = Instance.Parent
                local ParentPosition = Parent.AbsolutePosition
                local ParentSize = Parent.AbsoluteSize
                local Size = Instance.AbsoluteSize
                local Anchor = Instance.AnchorPoint
                local X = ParentPosition.X + ParentSize.X * Position.X.Scale + Position.X.Offset - Size.X * Anchor.X
                local Y = ParentPosition.Y + ParentSize.Y * Position.Y.Scale + Position.Y.Offset - Size.Y * Anchor.Y

                return Vec(X, Y), Size
            end

            Library.PositionFromAbsolute = function(_, Instance, AbsolutePosition, ScaleX, ScaleY)
                local Parent = Instance.Parent
                local ParentPosition = Parent.AbsolutePosition
                local ParentSize = Parent.AbsoluteSize
                local Size = Instance.AbsoluteSize
                local Anchor = Instance.AnchorPoint
                local OffsetX = AbsolutePosition.X - ParentPosition.X - ParentSize.X * ScaleX + Size.X * Anchor.X
                local OffsetY = AbsolutePosition.Y - ParentPosition.Y - ParentSize.Y * ScaleY + Size.Y * Anchor.Y

                return UDim2.new(ScaleX, OffsetX, ScaleY, OffsetY)
            end

            Library.EnsureDragSnapLines = function(_)
                if Library.DragSnapLineH then
                    return
                end

                Library.DragSnapOverlay = Library:Create("Frame", {Parent = Library.Overlay.Instance; BackgroundTransparency = 1; ZIndex = 99998; Size = UDim2.fromScale(1, 1)})

                local MakeLine = function()
                    return Library:Create("Frame", {Visible = false; Parent = Library.DragSnapOverlay.Instance; BackgroundColor3 = Preset.Accent; BackgroundTransparency = 0.35; ZIndex = 99999}):Themify("Accent", "BackgroundColor3")
                end

                Library.DragSnapLineH = MakeLine()
                Library.DragSnapLineV = MakeLine()
            end

            Library.UpdateDragSnapLines = function(_, SnapInfo)
                Library:EnsureDragSnapLines()

                local H = Library.DragSnapLineH.Instance
                local V = Library.DragSnapLineV.Instance

                if not SnapInfo then
                    H.Visible = false
                    V.Visible = false
                    return
                end

                local ParentPos = H.Parent.AbsolutePosition
                local Viewport = Camera.ViewportSize

                H.Visible = SnapInfo.Y ~= nil
                V.Visible = SnapInfo.X ~= nil

                if SnapInfo.Y then
                    H.Position = Offset(-ParentPos.X, SnapInfo.Y - ParentPos.Y)
                    H.Size = Offset(Viewport.X, 1)
                end

                if SnapInfo.X then
                    V.Position = Offset(SnapInfo.X - ParentPos.X, -ParentPos.Y)
                    V.Size = Offset(1, Viewport.Y)
                end
            end

            Library.ApplyDragSnap = function(_, Instance, Position)
                local Threshold = Library.DragSnapThreshold
                local Inset = Library.DragSnapTargets[Instance]

                local ScaleX = Position.X.Scale
                local ScaleY = Position.Y.Scale
                local AbsolutePosition, Size = Library:GetDragAbsoluteBounds(Instance, Position)

                AbsolutePosition += Vec(Inset, Inset)
                Size -= Vec(Inset * 2, Inset * 2)

                local AbsoluteRight = AbsolutePosition.X + Size.X
                local AbsoluteBottom = AbsolutePosition.Y + Size.Y
                local CenterX = AbsolutePosition.X + Size.X * 0.5
                local CenterY = AbsolutePosition.Y + Size.Y * 0.5
                local Viewport = Camera.ViewportSize
                local BestX, BestY
                local SnapLineX, SnapLineY
                local BestXDistance = Threshold + 1
                local BestYDistance = Threshold + 1

                local ConsiderX = function(Current, Target, ResultingX)
                    local Distance = math.abs(Current - Target)

                    if Distance <= Threshold and Distance < BestXDistance then
                        BestXDistance = Distance
                        BestX = ResultingX
                        SnapLineX = Target
                    end
                end

                local ConsiderY = function(Current, Target, ResultingY)
                    local Distance = math.abs(Current - Target)

                    if Distance <= Threshold and Distance < BestYDistance then
                        BestYDistance = Distance
                        BestY = ResultingY
                        SnapLineY = Target
                    end
                end

                ConsiderX(CenterX, Viewport.X * 0.5, Viewport.X * 0.5 - Size.X * 0.5)

                for TargetInstance, TargetInset in Library.DragSnapTargets do
                    if TargetInstance ~= Instance and Library:IsDragSnapTargetVisible(TargetInstance) then
                        local TargetPosition = TargetInstance.AbsolutePosition + Vec(TargetInset, TargetInset)
                        local TargetSize = TargetInstance.AbsoluteSize - Vec(TargetInset * 2, TargetInset * 2)
                        local TargetRight = TargetPosition.X + TargetSize.X
                        local TargetBottom = TargetPosition.Y + TargetSize.Y

                        ConsiderX(AbsolutePosition.X, TargetPosition.X, TargetPosition.X)
                        ConsiderX(AbsoluteRight, TargetRight, TargetRight - Size.X)
                        ConsiderX(AbsolutePosition.X, TargetRight, TargetRight)
                        ConsiderX(AbsoluteRight, TargetPosition.X, TargetPosition.X - Size.X)
                        ConsiderY(AbsolutePosition.Y, TargetPosition.Y, TargetPosition.Y)
                        ConsiderY(AbsoluteBottom, TargetBottom, TargetBottom - Size.Y)
                        ConsiderY(AbsoluteBottom, TargetPosition.Y, TargetPosition.Y - Size.Y)
                        ConsiderY(AbsolutePosition.Y, TargetBottom, TargetBottom)
                    end
                end

                ConsiderY(CenterY, Viewport.Y * 0.5, Viewport.Y * 0.5 - Size.Y * 0.5)

                if not BestX and not BestY then
                    return Position, nil
                end

                return Library:PositionFromAbsolute(Instance, Vec(BestX or AbsolutePosition.X, BestY or AbsolutePosition.Y) - Vec(Inset, Inset), ScaleX, ScaleY), {
                    X = BestX and SnapLineX or nil,
                    Y = BestY and SnapLineY or nil,
                }
            end

            Library.Draggify = function(self, Flag, ClampToScreen, Inset, Handle)
                local Instance = self.Instance

                local Dragging = false
                local StartPosition = nil
                local StartOffset = nil
                local LastPosition = nil
                local OutlineShift = nil

                Inset = Inset or 0

                local Clamp = function(Position)
                    if not ClampToScreen then
                        return Position
                    end

                    local Viewport = Camera.ViewportSize
                    local Size = Instance.AbsoluteSize
                    local Anchor = Instance.AnchorPoint

                    return UDim2.new(
                        Position.X.Scale,
                        math.clamp(Position.X.Offset, Anchor.X * Size.X - Inset, math.max(Anchor.X * Size.X - Inset, Viewport.X - (1 - Anchor.X) * Size.X + Inset)),
                        Position.Y.Scale,
                        math.clamp(Position.Y.Offset, Anchor.Y * Size.Y - Inset, math.max(Anchor.Y * Size.Y - Inset, Viewport.Y - (1 - Anchor.Y) * Size.Y + Inset))
                    )
                end

                local PositionToFlag = function(Position)
                    local Cached = FlagsCache[Flag] or {}

                    return {
                        X = Position.X.Offset,
                        Y = Position.Y.Offset,
                        XScale = Position.X.Scale,
                        YScale = Position.Y.Scale,
                        Width = Cached.Width or Instance.Size.X.Offset,
                        Height = Cached.Height or Instance.Size.Y.Offset,
                        WidthScale = Cached.WidthScale or Instance.Size.X.Scale,
                        HeightScale = Cached.HeightScale or Instance.Size.Y.Scale,
                        AnchorX = Instance.AnchorPoint.X,
                        AnchorY = Instance.AnchorPoint.Y,
                    }
                end

                if Flag then
                    self:CheckLayoutFlag(Flag, Instance, Clamp)
                end

                local StopDragging = function()
                    if not Dragging then
                        return
                    end

                    Dragging = false
                    StartPosition = nil
                    StartOffset = nil
                    Library:UpdateDragSnapLines(nil)

                    Library.Dragging = false

                    if OutlineShift then
                        OutlineShift = nil

                        if Library.ResizeOutline then
                            Library.ResizeOutline.Instance.Visible = false
                        end

                        if LastPosition then
                            self:Tween({Position = LastPosition})
                        end
                    end

                    if Flag and LastPosition then
                        FlagsCache[Flag] = PositionToFlag(LastPosition)
                    end
                end

                local OnDrag = function(Input)
                    if not Dragging then
                        return
                    end

                    local RawPosition = UDim2.new(
                        Instance.Position.X.Scale,
                        StartOffset.X + (Input.Position.X - StartPosition.X),
                        Instance.Position.Y.Scale,
                        StartOffset.Y + (Input.Position.Y - StartPosition.Y)
                    )
                    local SnappedPosition, SnapInfo = Library:ApplyDragSnap(Instance, RawPosition)
                    local NewPosition = Clamp(SnappedPosition)

                    Library:UpdateDragSnapLines(SnapInfo)

                    LastPosition = NewPosition

                    if OutlineShift then
                        Library.ResizeOutline:Tween({Position = NewPosition + OutlineShift}, Library:OutlineInfo())
                    else
                        self:Tween({Position = NewPosition})
                    end
                end

                local EndDragging = function(State, Input)
                    if not State then
                        StopDragging()
                        return
                    end

                    if self.Shown == false then
                        return
                    end

                    if not Library.Dragging then
                        Dragging = true
                        Library.Dragging = true
                        StartPosition = Input.Position
                        StartOffset = Vec(Instance.Position.X.Offset, Instance.Position.Y.Offset)

                        if Library.OptimisedDragging and Instance.Parent then
                            local Target = rawget(self, "OutlineTarget")
                            local Anchor = Instance.AnchorPoint
                            local Outline

                            if Target then
                                Target = Target.Instance

                                local Delta = (Target.AbsolutePosition + Anchor * Target.AbsoluteSize) - (Instance.AbsolutePosition + Anchor * Instance.AbsoluteSize)

                                Outline = Library:GetOutline(Instance.Parent, Target, 0).Instance
                                OutlineShift = Offset(math.round(Delta.X), math.round(Delta.Y))
                                Outline.Size = Offset(math.round(Target.AbsoluteSize.X), math.round(Target.AbsoluteSize.Y))
                            else
                                Outline = Library:GetOutline(Instance.Parent, Instance, Inset).Instance
                                OutlineShift = Offset(math.round(Inset * (1 - 2 * Anchor.X)), math.round(Inset * (1 - 2 * Anchor.Y)))
                                Outline.Size = Offset(math.round(Instance.AbsoluteSize.X - Inset * 2), math.round(Instance.AbsoluteSize.Y - Inset * 2))
                            end

                            Outline.AnchorPoint = Anchor
                            Outline.Position = Instance.Position + OutlineShift
                            Outline.Visible = true
                        end
                    end
                end

                Library.DragSnapTargets[Instance] = Inset

                local Grip = Handle or self

                Grip:OnDrag(OnDrag, EndDragging)

                return self
            end

            Library.ClampToScreen = function(self)
                local Gui = self.Instance
                local Viewport = Camera.ViewportSize

                local ClampedPosition = Offset(
                    math.clamp(Gui.Position.X.Offset, 0, math.max(0, Viewport.X - Gui.Size.X.Offset)),
                    math.clamp(Gui.Position.Y.Offset, 0, math.max(0, Viewport.Y - Gui.Size.Y.Offset))
                )

                if Gui.Position ~= ClampedPosition then
                    Gui.Position = ClampedPosition
                end
            end

            Library.OnClick = function(self, Callback)
                Library:Connect(self.Instance.InputBegan, function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                        Callback()
                    end
                end)

                return self
            end

            Library.OnTap = function(self, Callback)
                if not Mobile then
                    return self:OnClick(Callback)
                end

                local Pressed

                Library:Connect(self.Instance.InputBegan, function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                        Pressed = Vec(Input.Position.X, Input.Position.Y)
                    end
                end)

                Library:Connect(Services.UserInputService.InputEnded, function(Input)
                    if not Pressed or (Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch) then
                        return
                    end

                    local Start = Pressed
                    local Position = Vec(Input.Position.X, Input.Position.Y)

                    Pressed = nil

                    if (Position - Start).Magnitude <= 10 and self:IsPointInside(Position) then
                        Callback()
                    end
                end)

                return self
            end

            Library.OnRightClick = function(self, Callback)
                Library:Connect(self.Instance.InputBegan, function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton2 then
                        Callback()
                    end
                end)

                return self
            end

            Library.OnHover = function(self, Callback1, Callback2)
                Library:Connect(self.Instance.MouseEnter, Callback1)
                Library:Connect(self.Instance.MouseLeave, Callback2)

                return self
            end

            Library.OnDrag = function(self, Callback1, Callback2)
                Callback2 = Callback2 or function() end
                Callback1 = Callback1 or function() end

                local dragging = false
                local Moving
                local Ending

                Library:Connect(self.Instance.InputBegan, function(input)
                    if dragging then return end

                    local InputType = input.UserInputType
                    if InputType ~= Enum.UserInputType.MouseButton1 and InputType ~= Enum.UserInputType.Touch then
                        return
                    end

                    dragging = true
                    Callback2(true, input)

                    Moving = Services.UserInputService.InputChanged:Connect(function(InputType)
                        local Type = InputType.UserInputType

                        if Type == Enum.UserInputType.MouseMovement or Type == Enum.UserInputType.Touch then
                            Callback1(InputType)
                        end
                    end)

                    Ending = Services.UserInputService.InputEnded:Connect(function(InputType)
                        local Type = InputType.UserInputType

                        if Type == Enum.UserInputType.MouseButton1 or Type == Enum.UserInputType.Touch then
                            dragging = false

                            Moving:Disconnect()
                            Ending:Disconnect()

                            Library.Drags[Moving] = nil
                            Library.Drags[Ending] = nil

                            Callback2(false, InputType)
                        end
                    end)

                    Library.Drags[Moving] = true
                    Library.Drags[Ending] = true
                end)

                return self
            end

            Library.Reparent = function(self, Parent)
                Library:Connect(self.Instance:GetPropertyChangedSignal("Visible"), function()
                    self.Instance.Parent = self.Instance.Visible and Parent or Library.Other.Instance
                end)

                return self
            end

            Library.OnPropertyChange = function(self, Property, Callback)
                Library:Connect(self.Instance:GetPropertyChangedSignal(Property), Callback)

                return self
            end

            Library.Spread = function(self, Padding)
                local Holder = self.Instance

                local Updating = false

                local Update = function()
                    if Updating then
                        return
                    end

                    Updating = true

                    local Objects = {}

                    for _, Child in Holder:GetChildren() do
                        if Child:IsA("GuiObject") and Child.Visible then
                            Objects[#Objects + 1] = Child
                        end
                    end

                    if #Objects > 0 then
                        table.sort(Objects, function(A, B)
                            return A.LayoutOrder < B.LayoutOrder
                        end)

                        local Width = math.max(math.floor(Holder.AbsoluteSize.X) - Padding * (#Objects - 1), 0)
                        local Share = math.floor(Width / #Objects)
                        local Extra = Width - Share * #Objects

                        for Index, Object in Objects do
                            Object.Size = Pos(0, Share + (Index <= Extra and 1 or 0), Object.Size.Y.Scale, Object.Size.Y.Offset)
                        end
                    end

                    Updating = false
                end

                local Watch = function(Child)
                    if Child:IsA("GuiObject") then
                        Library:Connect(Child:GetPropertyChangedSignal("Visible"), Update)
                    end

                    Update()
                end

                for _, Child in Holder:GetChildren() do
                    Watch(Child)
                end

                Library:Connect(Holder.ChildAdded, Watch)

                return self:OnPropertyChange("AbsoluteSize", Update)
            end
        end

        do
            local function WrapTweenCompleted(Tween)
                -- Tween.Completed always resumes at identity 2; HiddenUI Instance writes need Plugin.
                return setmetatable({
                    Completed = {
                        Connect = function(_, Callback)
                            return Tween.Completed:Connect(function(...)
                                WithPluginIdentity(Callback, ...)
                            end)
                        end,
                        Once = function(_, Callback)
                            return Tween.Completed:Once(function(...)
                                WithPluginIdentity(Callback, ...)
                            end)
                        end,
                        Wait = function(_)
                            return Tween.Completed:Wait()
                        end,
                    },
                }, {
                    __index = function(_, Key)
                        local Value = Tween[Key]
                        if type(Value) == "function" then
                            return function(_, ...)
                                return Value(Tween, ...)
                            end
                        end
                        return Value
                    end,
                    __newindex = function(_, Key, Value)
                        Tween[Key] = Value
                    end,
                })
            end

            Library.Tween = function(self, Properties, Info)
                local Ok, TweenOrErr = WithPluginIdentity(function()
                    local Tween = Services.TweenService:Create(self.Instance, Info or TweenInfo.new(Library.TweeningSpeed, Library.EasingStyle, Enum.EasingDirection.Out, 0, false, 0), Properties)
                    Tween:Play()
                    return Tween
                end)

                if Ok ~= true then
                    warn("[solix-ui] tween: " .. tostring(TweenOrErr))
                    return nil
                end

                return WrapTweenCompleted(TweenOrErr)
            end

            Library.Apply = function(self, Properties, Immediate)
                if self.ApplyTween then
                    self.ApplyTween:Cancel()
                    self.ApplyTween = nil
                end

                if not Immediate then
                    self.ApplyTween = self:Tween(Properties)

                    return
                end

                for Property, Value in Properties do
                    self.Instance[Property] = Value
                end
            end

            Library.Fade = function(self, Bool, Immediate)
                self.Shown = Bool

                if Bool or self.KeepVisible then
                    self.Instance.Visible = true
                end

                if self.FadeTween then
                    self.FadeTween:Cancel()
                    self.FadeTween = nil
                end

                if Immediate then
                    self.Instance.GroupTransparency = Bool and 0 or 1
                    self.Instance.Visible = Bool or self.KeepVisible == true

                    return
                end

                self.FadeTween = self:Tween({GroupTransparency = Bool and 0 or 1}, TweenInfo.new(Library.TweeningSpeed, Library.EasingStyle, Bool and Enum.EasingDirection.Out or Enum.EasingDirection.In))
                self.FadeTween.Completed:Connect(function(State)
                    if State == Enum.PlaybackState.Completed and not self.Shown and not self.KeepVisible then
                        self.Instance.Visible = false
                    end
                end)
            end

            local FadeProperties = {
                Frame = {"BackgroundTransparency"},
                ScrollingFrame = {"BackgroundTransparency", "ScrollBarImageTransparency"},
                TextLabel = {"BackgroundTransparency", "TextTransparency"},
                TextButton = {"BackgroundTransparency", "TextTransparency"},
                TextBox = {"BackgroundTransparency", "TextTransparency"},
                ImageLabel = {"BackgroundTransparency", "ImageTransparency"},
                ImageButton = {"BackgroundTransparency", "ImageTransparency"},
                UIStroke = {"Transparency"},
                UIShadow = {"Transparency"},
            }

            Library.FadeFrame = function(self, Bool, Immediate)
                local Fade = self.FadeState

                if not Fade then
                    Fade = {Objects = setmetatable({}, {__mode = "k"}), Alpha = Bool and 1 or 0, Tracking = false, Id = 0}
                    Fade.Value = Library:Create("NumberValue", {Parent = self.Instance; Value = Fade.Alpha})

                    Fade.Render = function(Alpha)
                        Fade.Alpha = Alpha

                        for Object, Entry in Fade.Objects do
                            for Property, State in Entry do
                                local Current = Object[Property]

                                if Current ~= State.Last then
                                    State.Base = Current
                                end

                                Object[Property] = State.Base + (1 - State.Base) * Alpha
                                State.Last = Object[Property]
                            end
                        end
                    end

                    Fade.Track = function(Object)
                        local Properties = FadeProperties[Object.ClassName]

                        if not Properties or Fade.Objects[Object] then
                            return
                        end

                        local Entry = {}

                        for _, Property in Properties do
                            local Base = Object[Property]

                            Object[Property] = Base + (1 - Base) * Fade.Alpha
                            Entry[Property] = {Base = Base, Last = Object[Property]}
                        end

                        Fade.Objects[Object] = Entry
                    end

                    self.Instance.DescendantAdded:Connect(function(Object)
                        if Fade.Tracking then
                            Fade.Track(Object)
                        end
                    end)

                    Fade.Value.Instance.Changed:Connect(function()
                        if Fade.Tracking then
                            Fade.Render(Fade.Value.Instance.Value)
                        end
                    end)

                    self.FadeState = Fade
                end

                Fade.Id += 1

                local Id = Fade.Id
                local Target = Bool and 0 or 1

                if Fade.Tween then
                    Fade.Tween:Cancel()
                    Fade.Tween = nil
                end

                if not Fade.Tracking then
                    Fade.Tracking = true

                    for _, Object in self.Instance:GetDescendants() do
                        Fade.Track(Object)
                    end
                end

                if Bool then
                    self.Instance.Visible = true
                end

                local Settle = function()
                    Fade.Render(Target)

                    if Bool then
                        Fade.Tracking = false
                        table.clear(Fade.Objects)
                    else
                        self.Instance.Visible = false
                    end
                end

                if Immediate then
                    Fade.Value.Instance.Value = Target
                    Settle()

                    return
                end

                Fade.Tween = Fade.Value:Tween({Value = Target}, TweenInfo.new(Library.TweeningSpeed, Library.EasingStyle, Bool and Enum.EasingDirection.Out or Enum.EasingDirection.In))
                Fade.Tween.Completed:Connect(function(State)
                    if State == Enum.PlaybackState.Completed and Fade.Id == Id then
                        Settle()
                    end
                end)

                return Fade.Tween
            end

            Library.Swipe = function(self, Open)
                local Holder = self.Holder
                local Pad = self.Pad or 20

                self.SwipeIdx = (self.SwipeIdx or 0) + 1
                self.Swiping = true

                local Idx = self.SwipeIdx

                local Play = function()
                    if self.SwipeIdx ~= Idx then
                        return
                    end

                    if Open and self.Place then
                        self.Place()
                    end

                    local Size = self.Popup.Instance.AbsoluteSize

                    Holder.Instance.Size = Offset(Size.X + Pad * 2, Holder.Instance.Size.Y.Offset)

                    Holder:Tween({Size = Offset(Size.X + Pad * 2, Open and Size.Y + Pad * 2 or 0)}).Completed:Connect(function()
                        if self.SwipeIdx ~= Idx then
                            return
                        end

                        self.Swiping = false

                        if not Open then
                            Holder.Instance.Visible = false
                        end
                    end)
                end

                if Open then
                    if not Holder.Instance.Visible then
                        Holder.Instance.Size = Offset(Holder.Instance.Size.X.Offset, 0)
                        Holder.Instance.Visible = true
                    end

                    task.defer(Play)
                else
                    Play()
                end
            end

            Library.FitPopup = function(self)
                if not self.Open or self.Swiping then
                    return
                end

                local Pad = self.Pad or 20
                local Size = self.Popup.Instance.AbsoluteSize

                self.Holder.Instance.Size = Offset(Size.X + Pad * 2, Size.Y + Pad * 2)
            end

            Library.PlacePopup = function(self, Anchor, Gap)
                local Pad = self.Pad or 20
                local Viewport = Camera.ViewportSize
                local Size = self.Popup.Instance.AbsoluteSize
                local AnchorPosition = Anchor.AbsolutePosition
                local AnchorSize = Anchor.AbsoluteSize

                local X = math.clamp(AnchorPosition.X, 4, math.max(4, Viewport.X - Size.X - 4))
                local Y = AnchorPosition.Y + AnchorSize.Y + GuiInset + (Gap or 6)

                if Y + Size.Y > Viewport.Y - 4 then
                    Y = math.max(4, AnchorPosition.Y + GuiInset - (Gap or 6) - Size.Y)
                end

                self.Holder.Instance.Position = Offset(X - Pad, Y - Pad)
            end

            Library.SetExpanded = function(self, Bool, Immediate)
                local Frame = self.Instance

                self.ExpandIdx = (self.ExpandIdx or 0) + 1
                local Idx = self.ExpandIdx

                local Finish = function()
                    Frame.Visible = Bool
                    Frame.ClipsDescendants = false
                    Frame.AutomaticSize = Bool and Enum.AutomaticSize.Y or Enum.AutomaticSize.None
                    Frame.Size = Pos(1, 0, 0, 0)
                end

                if Immediate then
                    Finish()

                    return
                end

                local Height = Frame.AbsoluteSize.Y

                Frame.AutomaticSize = Enum.AutomaticSize.None
                Frame.ClipsDescendants = true
                Frame.Size = Pos(1, 0, 0, Frame.Visible and Height or (Bool and 1 or 0))
                Frame.Visible = true

                task.spawn(function()
                    Services.RunService.Heartbeat:Wait()

                    if self.ExpandIdx ~= Idx then
                        return
                    end

                    self:Tween({Size = Pos(1, 0, 0, Bool and self.Content.AbsoluteSize.Y or 0)}).Completed:Connect(function()
                        if self.ExpandIdx == Idx then
                            Finish()
                        end
                    end)
                end)
            end

            Library.CreateRoller = function(self, Data)
                Data = Data or {}

                local Roller = setmetatable({Items = {}, Value = "", Height = Data.Height or Data.TextSize or 15, TextSize = Data.TextSize or 15, Theme = Data.Theme or "TextColor"}, Library)
                local Items = Roller.Items

                local GetHeight = function()
                    return math.max(Roller.Height + Library.FontSizeOffset, 1)
                end

                Items.Holder = Library:Create("Frame", {Parent = self.Instance; LayoutOrder = Data.LayoutOrder or 0; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.X; Size = Pos(0, 0, 0, GetHeight())})
                Library:Create("UIListLayout", {Parent = Items.Holder.Instance; FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Items.Static = Library:Create("TextLabel", {Parent = Items.Holder.Instance; LayoutOrder = 1; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; Text = ""; TextSize = Roller.TextSize; TextColor3 = Preset[Roller.Theme]; RichText = false}):Themify(Roller.Theme, "TextColor3")
                Items.Slot = Library:Create("Frame", {Parent = Items.Holder.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(0, 0, 0, GetHeight())})

                Roller.GetWidth = function()
                    return Items.Static.Instance.TextBounds.X + (Roller.Current and Roller.Current.Instance.TextBounds.X or 0)
                end

                Roller.Refit = function()
                    Items.Holder.Instance.Size = Pos(0, 0, 0, GetHeight())

                    if Roller.Current then
                        Items.Slot.Instance.Size = Pos(0, Roller.Current.Instance.TextBounds.X, 0, GetHeight())
                    end
                end

                Library:OnFontChanged(function()
                    Services.RunService.RenderStepped:Wait()
                    Roller.Refit()
                end)

                if Data.Shadow then
                    Library:Create("UIShadow", {Parent = Items.Static.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                end

                local Top = math.floor((Roller.Height - Roller.TextSize) / 2)

                local NewLabel = function(Text)
                    local Label = Library:Create("TextLabel", {Parent = Items.Slot.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); Text = Text; TextSize = Roller.TextSize; TextColor3 = Preset[Roller.Theme]; TextXAlignment = Enum.TextXAlignment.Left; TextYAlignment = Enum.TextYAlignment.Top; RichText = false}):Themify(Roller.Theme, "TextColor3")

                    Label.Padding = Library:Create("UIPadding", {Parent = Label.Instance; PaddingTop = UDim.new(0, Top)})

                    Label:OnPropertyChange("TextBounds", function()
                        if Roller.Current == Label then
                            Items.Slot:Tween({Size = Pos(0, Label.Instance.TextBounds.X, 0, GetHeight())})
                        end
                    end)

                    return Label
                end

                Roller.Set = function(Text, Direction, Immediate)
                    Text = tostring(Text)

                    local Old = Roller.Value

                    if Text == Old and Roller.Current then
                        return
                    end

                    local OldCharacters = Library:SplitText(Old)
                    local NewCharacters = Library:SplitText(Text)
                    local Common = 0

                    while Common < #OldCharacters and Common < #NewCharacters and OldCharacters[Common + 1] == NewCharacters[Common + 1] do
                        Common += 1
                    end

                    if not Direction then
                        local OldNumber = tonumber((string.gsub(Old, "[^%d%.%-]", "")))
                        local NewNumber = tonumber((string.gsub(Text, "[^%d%.%-]", "")))

                        if OldNumber and NewNumber and OldNumber ~= NewNumber then
                            Direction = NewNumber > OldNumber and 1 or -1
                        else
                            Direction = #NewCharacters >= #OldCharacters and 1 or -1
                        end
                    end

                    Roller.Value = Text

                    local Prefix = table.concat(NewCharacters, "", 1, Common)
                    local OldRest = table.concat(OldCharacters, "", Common + 1)
                    local NewRest = table.concat(NewCharacters, "", Common + 1)
                    local Shift = math.floor(Roller.TextSize * 0.9)
                    local Info = TweenInfo.new(Library.TweeningSpeed * 0.75, Library.EasingStyle, Enum.EasingDirection.Out)

                    Items.Static.Instance.Text = Prefix

                    if Roller.Current then
                        local Ghost = Roller.Current

                        Ghost.Instance.Text = OldRest

                        if Immediate then
                            Ghost.Instance:Destroy()
                        else
                            Ghost:Tween({TextTransparency = 1}, Info)
                            Ghost.Padding:Tween({PaddingTop = UDim.new(0, Top + Shift * Direction)}, Info).Completed:Connect(function()
                                Ghost.Instance:Destroy()
                            end)
                        end
                    end

                    local Current = NewLabel(NewRest)

                    Roller.Current = Current

                    if Immediate then
                        Items.Slot.Instance.Size = Pos(0, Current.Instance.TextBounds.X, 0, GetHeight())
                    else
                        Current.Padding.Instance.PaddingTop = UDim.new(0, Top - Shift * Direction)
                        Current.Instance.TextTransparency = 1
                        Current:Tween({TextTransparency = 0}, Info)
                        Current.Padding:Tween({PaddingTop = UDim.new(0, Top)}, Info)
                        Items.Slot:Tween({Size = Pos(0, Current.Instance.TextBounds.X, 0, GetHeight())}, Info)
                    end
                end

                Roller.SetTheme = function(Theme)
                    Roller.Theme = Theme

                    for _, Label in {Items.Static, Roller.Current} do
                        if Label then
                            Label:Apply({TextColor3 = Preset[Theme]})
                        end
                    end
                end

                Library:RegisterThemeRefresh(function()
                    for _, Label in {Items.Static, Roller.Current} do
                        if Label then
                            Label.Instance.TextColor3 = Preset[Roller.Theme]
                        end
                    end
                end)

                Roller.Set(Data.Text or "", 1, true)

                return Roller
            end
        end

        do
            Library.GetConfigPath = function(self, Config)
                return string.format("%s/Configs/%s.cfg", self.Directory, self:DoPathParts(Config))
            end

            Library.GetConfigTable = function(self)
                local Config = {}

                for Idx, Value in FlagsCache do
                    local ValueType = typeof(Value)

                    if type(Idx) ~= "string" or string.find(Idx, "ignore") then
                        continue
                    end

                    if ValueType ~= "table" and ValueType ~= "string" and ValueType ~= "number" and ValueType ~= "boolean" then
                        continue
                    end

                    if ValueType == "table" and Value.Key then
                        Config[Idx] = {Active = Value.Active, Mode = Value.Mode, Key = tostring(Value.Key), ShowInList = Value.ShowInList}
                    elseif ValueType == "table" and Value.Transparency and Value.Color then
                        Config[Idx] = {Transparency = Value.Transparency, Color = Value.Color:ToHex(), Animation = Value.Animation}
                    else
                        Config[Idx] = Value
                    end
                end

                return Config
            end

            Library.LoadConfig = function(self, JSON)
                local Config = type(JSON) == "table" and JSON or Services.HttpService:JSONDecode(JSON)

                Library.LoadingConfig = true
                local KeepMenuOpen = Library.CurrentWindow and Library.CurrentWindow.Open

                -- Paste/autoload threads are identity 2; Set paths touch HiddenUI (needs Plugin).
                WithPluginIdentity(function()
                    for Idx, Value in Config do
                        if string.sub(Idx, 1, 1) == "_" or string.find(Idx, "ignore") then
                            continue
                        end

                        local Function = ConfigFlags[Idx]

                        if Function then
                            -- SetupElement already ran Set(Default) at build for every element, firing its
                            -- callback once and populating FlagsCache. A saved scalar already equal to the
                            -- current value is a redundant re-fire; most flags sit at default, so skipping
                            -- these cuts the bulk of config-load work (the callbacks are idempotent for the
                            -- same value). Table values (color/keybind/multi) are compared structurally, so
                            -- they always apply.
                            if type(Value) ~= "table" and FlagsCache[Idx] == Value then
                                continue
                            end
                            local Ok = true
                            local Err
                            if type(Value) == "table" and Value.Transparency ~= nil and Value.Color then
                                Ok, Err = pcall(Function, Color3.fromHex(Value.Color), Value.Transparency, Value.Animation or "None")
                            else
                                Ok, Err = pcall(Function, Value)
                            end
                            if Ok ~= true then
                                local text = tostring(Err)
                                if string.find(text, "lacking capability", 1, true) == nil then
                                    warn("[solix-ui] config flag " .. tostring(Idx) .. ": " .. text)
                                end
                            end
                        elseif type(Value) ~= "table" or self:IsLayoutFlagValue(Value) then
                            FlagsCache[Idx] = Value
                        end
                    end

                    self:RefreshChangingTheme()

                    if KeepMenuOpen then
                        local Picker = Library.CurrentWindow.MenuBindKeypicker

                        Library.CurrentWindow:SetMenuVisible(true)

                        if Picker then
                            Picker.Active = true
                            FlagsCache["Menu Bind"] = {Mode = Picker.Mode, Key = Picker.Key, Active = true, ShowInList = Picker.ShowInList}
                        end
                    end
                end)

                Library.LoadingConfig = false
            end

            Library.DeleteConfig = function(self, Config)
                local Path = self:GetConfigPath(Config)

                if not isfile(Path) then
                    Library:Notify({Title = "Config not found", Description = self:DoPathParts(Config), Duration = 2})

                    return false
                end

                delfile(Path)

                Library:Notify({Title = "Config Deleted", Description = "Deleted config '" .. self:DoPathParts(Config) .. "'", Duration = 2})

                return true
            end

            Library.SaveConfig = function(self, Config)
                Config = self:DoPathParts(Config)

                local ConfigTable = self:GetConfigTable()

                ConfigTable._author = LocalPlayer and LocalPlayer.Name or "Unknown"
                ConfigTable._date = os.date("%d/%m/%Y %H:%M")

                writefile(self:GetConfigPath(Config), Services.HttpService:JSONEncode(ConfigTable))
                self:Notify({Title = "Config Saved", Description = "Saved config '" .. Config .. "'", Duration = 2})

                if FlagsCache["Auto Load Config"] then
                    self:SetAutoloadName(Config)
                end

                return Config
            end

            Library.UpdateConfigs = function(self)
                self.Configs = {}

                for _, File in listfiles(self.Directory .. "/Configs") do
                    local Name = string.match(File, "([^/\\]+)%.cfg$")

                    if Name then
                        self.Configs[Name] = true
                    end
                end
            end

            Library.UpdateConfigList = function(self)
                Library:UpdateConfigs()

                local List = {}

                for Name in Library.Configs do
                    List[#List + 1] = Name
                end

                table.sort(List)

                self.SetValues(List)
            end

            Library.GetLuaPath = function(self, Name)
                return string.format("%s/Luas/%s.lua", self.Directory, self:DoPathParts(Name))
            end

            Library.SaveLua = function(self, Name, Source)
                Name = self:DoPathParts(Name)

                writefile(self:GetLuaPath(Name), Source or "")
                self:Notify({Title = "Lua Saved", Description = "Saved lua '" .. Name .. "'", Duration = 2})

                return Name
            end

            Library.DeleteLua = function(self, Name)
                local Path = self:GetLuaPath(Name)

                if not isfile(Path) then
                    self:Notify({Title = "Lua not found", Description = self:DoPathParts(Name), Duration = 2})

                    return false
                end

                delfile(Path)
                self.LoadedLuas[self:DoPathParts(Name)] = nil
                self:SetLuaAutoload(Name, false)
                self:Notify({Title = "Lua Deleted", Description = "Deleted lua '" .. self:DoPathParts(Name) .. "'", Duration = 2})

                return true
            end

            Library.UpdateLuaList = function(self)
                local List = {}

                for _, File in listfiles(Library.Directory .. "/Luas") do
                    local Name = string.match(File, "([^/\\]+)%.lua$")

                    if Name then
                        List[#List + 1] = Name
                    end
                end

                table.sort(List)

                self.SetValues(List)
            end

            Library.GetLuaAutoloads = function(self)
                local Names = {}
                local Path = self.Directory .. "/LuaAutoload.txt"

                if isfile(Path) then
                    for Name in string.gmatch(readfile(Path), "[^\r\n]+") do
                        Names[Name] = true
                    end
                end

                return Names
            end

            Library.SetLuaAutoload = function(self, Name, Bool)
                local Names = self:GetLuaAutoloads()
                local List = {}

                Names[self:DoPathParts(Name)] = Bool == true or nil

                for Key in Names do
                    List[#List + 1] = Key
                end

                table.sort(List)
                writefile(self.Directory .. "/LuaAutoload.txt", table.concat(List, "\n"))
                self:RefreshListStatus()
            end

            Library.GetLuaElements = function(self, Label)
                local Section = Library.LuaElements

                if not Section then
                    return nil
                end

                Library.LuaGroups = Library.LuaGroups or {}

                local Old = Library.LuaGroups[Label]
                local Order

                if Old then
                    local Container = Old.Items.Elements.Instance
                    local Search = Library.CurrentWindow and Library.CurrentWindow.SearchElements or {}

                    Order = Container.LayoutOrder

                    for Index = #Search, 1, -1 do
                        local Object = Search[Index].Items and Search[Index].Items.Object

                        if Object and Object.Instance:IsDescendantOf(Container) then
                            table.remove(Search, Index)
                        end
                    end

                    Container:Destroy()
                else
                    Library.LuaGroupOrder = (Library.LuaGroupOrder or 0) + 1
                    Order = Library.LuaGroupOrder
                end

                local Group = setmetatable({Items = {}, Padding = Section.Padding, Tab = Section.Tab, Section = Section}, Library)
                local Elements = Section.Items.Elements:CreateElements({LayoutOrder = Order, Padding = Section.Padding}).Items.Elements

                Elements.Instance.Visible = false
                Group.Items.Elements = Elements
                Library.LuaGroups[Label] = Group

                Library:Connect(Elements.Instance.ChildAdded, function(Child)
                    if Child:IsA("GuiObject") then
                        Elements.Instance.Visible = true
                    end
                end)

                return Group
            end

            Library.ExecuteLua = function(self, Source, Name, Silent)
                local Label = Name and self:DoPathParts(Name) or "Executor"
                local Function, Error = loadstring(Source, "=" .. Label)

                if not Function then
                    self:Notify({Title = "Lua Error", Description = tostring(Error), Duration = 4})

                    return false
                end

                if Name then
                    self.LoadedLuas[Label] = true
                    self:RefreshListStatus()
                end

                local Group = self:GetLuaElements(Label)

                if Group and setfenv then
                    setfenv(Function, setmetatable({Elements = Group}, {__index = getfenv(Function)}))
                end

                task.spawn(Function, Group)

                if not Silent then
                    self:Notify({Title = "Lua Executed", Description = Name and "Executed lua '" .. Label .. "'" or "Executed script", Duration = 2})
                end

                return true
            end

            Library.AutoLoadLuas = function(self)
                for Name in self:GetLuaAutoloads() do
                    local Path = self:GetLuaPath(Name)

                    if isfile(Path) then
                        self:ExecuteLua(readfile(Path), Name, true)
                    end
                end
            end

                --BBBB
            Library.ExampleLua = [==[
local Lighting = game:GetService("Lighting")
local Defaults = {Ambient = Lighting.Ambient, Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime}
local Ambient = Color3.fromRGB(255, 255, 255)
local Bright = false

local Refresh = function()
    Lighting.Ambient = Bright and Ambient or Defaults.Ambient
end

local Fullbright = Elements:AddToggle({Text = "Fullbright", Flag = "Example Fullbright", Callback = function(Value)
    Bright = Value
    Refresh()
end})

Fullbright:AddColorPicker({Flag = "Example Ambient", Default = Ambient, Callback = function(Color)
    Ambient = Color
    Refresh()
end})

Elements:AddSlider({Text = "Brightness", Flag = "Example Brightness", Min = 0, Max = 5, Rounding = 0.1, Default = math.clamp(Defaults.Brightness, 0, 5), Callback = function(Value)
    Lighting.Brightness = Value
end})

Elements:AddDropdown({Text = "Time Of Day", Flag = "Example Time", Options = {"Default", "Morning", "Noon", "Evening", "Night"}, Default = "Default", Callback = function(Option)
    Lighting.ClockTime = ({Morning = 8, Noon = 14, Evening = 18, Night = 0})[Option] or Defaults.ClockTime
end})

Elements:AddInput({Text = "Message", Flag = "Example Message", Placeholder = "Message...", Default = "Hello From Lua"})

Elements:AddButton({Text = "Notify", Callback = function()
    Library:Notify({Title = "Example", Description = Library.Flags["Example Message"], Duration = 3})
end})
]==]

            Library.DoPathParts = function(self, Text)
                Text = tostring(Text or "Unknown")
                Text = string.gsub(Text, '[<>:"/\\|?*%c]', "_")
                Text = string.gsub(Text, "%s+", "_")
                Text = string.gsub(Text, "^_+", "")
                Text = string.gsub(Text, "_+$", "")

                if Text == "" then
                    return "Unknown"
                end

                return Text
            end

            Library.SetLoaded = function(self, Kind, Name)
                self["Loaded" .. Kind] = Name and self:DoPathParts(Name) or nil
                self:RefreshListStatus()
            end

            Library.RefreshListStatus = function(self)
                for _, List in {Library.ConfigList, Library.ThemeList, Library.LuaList} do
                    if List then
                        List.RefreshStatus()
                    end
                end
            end

            Library.ListStatus = function(self, Loaded, Autoload)
                local Parts = {}

                if Loaded then
                    Parts[#Parts + 1] = "Loaded"
                end

                if Autoload then
                    Parts[#Parts + 1] = "Autoload"
                end

                return #Parts > 0 and table.concat(Parts, ", ") or nil
            end

            Library.GetAutoloadName = function(self)
                return string.match(readfile(self.Directory .. "/Autoload.txt"), "^%s*(.-)%s*$") or ""
            end

            Library.SetAutoloadName = function(self, Name)
                Name = string.match(tostring(Name or ""), "^%s*(.-)%s*$") or ""

                if Name ~= "" then
                    Name = self:DoPathParts(Name)
                end

                writefile(self.Directory .. "/Autoload.txt", Name)
                self:RefreshListStatus()

                return Name
            end

            Library.AutoLoad = function(self)
                local Name = self:GetAutoloadName()

                if Name == "" then
                    return false
                end

                local Path = self:GetConfigPath(Name)

                if not isfile(Path) then
                    return false
                end

                self:LoadConfig(readfile(Path))
                self:Refresh()
                self:SetLoaded("Config", Name)

                return true
            end

            Library.GetThemePath = function(self, Config)
                return string.format("%s/Themes/%s.cfg", self.Directory, self:DoPathParts(Config))
            end

            Library.SaveTheme = function(self, Config)
                local Theme = {}

                for Idx, Value in Preset do
                    local Flag = FlagsCache[Idx]

                    Theme[Idx] = {Transparency = 0, Color = Value:ToHex(), Animation = type(Flag) == "table" and Flag.Animation or "None"}
                end

                writefile(self:GetThemePath(Config), Services.HttpService:JSONEncode(Theme))
                self:Notify({Title = "Theme Saved", Description = "Saved theme '" .. self:DoPathParts(Config) .. "'", Duration = 2})
            end

            Library.DeleteTheme = function(self, Config)
                local Path = self:GetThemePath(Config)

                if isfile(Path) then
                    delfile(Path)
                    self:Notify({Title = "Theme Deleted", Description = "Deleted theme '" .. self:DoPathParts(Config) .. "'", Duration = 2})
                end
            end

            Library.UpdateThemingList = function(self)
                local List = {}

                for _, File in listfiles(Library.Directory .. "/Themes") do
                    local Name = string.match(File, "([^/\\]+)%.cfg$")

                    if Name then
                        List[#List + 1] = Name
                    end
                end

                table.sort(List)
                self.SetValues(List)
            end

            Library.GetThemeAutoloadName = function(self)
                local Path = self.Directory .. "/ThemeAutoload.txt"

                return isfile(Path) and string.match(readfile(Path), "^%s*(.-)%s*$") or ""
            end

            Library.SetThemeAutoloadName = function(self, Name)
                Name = string.match(tostring(Name or ""), "^%s*(.-)%s*$") or ""

                if Name ~= "" then
                    Name = self:DoPathParts(Name)
                end

                writefile(self.Directory .. "/ThemeAutoload.txt", Name)
                self:RefreshListStatus()

                return Name
            end

            Library.AutoLoadTheme = function(self)
                local Name = self:GetThemeAutoloadName()

                if Name == "" then
                    return false
                end

                local Path = self:GetThemePath(Name)

                if not isfile(Path) then
                    return false
                end

                self:LoadConfig(readfile(Path))
                self:Refresh()
                self:SetLoaded("Theme", Name)

                return true
            end

            Library.Refresh = function(self, Theme, Color, Live)
                if Theme == nil then
                    Library.LiveThemes = {}

                    for Key, Value in Preset do
                        for Property, Data in Themes.Utility[Key] do
                            for _, Object in Data do
                                if Object.Parent then
                                    Object[Property] = Value
                                end
                            end
                        end
                    end

                    self:RefreshChangingTheme()

                    return
                end

                local Utility = Themes.Utility[Theme]

                if not Utility or not Color then
                    return
                end

                local OldColor = Preset[Theme]
                local State = Live and Library.LiveThemes[Theme]

                if State then
                    local Objects, Properties, Seen = State.Objects, State.Properties, State.Seen

                    for Index = 1, #Objects do
                        local Object, Property = Objects[Index], Properties[Index]

                        if Object[Property] == OldColor then
                            Object[Property] = Color
                        end
                    end

                    for _ = 1, State.Step do
                        local Property = State.Names[State.Name]
                        local List = Utility[Property]

                        State.Index += 1

                        if not List or State.Index > #List then
                            State.Name = State.Name % #State.Names + 1
                            State.Index = 0
                        else
                            local Object = List[State.Index]

                            if not (Seen[Object] and Seen[Object][Property]) and Object.Parent and self:ColorsEqual(Object[Property], OldColor) then
                                Object[Property] = Color
                                Seen[Object] = Seen[Object] or {}
                                Seen[Object][Property] = true
                                Objects[#Objects + 1] = Object
                                Properties[#Properties + 1] = Property
                            end
                        end
                    end

                    Preset[Theme] = Color

                    if os.clock() - State.Handlers > 0.5 then
                        State.Handlers = os.clock()
                        self:RefreshChangingTheme()
                    end

                    return
                end

                local Objects, Properties, Seen, Names, Total = {}, {}, {}, {}, 0

                for Property, Data in Utility do
                    Names[#Names + 1] = Property
                    Total += #Data

                    for _, Object in Data do
                        if Object.Parent and self:ColorsEqual(Object[Property], OldColor) then
                            Object[Property] = Color

                            Seen[Object] = Seen[Object] or {}
                            Seen[Object][Property] = true
                            Objects[#Objects + 1] = Object
                            Properties[#Properties + 1] = Property
                        end
                    end
                end

                Library.LiveThemes[Theme] = Live and #Names > 0 and {Objects = Objects, Properties = Properties, Seen = Seen, Names = Names, Name = 1, Index = 0, Step = math.max(math.ceil(Total / 12), 40), Handlers = os.clock()} or nil
                Preset[Theme] = Color

                self:RefreshChangingTheme()
            end

            Library.NextFlag = function(self)
                self.FlagCount += 1

                return "Flag " .. tostring(self.FlagCount)
            end

            Library.IsLayoutFlagValue = function(self, Value)
                return type(Value) == "table" and Value.X ~= nil and Value.Y ~= nil and Value.Key == nil and Value.Transparency == nil
            end

            Library.ResetMenuPositions = function(self)
                for Flag, Layout in self.DefaultMenuLayouts do
                    FlagsCache[Flag] = table.clone(Layout)
                    ConfigFlags[Flag](table.clone(Layout))
                end
            end
        end

        do
            Library.Thread = function(self, Function)
                local Thread = coroutine.create(Function)

                coroutine.wrap(function()
                    coroutine.resume(Thread)
                end)()

                table.insert(self.Threads, Thread)

                return Thread
            end

            Library.Connect = function(self, Signal, Callback)
                local ConnectionInfo = {}
                local Wrapped = Callback
                if type(Callback) == "function" then
                    Wrapped = function(...)
                        WithPluginIdentity(Callback, ...)
                    end
                end

                Library:Thread(function()
                    ConnectionInfo.Connection = Signal:Connect(Wrapped)
                end)

                table.insert(self.Connections, ConnectionInfo)

                return ConnectionInfo
            end

            Library.Unload = function(self)
                repeat task.wait() until #self.Notifications == 0

                for _, Value in self.Connections do
                    if Value.Connection then
                        Value.Connection:Disconnect()
                    end
                end

                for Connection in self.Drags do
                    Connection:Disconnect()
                end

                for _, Value in self.Threads do
                    coroutine.close(Value)
                end

                if self.MouseIconState ~= nil then
                    Services.UserInputService.MouseIconEnabled = self.MouseIconState
                end

                for _, Instance in self.Bin do
                    Instance:Destroy()
                end

                getgenv().Library = nil
            end
        end
    end

    do
        Library.HUD = Library:Create("ScreenGui", {Parent = Hui; Enabled = true; ZIndexBehavior = Enum.ZIndexBehavior.Sibling; IgnoreGuiInset = true; DisplayOrder = 2})
        Library.Items = Library:Create("ScreenGui", {Parent = Hui; Enabled = true; ZIndexBehavior = Enum.ZIndexBehavior.Sibling; IgnoreGuiInset = true; DisplayOrder = 3})
        Library.MenuGroup = Library:Create("Frame", {Parent = Library.Items.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0)})
        Library.ElementsGui = Library:Create("ScreenGui", {Parent = Hui; Enabled = true; ZIndexBehavior = Enum.ZIndexBehavior.Sibling; IgnoreGuiInset = true; DisplayOrder = 5})
        Library.TopHUD = Library:Create("ScreenGui", {Parent = Hui; Enabled = true; ZIndexBehavior = Enum.ZIndexBehavior.Sibling; IgnoreGuiInset = true; DisplayOrder = 4})
        Library.Overlay = Library:Create("ScreenGui", {Parent = Hui; Enabled = true; ZIndexBehavior = Enum.ZIndexBehavior.Sibling; IgnoreGuiInset = true; DisplayOrder = 6})
        Library.Other = Library:Create("ScreenGui", {Parent = Hui; Enabled = false; ZIndexBehavior = Enum.ZIndexBehavior.Sibling; IgnoreGuiInset = true; DisplayOrder = 1})
        Library.CursorGui = Library:Create("ScreenGui", {Parent = Hui; Enabled = true; ZIndexBehavior = Enum.ZIndexBehavior.Sibling; IgnoreGuiInset = true; DisplayOrder = 100})

        Library.Cursor = Library:Create("Frame", {Parent = Library.CursorGui.Instance; Visible = false; BackgroundTransparency = 1; Size = Offset(16, 16); ZIndex = 9999})
        Library.MouseImage = Library:Create("ImageLabel", {Parent = Library.Cursor.Instance; Image = Images.Cursor; ImageColor3 = Preset.Accent; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); ZIndex = 9999}):Themify("Accent", "ImageColor3")
        Library:Create("UIGradient", {Parent = Library.MouseImage.Instance; Rotation = 90; Color = Gradients.Cursor})

        Library.UpdateCursor = function(self)
            local Window = Library.CurrentWindow
            local Show = Window ~= nil and Window.Open == true and Library.CustomCursor and not Mobile

            if Show then
                if Library.MouseIconState == nil then
                    Library.MouseIconState = Services.UserInputService.MouseIconEnabled
                end

                Services.UserInputService.MouseIconEnabled = false
            elseif Library.MouseIconState ~= nil then
                Services.UserInputService.MouseIconEnabled = Library.MouseIconState
                Library.MouseIconState = nil
            end

            Library.Cursor.Instance.Visible = Show
        end

        Library.GetSavedMenuBind = function(self)
            local Path = Library.Directory .. "/MenuBind.txt"

            if not isfile(Path) then
                return nil
            end

            local Key = Library:ConvertEnum(string.match(readfile(Path), "^%s*(.-)%s*$"))

            return typeof(Key) == "EnumItem" and Key or nil
        end

        Library.SaveMenuBind = function(self, Key)
            if typeof(Key) == "EnumItem" and Key ~= Library.SavedMenuBind then
                Library.SavedMenuBind = Key
                writefile(Library.Directory .. "/MenuBind.txt", tostring(Key))
            end
        end

        Library.GetClipboard = function(self)
            local Read = getclipboard or fromclipboard

            if type(Read) ~= "function" then
                return nil
            end

            local Ok, Text = pcall(Read)

            return Ok and type(Text) == "string" and Text ~= "" and Text or nil
        end

        Library.SetMenuVisible = function(self, Bool)
            local Window = Library.CurrentWindow

            Bool = Bool ~= false

            if Window.Open == Bool then
                return
            end

            Window.Open = Bool
            Library.MenuGroup.Instance.Visible = Bool
            Library.ElementsGui.Instance.Enabled = Bool

            if not Bool then
                Library:ClosePopups()

                if Window.CloseSearch then
                    Window.CloseSearch(true)
                end
            end

            Library:UpdateCursor()
        end

        Library.ClosePopups = function(self, Except)
            for _, Popup in {Library.DropdownPopup, Library.ColorpickerPopup, Library.KeypickerPopup} do
                if Popup and Popup ~= Except and Popup.Open then
                    Popup.Close()
                end
            end
        end

        Library.SetKeybindListVisibility = function(self, Bool)
            Library.CurrentWindow.KeybindListVisible = Bool ~= false

            Library:RefreshKeybindList()
        end

        Library.SetSpectatorListVisibility = function(self, Bool)
            Library.CurrentWindow.SpectatorListVisible = Bool ~= false

            Library:RefreshSpectators()
        end

        Library.SetWatermarkVisibility = function(self, Bool)
            Library.CurrentWindow.WatermarkVisible = Bool ~= false
            Library.CurrentWindow.Items.WatermarkHolder:Fade(Library.CurrentWindow.WatermarkVisible)
        end

        Library.SetMobileButtonVisibility = function(self, Bool)
            Library.CurrentWindow.MobileButtonVisible = Bool ~= false
            Library.CurrentWindow.Items.MobileHolder:Fade(Library.CurrentWindow.MobileButtonVisible)
        end

        Library.Snow = {Enabled = false, Amount = 150, Speed = 1, Size = 6, Sway = 30, Opacity = 100, Time = 0, Flakes = {}}

        local ResetFlake = function(Flake, Top)
            local Snow = Library.Snow
            local Viewport = Camera.ViewportSize
            local Size = math.max(1, math.round(Snow.Size * Flake.Scale))

            Flake.X = math.random() * Viewport.X
            Flake.Y = Top and -Size or math.random() * Viewport.Y
            Flake.Fall = 30 + math.random() * 50
            Flake.Phase = math.random() * math.pi * 2
            Flake.Frequency = 0.3 + math.random() * 0.6
            Flake.Drift = 0.4 + math.random() * 0.6

            Flake.Frame.Size = Offset(Size, Size)
            Flake.Frame.BackgroundTransparency = 1 - Flake.Alpha * Snow.Opacity / 100
        end

        Library.SetSnow = function(self, Data)
            local Snow = Library.Snow

            for Key, Value in Data do
                Snow[Key] = Value
            end

            if not Library.SnowLayer then
                Library.SnowLayer = Library:Create("Frame", {Parent = Library.HUD.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); ZIndex = 0})
            end

            local Count = Snow.Enabled and math.round(Snow.Amount) or 0

            while #Snow.Flakes < Count do
                local Frame = Instance.new("Frame")

                Frame.AnchorPoint = Vec(0.5, 0.5)
                Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                Frame.BorderSizePixel = 0
                Instance.new("UICorner", Frame).CornerRadius = UDim.new(1, 0)

                local Flake = {Frame = Frame, Scale = 0.3 + math.random() * 0.7, Alpha = 0.3 + math.random() * 0.7}

                ResetFlake(Flake, false)
                Frame.Parent = Library.SnowLayer.Instance
                table.insert(Snow.Flakes, Flake)
            end

            while #Snow.Flakes > Count do
                table.remove(Snow.Flakes).Frame:Destroy()
            end

            if Data.Size or Data.Opacity then
                for _, Flake in Snow.Flakes do
                    local Size = math.max(1, math.round(Snow.Size * Flake.Scale))

                    Flake.Frame.Size = Offset(Size, Size)
                    Flake.Frame.BackgroundTransparency = 1 - Flake.Alpha * Snow.Opacity / 100
                end
            end

            Library.SnowLayer.Instance.Visible = Snow.Enabled
        end

        Library.UpdateSnow = function(self, dt)
            local Snow = Library.Snow

            if not Snow.Enabled then
                return
            end

            Snow.Time += dt

            local Bottom = Camera.ViewportSize.Y

            for _, Flake in Snow.Flakes do
                Flake.Y += Flake.Fall * (0.5 + Flake.Scale) * Snow.Speed * dt

                if Flake.Y > Bottom + Snow.Size then
                    ResetFlake(Flake, true)
                end

                Flake.Frame.Position = Offset(Flake.X + math.sin(Flake.Phase + Snow.Time * Flake.Frequency) * Snow.Sway * Flake.Drift, Flake.Y)
            end
        end

        Library.SetButtonVisual = function(self, Bool, Immediate)
            self.Items.Title:Apply({TextColor3 = Bool and Preset.TextColor or Preset.Unselected}, Immediate)

            if self.Items.TitlePadding then
                self.Items.TitlePadding:Apply({PaddingLeft = UDim.new(0, Bool and 12 or 4)}, Immediate)
            end
        end

        Library.OpenTab = function(self)
            local Window = self.Window
            local OldTab = Window.TabInfo

            if OldTab == self then
                return
            end

            if OldTab then
                OldTab:SetButtonVisual(false)
                OldTab.Items.TabPage.Instance.Visible = false
            end

            Window.TabInfo = self

            self:SetButtonVisual(true)
            self.Items.TabPage.Instance.Visible = true

            Window.UpdateIndicator()

            if Window.ScrollToTab then
                Window.ScrollToTab()
            end

            local Page = self.PageInfo or self.Pages[1]
            self.PageInfo = nil
            Page:OpenPage()
        end

        Library.OpenPage = function(self)
            local Tab = self.ParentTab
            local OldPage = Tab.PageInfo

            if OldPage == self then
                return
            end

            if OldPage then
                OldPage:SetButtonVisual(false)
                OldPage.Items.Page.Instance.Visible = false
                OldPage.Items.Actions.Instance.Visible = false
            end

            Tab.PageInfo = self

            self:SetButtonVisual(true)
            self.Items.Actions.Instance.Visible = true
            self.Items.Page.Instance.Visible = true

            Tab.UpdateIndicator()

            if Tab.ScrollToPage then
                Tab.ScrollToPage(OldPage == nil)
            end

            for _, Padding in self.Items.ColumnPaddings do
                Padding.Instance.PaddingTop = UDim.new(0, 8)
                Padding:Tween({PaddingTop = UDim.new(0, 0)})
            end

            Library:ClosePopups()

            local GearPanel = Library.CurrentWindow and Library.CurrentWindow.GearPanel

            if GearPanel and GearPanel.Active and GearPanel.Active.Tab ~= self then
                GearPanel.Set(nil)
            end
        end

        Library:RegisterThemeRefresh(function()
            local Window = Library.CurrentWindow

            if not Window then
                return
            end

            for _, Tab in Window.Tabs do
                Tab:SetButtonVisual(Window.TabInfo == Tab, true)

                for _, Page in Tab.Pages do
                    Page:SetButtonVisual(Tab.PageInfo == Page, true)
                end
            end
        end)

        Library:RegisterThemeRefresh(function()
            for Instance, Text in Library.RichLabels do
                if Instance.Parent then
                    Instance.Text = Library:Rich(Text)
                end
            end
        end)

        Library.CreateElements = function(self, Data)
            Data = Data or {}

            local Cfg = {
                Items = {},
            }

            local Items = Cfg.Items; do
                if Data.Scrolling then
                    Items.Elements = Library:Create("ScrollingFrame", {Parent = self.Instance; LayoutOrder = Data.LayoutOrder or 0; Active = true; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticCanvasSize = Enum.AutomaticSize.Y; CanvasSize = Pos(0, 0, 0, 0); ScrollBarThickness = 3; ScrollingDirection = Enum.ScrollingDirection.Y; ElasticBehavior = Enum.ElasticBehavior.Never; TopImage = Images.Scroll; MidImage = Images.Scroll; BottomImage = Images.Scroll})
                    Library:Create("UIFlexItem", {Parent = Items.Elements.Instance; FlexMode = Enum.UIFlexMode.Fill})
                else
                    Items.Elements = Library:Create("Frame", {Parent = self.Instance; LayoutOrder = Data.LayoutOrder or 0; BackgroundTransparency = 1; Size = Pos(1, 0, Data.Fill and 1 or 0, 0); AutomaticSize = Data.Fill and Enum.AutomaticSize.None or Enum.AutomaticSize.Y})

                    if Data.Fill then
                        Library:Create("UIFlexItem", {Parent = Items.Elements.Instance; FlexMode = Enum.UIFlexMode.Fill})
                    end
                end

                Items.UIListLayout = Library:Create("UIListLayout", {Parent = Items.Elements.Instance; Padding = UDim.new(0, Data.Padding or 8); SortOrder = Enum.SortOrder.LayoutOrder; HorizontalAlignment = Data.HorizontalAlignment or Enum.HorizontalAlignment.Left; VerticalAlignment = Data.VerticalAlignment or Enum.VerticalAlignment.Top})
                Items.UIPadding = Library:Create("UIPadding", {Parent = Items.Elements.Instance; PaddingTop = UDim.new(0, Data.PaddingTop or 0); PaddingBottom = UDim.new(0, Data.PaddingBottom or 0); PaddingRight = UDim.new(0, Data.PaddingRight or (Data.Scrolling and 9 or 0)); PaddingLeft = UDim.new(0, Data.PaddingLeft or 0)})
            end

            return setmetatable(Cfg, Library)
        end

        Library.TitleColor = function(self, Cfg)
            if Cfg.Highlighted then
                return Preset.Accent
            end

            if Cfg.Danger then
                return Preset.Danger
            end

            if Cfg.Warning then
                return Preset.Warning
            end

            return Cfg.Dimmed and Preset.Unselected or Preset.TextColor
        end

        Library.IsLocked = function(self, Cfg)
            -- Premium and Paid keys are equivalent unlocks.
            if Library.Premium or Library.Paid then
                return false
            end

            return Cfg.Premium == true or Cfg.Paid == true
        end

        Library.PremiumBlocked = function(self, Cfg)
            if tick() - (Cfg.PremiumTick or 0) < 2 then
                return
            end

            Cfg.PremiumTick = tick()

            local Premium = Cfg.Premium == true
            local Title = string.gsub(tostring(Cfg.Text or "This"), "<[^>]+>", "")

            Library:Notify({Title = Title .. (Premium and " is a Premium feature" or " is a Paid feature"), Description = Premium and Library.PremiumText or Library.PaidText, Duration = 4})
        end

        Library.CreateObject = function(self, Cfg)
            local Items = Cfg.Items

            Items.Object = Library:Create("TextButton", {Parent = self.Items.Elements.Instance; BackgroundTransparency = Library.Debug and 0 or 1; BackgroundColor3 = Color3.fromRGB(255, 0, 0); Size = Pos(self.Horizontal and 0 or 1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
            Items.ObjectLayout = Library:Create("UIListLayout", {Parent = Items.Object.Instance; Padding = UDim.new(0, Cfg.Description and 7 or 5); SortOrder = Enum.SortOrder.LayoutOrder})
        end

        Library.CreateRow = function(self, Cfg, Data)
            Data = Data or {}

            local Items = Cfg.Items

            self:CreateObject(Cfg)

            Items.Row = Library:Create("Frame", {Parent = Items.Object.Instance; LayoutOrder = 1; Visible = Cfg.Text ~= nil or Cfg.Description ~= nil; BackgroundTransparency = 1; Size = Pos(1, 0, 0, Cfg.Description and 0 or (Data.Height or 20)); AutomaticSize = Enum.AutomaticSize.Y})
            Library:Create("UIListLayout", {Parent = Items.Row.Instance; FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
            Items.Info = Library:Create("Frame", {Parent = Items.Row.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(0, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
            Library:Create("UIFlexItem", {Parent = Items.Info.Instance; FlexMode = Enum.UIFlexMode.Fill})
            Library:Create("UIListLayout", {Parent = Items.Info.Instance; Padding = UDim.new(0, 2); SortOrder = Enum.SortOrder.LayoutOrder})
            Items.Title = Library:Create("TextLabel", {Parent = Items.Info.Instance; LayoutOrder = 1; Text = Cfg.Text or ""; TextXAlignment = Enum.TextXAlignment.Left; TextWrapped = Data.Wrap == true; TextTruncate = Data.Wrap and Enum.TextTruncate.None or Enum.TextTruncate.AtEnd; BackgroundTransparency = 1; Size = Pos(1, 0, 0, Cfg.Description and 15 or (Data.Height or 20)); AutomaticSize = Enum.AutomaticSize.Y}):Themify("TextColor", "TextColor3"):Themify("Unselected", "TextColor3"):Themify("Accent", "TextColor3"):Themify("Warning", "TextColor3"):Themify("Danger", "TextColor3")
            Library:Create("UIPadding", {Parent = Items.Title.Instance; PaddingBottom = UDim.new(0, Cfg.Description and 0 or (Data.Bottom or 2))})

            if Cfg.Description then
                Items.Description = Library:Create("TextLabel", {Parent = Items.Info.Instance; LayoutOrder = 2; Text = Cfg.Description; TextSize = 13; TextColor3 = Preset.Unselected; TextWrapped = true; TextXAlignment = Enum.TextXAlignment.Left; TextYAlignment = Enum.TextYAlignment.Top; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y}):Themify("Unselected", "TextColor3")
                Library:Create("UIPadding", {Parent = Items.Info.Instance; PaddingRight = UDim.new(0, 12)})
            end

            Items.Right = Library:Create("Frame", {Parent = Items.Row.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(0, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.XY})
            Items.RightLayout = Library:Create("UIListLayout", {Parent = Items.Right.Instance; FillDirection = Enum.FillDirection.Horizontal; Padding = UDim.new(0, 8); SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})

            if Data.Wrap then
                Library:Connect(Items.Right.Instance.ChildAdded, function(Child)
                    if Child:IsA("GuiObject") then
                        Items.Title.Instance.TextWrapped = false
                        Items.Title.Instance.TextTruncate = Enum.TextTruncate.AtEnd
                    end
                end)
            end

            Cfg.UpdateTitle = function(Immediate)
                Items.Title:Apply({TextColor3 = Library:TitleColor(Cfg)}, Immediate)
            end

            Library:RegisterThemeRefresh(function()
                Cfg.UpdateTitle(true)
            end)

            Cfg.UpdateTitle(true)
        end

        Library.IsFontList = function(self, Options)
            if type(Options) ~= "table" or #Options < 2 then
                return false
            end

            for _, Option in Options do
                if Option ~= "Inter" and not Library.Fonts[Option] then
                    return false
                end
            end

            return true
        end

        Library.SetupElement = function(self, Default)
            Library.SetupCount = (rawget(Library, "SetupCount") or 0) + 1

            if self.Flag then
                PremiumFlags[self.Flag] = self.Premium == true
            end

            if self.Set and self.Flag then
                ConfigFlags[self.Flag] = Library:IsLocked(self) and function() end or self.Set
                self.Set(Default)
            end

            if self.Section and self.Text and self.Type and Library.CurrentWindow then
                table.insert(Library.CurrentWindow.SearchElements, self)
            end

            if not self.SetVisible then
                self.SetVisible = function(Bool)
                    self.Items.Object.Instance.Visible = Bool ~= false
                end
            end

            if self.Flag then
                Library.Elements[self.Flag] = self
            end

            for _, Name in {"Set", "SetVisible"} do
                local Function = rawget(self, Name)

                if type(Function) == "function" then
                    self[Name] = function(First, ...)
                        if First == self then
                            return Function(...)
                        end

                        return Function(First, ...)
                    end
                end
            end
        end

        Library.IsElementReachable = function(self, Element)
            local Stop = Element.Section.Items.Content.Instance
            local Instance = Element.Items.Object.Instance

            while Instance and Instance ~= Stop do
                if Instance:IsA("GuiObject") and not Instance.Visible then
                    return false
                end

                Instance = Instance.Parent
            end

            return Instance == Stop
        end

        Library.GetElementPath = function(self, Element)
            local Page = Element.Tab
            local Parts = {Library:TranslateText(Page.ParentTab.Text)}

            if not Page.Implicit then
                Parts[#Parts + 1] = Library:TranslateText(Page.Text)
            end

            Parts[#Parts + 1] = Library:TranslateText(Element.Section.Text) .. " - " .. Element.Type

            return (string.gsub(table.concat(Parts, " / "), "<[^>]+>", ""))
        end

        Library.OpenElement = function(self, Element)
            local Page = Element.Tab
            local Section = Element.Section
            local Host = Element.Owner or Element

            if not (Page and Page.ParentTab and Section) then
                return
            end

            Page.ParentTab:OpenTab()
            Page:OpenPage()

            if Section.Collapsed then
                Section.SetCollapsed(false, true)
            end

            local Target = Host.Items.Object.Instance
            local Scrollers = {{Section.Items.Elements.Instance, Target}, {Page.Items.Page.Instance, Target}}

            if Section.IsGear then
                local Owner = Section.Owner
                local OwnerTarget = Owner.Items.Object.Instance

                Section.OpenGear()
                Scrollers = {{Section.Items.Elements.Instance, Target}, {Page.Items.Page.Instance, OwnerTarget}}

                if Owner.Section and Owner.Section.Items and Owner.Section.Items.Elements then
                    table.insert(Scrollers, 2, {Owner.Section.Items.Elements.Instance, OwnerTarget})
                end
            end

            task.spawn(function()
                Services.RunService.Heartbeat:Wait()

                for _, Pair in Scrollers do
                    local Scroller, Target = Pair[1], Pair[2]

                    if Scroller:IsA("ScrollingFrame") then
                        local Y = Target.AbsolutePosition.Y - Scroller.AbsolutePosition.Y + Scroller.CanvasPosition.Y
                        local Max = math.max(0, Scroller.AbsoluteCanvasSize.Y - Scroller.AbsoluteWindowSize.Y)

                        Scroller.CanvasPosition = Vec(0, math.clamp(math.round(Y - Scroller.AbsoluteWindowSize.Y / 2 + Target.AbsoluteSize.Y / 2), 0, Max))
                    end
                end

                if Host.UpdateTitle then
                    Host.Highlighted = true
                    Host.UpdateTitle()

                    task.wait(1)

                    Host.Highlighted = false
                    Host.UpdateTitle()
                end
            end)
        end

        Library.UpdateSlider = function(self, Input)
            local Holder = self.Items.Outline.Instance
            local Size = math.clamp((Input.Position.X - Holder.AbsolutePosition.X - 4.5) / math.max(Holder.AbsoluteSize.X - 9, 1), 0, 1)

            self.Set(((self.Max - self.Min) * Size) + self.Min)
        end

        Library.UpdateMarquees = function(self, dt)
            self.MarqueeDelta += dt

            if self.MarqueeDelta < 1 / 60 then
                return
            end

            local Step = self.MarqueeDelta - self.MarqueeDelta % (1 / 60)
            self.MarqueeDelta -= Step

            if not (self.CurrentWindow and self.CurrentWindow.Open) then
                return
            end

            for _, Marquee in self.Marquees do
                local Overflow = (Marquee.Paused and Marquee.Paused()) and 0 or math.max(Marquee.Label.TextBounds.X - Marquee.Label.AbsoluteSize.X + (Marquee.Inset or 0), 0)
                local Offset = Marquee.Offset

                if Overflow == 0 then
                    Offset = 0
                    Marquee.Direction = 1
                    Marquee.Hold = 1
                elseif Marquee.Hold > 0 then
                    Marquee.Hold -= Step
                    Offset = math.min(Offset, Overflow)
                else
                    Offset = math.clamp(Offset + Marquee.Direction * 25 * Step, 0, Overflow)

                    if Offset == 0 or Offset == Overflow then
                        Marquee.Direction = Offset == 0 and 1 or -1
                        Marquee.Hold = 1
                    end
                end

                if Offset ~= Marquee.Offset or Overflow ~= Marquee.Overflow then
                    Marquee.Offset = Offset
                    Marquee.Overflow = Overflow

                    Marquee.Padding.PaddingLeft = UDim.new(0, (Marquee.Left or 0) - math.round(Offset))
                    Marquee.Gradient.Transparency = Overflow > 0 and NumSeq{NumKey(0, math.min(Offset / 10, 1)), NumKey(0.12, 0), NumKey(0.88, 0), NumKey(1, math.min((Overflow - Offset) / 10, 1))} or NumSeq{NumKey(0, 0), NumKey(1, 0)}
                end
            end
        end

        Library.Fonts = {
            ["Inter"] = {Id = "InterSemibold.ttf", Url = "https://raw.githubusercontent.com/sametexe001/luas/main/fonts/InterSemibold.ttf", Weight = 200, Style = "normal"},
            ["Tahoma"] = {Id = "Tahoma.ttf", Url = "https://github.com/LuckyHub1/LuckyHub/raw/main/zekton_rg.ttf", Weight = 200, Style = "normal"},
            ["Minecraftia"] = {Id = "Minecraftia.ttf", Url = "https://github.com/LuckyHub1/LuckyHub/raw/refs/heads/main/Minecraftia.ttf", Weight = 200, Style = "normal"},
            ["Silkscreen"] = {Id = "Silkscreen.ttf", Url = "https://github.com/LuckyHub1/LuckyHub/raw/refs/heads/main/Silkscreen.ttf", Weight = 200, Style = "normal"},
            ["ProggyClean"] = {Id = "ProggyClean.ttf", Url = "https://github.com/LuckyHub1/LuckyHub/raw/main/ProggyClean.ttf", Weight = 200, Style = "normal"},
            ["Made Bold"] = {Id = "MadeBold.otf", Url = "https://raw.githubusercontent.com/ccrrrr1/V3/main/Fonts/Made_Bold%20(1).otf", Weight = 200, Style = "normal"},
            ["Cenobyte"] = {Id = "cenobyte.ttf", Url = "https://raw.githubusercontent.com/Ifykyklolololol/duwhjadiuawhdoiuadioajdoiawjdaoijdwoijawd/main/cenobyte.ttf", Weight = 200, Style = "normal"},
            ["04B 30"] = {Id = "04B_30__.TTF", Url = "https://raw.githubusercontent.com/Ifykyklolololol/duwhjadiuawhdoiuadioajdoiawjdaoijdwoijawd/main/04B_30__.TTF", Weight = 200, Style = "normal"},
            ["Kiwi Soda"] = {Id = "KiwiSoda.ttf", Url = "https://raw.githubusercontent.com/Ifykyklolololol/duwhjadiuawhdoiuadioajdoiawjdaoijdwoijawd/main/KiwiSoda.ttf", Weight = 200, Style = "normal"},
            ["Malam Poek"] = {Id = "Malam Poek.ttf", Url = "https://raw.githubusercontent.com/Ifykyklolololol/duwhjadiuawhdoiuadioajdoiawjdaoijdwoijawd/main/Malam%20Poek.ttf", Weight = 200, Style = "normal"},
            ["Starborn"] = {Id = "Starborn.ttf", Url = "https://raw.githubusercontent.com/Ifykyklolololol/duwhjadiuawhdoiuadioajdoiawjdaoijdwoijawd/main/Starborn.ttf", Weight = 200, Style = "normal"},
            ["Consolas"] = {Id = "Consolas.ttf", Weight = 400, Style = "normal"},
        }

        Library.FontNames = {"Inter", "Tahoma", "Minecraftia", "Silkscreen", "ProggyClean", "Made Bold", "Cenobyte", "04B 30", "Kiwi Soda", "Malam Poek", "Starborn"}

        Library.GetFont = function(self, Name)
            if typeof(Name) == "Font" then
                return Name
            end

            local Info = Library.Fonts[Name]

            if Name == "Inter" or not Info then
                return Fonts.SemiBold
            end

            if Library.FontCache[Name] then
                return Library.FontCache[Name]
            end

            local Path = Library.Directory .. "/Fonts/" .. Info.Id

            if not isfile(Path) then
                if not Info.Url then
                    return Fonts.SemiBold
                end

                local Response = request({Url = Info.Url, Method = "GET"})

                if not (Response and Response.StatusCode == 200 and #Response.Body > 0) then
                    return Fonts.SemiBold
                end

                writefile(Path, Response.Body)
            end

            local Weight = Enum.FontWeight.Regular

            for _, Item in Enum.FontWeight:GetEnumItems() do
                if Item.Value == Info.Weight then
                    Weight = Item
                end
            end

            local Family = Library.Directory .. "/Fonts/" .. Name .. ".font"

            writefile(Family, Services.HttpService:JSONEncode({name = Name, faces = {{name = "Regular", weight = Info.Weight, style = Info.Style, assetId = getcustomasset(Path)}}}))

            Library.FontCache[Name] = Font.new(getcustomasset(Family), Weight, Info.Style == "italic" and Enum.FontStyle.Italic or Enum.FontStyle.Normal)

            return Library.FontCache[Name]
        end

        Library.PreloadFont = function(self, Face)
            if typeof(Face) ~= "Font" then
                return
            end

            local Key = Face.Family .. Face.Weight.Name .. Face.Style.Name

            if Library.LoadedFaces[Key] then
                return
            end

            local Params = Instance.new("GetTextBoundsParams")

            Params.Text = "Ag"
            Params.Font = Face
            Params.Size = 15
            Params.Width = 1000

            if pcall(Services.TextService.GetTextBoundsAsync, Services.TextService, Params) then
                Library.LoadedFaces[Key] = true
            end
        end

        Library.OnFontChanged = function(self, Listener)
            table.insert(Library.FontListeners, Listener)
        end

        Library.FireFontListeners = function(self)
            for _, Listener in Library.FontListeners do
                task.spawn(Listener)
            end
        end

        Library.SetMenuFont = function(self, Name)
            local Face = Library:GetFont(Name)

            Library:PreloadFont(Face)

            Library.MenuFont = Name
            Library.MenuFonts = Face ~= Fonts.SemiBold and {SemiBold = Face, Medium = Face} or nil

            for Object, Weight in Library.TextObjects do
                if not Library.FontExempt[Object] then
                    Object.FontFace = Library.MenuFonts and Library.MenuFonts[Weight] or Fonts[Weight]
                end
            end

            Library:FireFontListeners()
        end

        Library.SetFontSize = function(self, Size)
            Library.FontSizeOffset = math.round(tonumber(Size) or 15) - 15

            for Object, Base in Library.TextSizes do
                if not Library.FontExempt[Object] then
                    Object.TextSize = Base + Library.FontSizeOffset
                end
            end

            Library:FireFontListeners()
        end

        Library.UpdatePreviews = function(self, dt)
            self.PreviewDelta += dt

            if self.PreviewDelta < 1 / 60 then
                return
            end

            local Step = self.PreviewDelta - self.PreviewDelta % (1 / 60)
            self.PreviewDelta -= Step

            for _, Preview in self.Previews do
                Preview.Step(Step)
            end
        end

        Library.UpdateAnimatedColorpickers = function(self, dt)
            self.ColorpickerDelta += dt

            if self.ColorpickerDelta < 1 / 60 then
                return
            end

            self.ColorpickerDelta %= 1 / 60

            local Time = tick()

            for _, Cfg in self.AnimatedColorpickers do
                Cfg.Animate(Time)
            end
        end

        Library.CreateOption = function(self, Data)
            local Option = setmetatable({Items = {}, Selected = false, Hovered = false, Height = Data.Height or 34}, Library)
            local Items = Option.Items

            Items.Option = Library:Create("TextButton", {Parent = self.Instance; BackgroundColor3 = Preset.OtherBackgrounds; BackgroundTransparency = 1; ClipsDescendants = true; Size = Pos(1, 0, 0, Option.Height)}):Themify("OtherBackgrounds", "BackgroundColor3")
            Library:Create("UICorner", {Parent = Items.Option.Instance; CornerRadius = UDim.new(0, 4)})
            Items.Title = Library:Create("TextLabel", {Parent = Items.Option.Instance; Text = ""; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; TextTruncate = Enum.TextTruncate.AtEnd; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); RichText = false}):Themify("Unselected", "TextColor3"):Themify("TextColor", "TextColor3")
            Items.TitlePadding = Library:Create("UIPadding", {Parent = Items.Title.Instance; PaddingBottom = UDim.new(0, 2); PaddingLeft = UDim.new(0, 8); PaddingRight = UDim.new(0, 8)})
            Library:Create("UIGradient", {Parent = Items.Option.Instance; Rotation = 90; Color = Data.Gradient or Gradients.Button})
            Items.Shadow = Library:Create("UIShadow", {Parent = Items.Option.Instance; BlurRadius = UDim.new(0, 20); Transparency = 1})

            if Data.Accent ~= false then
                Items.Accent = Library:Create("Frame", {Parent = Items.Option.Instance; BackgroundColor3 = Preset.Accent; Position = Pos(0, -6, 0, math.floor((Option.Height - 15) / 2)); Size = Offset(6, 15); ZIndex = 2}):Themify("Accent", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.Accent.Instance; CornerRadius = UDim.new(0, 2)})
                Library:Create("UIShadow", {Parent = Items.Accent.Instance; BlurRadius = UDim.new(0, 5); Color = Preset.Accent; Transparency = 0.84}):Themify("Accent", "Color")
                Library:Create("UIGradient", {Parent = Items.Accent.Instance; Rotation = 90; Color = Gradients.Bar})
            end

            Option.Update = function(Immediate)
                local Active = Option.Selected

                if Data.Background ~= false then
                    Items.Option:Apply({BackgroundTransparency = Active and 0 or 1}, Immediate)
                    Items.Shadow:Apply({Transparency = Active and 0.86 or 1}, Immediate)
                end
                Items.Title:Apply({TextColor3 = (Active or Option.Hovered) and Preset.TextColor or Preset.Unselected}, Immediate)

                if Data.Shift ~= false then
                    Items.TitlePadding:Apply({PaddingLeft = UDim.new(0, Active and 11 or 8)}, Immediate)
                end

                if Items.Accent then
                    Items.Accent:Apply({Position = Pos(0, Active and -3 or -6, 0, math.floor((Option.Height - 15) / 2))}, Immediate)
                end
            end

            Option.SetText = function(Text)
                Option.Text = Text
                Items.Title.Instance.Text = Text
            end

            Option.SetStatus = function(Text)
                if not Items.Status then
                    if not Text then
                        return
                    end

                    Items.Status = Library:Create("TextLabel", {Parent = Items.Option.Instance; Text = ""; TextColor3 = Preset.Inactive; TextXAlignment = Enum.TextXAlignment.Right; AnchorPoint = Vec(1, 0); BackgroundTransparency = 1; Position = Pos(1, -8, 0, 0); Size = Pos(0, 0, 1, 0); AutomaticSize = Enum.AutomaticSize.X; RichText = false}):Themify("Inactive", "TextColor3")
                    Library:Create("UIPadding", {Parent = Items.Status.Instance; PaddingBottom = UDim.new(0, 2)})

                    Items.Status:OnPropertyChange("AbsoluteSize", function()
                        local Status = Items.Status.Instance

                        Items.TitlePadding.Instance.PaddingRight = UDim.new(0, Status.Visible and math.ceil(Status.AbsoluteSize.X) + 16 or 8)
                    end)
                end

                Items.Status.Instance.Text = Text or ""
                Items.Status.Instance.Visible = Text ~= nil
                Items.TitlePadding.Instance.PaddingRight = UDim.new(0, Text and math.ceil(Items.Status.Instance.AbsoluteSize.X) + 16 or 8)
            end

            Option.SetSelected = function(Bool, Immediate)
                if Option.Selected == Bool and not Immediate then
                    return
                end

                Option.Selected = Bool
                Option.Update(Immediate)
            end

            Option.SetHovered = function(Bool)
                if Option.Hovered == Bool then
                    return
                end

                Option.Hovered = Bool
                Option.Update()
            end

            Items.Option:OnHover(function()
                Option.SetHovered(true)
            end, function()
                Option.SetHovered(false)
            end)

            Items.Option:OnClick(function()
                if Option.Callback and Option.Text then
                    Option.Callback(Option.Text)
                end
            end)

            Library:RegisterThemeRefresh(function()
                Option.Update(true)
            end)

            Option.Update(true)

            return Option
        end

        Library.GetDropdownPopup = function(self)
            if Library.DropdownPopup then
                return Library.DropdownPopup
            end

            local Popup = setmetatable({Open = false, Swiping = false, Items = {}, Options = {}, Pad = 20}, Library)
            local Items = Popup.Items

            Library.DropdownPopup = Popup

            Items.Holder = Library:Create("Frame", {Parent = Library.ElementsGui.Instance; Visible = false; BackgroundTransparency = 1; ClipsDescendants = true; Size = Offset(0, 0); ZIndex = 200})
            Items.DropdownHolder = Library:Create("Frame", {Parent = Items.Holder.Instance; Active = true; Position = Offset(20, 20); Size = Pos(0, 277, 0, 0); AutomaticSize = Enum.AutomaticSize.Y; BackgroundColor3 = Preset.SectionBackground; ZIndex = 200}):Themify("SectionBackground", "BackgroundColor3")
            Items.DropdownHolder:Panel({Corner = 4})
            Library:Create("UIPadding", {Parent = Items.DropdownHolder.Instance; PaddingTop = UDim.new(0, 6); PaddingBottom = UDim.new(0, 6); PaddingLeft = UDim.new(0, 6); PaddingRight = UDim.new(0, 6)})
            Library:Create("UIListLayout", {Parent = Items.DropdownHolder.Instance; Padding = UDim.new(0, 6); SortOrder = Enum.SortOrder.LayoutOrder})

            local Search = Items.DropdownHolder:SearchBox({LayoutOrder = 1; Background = "Background"; Placeholder = "Search..."; Callback = function()
                if not Popup.IgnoreSearch and Popup.Open then
                    Popup.Render()
                end
            end})

            Items.Search = Search.Search
            Items.Input = Search.Input

            Items.OptionsHolder = Library:Create("ScrollingFrame", {Parent = Items.DropdownHolder.Instance; LayoutOrder = 2; Active = true; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticCanvasSize = Enum.AutomaticSize.Y; CanvasSize = Pos(0, 0, 0, 0); ScrollBarThickness = 3; ScrollingDirection = Enum.ScrollingDirection.Y; ElasticBehavior = Enum.ElasticBehavior.Never; TopImage = Images.Scroll; MidImage = Images.Scroll; BottomImage = Images.Scroll})
            Library:Create("UIListLayout", {Parent = Items.OptionsHolder.Instance; Padding = UDim.new(0, 2); SortOrder = Enum.SortOrder.LayoutOrder})
            Items.OptionsPadding = Library:Create("UIPadding", {Parent = Items.OptionsHolder.Instance; PaddingRight = UDim.new(0, 9)})

            Popup.Holder = Items.Holder
            Popup.Popup = Items.DropdownHolder

            Items.DropdownHolder:OnPropertyChange("AbsoluteSize", function()
                Popup:FitPopup()
            end)

            Popup.Render = function(Immediate)
                local Owner = Popup.Owner

                if not Owner then
                    return
                end

                local Query = string.lower(Items.Input.Instance.Text)
                local Shown = 0

                for Index, Text in Owner.Options do
                    local Option = Popup.Options[Index]

                    if not Option then
                        Option = Items.OptionsHolder:CreateOption({Height = 34})
                        Option.Callback = function(Value)
                            if Popup.Owner then
                                Popup.Owner.Select(Value)
                            end
                        end

                        Popup.Options[Index] = Option
                    end

                    local Visible = Query == "" or string.find(string.lower(Text), Query, 1, true) ~= nil

                    Option.Items.Option.Instance.LayoutOrder = Index
                    Option.Items.Option.Instance.Visible = Visible
                    Option.SetText(Text)
                    Option.Hovered = false
                    Option.SetSelected(Owner.IsSelected(Text), Immediate)

                    if Visible then
                        Shown += 1
                    end
                end

                for Index = #Owner.Options + 1, #Popup.Options do
                    Popup.Options[Index].Items.Option.Instance.Visible = false
                    Popup.Options[Index].Text = nil
                end

                local Max = Owner.MaxOptions or 4
                local Count = math.min(Shown, Max)
                local Scrolling = Shown > Max
                local Height = Count > 0 and Count * 34 + (Count - 1) * 2 or 0

                Items.OptionsHolder.Instance.ScrollBarThickness = Scrolling and (Owner.ScrollBarThickness or 3) or 0
                Items.OptionsPadding.Instance.PaddingRight = UDim.new(0, Scrolling and (Owner.ScrollBarThickness or 3) > 0 and 9 or 0)
                Items.OptionsHolder.Instance.Visible = Shown > 0

                if not Scrolling then
                    Items.OptionsHolder.Instance.CanvasPosition = Vector2.zero
                end

                Items.OptionsHolder:Apply({Size = Pos(1, 0, 0, Height)}, Immediate)
            end

            Popup.Show = function(Owner)
                if Popup.Owner and Popup.Owner ~= Owner and Popup.Open and Popup.Owner.OnClose then
                    Popup.Owner.OnClose()
                end

                if not Owner.KeepPopups then
                    Library:ClosePopups(Popup)
                end

                Popup.Owner = Owner
                Popup.Open = true

                Items.DropdownHolder.Instance.Size = Pos(0, math.max(math.floor(Owner.Items.Outline.Instance.AbsoluteSize.X), Owner.MinWidth or 0), 0, 0)
                Items.Search.Instance.Visible = Owner.Search == true

                Popup.IgnoreSearch = true
                Items.Input.Instance.Text = ""
                Popup.IgnoreSearch = false

                Popup.Render(true)

                Popup.Place = function()
                    Popup:PlacePopup(Owner.Items.Outline.Instance, 6)
                end

                Popup:Swipe(true)
            end

            Popup.Close = function()
                if not Popup.Open then
                    return
                end

                Popup.Open = false
                Popup.ClosedAt = tick()
                Popup.ClosedPosition = Items.DropdownHolder.Instance.AbsolutePosition
                Popup.ClosedSize = Items.DropdownHolder.Instance.AbsoluteSize

                if Popup.Owner and Popup.Owner.OnClose then
                    Popup.Owner.OnClose()
                end

                Items.Input.Instance:ReleaseFocus()
                Popup:Swipe(false)
            end

            Popup.IsHovering = function(Position)
                if Popup.Open then
                    return Items.DropdownHolder:IsPointInside(Position)
                end

                if Popup.ClosedAt and tick() - Popup.ClosedAt < 0.1 then
                    local Corner, Size = Popup.ClosedPosition, Popup.ClosedSize

                    return Position.X >= Corner.X and Position.X <= Corner.X + Size.X and Position.Y >= Corner.Y and Position.Y <= Corner.Y + Size.Y
                end

                return false
            end

            Library:Connect(Services.UserInputService.InputBegan, function(Input)
                if not Popup.Open then
                    return
                end

                if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end

                local Position = Vec(Input.Position.X, Input.Position.Y)

                if Items.DropdownHolder:IsPointInside(Position) or (Popup.Owner and (Popup.Owner.Items.Outline:IsPointInside(Position) or Popup.Owner.Items.Object:IsPointInside(Position))) then
                    return
                end

                Popup.Close()
            end)

            Library:Connect(Services.UserInputService.InputChanged, function(Input)
                if Popup.Open and Input.UserInputType == Enum.UserInputType.MouseWheel and not Items.DropdownHolder:IsPointInside(Library:GetMousePosition()) and not (Popup.Owner and Popup.Owner.KeepPopups) then
                    Popup.Close()
                end
            end)

            return Popup
        end

        Library.NewKey = function(self)
            if self.Binding then
                return
            end

            task.wait()

            self.Listening = true
            self.UpdateVisual()

            self.Binding = Library:Connect(Services.UserInputService.InputBegan, function(Input)
                if Input.UserInputType ~= Enum.UserInputType.Keyboard and not Keys[Input.UserInputType] then
                    return
                end

                local Key = Input.UserInputType == Enum.UserInputType.Keyboard and Input.KeyCode or Input.UserInputType
                local Binding = self.Binding
                local Picked = Key == Enum.KeyCode.Backspace and Enum.KeyCode.Escape or Key

                if Binding and Binding.Connection then
                    Binding.Connection:Disconnect()
                end

                self.Listening = false

                task.spawn(function()
                    self.Set(Picked)
                end)

                task.defer(function()
                    if self.Binding == Binding then
                        self.Binding = nil
                    end
                end)
            end)
        end

        Library.CreateSwitch = function(self, Data)
            Data = Data or {}

            local Switch = setmetatable({Items = {}, Value = false}, Library)
            local Items = Switch.Items

            Items.Toggle = Library:Create("Frame", {Parent = self.Instance; LayoutOrder = Data.LayoutOrder or 2; BackgroundColor3 = Preset.OtherBackgrounds; BackgroundTransparency = 0.08; Size = Offset(40, 20)}):Themify("OtherBackgrounds", "BackgroundColor3"):Themify("Accent", "BackgroundColor3")
            Library:Create("UICorner", {Parent = Items.Toggle.Instance; CornerRadius = UDim.new(0, 10)})
            Items.Knob = Library:Create("Frame", {Parent = Items.Toggle.Instance; AnchorPoint = Vec(0.5, 0.5); BackgroundColor3 = Preset.Inactive; Position = Pos(0, 10, 0.5, 0); Size = Offset(14, 14)}):Themify("Inactive", "BackgroundColor3"):Themify("TextColor", "BackgroundColor3")
            Library:Create("UICorner", {Parent = Items.Knob.Instance; CornerRadius = UDim.new(0, 7)})
            Library:Create("UIShadow", {Parent = Items.Knob.Instance; BlurRadius = UDim.new(0, 5); Transparency = 0.86})
            Library:Create("UIGradient", {Parent = Items.Knob.Instance; Color = Gradients.Fill})
            Items.Gradient = Library:Create("UIGradient", {Parent = Items.Toggle.Instance; Rotation = 90; Color = Gradients.Element})
            Library:Create("UIShadow", {Parent = Items.Toggle.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})

            Switch.Set = function(Bool, Immediate)
                Switch.Value = Bool == true

                Items.Gradient.Instance.Color = Switch.Value and Gradients.Fill or Gradients.Element
                Items.Gradient.Instance.Rotation = Switch.Value and 0 or 90

                Items.Toggle:Apply({BackgroundColor3 = Switch.Value and Preset.Accent or Preset.OtherBackgrounds}, Immediate)
                Items.Knob:Apply({Position = Pos(0, Switch.Value and 30 or 10, 0.5, 0), BackgroundColor3 = Switch.Value and Preset.TextColor or Preset.Inactive}, Immediate)

                if Immediate then
                    Items.Knob.Instance.Size = Offset(14, 14)

                    return
                end

                Switch.StretchIdx = (Switch.StretchIdx or 0) + 1

                local Idx = Switch.StretchIdx

                Items.Knob:Tween({Size = Offset(20, 14)}, TweenInfo.new(Library.TweeningSpeed * 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)).Completed:Connect(function()
                    if Switch.StretchIdx ~= Idx then
                        return
                    end

                    Items.Knob:Tween({Size = Offset(14, 14)}, TweenInfo.new(Library.TweeningSpeed * 0.7, Library.EasingStyle, Enum.EasingDirection.Out))
                end)
            end

            Library:RegisterThemeRefresh(function()
                Switch.Set(Switch.Value, true)
            end)

            Switch.Set(Data.Default == true, true)

            return Switch
        end

        Library.GetKeypickerPopup = function(self)
            if Library.KeypickerPopup then
                return Library.KeypickerPopup
            end

            local Popup = setmetatable({Open = false, Swiping = false, Items = {}, Options = {}, Pad = 20}, Library)
            local Items = Popup.Items

            Library.KeypickerPopup = Popup

            Items.Holder = Library:Create("Frame", {Parent = Library.ElementsGui.Instance; Visible = false; BackgroundTransparency = 1; ClipsDescendants = true; Size = Offset(0, 0); ZIndex = 210})
            Items.KeypickerPopup = Library:Create("Frame", {Parent = Items.Holder.Instance; Active = true; Position = Offset(20, 20); Size = Pos(0, 150, 0, 0); AutomaticSize = Enum.AutomaticSize.Y; BackgroundColor3 = Preset.SectionBackground; ZIndex = 210}):Themify("SectionBackground", "BackgroundColor3")
            Items.KeypickerPopup:Panel()
            Library:Create("UIPadding", {Parent = Items.KeypickerPopup.Instance; PaddingTop = UDim.new(0, 6); PaddingBottom = UDim.new(0, 6); PaddingLeft = UDim.new(0, 6); PaddingRight = UDim.new(0, 6)})
            Library:Create("UIListLayout", {Parent = Items.KeypickerPopup.Instance; Padding = UDim.new(0, 2); SortOrder = Enum.SortOrder.LayoutOrder})

            Items.Modes = Library:Create("Frame", {Parent = Items.KeypickerPopup.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 82)})
            Items.ModeIndicator = Library:Create("Frame", {Parent = Items.Modes.Instance; BackgroundColor3 = Preset.OtherBackgrounds; Size = Pos(1, 0, 0, 26)}):Themify("OtherBackgrounds", "BackgroundColor3")
            Library:Create("UICorner", {Parent = Items.ModeIndicator.Instance; CornerRadius = UDim.new(0, 4)})
            Library:Create("UIGradient", {Parent = Items.ModeIndicator.Instance; Rotation = 90; Color = Gradients.Element})
            Library:Create("UIShadow", {Parent = Items.ModeIndicator.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
            Items.ModeList = Library:Create("Frame", {Parent = Items.Modes.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); ZIndex = 2})
            Library:Create("UIListLayout", {Parent = Items.ModeList.Instance; Padding = UDim.new(0, 2); SortOrder = Enum.SortOrder.LayoutOrder})

            for Index, Mode in {"Toggle", "Hold", "Always"} do
                local Option = Items.ModeList:CreateOption({Height = 26; Accent = false; Shift = false; Background = false; Gradient = Gradients.Element})

                Option.Index = Index

                Option.Items.Option.Instance.LayoutOrder = Index
                Option.SetText(Mode)
                Option.Callback = function(Value)
                    if Popup.Keypicker then
                        Popup.Keypicker.Set(Value)
                        Popup.Update()
                    end
                end

                Popup.Options[Mode] = Option
            end

            Library:Create("Frame", {Parent = Items.KeypickerPopup.Instance; LayoutOrder = 4; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 2)})
            Library:Create("Frame", {Parent = Items.KeypickerPopup.Instance; LayoutOrder = 5; BackgroundColor3 = Preset.Outline; Size = Pos(1, 0, 0, 1)}):Themify("Outline", "BackgroundColor3")
            Library:Create("Frame", {Parent = Items.KeypickerPopup.Instance; LayoutOrder = 6; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 2)})

            Items.Show = Library:Create("TextButton", {Parent = Items.KeypickerPopup.Instance; LayoutOrder = 7; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
            Library:Create("UIListLayout", {Parent = Items.Show.Instance; FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
            Library:Create("UIPadding", {Parent = Items.Show.Instance; PaddingBottom = UDim.new(0, 4); PaddingLeft = UDim.new(0, 8); PaddingTop = UDim.new(0, 4)})
            Items.ShowTitle = Library:Create("TextLabel", {Parent = Items.Show.Instance; LayoutOrder = 1; Text = "Show in List"; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; Size = Pos(0, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
            Library:Create("UIFlexItem", {Parent = Items.ShowTitle.Instance; FlexMode = Enum.UIFlexMode.Fill})
            Library:Create("UIPadding", {Parent = Items.ShowTitle.Instance; PaddingBottom = UDim.new(0, 4)})
            Items.Switch = Items.Show:CreateSwitch({LayoutOrder = 2})

            Popup.Holder = Items.Holder
            Popup.Popup = Items.KeypickerPopup

            Items.KeypickerPopup:OnPropertyChange("AbsoluteSize", function()
                Popup:FitPopup()
            end)

            Popup.Update = function(Immediate)
                local Keypicker = Popup.Keypicker

                if not Keypicker then
                    return
                end

                for Mode, Option in Popup.Options do
                    Option.SetSelected(Keypicker.Mode == Mode, Immediate)
                end

                local Selected = Popup.Options[Keypicker.Mode]

                Items.ModeIndicator:Apply({Position = Offset(0, ((Selected and Selected.Index or 1) - 1) * 28)}, Immediate)

                Items.Switch.Set(Keypicker.ShowInList, Immediate)
            end

            Items.Show:OnClick(function()
                local Keypicker = Popup.Keypicker

                if Keypicker then
                    Keypicker.SetShowInList(not Keypicker.ShowInList)
                    Popup.Update()
                end
            end)

            Popup.Show = function(Keypicker, Anchor)
                if Popup.Open and Popup.Keypicker == Keypicker then
                    Popup.Close()

                    return
                end

                Library:ClosePopups(Popup)

                Popup.Keypicker = Keypicker
                Popup.Anchor = Anchor
                Popup.Open = true
                Popup.Update(true)

                Popup.Place = function()
                    Popup:PlacePopup(Anchor.Instance, 6)
                end

                Popup:Swipe(true)
            end

            Popup.Close = function()
                if not Popup.Open then
                    return
                end

                Popup.Open = false
                Popup:Swipe(false)
            end

            Library:Connect(Services.UserInputService.InputBegan, function(Input)
                if not Popup.Open or (Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch and Input.UserInputType ~= Enum.UserInputType.MouseButton2) then
                    return
                end

                local Position = Vec(Input.Position.X, Input.Position.Y)

                if Items.KeypickerPopup:IsPointInside(Position) or (Popup.Anchor and Popup.Anchor:IsPointInside(Position)) then
                    return
                end

                Popup.Close()
            end)

            Library:Connect(Services.UserInputService.InputChanged, function(Input)
                if Popup.Open and Input.UserInputType == Enum.UserInputType.MouseWheel and not Items.KeypickerPopup:IsPointInside(Library:GetMousePosition()) then
                    Popup.Close()
                end
            end)

            return Popup
        end

        Library.GetColorpickerPopup = function(self)
            if Library.ColorpickerPopup then
                return Library.ColorpickerPopup
            end

            local Popup = setmetatable({Open = false, Swiping = false, Items = {}, Pad = 20}, Library)
            local Items = Popup.Items

            Library.ColorpickerPopup = Popup

            Items.Holder = Library:Create("Frame", {Parent = Library.ElementsGui.Instance; Visible = false; BackgroundTransparency = 1; ClipsDescendants = true; Size = Offset(0, 0); ZIndex = 150})
            Items.Colorpicker = Library:Create("Frame", {Parent = Items.Holder.Instance; Active = true; Position = Offset(20, 20); Size = Pos(0, 230, 0, 0); AutomaticSize = Enum.AutomaticSize.Y; BackgroundColor3 = Preset.SectionBackground; ZIndex = 150}):Themify("SectionBackground", "BackgroundColor3")
            Items.Colorpicker:Panel()
            Library:Create("UIPadding", {Parent = Items.Colorpicker.Instance; PaddingTop = UDim.new(0, 8); PaddingBottom = UDim.new(0, 8); PaddingLeft = UDim.new(0, 8); PaddingRight = UDim.new(0, 8)})
            Library:Create("UIListLayout", {Parent = Items.Colorpicker.Instance; Padding = UDim.new(0, 8); SortOrder = Enum.SortOrder.LayoutOrder})

            Items.SatVal = Library:Create("Frame", {Parent = Items.Colorpicker.Instance; LayoutOrder = 1; Active = true; BackgroundColor3 = Color3.fromRGB(255, 0, 0); Size = Pos(1, 0, 0, 150)})
            Library:Create("UICorner", {Parent = Items.SatVal.Instance; CornerRadius = UDim.new(0, 4)})
            Library:Create("UIShadow", {Parent = Items.SatVal.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
            Library:Create("UIStroke", {Parent = Items.SatVal.Instance; BorderOffset = UDim.new(0, -1); Color = Preset.Outline; Transparency = 0.5}):Themify("Outline", "Color")
            Items.Saturation = Library:Create("Frame", {Parent = Items.SatVal.Instance; Size = Pos(1, 0, 1, 0)})
            Library:Create("UICorner", {Parent = Items.Saturation.Instance; CornerRadius = UDim.new(0, 4)})
            Library:Create("UIGradient", {Parent = Items.Saturation.Instance; Transparency = NumSeq{NumKey(0, 0), NumKey(1, 1)}})
            Items.Value = Library:Create("Frame", {Parent = Items.SatVal.Instance; BackgroundColor3 = Color3.fromRGB(0, 0, 0); Size = Pos(1, 0, 1, 0)})
            Library:Create("UICorner", {Parent = Items.Value.Instance; CornerRadius = UDim.new(0, 4)})
            Library:Create("UIGradient", {Parent = Items.Value.Instance; Rotation = 90; Transparency = NumSeq{NumKey(0, 1), NumKey(1, 0)}})
            Items.SatValDragger = Library:Create("Frame", {Parent = Items.SatVal.Instance; Size = Offset(12, 12); ZIndex = 3})
            Library:Create("UICorner", {Parent = Items.SatValDragger.Instance; CornerRadius = UDim.new(1, 0)})
            Library:Create("UIStroke", {Parent = Items.SatValDragger.Instance; BorderOffset = UDim.new(0, -2); Color = White; Thickness = 2})
            Library:Create("UIShadow", {Parent = Items.SatValDragger.Instance; BlurRadius = UDim.new(0, 6); Transparency = 0.7})

            Items.Hue = Library:Create("Frame", {Parent = Items.Colorpicker.Instance; LayoutOrder = 2; Active = true; Size = Pos(1, 0, 0, 14)})
            Library:Create("UICorner", {Parent = Items.Hue.Instance; CornerRadius = UDim.new(0, 4)})
            Library:Create("UIShadow", {Parent = Items.Hue.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
            Library:Create("UIStroke", {Parent = Items.Hue.Instance; BorderOffset = UDim.new(0, -1); Color = Preset.Outline; Transparency = 0.5}):Themify("Outline", "Color")
            Library:Create("UIGradient", {Parent = Items.Hue.Instance; Color = Gradients.Hue})
            Items.HueDragger = Library:Create("Frame", {Parent = Items.Hue.Instance; Size = Offset(14, 14); ZIndex = 3})
            Library:Create("UICorner", {Parent = Items.HueDragger.Instance; CornerRadius = UDim.new(1, 0)})
            Library:Create("UIStroke", {Parent = Items.HueDragger.Instance; BorderOffset = UDim.new(0, -2); Color = White; Thickness = 2})
            Library:Create("UIShadow", {Parent = Items.HueDragger.Instance; BlurRadius = UDim.new(0, 8); Transparency = 0.45})

            Items.Alpha = Library:Create("Frame", {Parent = Items.Colorpicker.Instance; LayoutOrder = 3; Active = true; Size = Pos(1, 0, 0, 14)})
            Library:Create("UICorner", {Parent = Items.Alpha.Instance; CornerRadius = UDim.new(0, 4)})
            Library:Create("UIShadow", {Parent = Items.Alpha.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
            Library:Create("UIStroke", {Parent = Items.Alpha.Instance; BorderOffset = UDim.new(0, -1); Color = Preset.Outline; Transparency = 0.5}):Themify("Outline", "Color")
            Items.AlphaColor = Library:Create("Frame", {Parent = Items.Alpha.Instance; Size = Pos(1, 0, 1, 0); ZIndex = 2})
            Library:Create("UICorner", {Parent = Items.AlphaColor.Instance; CornerRadius = UDim.new(0, 4)})
            Library:Create("UIGradient", {Parent = Items.AlphaColor.Instance; Transparency = NumSeq{NumKey(0, 0), NumKey(1, 1)}})
            Items.AlphaDragger = Library:Create("Frame", {Parent = Items.Alpha.Instance; Size = Offset(14, 14); ZIndex = 3})
            Library:Create("UICorner", {Parent = Items.AlphaDragger.Instance; CornerRadius = UDim.new(1, 0)})
            Library:Create("UIStroke", {Parent = Items.AlphaDragger.Instance; BorderOffset = UDim.new(0, -2); Color = White; Thickness = 2})
            Library:Create("UIShadow", {Parent = Items.AlphaDragger.Instance; BlurRadius = UDim.new(0, 8); Transparency = 0.45})
            Items.Checker = Library:Create("ImageLabel", {Parent = Items.Alpha.Instance; Image = Images.Checker; ResampleMode = Enum.ResamplerMode.Pixelated; ScaleType = Enum.ScaleType.Tile; TileSize = Offset(8, 8); BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0)})
            Library:Create("UICorner", {Parent = Items.Checker.Instance; CornerRadius = UDim.new(0, 4)})

            Items.Input = Library:Create("TextBox", {Parent = Items.Colorpicker.Instance; LayoutOrder = 4; ClearTextOnFocus = false; PlaceholderText = "..."; PlaceholderColor3 = Preset.Placeholder; Text = ""; TextXAlignment = Enum.TextXAlignment.Left; BackgroundColor3 = Preset.OtherBackgrounds; Size = Pos(1, 0, 0, 28); ClipsDescendants = true; RichText = false}):Themify("OtherBackgrounds", "BackgroundColor3"):Themify("Placeholder", "PlaceholderColor3"):Themify("Accent", "TextColor3")
            Library:Create("UIPadding", {Parent = Items.Input.Instance; PaddingBottom = UDim.new(0, 2); PaddingLeft = UDim.new(0, 8); PaddingRight = UDim.new(0, 8)})
            Items.Input:Box()

            Items.Animations = Library:Create("Frame", {Parent = Items.Colorpicker.Instance; LayoutOrder = 5; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
            Library:Create("UIListLayout", {Parent = Items.Animations.Instance; Padding = UDim.new(0, 5); SortOrder = Enum.SortOrder.LayoutOrder})
            Items.AnimationsTitle = Library:Create("TextLabel", {Parent = Items.Animations.Instance; LayoutOrder = 1; Text = "Animations"; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 20)})
            Library:Create("UIPadding", {Parent = Items.AnimationsTitle.Instance; PaddingBottom = UDim.new(0, 6)})
            Items.AnimationsOutline = Library:Create("TextButton", {Parent = Items.Animations.Instance; LayoutOrder = 2; BackgroundColor3 = Preset.OtherBackgrounds; Size = Pos(1, 0, 0, 28)}):Themify("OtherBackgrounds", "BackgroundColor3")
            Library:Create("UIListLayout", {Parent = Items.AnimationsOutline.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
            Library:Create("UIPadding", {Parent = Items.AnimationsOutline.Instance; PaddingLeft = UDim.new(0, 9); PaddingRight = UDim.new(0, 10)})
            Items.AnimationsOutline:Box()
            Items.AnimationsValue = Library:Create("TextLabel", {Parent = Items.AnimationsOutline.Instance; LayoutOrder = 1; Text = "None"; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; Size = Pos(0, 0, 1, 0); RichText = false})
            Library:Create("UIFlexItem", {Parent = Items.AnimationsValue.Instance; FlexMode = Enum.UIFlexMode.Fill})
            Library:Create("UIPadding", {Parent = Items.AnimationsValue.Instance; PaddingBottom = UDim.new(0, 2); PaddingLeft = UDim.new(0, -1)})
            Items.AnimationsArrowHolder = Library:Create("Frame", {Parent = Items.AnimationsOutline.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(0, 7, 1, 0)})
            Items.AnimationsArrow = Library:Create("ImageLabel", {Parent = Items.AnimationsArrowHolder.Instance; Image = Images.Arrow; ImageColor3 = Preset.Unselected; BackgroundTransparency = 1; AnchorPoint = Vec(0.5, 0.5); Position = Pos(0.5, 0, 0.5, 0); Size = Offset(7, 13)}):Themify("Unselected", "ImageColor3"):Themify("Accent", "ImageColor3")
            Library:Create("UIShadow", {Parent = Items.AnimationsArrow.Instance; BlurRadius = UDim.new(0, 5); Transparency = 0.86})

            Popup.Holder = Items.Holder
            Popup.Popup = Items.Colorpicker

            Items.Colorpicker:OnPropertyChange("AbsoluteSize", function()
                Popup:FitPopup()
            end)

            local Fast = function()
                return TweenInfo.new(Library.TweeningSpeed * 0.5, Library.EasingStyle, Enum.EasingDirection.Out)
            end

            Popup.Sync = function(Immediate)
                local Owner = Popup.Owner

                if not Owner then
                    return
                end

                local h, s, v = Owner.GetHSV()
                local Transparency = Owner.Transparency
                local Color = Color3.fromHSV(h, s, v)

                Items.SatVal.Instance.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                Items.HueDragger.Instance.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                Items.SatValDragger.Instance.BackgroundColor3 = Color
                Items.AlphaDragger.Instance.BackgroundColor3 = Color
                Items.AlphaColor.Instance.BackgroundColor3 = Color

                local Targets = {
                    [Items.SatValDragger] = Pos(s, -math.round(12 * s), 1 - v, -math.round(12 * (1 - v))),
                    [Items.HueDragger] = Pos(h, -math.round(14 * h), 0, 0),
                    [Items.AlphaDragger] = Pos(Transparency, -math.round(14 * Transparency), 0, 0),
                }

                for Dragger, Target in Targets do
                    if Immediate then
                        Dragger.Instance.Position = Target
                    else
                        if Dragger.SyncTween then
                            Dragger.SyncTween:Cancel()
                        end

                        Dragger.SyncTween = Dragger:Tween({Position = Target}, Fast())
                    end
                end

                if not Popup.Focused then
                    Items.Input.Instance.Text = Library:ColorToRgbString(Color, Owner.AlphaEnabled and 1 - Transparency or nil)
                end

                Items.AnimationsValue.Instance.Text = Owner.Animation
            end

            Popup.Drag = function()
                local Owner = Popup.Owner

                if not Owner then
                    return
                end

                local Position = Library:GetMousePosition()
                local h, s, v = Owner.GetHSV()
                local Transparency = Owner.Transparency

                if Popup.Dragging == "SatVal" then
                    local Holder = Items.SatVal.Instance

                    s = math.clamp((Position.X - Holder.AbsolutePosition.X - 6) / math.max(Holder.AbsoluteSize.X - 12, 1), 0, 1)
                    v = 1 - math.clamp((Position.Y - Holder.AbsolutePosition.Y - 6) / math.max(Holder.AbsoluteSize.Y - 12, 1), 0, 1)
                elseif Popup.Dragging == "Hue" then
                    local Holder = Items.Hue.Instance

                    h = math.clamp((Position.X - Holder.AbsolutePosition.X - 7) / math.max(Holder.AbsoluteSize.X - 14, 1), 0, 1)
                elseif Popup.Dragging == "Alpha" then
                    local Holder = Items.Alpha.Instance

                    Transparency = math.clamp((Position.X - Holder.AbsolutePosition.X - 7) / math.max(Holder.AbsoluteSize.X - 14, 1), 0, 1)
                end

                Owner.SetHSV(h, s, v, Transparency, true)
            end

            for Name, Bar in {SatVal = Items.SatVal, Hue = Items.Hue, Alpha = Items.Alpha} do
                Bar:OnDrag(Popup.Drag, function(Dragging)
                    Popup.Dragging = Dragging and Name or nil

                    if Dragging then
                        Popup.Drag()
                    elseif Popup.Owner then
                        Popup.Owner.Fire()
                    end
                end)
            end

            Library:Connect(Items.Input.Instance.Focused, function()
                Popup.Focused = true
                Items.Input:Apply({TextColor3 = Preset.Accent})
            end)

            Library:Connect(Items.Input.Instance.FocusLost, function()
                Popup.Focused = false
                Items.Input:Apply({TextColor3 = Preset.TextColor})

                local Owner = Popup.Owner

                if not Owner then
                    return
                end

                local Color, Alpha = Library:ColorFromString(Items.Input.Instance.Text)

                if Color then
                    Owner.Set(Color, Owner.AlphaEnabled and Alpha and 1 - Alpha or nil)
                else
                    Popup.Sync(true)
                end
            end)

            Popup.AnimationDropdown = {
                Options = {"None", "Rainbow", "Breathing", "Rainbow + Fading"},
                MaxOptions = 4,
                ScrollBarThickness = 0,
                KeepPopups = true,
                Items = {Outline = Items.AnimationsOutline},

                IsSelected = function(Text)
                    return Popup.Owner ~= nil and Popup.Owner.Animation == Text
                end,

                Select = function(Text)
                    if Popup.Owner then
                        Popup.Owner.SetAnimation(Text)
                    end

                    Library:GetDropdownPopup().Close()
                end,

                OnClose = function()
                    Items.AnimationsArrow:Apply({Rotation = 0, ImageColor3 = Preset.Unselected})
                end,
            }

            Items.AnimationsOutline:OnClick(function()
                local Dropdown = Library:GetDropdownPopup()

                if Dropdown.Open and Dropdown.Owner == Popup.AnimationDropdown then
                    Dropdown.Close()

                    return
                end

                Dropdown.Show(Popup.AnimationDropdown)
                Items.AnimationsArrow:Apply({Rotation = 90, ImageColor3 = Preset.Accent})
            end)

            Popup.Show = function(Owner)
                if Popup.Open and Popup.Owner == Owner then
                    Popup.Close()

                    return
                end

                Library:ClosePopups(Popup)

                Popup.Owner = Owner
                Popup.Open = true

                Items.Alpha.Instance.Visible = Owner.AlphaEnabled
                Items.Animations.Instance.Visible = Owner.AnimationsEnabled
                Popup.AnimationDropdown.Options = Owner.AnimationOptions or {"None", "Rainbow", "Breathing", "Rainbow + Fading"}

                Popup.Sync(true)

                Popup.Place = function()
                    Popup:PlacePopup(Owner.Items.Picker.Instance, 6)
                end

                Popup:Swipe(true)
            end

            Popup.Close = function()
                if not Popup.Open then
                    return
                end

                Popup.Open = false
                Popup.Dragging = nil

                local Dropdown = Library.DropdownPopup

                if Dropdown and Dropdown.Open and Dropdown.Owner == Popup.AnimationDropdown then
                    Dropdown.Close()
                end

                Items.Input.Instance:ReleaseFocus()
                Popup:Swipe(false)
            end

            Library:Connect(Services.UserInputService.InputBegan, function(Input)
                if not Popup.Open or (Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch) then
                    return
                end

                local Position = Vec(Input.Position.X, Input.Position.Y)
                local Dropdown = Library.DropdownPopup

                if Items.Colorpicker:IsPointInside(Position) or (Popup.Owner and Popup.Owner.Items.Picker:IsPointInside(Position)) or (Dropdown and Dropdown.IsHovering(Position)) then
                    return
                end

                Popup.Close()
            end)

            Library:Connect(Services.UserInputService.InputChanged, function(Input)
                if Popup.Open and not Popup.Dragging and Input.UserInputType == Enum.UserInputType.MouseWheel and not Items.Colorpicker:IsPointInside(Library:GetMousePosition()) then
                    Popup.Close()
                end
            end)

            Library:RegisterThemeRefresh(function()
                Items.Input.Instance.TextColor3 = Popup.Focused and Preset.Accent or Preset.TextColor
            end)

            return Popup
        end

        do
            local NotifSpacing = 8
            local NotifPadding = 20
            local NotifMargin = 16

            local GetOrderedNotifications = function()
                local Ordered = table.clone(Library.Notifications)

                table.sort(Ordered, function(A, B)
                    return A.Index < B.Index
                end)

                return Ordered
            end

            Library.Notify = function(self, Data)
                self = Library
                Data = Data or {}

                self.NotifIdx = (self.NotifIdx or 0) + 1

                local Cfg = {
                    Title = tostring(Data.Title or Data.Text or "Notification"),
                    Description = Data.Description or Data.Desc,
                    Duration = Data.Duration or Data.Time or Data.Lifetime or 3,
                    Color = Data.Color,
                    AccentBar = Data.Accent ~= false and Data.AccentBar ~= false,
                    Bar = Data.Bar ~= false,

                    Items = {},

                    Status = true,
                    Tick = tick(),
                    Index = self.NotifIdx,
                    IsAnim = false,
                }

                local Items = Cfg.Items; do
                    Items.Canvas = Library:Create("CanvasGroup", {Parent = Library.Overlay.Instance; GroupTransparency = 1; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; ZIndex = 100})
                    Library:Create("UIPadding", {Parent = Items.Canvas.Instance; PaddingTop = UDim.new(0, NotifPadding); PaddingBottom = UDim.new(0, NotifPadding); PaddingRight = UDim.new(0, NotifPadding); PaddingLeft = UDim.new(0, NotifPadding)})
                    Items.Notification = Library:Create("Frame", {Parent = Items.Canvas.Instance; BackgroundColor3 = Preset.SectionBackground; Size = Pos(0, Library.NotificationWidth, 0, 0); AutomaticSize = Enum.AutomaticSize.Y}):Themify("SectionBackground", "BackgroundColor3")
                    Items.Notification:Panel()
                    Library:Create("UIPadding", {Parent = Items.Notification.Instance; PaddingTop = UDim.new(0, 9); PaddingBottom = UDim.new(0, 10); PaddingRight = UDim.new(0, 10); PaddingLeft = UDim.new(0, 10)})
                    Library:Create("UIListLayout", {Parent = Items.Notification.Instance; Padding = UDim.new(0, 9); SortOrder = Enum.SortOrder.LayoutOrder})
                    Items.Body = Library:Create("Frame", {Parent = Items.Notification.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                    Library:Create("UIListLayout", {Parent = Items.Body.Instance; ItemLineAlignment = Enum.ItemLineAlignment.Stretch; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder})

                    if Cfg.AccentBar then
                        Items.Accent = Library:Create("Frame", {Parent = Items.Body.Instance; LayoutOrder = 1; BackgroundColor3 = Cfg.Color or Preset.Accent; Size = Pos(0, 3, 0, 0)})
                        Library:Create("UICorner", {Parent = Items.Accent.Instance; CornerRadius = UDim.new(1, 0)})
                        Items.AccentGlow = Library:Create("UIShadow", {Parent = Items.Accent.Instance; BlurRadius = UDim.new(0, 10); Color = Cfg.Color or Preset.Accent; Transparency = 0.85})
                        Library:Create("UIGradient", {Parent = Items.Accent.Instance; Rotation = 90; Color = Gradients.Bar})

                        if not Cfg.Color then
                            Items.Accent:Themify("Accent", "BackgroundColor3")
                            Items.AccentGlow:Themify("Accent", "Color")
                        end
                    end

                    Items.Info = Library:Create("Frame", {Parent = Items.Body.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(0, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                    Library:Create("UIFlexItem", {Parent = Items.Info.Instance; FlexMode = Enum.UIFlexMode.Fill})
                    Library:Create("UIListLayout", {Parent = Items.Info.Instance; Padding = UDim.new(0, 2); SortOrder = Enum.SortOrder.LayoutOrder})
                    Items.Title = Library:Create("TextLabel", {Parent = Items.Info.Instance; LayoutOrder = 1; Text = ""; TextXAlignment = Enum.TextXAlignment.Left; TextWrapped = true; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                    Library:SetRich(Items.Title, Cfg.Title)

                    if Cfg.Description then
                        Items.Description = Library:Create("TextLabel", {Parent = Items.Info.Instance; LayoutOrder = 2; Text = ""; TextSize = 13; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; TextWrapped = true; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y}):Themify("Unselected", "TextColor3")
                        Library:SetRich(Items.Description, tostring(Cfg.Description))
                    end

                    if Cfg.Bar then
                        Items.Track = Library:Create("Frame", {Parent = Items.Notification.Instance; LayoutOrder = 2; BackgroundColor3 = Preset.OtherBackgrounds; Size = Pos(1, 0, 0, 3)}):Themify("OtherBackgrounds", "BackgroundColor3")
                        Library:Create("UICorner", {Parent = Items.Track.Instance; CornerRadius = UDim.new(1, 0)})
                        Items.Fill = Library:Create("Frame", {Parent = Items.Track.Instance; BackgroundColor3 = Cfg.Color or Preset.Accent; Size = Pos(1, 0, 1, 0)})
                        Library:Create("UICorner", {Parent = Items.Fill.Instance; CornerRadius = UDim.new(1, 0)})
                        Library:Create("UIGradient", {Parent = Items.Fill.Instance; Color = Gradients.Fill})
                        Items.FillGlow = Library:Create("UIShadow", {Parent = Items.Fill.Instance; BlurRadius = UDim.new(0, 10); Color = Cfg.Color or Preset.Accent; Transparency = 0.85})

                        if not Cfg.Color then
                            Items.Fill:Themify("Accent", "BackgroundColor3")
                            Items.FillGlow:Themify("Accent", "Color")
                        end
                    end
                end

                table.insert(self.Notifications, Cfg)

                task.defer(function()
                    Cfg.Ready = true

                    if Items.Fill then
                        Items.Fill:Tween({Size = Pos(0, 0, 1, 0)}, TweenInfo.new(Cfg.Duration, Enum.EasingStyle.Linear))
                    end
                end)

                task.delay(Cfg.Duration + 1.25, function()
                    Cfg.Status = false

                    table.remove(self.Notifications, table.find(self.Notifications, Cfg))
                    Items.Canvas.Instance:Destroy()
                end)

                return setmetatable(Cfg, Library)
            end

            Library.LerpObjects = function(self)
                local Tick = tick()
                local Origin = self.NotificationOrigin
                local Bottom = string.find(Origin, "Bottom") ~= nil
                local Side = (string.find(Origin, "Left") and 0) or (string.find(Origin, "Right") and 1) or 0.5
                local YOffset = 0

                for _, Object in GetOrderedNotifications() do
                    if not Object.Ready then
                        continue
                    end

                    local Canvas = Object.Items.Canvas
                    local Instance = Canvas.Instance

                    if Object.Status and Tick - Object.Tick >= Object.Duration then
                        Object.Status = false
                    end

                    local Visible = Object.Status
                    local SizeX = math.max(Instance.AbsoluteSize.X, 1)

                    local GetPosition = function(Shown)
                        local X = (Side * 2 - 1) * (Shown and NotifPadding - NotifMargin or SizeX)
                        local Y = Bottom and NotifPadding - NotifMargin - YOffset or (Side == 0 and 140 or GuiInset + 8) - NotifPadding + YOffset

                        if Side == 0.5 and not Shown then
                            Y += Bottom and 24 or -24
                        end

                        return Pos(Side, X, Bottom and 1 or 0, Y)
                    end

                    if Object.Origin ~= Origin then
                        Object.Origin = Origin
                        Object.IsAnim = nil

                        Instance.AnchorPoint = Vec(Side, Bottom and 1 or 0)
                        Instance.Position = GetPosition(false)
                        Instance.GroupTransparency = 1
                    end

                    if Object.IsAnim ~= Visible or Object.AnimY ~= YOffset or (Visible and Object.AnimSizeX ~= SizeX) then
                        Object.IsAnim = Visible
                        Object.AnimY = YOffset
                        Object.AnimSizeX = SizeX

                        Canvas:Tween({Position = GetPosition(Visible), GroupTransparency = Visible and 0 or 1}, TweenInfo.new(1, Library.EasingStyle, Enum.EasingDirection.Out))
                    end

                    if Visible then
                        YOffset += Object.Items.Notification.Instance.AbsoluteSize.Y + NotifSpacing
                    end
                end
            end
        end

        Library.AddPopUp = function(self, Data)
            Data = Data or {}

            local Window = Library.CurrentWindow

            local Cfg = {
                Text = Data.Title or Data.Text or Data.Name or "Popup",
                Description = Data.Description,
                Width = Data.Width or 260,

                Open = true,
                Items = {},
            }

            local Popup = setmetatable(Cfg, Library)
            local Dark = Window.Items.Dark

            local Items = Cfg.Items; do
                Items.Holder = Library:Create("Frame", {Parent = Dark.Instance; AnchorPoint = Vec(0.5, 0.5); BackgroundTransparency = 1; Position = Pos(0.5, 0, 0.5, -12); AutomaticSize = Enum.AutomaticSize.XY; ZIndex = 60})
                Library:Create("UIPadding", {Parent = Items.Holder.Instance; PaddingTop = UDim.new(0, 20); PaddingBottom = UDim.new(0, 20); PaddingRight = UDim.new(0, 20); PaddingLeft = UDim.new(0, 20)})
                Items.Popup = Library:Create("Frame", {Parent = Items.Holder.Instance; Active = true; BackgroundColor3 = Preset.SectionBackground; Size = Pos(0, Cfg.Width, 0, 0); AutomaticSize = Enum.AutomaticSize.Y}):Themify("SectionBackground", "BackgroundColor3")
                Items.Popup:Panel()
                Library:Create("UIPadding", {Parent = Items.Popup.Instance; PaddingTop = UDim.new(0, 10); PaddingBottom = UDim.new(0, 10); PaddingRight = UDim.new(0, 10); PaddingLeft = UDim.new(0, 10)})
                Library:Create("UIListLayout", {Parent = Items.Popup.Instance; Padding = UDim.new(0, 10); SortOrder = Enum.SortOrder.LayoutOrder})
                Items.Title = Library:Create("TextLabel", {Parent = Items.Popup.Instance; LayoutOrder = -1; Text = Cfg.Text; TextXAlignment = Enum.TextXAlignment.Left; TextWrapped = true; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                Library:Create("UIPadding", {Parent = Items.Title.Instance; PaddingLeft = UDim.new(0, -1)})
                Items.Line = Library:Create("Frame", {Parent = Items.Popup.Instance; LayoutOrder = 1; BackgroundColor3 = Preset.Accent; Size = Pos(1, 0, 0, 1)}):Themify("Accent", "BackgroundColor3")
                Library:Create("UIGradient", {Parent = Items.Line.Instance; Transparency = Gradients.LineCenter})
                Library:Create("UIShadow", {Parent = Items.Line.Instance; BlurRadius = UDim.new(0, 10); Color = Preset.Accent; Transparency = 0.85}):Themify("Accent", "Color")

                if Cfg.Description then
                    Items.Description = Library:Create("TextLabel", {Parent = Items.Popup.Instance; LayoutOrder = 2; Text = Cfg.Description; TextSize = 13; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; TextWrapped = true; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y}):Themify("Unselected", "TextColor3")
                end

                Items.Elements = Items.Popup:CreateElements({LayoutOrder = 3, Padding = 10}).Items.Elements
            end

            Window.Popups += 1

            Library:ClosePopups()

            Dark.Instance.Visible = true
            Dark:Apply({BackgroundTransparency = 0.45})

            Items.Holder:Tween({Position = Pos(0.5, 0, 0.5, 0)})
            Items.Holder:FadeFrame(true)

            Cfg.Close = function()
                if not Cfg.Open then
                    return
                end

                Cfg.Open = false
                Window.Popups -= 1

                if Window.Popups == 0 and not Window.SearchOpen then
                    Dark:Apply({BackgroundTransparency = 1})
                end

                Items.Holder:Tween({Position = Pos(0.5, 0, 0.5, -12)})
                Items.Holder:FadeFrame(false).Completed:Connect(function()
                    Items.Holder.Instance:Destroy()

                    if Window.Popups == 0 and not Window.SearchOpen then
                        Dark.Instance.Visible = false
                    end
                end)
            end

            return Popup
        end

        do
            local HudInfo = function()
                return TweenInfo.new(Library.TweeningSpeed, Library.EasingStyle, Enum.EasingDirection.Out)
            end

            Library.CreateHudPanel = function(self, Data)
                local Items = {}

                Items.Holder = Library:Create("CanvasGroup", {Parent = Library.HUD.Instance; Visible = Data.KeepVisible == true; GroupTransparency = 1; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; Position = Data.Position})
                Items.Holder.KeepVisible = Data.KeepVisible == true
                Library:Create("UIPadding", {Parent = Items.Holder.Instance; PaddingTop = UDim.new(0, 20); PaddingBottom = UDim.new(0, 20); PaddingRight = UDim.new(0, 20); PaddingLeft = UDim.new(0, 20)})
                Items.Panel = Library:Create("Frame", {Parent = Items.Holder.Instance; BackgroundColor3 = Preset.SectionBackground; AutomaticSize = Enum.AutomaticSize.XY; Size = Data.Size or Offset(0, 0)}):Themify("SectionBackground", "BackgroundColor3")
                Items.Panel:Panel({Border = true})
                Items.Holder.OutlineTarget = Items.Panel

                if Data.Header then
                    Library:Create("UIListLayout", {Parent = Items.Panel.Instance; ItemLineAlignment = Enum.ItemLineAlignment.Stretch; HorizontalAlignment = Data.Center and Enum.HorizontalAlignment.Center or Enum.HorizontalAlignment.Left; SortOrder = Enum.SortOrder.LayoutOrder})
                    Items.Header = Library:Create("Frame", {Parent = Items.Panel.Instance; LayoutOrder = 1; BackgroundColor3 = Preset.Accent; AutomaticSize = Enum.AutomaticSize.XY}):Themify("Accent", "BackgroundColor3")
                    Library:Create("UIPadding", {Parent = Items.Header.Instance; PaddingBottom = UDim.new(0, 7); PaddingLeft = UDim.new(0, Data.HeaderPadding or 12); PaddingRight = UDim.new(0, Data.HeaderPadding or 12); PaddingTop = UDim.new(0, 7)})
                    Library:Create("UICorner", {Parent = Items.Header.Instance; CornerRadius = UDim.new(0, 6)})
                    Library:Create("UIGradient", {Parent = Items.Header.Instance; Rotation = 90; Transparency = Gradients.HeaderFade})
                    Items.Line = Library:Create("Frame", {Parent = Items.Panel.Instance; LayoutOrder = 2; BackgroundColor3 = Preset.Accent; Size = Pos(0, 0, 0, 1)}):Themify("Accent", "BackgroundColor3")
                    Library:Create("UIGradient", {Parent = Items.Line.Instance; Transparency = Data.Center and Gradients.LineCenter or Gradients.LineLeft})
                    Library:Create("UIShadow", {Parent = Items.Line.Instance; BlurRadius = UDim.new(0, 10); Color = Preset.Accent; Transparency = 0.85}):Themify("Accent", "Color")
                end

                return Items
            end

            Library.CreateChip = function(self, Text)
                local Chip = Library:Create("Frame", {Parent = self.Instance; BackgroundColor3 = Preset.OtherBackgrounds; AutomaticSize = Enum.AutomaticSize.XY}):Themify("OtherBackgrounds", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Chip.Instance; CornerRadius = UDim.new(0, 3)})
                Library:Create("UIStroke", {Parent = Chip.Instance; Color = Preset.Outline}):Themify("Outline", "Color")
                Library:Create("UIPadding", {Parent = Chip.Instance; PaddingBottom = UDim.new(0, 2); PaddingLeft = UDim.new(0, 6); PaddingRight = UDim.new(0, 6); PaddingTop = UDim.new(0, 1)})
                Chip.Title = Library:Create("TextLabel", {Parent = Chip.Instance; Text = ""; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY})
                Library:Create("UIShadow", {Parent = Chip.Title.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                Library:Create("UIGradient", {Parent = Chip.Instance; Rotation = 90; Color = Gradients.Element})
                Library:Create("UIShadow", {Parent = Chip.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})

                Library:SetRich(Chip.Title, Text)

                return Chip
            end

            Library.StackRows = function(self, Rows, List, Data)
                local Y, Width = 0, 0
                local Info = HudInfo()

                for _, Object in Rows do
                    local Row = Object.Items.Row
                    local Size = Object.Items.Content.Instance.AbsoluteSize

                    if Object.Status then
                        if not Object.Shown then
                            Object.Shown = true
                            Row.Instance.Position = Offset(-Size.X - 20, Y)
                            Row.Instance.GroupTransparency = 1
                        end

                        if Row.StackTween then
                            Row.StackTween:Cancel()
                        end

                        Row.StackTween = Row:Tween({Position = Offset(0, Y), GroupTransparency = 0}, Info)

                        Y += Size.Y + Data.Spacing
                        Width = math.max(Width, Size.X)
                    elseif Object.Shown then
                        Object.Shown = false

                        if Row.StackTween then
                            Row.StackTween:Cancel()
                        end

                        Row.StackTween = Row:Tween({Position = Offset(-Size.X - 20, Row.Instance.Position.Y.Offset), GroupTransparency = 1}, Info)
                    end
                end

                if Width > 0 then
                    List:Apply({Size = Offset(Width + Data.Left + Data.Right, math.max(Y - Data.Spacing, 0) + Data.Top + Data.Bottom)}, not List.Sized)
                    List.Sized = true
                end

                return Width > 0
            end

            Library.AddHotKey = function(self, Keypicker)
                local Window = Library.CurrentWindow

                local Cfg = {
                    Items = {},
                    Status = false,
                    Shown = false,
                    Keypicker = Keypicker,
                }

                local Items = Cfg.Items; do
                    Items.Row = Library:Create("CanvasGroup", {Parent = Window.Items.KeybindList.Instance; GroupTransparency = 1; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; Position = Offset(-300, 0)})
                    Items.Content = Library:Create("Frame", {Parent = Items.Row.Instance; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY})
                    Library:Create("UIListLayout", {Parent = Items.Content.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                    Library:Create("UIPadding", {Parent = Items.Content.Instance; PaddingTop = UDim.new(0, 2)})
                    Items.Key = Library:Create("Frame", {Parent = Items.Content.Instance; LayoutOrder = 1; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY})
                    Library:Create("UIListLayout", {Parent = Items.Key.Instance; FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})

                    for Index, Text in {"[", "", "]"} do
                        local Label = Library:Create("TextLabel", {Parent = Items.Key.Instance; LayoutOrder = Index; Text = Text; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; RichText = false})

                        Library:Create("UIShadow", {Parent = Label.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                        Library:Create("UIPadding", {Parent = Label.Instance; PaddingBottom = UDim.new(0, Index == 2 and 1 or 2); PaddingTop = UDim.new(0, Index == 2 and -1 or -2)})

                        if Index == 2 then
                            Items.KeyValue = Label
                        end
                    end

                    for Index, Name in {"Dot", "Name", "Dot", "Mode"} do
                        if Name == "Dot" then
                            local Dot = Library:Create("Frame", {Parent = Items.Content.Instance; LayoutOrder = Index + 1; BackgroundColor3 = Preset.HighContrast; Size = Offset(3, 3)}):Themify("HighContrast", "BackgroundColor3")

                            Library:Create("UICorner", {Parent = Dot.Instance; CornerRadius = UDim.new(1, 0)})
                            Library:Create("UIShadow", {Parent = Dot.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                        else
                            Items[Name] = Library:Create("TextLabel", {Parent = Items.Content.Instance; LayoutOrder = Index + 1; Text = Name == "Name" and Keypicker.Text or Keypicker.Mode; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; RichText = false}):Themify("Unselected", "TextColor3")

                            Library:Create("UIPadding", {Parent = Items[Name].Instance; PaddingTop = UDim.new(0, -2)})
                            Library:Create("UIShadow", {Parent = Items[Name].Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                        end
                    end
                end

                Cfg.Update = function()
                    Items.KeyValue.Instance.Text = Keypicker.KeyName
                    Items.Mode.Instance.Text = Keypicker.Mode
                    Items.Name.Instance.Text = string.gsub(Keypicker.Text, "<[^>]+>", "")

                    local Status = Keypicker.KeyName ~= "None" and Keypicker.Active == true and Keypicker.ShowInList == true

                    if Cfg.Status ~= Status then
                        Cfg.Status = Status

                        Library:RefreshKeybindList()
                    end
                end

                Items.Content:OnPropertyChange("AbsoluteSize", function()
                    if Cfg.Status then
                        Library:RefreshKeybindList()
                    end
                end)

                table.insert(Library.Keybinds, Cfg)

                return Cfg
            end

            Library.RefreshKeybindList = function(self)
                local Window = Library.CurrentWindow

                if not (Window and Window.Items.KeybindList) then
                    return
                end

                local Active = Library:StackRows(Library.Keybinds, Window.Items.KeybindList, {Spacing = 5, Left = 10, Right = 12, Top = 7, Bottom = 8})
                local Visible = Active and Window.KeybindListVisible
                local Holder = Window.Items.KeybindHolder

                if Holder.Shown ~= Visible then
                    Holder:Fade(Visible)
                end
            end

            Library.AddSpectator = function(self, Data)
                Data = Data or {}

                local Window = Library.CurrentWindow

                local Cfg = setmetatable({
                    Name = Data.Name or Data.DisplayName or "Player",
                    User = Data.User or Data.Username or Data.Name or "player",
                    UserId = Data.UserId or 1,

                    Items = {},
                    Chips = {},
                    Status = true,
                    Shown = false,
                }, Library)

                local Items = Cfg.Items; do
                    Items.Row = Library:Create("CanvasGroup", {Parent = Window.Items.SpectatorList.Instance; GroupTransparency = 1; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; Position = Offset(-400, 0)})
                    Items.Content = Library:Create("Frame", {Parent = Items.Row.Instance; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY})
                    Library:Create("UIListLayout", {Parent = Items.Content.Instance; Padding = UDim.new(0, 2); SortOrder = Enum.SortOrder.LayoutOrder})
                    Items.Top = Library:Create("Frame", {Parent = Items.Content.Instance; LayoutOrder = 1; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY})
                    Library:Create("UIListLayout", {Parent = Items.Top.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                    Items.Avatar = Library:Create("ImageLabel", {Parent = Items.Top.Instance; LayoutOrder = 1; Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(Cfg.UserId) .. "&w=48&h=48"; BackgroundColor3 = Preset.OtherBackgrounds; Size = Offset(18, 18)}):Themify("OtherBackgrounds", "BackgroundColor3")
                    Library:Create("UICorner", {Parent = Items.Avatar.Instance; CornerRadius = UDim.new(1, 0)})
                    Library:Create("UIShadow", {Parent = Items.Avatar.Instance; BlurRadius = UDim.new(0, 5); Transparency = 0.86})
                    Items.Name = Library:Create("TextLabel", {Parent = Items.Top.Instance; LayoutOrder = 2; Text = ""; TextXAlignment = Enum.TextXAlignment.Left; TextTruncate = Enum.TextTruncate.AtEnd; BackgroundTransparency = 1; Size = Pos(0, 159, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                    Library:Create("UIPadding", {Parent = Items.Name.Instance; PaddingBottom = UDim.new(0, 3)})
                    Items.Details = Library:Create("Frame", {Parent = Items.Top.Instance; LayoutOrder = 3; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY})
                    Library:Create("UIListLayout", {Parent = Items.Details.Instance; Padding = UDim.new(0, 4); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                end

                Cfg.SetName = function(Name, User)
                    Cfg.Name = Name or Cfg.Name
                    Cfg.User = User or Cfg.User

                    Library:SetRich(Items.Name, Cfg.Name .. " <dim>@" .. Cfg.User .. "</dim>")
                end

                Cfg.SetChips = function(Chips)
                    for _, Chip in Cfg.Chips do
                        Chip.Instance:Destroy()
                    end

                    Cfg.Chips = {}

                    for Index, Text in Chips or {} do
                        local Chip = Items.Details:CreateChip(Text)

                        Chip.Instance.LayoutOrder = Index
                        Cfg.Chips[Index] = Chip
                    end
                end

                Cfg.Remove = function()
                    Cfg.Status = false

                    Library:RefreshSpectators()

                    task.delay(Library.TweeningSpeed + 0.1, function()
                        local Index = table.find(Library.Spectators, Cfg)

                        if Index then
                            table.remove(Library.Spectators, Index)
                        end

                        Items.Row.Instance:Destroy()
                        Library:RefreshSpectators()
                    end)
                end

                Items.Content:OnPropertyChange("AbsoluteSize", function()
                    if Cfg.Status then
                        Library:RefreshSpectators()
                    end
                end)

                Cfg.SetName()
                Cfg.SetChips(Data.Chips)

                table.insert(Library.Spectators, Cfg)

                task.defer(function()
                    Library:RefreshSpectators()
                end)

                return Cfg
            end

            Library.RefreshSpectators = function(self)
                local Window = Library.CurrentWindow

                if not (Window and Window.Items.SpectatorList) then
                    return
                end

                local Count = 0

                for _, Object in Library.Spectators do
                    if Object.Status then
                        Count += 1
                    end
                end

                Window.SpectatorCount.Set(tostring(Count))

                local Active = Library:StackRows(Library.Spectators, Window.Items.SpectatorList, {Spacing = 10, Left = 10, Right = 12, Top = 12, Bottom = 12})
                local Visible = Active and Window.SpectatorListVisible
                local Holder = Window.Items.SpectatorHolder

                if Holder.Shown ~= Visible then
                    Holder:Fade(Visible)
                end
            end

            Library.UpdateWatermark = function(self, dt)
                local Window = self.CurrentWindow

                if not (Window and Window.WatermarkVisible) then
                    return
                end

                Window.WatermarkFrames += 1
                Window.WatermarkDelta += dt

                if Window.WatermarkDelta < Library.WatermarkRate then
                    return
                end

                local Parts = Window.WatermarkParts

                Parts.Fps.Value.Set(tostring(math.round(Window.WatermarkFrames / Window.WatermarkDelta)))
                Parts.Ping.Value.Set(tostring(math.round(LocalPlayer:GetNetworkPing() * 1000)))
                Parts.Time.Value.Set(tostring(tonumber(os.date("%I"))) .. os.date(":%M"))
                Parts.Time.Unit.Instance.Text = " " .. os.date("%p")

                Window.WatermarkFrames = 0
                Window.WatermarkDelta = 0
            end
        end

        local EdgeFade = function(Object, Left, Right, FadeLeft, FadeRight, Axis)
            local X, Width = Object.AbsolutePosition[Axis or "X"], Object.AbsoluteSize[Axis or "X"]

            if Width <= 0 or not (FadeLeft or FadeRight) then
                return SolidFade, 0, 0
            end

            local Alpha = function(Point)
                local Value = 0

                if FadeLeft then
                    Value = math.max(Value, 1 - (Point - Left) / PageFadeSize)
                end

                if FadeRight then
                    Value = math.max(Value, 1 - (Right - Point) / PageFadeSize)
                end

                return math.clamp(Value, 0, 1)
            end

            local Points = {X, X + Width}

            for _, Point in {Left, Left + PageFadeSize, Right - PageFadeSize, Right} do
                if Point > X and Point < X + Width then
                    table.insert(Points, Point)
                end
            end

            table.sort(Points)

            local Keys, Last, Highest, Mean = {}, -1, 0, 0

            for _, Point in Points do
                local Time = (Point - X) / Width

                if Time - Last > 0.001 then
                    Keys[#Keys + 1] = NumKey(Time, Alpha(Point))
                    Last = Time
                    Highest = math.max(Highest, Alpha(Point))
                end
            end

            Keys[1] = NumKey(0, Alpha(X))
            Keys[#Keys] = NumKey(1, Alpha(X + Width))

            for Step = 0, 7 do
                Mean += Alpha(X + Width * (Step + 0.5) / 8)
            end

            return NumSeq(Keys), Highest, Mean / 8
        end

        Library.CreateWindow = function(self, Data)
            Data = Data or {}

            local Viewport = Camera.ViewportSize

            if Data.Mobile ~= nil then
                Mobile = Data.Mobile == true
                Library.Mobile = Mobile
            end

            local Cfg = {
                Name = Data.Title or Data.Name or Data.Text or "Relixend";
                Subtitle = Data.Subtitle or Data.Description or Data.GameName or "";
                AccentText = Data.AccentText or Data.Accent;
                Logo = Data.Logo or Library.Logo;
                Size = Data.Size or (Mobile and Offset(570, 326) or Offset(870, 626));
                MenuBind = Library:GetSavedMenuBind() or Data.MenuBind or Data.MenuKey or Enum.KeyCode.LeftControl;

                Open = true;
                KeybindListVisible = Data.KeybindList ~= false;
                SpectatorListVisible = Data.SpectatorList ~= false;
                WatermarkVisible = Data.Watermark ~= false;
                MobileButtonVisible = Data.MobileButton ~= false;

                WatermarkParts = {};
                WatermarkFrames = 0;
                WatermarkDelta = 0;

                TabOrder = 0;
                Popups = 0;
                Tabs = {};
                SearchElements = {};
                Items = {};
            }; Library.CurrentWindow = Cfg

            if Mobile and Data.Size then
                Cfg.Size = Offset(Cfg.Size.X.Offset - 100, Cfg.Size.Y.Offset - 100)
            end

            Cfg.Size = Offset(math.max(math.min(Cfg.Size.X.Offset, math.floor(Viewport.X) - 20), 300), math.max(math.min(Cfg.Size.Y.Offset, math.floor(Viewport.Y) - GuiInset - 20), 200))

            local Window = setmetatable(Cfg, Library)

            local Items = Cfg.Items; do
                Items.Menu = Library:Create("Frame", {Parent = Library.MenuGroup.Instance; BackgroundTransparency = 1; Position = Offset(math.floor((Viewport.X - Cfg.Size.X.Offset) / 2), math.floor((Viewport.Y - Cfg.Size.Y.Offset) / 2)); Size = Cfg.Size})

                if not Mobile then
                    Items.Menu:Draggify("Menu Position"):Resizify("Menu Position", Offset(620, 420))
                end

                Items.Modal = Library:Create("TextButton", {Parent = Items.Menu.Instance; Modal = true; BackgroundTransparency = 1; Size = Offset(0, 0)})
                Items.Backdrop = Library:Create("Frame", {Parent = Items.Menu.Instance; BackgroundColor3 = Preset.Background; Size = Pos(1, 0, 1, 0); ZIndex = 0}):Themify("Background", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.Backdrop.Instance; CornerRadius = UDim.new(0, 6)})
                Items.BackgroundImage = Library:Create("ImageLabel", {Parent = Items.Backdrop.Instance; Visible = false; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); ScaleType = Enum.ScaleType.Crop; ImageTransparency = 0.5; Image = ""; ZIndex = 0})
                Library:Create("UICorner", {Parent = Items.BackgroundImage.Instance; CornerRadius = UDim.new(0, 6)})
                Items.Main = Library:Create("Frame", {Parent = Items.Menu.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0)})
                Library:Create("UICorner", {Parent = Items.Main.Instance; CornerRadius = UDim.new(0, 6)})

                Items.Main:OnPropertyChange("AbsoluteSize", function()
                    local Size = Items.Main.Instance.AbsoluteSize

                    Items.Backdrop.Instance.Size = Offset(Size.X, Size.Y)
                end)
                Library:Create("UIListLayout", {Parent = Items.Main.Instance; FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder})

                Items.Sidebar = Library:Create("Frame", {Parent = Items.Main.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(0, 152, 1, 0)})
                Library:Create("UIListLayout", {Parent = Items.Sidebar.Instance; Padding = UDim.new(0, -5); SortOrder = Enum.SortOrder.LayoutOrder})
                Items.Topbar = Library:Create("Frame", {Parent = Items.Sidebar.Instance; LayoutOrder = 1; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; Size = Pos(1, 0, 0, 30)})
                Library:Create("UIListLayout", {Parent = Items.Topbar.Instance; Padding = UDim.new(0, 7); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Library:Create("UIPadding", {Parent = Items.Topbar.Instance; PaddingBottom = UDim.new(0, 10); PaddingLeft = UDim.new(0, 6); PaddingTop = UDim.new(0, 10)})
                Items.LogoHolder = Library:Create("Frame", {Parent = Items.Topbar.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Offset(34, 40)})
                Items.Logo = Library:Create("ImageLabel", {Parent = Items.LogoHolder.Instance; Image = Cfg.Logo; BackgroundTransparency = 1; Size = Offset(40, 40)}):ApplyLogo(Cfg.Logo)
                Library:Create("UIShadow", {Parent = Items.Logo.Instance; BlurRadius = UDim.new(0, 20); Color = Preset.Accent; Transparency = 0.93}):Themify("Accent", "Color")
                Items.TextHolder = Library:Create("Frame", {Parent = Items.Topbar.Instance; LayoutOrder = 100; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY})
                Library:Create("UIListLayout", {Parent = Items.TextHolder.Instance; SortOrder = Enum.SortOrder.LayoutOrder})
                Items.Title = Library:Create("TextLabel", {Parent = Items.TextHolder.Instance; LayoutOrder = -1; Text = Cfg.Name; TextSize = 16; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY})
                Items.Subtitle = Library:Create("TextLabel", {Parent = Items.TextHolder.Instance; LayoutOrder = 2; Text = Cfg.Subtitle; FontFace = Fonts.Medium; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; Visible = Cfg.Subtitle ~= ""}):Themify("Unselected", "TextColor3")

                if Mobile then
                    Items.Menu:Draggify("Menu Position", nil, nil, Items.Topbar)
                end

                Items.TabButtonHolder = Library:Create("Frame", {Parent = Items.Sidebar.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0)})
                Library:Create("UIFlexItem", {Parent = Items.TabButtonHolder.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Items.TabScroll = Library:Create("ScrollingFrame", {Parent = Items.TabButtonHolder.Instance; Active = true; BackgroundTransparency = 1; Position = Offset(-PageBleed, -5); Size = Pos(1, PageBleed * 2, 1, 5); CanvasSize = Pos(0, 0, 0, 0); AutomaticCanvasSize = Enum.AutomaticSize.Y; ScrollBarThickness = 0; ScrollingDirection = Enum.ScrollingDirection.Y; ElasticBehavior = Enum.ElasticBehavior.Never})
                Items.TabContent = Library:Create("Frame", {Parent = Items.TabScroll.Instance; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.Y; Position = Offset(PageBleed, 5); Size = Pos(0, 152, 0, 0)})
                Items.TabIndicator = Library:Create("Frame", {Parent = Items.TabContent.Instance; BackgroundColor3 = Preset.SectionBackground; ClipsDescendants = true; Position = Offset(10, 5); Size = Pos(1, -20, 0, 35)}):Themify("SectionBackground", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.TabIndicator.Instance; CornerRadius = UDim.new(0, 4)})
                Items.TabIndicatorShadow = Library:Create("UIShadow", {Parent = Items.TabIndicator.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.82})
                Items.TabIndicatorGradient = Library:Create("UIGradient", {Parent = Items.TabIndicator.Instance; Rotation = 90; Color = Gradients.Button})
                Items.TabAccent = Library:Create("Frame", {Parent = Items.TabIndicator.Instance; BackgroundColor3 = Preset.Accent; Position = Offset(-3, 10); Size = Offset(6, 15)}):Themify("Accent", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.TabAccent.Instance; CornerRadius = UDim.new(0, 2)})
                Items.TabAccentShadow = Library:Create("UIShadow", {Parent = Items.TabAccent.Instance; BlurRadius = UDim.new(0, 5); Color = Preset.Accent; Transparency = 0.84}):Themify("Accent", "Color")
                Items.TabAccentGradient = Library:Create("UIGradient", {Parent = Items.TabAccent.Instance; Rotation = 90; Color = Gradients.Bar})
                Items.TabButtons = Library:Create("Frame", {Parent = Items.TabContent.Instance; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.Y; Size = Pos(1, 0, 0, 0); ZIndex = 2})
                Items.TabButtonsLayout = Library:Create("UIListLayout", {Parent = Items.TabButtons.Instance; Padding = UDim.new(0, 3); SortOrder = Enum.SortOrder.LayoutOrder})
                Library:Create("UIPadding", {Parent = Items.TabButtons.Instance; PaddingBottom = UDim.new(0, 5); PaddingLeft = UDim.new(0, 10); PaddingRight = UDim.new(0, 10); PaddingTop = UDim.new(0, 5)})

                Items.Line = Library:Create("Frame", {Parent = Items.Main.Instance; LayoutOrder = 2; BackgroundColor3 = Preset.Outline; Size = Pos(0, 1, 1, 0)}):Themify("Outline", "BackgroundColor3")

                Items.Content = Library:Create("Frame", {Parent = Items.Main.Instance; LayoutOrder = 3; BackgroundTransparency = 1; Size = Pos(0, 0, 1, 0)})
                Library:Create("UIFlexItem", {Parent = Items.Content.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Library:Create("UIPadding", {Parent = Items.Content.Instance; PaddingLeft = UDim.new(0, 10); PaddingRight = UDim.new(0, 10); PaddingTop = UDim.new(0, 10)})
                Library:Create("UIListLayout", {Parent = Items.Content.Instance; Padding = UDim.new(0, 10); SortOrder = Enum.SortOrder.LayoutOrder})
                Items.ContentTopbar = Library:Create("Frame", {Parent = Items.Content.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 35)})
                Library:Create("UIListLayout", {Parent = Items.ContentTopbar.Instance; Padding = UDim.new(0, 16); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})

                local Searchbar = Items.ContentTopbar:SearchBox({LayoutOrder = 1; Size = Pos(0, 0, 1, 0); Fill = true; Background = "SectionBackground"; Placeholder = Mobile and "Search..." or "Search... (CTRL + K)"})

                Items.Searchbar = Searchbar.Search
                Items.SearchbarInput = Searchbar.Input

                Items.Dark = Library:Create("TextButton", {Parent = Items.Menu.Instance; Visible = false; BackgroundColor3 = Color3.fromRGB(0, 0, 0); BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); ZIndex = 50})
                Library:Create("UICorner", {Parent = Items.Dark.Instance; CornerRadius = UDim.new(0, 6)})
            end

            do
                local Panel = Library:CreateHudPanel({Header = true; Center = true; HeaderPadding = 14; Position = Offset(16 - 20, GuiInset + 8 - 20)})

                Items.WatermarkHolder = Panel.Holder:Draggify("Watermark Position", true, 20)

                if Mobile then
                    Panel.Holder.Instance.Parent = Library.TopHUD.Instance
                end

                Library:Create("UIListLayout", {Parent = Panel.Header.Instance; Padding = UDim.new(0, 4); FillDirection = Enum.FillDirection.Horizontal; HorizontalAlignment = Enum.HorizontalAlignment.Center; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})

                local Name, Accent = Cfg.Name, Cfg.AccentText

                if Accent and string.find(Name, Accent, 1, true) then
                    Name = string.gsub(string.gsub(Name, string.gsub(Accent, "%p", "%%%0"), ""), "^%s*(.-)%s*$", "%1")
                end

                Items.WatermarkTitle = Library:Create("TextLabel", {Parent = Panel.Header.Instance; LayoutOrder = 1; Text = Name; TextSize = 16; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; Visible = Name ~= ""})
                Library:Create("UIShadow", {Parent = Items.WatermarkTitle.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                Items.WatermarkAccent = Library:Create("TextLabel", {Parent = Panel.Header.Instance; LayoutOrder = 2; Text = Accent or ""; TextSize = 16; TextColor3 = Preset.Accent; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; Visible = Accent ~= nil}):Themify("Accent", "TextColor3")
                Library:Create("UIShadow", {Parent = Items.WatermarkAccent.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})

                Items.Stats = Library:Create("Frame", {Parent = Panel.Panel.Instance; LayoutOrder = 3; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY})
                Library:Create("UIPadding", {Parent = Items.Stats.Instance; PaddingBottom = UDim.new(0, 8); PaddingLeft = UDim.new(0, 14); PaddingRight = UDim.new(0, 14); PaddingTop = UDim.new(0, 8)})
                Library:Create("UIListLayout", {Parent = Items.Stats.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; HorizontalAlignment = Enum.HorizontalAlignment.Center; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})

                for Index, Info in {{"Fps", " fps", "0"}, {"Ping", " ms", "0"}, {"Time", " " .. os.date("%p"), tostring(tonumber(os.date("%I"))) .. os.date(":%M")}} do
                    local Part = {}

                    Part.Frame = Library:Create("Frame", {Parent = Items.Stats.Instance; LayoutOrder = Index * 2; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY})
                    Library:Create("UIListLayout", {Parent = Part.Frame.Instance; FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                    Library:Create("UIPadding", {Parent = Part.Frame.Instance; PaddingTop = UDim.new(0, -2)})
                    Part.Value = Part.Frame:CreateRoller({LayoutOrder = 1; Text = Info[3]; Shadow = true})
                    Part.Unit = Library:Create("TextLabel", {Parent = Part.Frame.Instance; LayoutOrder = 2; Text = Info[2]; TextColor3 = Preset.Unselected; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; RichText = false}):Themify("Unselected", "TextColor3")
                    Library:Create("UIShadow", {Parent = Part.Unit.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})

                    if Index < 3 then
                        local Dot = Library:Create("Frame", {Parent = Items.Stats.Instance; LayoutOrder = Index * 2 + 1; BackgroundColor3 = Preset.HighContrast; Size = Offset(3, 3)}):Themify("HighContrast", "BackgroundColor3")

                        Library:Create("UICorner", {Parent = Dot.Instance; CornerRadius = UDim.new(1, 0)})
                        Library:Create("UIShadow", {Parent = Dot.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                    end

                    Cfg.WatermarkParts[Info[1]] = Part
                end

                Items.WatermarkHolder:Fade(Cfg.WatermarkVisible, true)
            end

            do
                local Panel = Library:CreateHudPanel({Header = true; KeepVisible = true; Position = Offset(16 - 20, 360 - 20)})

                Items.KeybindHolder = Panel.Holder:Draggify("Keybind List Position", true, 20)
                Panel.Holder.Instance.Parent = Library.TopHUD.Instance
                Items.KeybindTitle = Library:Create("TextLabel", {Parent = Panel.Header.Instance; Text = "Keybinds"; TextSize = 16; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; Position = Offset(-2, 0)})
                Library:Create("UIShadow", {Parent = Items.KeybindTitle.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                Items.KeybindList = Library:Create("Frame", {Parent = Panel.Panel.Instance; LayoutOrder = 3; BackgroundTransparency = 1; Size = Offset(0, 0)})
                Library:Create("UIPadding", {Parent = Items.KeybindList.Instance; PaddingBottom = UDim.new(0, 8); PaddingLeft = UDim.new(0, 10); PaddingRight = UDim.new(0, 12); PaddingTop = UDim.new(0, 7)})
            end

            do
                local Panel = Library:CreateHudPanel({Header = true; KeepVisible = true; Position = Offset(Viewport.X - 16 + 20, GuiInset + 8 - 20)})
                Panel.Holder.Instance.AnchorPoint = Vec(1, 0)

                Items.SpectatorHolder = Panel.Holder:Draggify("Spectator List Position", true, 20)
                Panel.Holder.Instance.Parent = Library.TopHUD.Instance
                Items.SpectatorHeader = Library:Create("Frame", {Parent = Panel.Header.Instance; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; Position = Offset(-2, 0)})
                Library:Create("UIListLayout", {Parent = Items.SpectatorHeader.Instance; FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Items.SpectatorTitle = Library:Create("TextLabel", {Parent = Items.SpectatorHeader.Instance; LayoutOrder = 1; Text = "Spectators "; TextSize = 16; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; RichText = false})
                Library:Create("UIShadow", {Parent = Items.SpectatorTitle.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                Cfg.SpectatorCount = Items.SpectatorHeader:CreateRoller({LayoutOrder = 2; TextSize = 16; Height = 16; Theme = "Unselected"; Text = "0"})
                Items.SpectatorList = Library:Create("Frame", {Parent = Panel.Panel.Instance; LayoutOrder = 3; BackgroundTransparency = 1; Size = Offset(0, 0)})
                Library:Create("UIPadding", {Parent = Items.SpectatorList.Instance; PaddingBottom = UDim.new(0, 12); PaddingLeft = UDim.new(0, 10); PaddingRight = UDim.new(0, 12); PaddingTop = UDim.new(0, 12)})
            end

            do
                Items.MobileHolder = Library:Create("CanvasGroup", {Parent = Library.TopHUD.Instance; Visible = false; GroupTransparency = 1; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; Position = Offset(16 - 20, math.floor(Viewport.Y / 2) - 28 - 20)}):Draggify("Mobile Toggle Position", true, 20)
                Library:Create("UIPadding", {Parent = Items.MobileHolder.Instance; PaddingTop = UDim.new(0, 20); PaddingBottom = UDim.new(0, 20); PaddingRight = UDim.new(0, 20); PaddingLeft = UDim.new(0, 20)})
                Items.MobileToggle = Library:Create("Frame", {Parent = Items.MobileHolder.Instance; BackgroundColor3 = Preset.Background; Size = Offset(56, 56)}):Themify("Background", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.MobileToggle.Instance; CornerRadius = UDim.new(0, 14)})
                Library:Create("UIGradient", {Parent = Items.MobileToggle.Instance; Rotation = 90; Color = Gradients.Panel})
                Library:Create("UIStroke", {Parent = Items.MobileToggle.Instance; ApplyStrokeMode = Enum.ApplyStrokeMode.Border; Color = Preset.Outline; Transparency = 0.5}):Themify("Outline", "Color")
                Library:Create("UIShadow", {Parent = Items.MobileToggle.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.82})
                Items.MobileIcon = Library:Create("ImageLabel", {Parent = Items.MobileToggle.Instance; Image = Cfg.Logo; AnchorPoint = Vec(0.5, 0.5); BackgroundTransparency = 1; Position = Pos(0.5, 0, 0.5, 0); Size = Offset(32, 32)}):ApplyLogo(Cfg.Logo)
                Library:Create("UIShadow", {Parent = Items.MobileIcon.Instance; BlurRadius = UDim.new(0, 20); Color = Preset.Accent; Transparency = 0.93}):Themify("Accent", "Color")

                local Pressed

                Library:Connect(Items.MobileToggle.Instance.InputBegan, function(Input)
                    if Input.UserInputType == Enum.UserInputType.Touch or Input.UserInputType == Enum.UserInputType.MouseButton1 then
                        Pressed = Vec(Input.Position.X, Input.Position.Y)
                    end
                end)

                Library:Connect(Items.MobileToggle.Instance.InputEnded, function(Input)
                    if Pressed and (Vec(Input.Position.X, Input.Position.Y) - Pressed).Magnitude < 8 then
                        if Cfg.MenuBindKeypicker then
                            Cfg.MenuBindKeypicker.Set(not Cfg.Open)
                        else
                            Cfg:SetMenuVisible(not Cfg.Open)
                        end
                    end

                    Pressed = nil
                end)

                Items.MobileHolder:Fade(Cfg.MobileButtonVisible, true)
            end

            local Search = setmetatable({Open = false, Items = {}, Results = {}, Pool = {}, Selected = 0}, Library)

            Cfg.SearchState = Search

            do
                local SItems = Search.Items

                SItems.Holder = Library:Create("Frame", {Parent = Items.Dark.Instance; Visible = false; AnchorPoint = Vec(0.5, 0.5); BackgroundTransparency = 1; Position = Pos(0.5, 0, 0.5, -12); AutomaticSize = Enum.AutomaticSize.XY; ZIndex = 60})
                Library:Create("UIPadding", {Parent = SItems.Holder.Instance; PaddingTop = UDim.new(0, 20); PaddingBottom = UDim.new(0, 20); PaddingRight = UDim.new(0, 20); PaddingLeft = UDim.new(0, 20)})
                SItems.Popup = Library:Create("Frame", {Parent = SItems.Holder.Instance; Active = true; BackgroundColor3 = Preset.SectionBackground; Size = Pos(0, 380, 0, 0); AutomaticSize = Enum.AutomaticSize.Y}):Themify("SectionBackground", "BackgroundColor3")
                SItems.Popup:Panel()
                Library:Create("UIPadding", {Parent = SItems.Popup.Instance; PaddingLeft = UDim.new(0, 8); PaddingRight = UDim.new(0, 8); PaddingTop = UDim.new(0, 8)})
                Library:Create("UIListLayout", {Parent = SItems.Popup.Instance; Padding = UDim.new(0, 8); SortOrder = Enum.SortOrder.LayoutOrder})

                SItems.Header = Library:Create("Frame", {Parent = SItems.Popup.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 22)})
                Library:Create("UIPadding", {Parent = SItems.Header.Instance; PaddingLeft = UDim.new(0, 2)})
                Library:Create("UIListLayout", {Parent = SItems.Header.Instance; FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                SItems.QueryHolder = Library:Create("Frame", {Parent = SItems.Header.Instance; LayoutOrder = 1; BackgroundTransparency = 1; ClipsDescendants = false; Size = Pos(0, 0, 1, 0)})
                Library:Create("UIFlexItem", {Parent = SItems.QueryHolder.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Library:Create("UIListLayout", {Parent = SItems.QueryHolder.Instance; FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Library:Create("UIPadding", {Parent = SItems.QueryHolder.Instance; PaddingBottom = UDim.new(0, 1)})
                SItems.Query = SItems.QueryHolder:CreateRoller({TextSize = 16; Height = 16; Theme = "Unselected"; Text = "Search"})
                SItems.Esc = Library:Create("Frame", {Parent = SItems.Header.Instance; LayoutOrder = 2; Visible = not Mobile; BackgroundColor3 = Preset.OtherBackgrounds; AutomaticSize = Enum.AutomaticSize.XY}):Themify("OtherBackgrounds", "BackgroundColor3")
                Library:Create("UICorner", {Parent = SItems.Esc.Instance; CornerRadius = UDim.new(0, 3)})
                Library:Create("UIStroke", {Parent = SItems.Esc.Instance; Color = Preset.Outline}):Themify("Outline", "Color")
                Library:Create("UIPadding", {Parent = SItems.Esc.Instance; PaddingBottom = UDim.new(0, 3); PaddingLeft = UDim.new(0, 7); PaddingRight = UDim.new(0, 7); PaddingTop = UDim.new(0, 3)})
                SItems.EscTitle = Library:Create("TextLabel", {Parent = SItems.Esc.Instance; Text = "ESC"; TextSize = 12; TextColor3 = Preset.Unselected; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY}):Themify("Unselected", "TextColor3")
                Library:Create("UIPadding", {Parent = SItems.EscTitle.Instance; PaddingBottom = UDim.new(0, 1)})

                local Input = SItems.Popup:SearchBox({LayoutOrder = 2; Background = "Background"; Placeholder = "Search for elements..."; Callback = function()
                    if Search.Open then
                        Search.Refresh()
                    end
                end})

                SItems.Input = Input.Input

                SItems.Results = Library:Create("ScrollingFrame", {Parent = SItems.Popup.Instance; LayoutOrder = 3; Active = true; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticCanvasSize = Enum.AutomaticSize.Y; CanvasSize = Pos(0, 0, 0, 0); ScrollBarThickness = 3; ScrollingDirection = Enum.ScrollingDirection.Y; ElasticBehavior = Enum.ElasticBehavior.Never; TopImage = Images.Scroll; MidImage = Images.Scroll; BottomImage = Images.Scroll})
                Library:Create("UIListLayout", {Parent = SItems.Results.Instance; Padding = UDim.new(0, 6); SortOrder = Enum.SortOrder.LayoutOrder})
                SItems.ResultsPadding = Library:Create("UIPadding", {Parent = SItems.Results.Instance; PaddingRight = UDim.new(0, 9)})
                Library:Create("Frame", {Parent = SItems.Popup.Instance; LayoutOrder = 4; BackgroundColor3 = Preset.Outline; Size = Pos(1, 0, 0, 1)}):Themify("Outline", "BackgroundColor3")
                SItems.Footer = Library:Create("Frame", {Parent = SItems.Popup.Instance; LayoutOrder = 5; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 30)})
                Library:Create("UIPadding", {Parent = SItems.Footer.Instance; PaddingBottom = UDim.new(0, 8); PaddingLeft = UDim.new(0, 2); PaddingRight = UDim.new(0, 2)})
                Library:Create("UIListLayout", {Parent = SItems.Footer.Instance; FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                SItems.Count = Library:Create("TextLabel", {Parent = SItems.Footer.Instance; LayoutOrder = 1; Text = "0 results"; TextSize = 13; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; Size = Pos(0, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y; RichText = false}):Themify("Unselected", "TextColor3")
                Library:Create("UIPadding", {Parent = SItems.Count.Instance; PaddingBottom = UDim.new(0, 1)})
                Library:Create("UIFlexItem", {Parent = SItems.Count.Instance; FlexMode = Enum.UIFlexMode.Fill})
                SItems.Hint = Library:Create("TextLabel", {Parent = SItems.Footer.Instance; LayoutOrder = 2; Visible = not Mobile; Text = "\u{2191}\u{2193} navigate   \u{21B5} open"; TextSize = 13; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; RichText = false}):Themify("Unselected", "TextColor3")
                Library:Create("UIPadding", {Parent = SItems.Hint.Instance; PaddingBottom = UDim.new(0, 1)})

                local CreateResult = function(Index)
                    local Result = setmetatable({Items = {}, Index = Index}, Library)
                    local RItems = Result.Items

                    RItems.Button = Library:Create("TextButton", {Parent = SItems.Results.Instance; LayoutOrder = Index; BackgroundColor3 = Preset.OtherBackgrounds; ClipsDescendants = true; Size = Pos(1, 0, 0, 44)}):Themify("OtherBackgrounds", "BackgroundColor3")
                    Library:Create("UICorner", {Parent = RItems.Button.Instance; CornerRadius = UDim.new(0, 4)})
                    Library:Create("UIGradient", {Parent = RItems.Button.Instance; Rotation = 90; Color = Gradients.Button})
                    Library:Create("UIShadow", {Parent = RItems.Button.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                    RItems.Accent = Library:Create("Frame", {Parent = RItems.Button.Instance; BackgroundColor3 = Preset.Accent; BackgroundTransparency = 0.5; Position = Offset(-3, 15); Size = Offset(6, 15); ZIndex = 2}):Themify("Accent", "BackgroundColor3")
                    Library:Create("UICorner", {Parent = RItems.Accent.Instance; CornerRadius = UDim.new(0, 2)})
                    Library:Create("UIGradient", {Parent = RItems.Accent.Instance; Rotation = 90; Color = Gradients.Bar})
                    RItems.Glow = Library:Create("UIShadow", {Parent = RItems.Accent.Instance; BlurRadius = UDim.new(0, 5); Color = Preset.Accent; Transparency = 1}):Themify("Accent", "Color")
                    RItems.Content = Library:Create("Frame", {Parent = RItems.Button.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0)})
                    Library:Create("UIPadding", {Parent = RItems.Content.Instance; PaddingLeft = UDim.new(0, 11); PaddingRight = UDim.new(0, 10)})
                    Library:Create("UIListLayout", {Parent = RItems.Content.Instance; Padding = UDim.new(0, 2); SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                    RItems.Title = Library:Create("TextLabel", {Parent = RItems.Content.Instance; LayoutOrder = 1; Text = ""; TextXAlignment = Enum.TextXAlignment.Left; TextTruncate = Enum.TextTruncate.AtEnd; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y; RichText = false})
                    Library:Create("UIPadding", {Parent = RItems.Title.Instance; PaddingBottom = UDim.new(0, 1)})
                    RItems.Path = Library:Create("TextLabel", {Parent = RItems.Content.Instance; LayoutOrder = 2; Text = ""; TextSize = 13; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; TextTruncate = Enum.TextTruncate.AtEnd; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y; RichText = false}):Themify("Unselected", "TextColor3")
                    Library:Create("UIPadding", {Parent = RItems.Path.Instance; PaddingBottom = UDim.new(0, 1)})

                    Result.SetSelected = function(Bool, Immediate)
                        RItems.Accent:Apply({BackgroundTransparency = Bool and 0 or 0.5}, Immediate)
                        RItems.Glow:Apply({Transparency = Bool and 0.84 or 1}, Immediate)
                    end

                    RItems.Button:OnHover(function()
                        if Search.Results[Index] and Search.Selected ~= Index then
                            Search.Select(Index)
                        end
                    end, function() end)

                    RItems.Button:OnClick(function()
                        Search.OpenResult(Index)
                    end)

                    return Result
                end

                Search.Select = function(Index, Scroll)
                    local Old = Search.Pool[Search.Selected]

                    if Old then
                        Old.SetSelected(false)
                    end

                    Search.Selected = Index

                    local Result = Search.Pool[Index]

                    if not Result then
                        return
                    end

                    Result.SetSelected(true)

                    if Scroll then
                        local Scroller = SItems.Results.Instance
                        local Top = (Index - 1) * 50
                        local Bottom = Top + 44
                        local Canvas = Scroller.CanvasPosition.Y
                        local Height = Scroller.AbsoluteWindowSize.Y

                        if Top < Canvas then
                            SItems.Results:Tween({CanvasPosition = Vec(0, Top)}, TweenInfo.new(0.15, Enum.EasingStyle.Quad))
                        elseif Bottom > Canvas + Height then
                            SItems.Results:Tween({CanvasPosition = Vec(0, Bottom - Height)}, TweenInfo.new(0.15, Enum.EasingStyle.Quad))
                        end
                    end
                end

                Search.Move = function(Direction)
                    local Count = #Search.Results

                    if Count == 0 then
                        return
                    end

                    Search.Select((Search.Selected - 1 + Direction) % Count + 1, true)
                end

                Search.Refresh = function()
                    local Text = string.match(SItems.Input.Instance.Text, "^%s*(.-)%s*$") or ""
                    local Query = string.lower(Text)
                    local Matches = {}

                    SItems.Query.SetTheme(Text ~= "" and "TextColor" or "Unselected")
                    SItems.Query.Set(Text ~= "" and Text or "Search")

                    if Query ~= "" then
                        for Order, Element in Cfg.SearchElements do
                            if not Library:IsElementReachable(Element) then
                                continue
                            end

                            local Plain = string.gsub(Element.Text, "<[^>]+>", "")
                            local Start = string.find(string.lower(Plain), Query, 1, true) or string.find(string.lower(Library:TranslateText(Plain)), Query, 1, true)

                            if Start then
                                Matches[#Matches + 1] = {Element = Element, Score = Start == 1 and 1 or 2, Order = Order}
                            end
                        end

                        table.sort(Matches, function(A, B)
                            if A.Score == B.Score then
                                return A.Order < B.Order
                            end

                            return A.Score < B.Score
                        end)
                    end

                    Search.Results = {}

                    for Index = 1, math.min(#Matches, 50) do
                        local Element = Matches[Index].Element
                        local Result = Search.Pool[Index] or CreateResult(Index)

                        Search.Pool[Index] = Result
                        Search.Results[Index] = Element

                        Result.Items.Button.Instance.Visible = true
                        Result.Items.Title.Instance.Text = string.gsub(Element.Text, "<[^>]+>", "")
                        Result.Items.Path.Instance.Text = Library:GetElementPath(Element)
                        Result.SetSelected(false, true)
                    end

                    for Index = #Search.Results + 1, #Search.Pool do
                        Search.Pool[Index].Items.Button.Instance.Visible = false
                    end

                    local Count = #Search.Results
                    local Height = Count > 0 and Count * 44 + (Count - 1) * 6 or 0
                    local Scrolling = Height > 172

                    SItems.Count.Instance.Text = Count .. (Count == 1 and " result" or " results")
                    SItems.Results.Instance.ScrollBarThickness = Scrolling and 3 or 0
                    SItems.ResultsPadding.Instance.PaddingRight = UDim.new(0, Scrolling and 9 or 0)
                    SItems.Results.Instance.CanvasPosition = Vector2.zero
                    SItems.Results:Apply({Size = Pos(1, 0, 0, math.min(Height, 172))})

                    Search.Selected = 0

                    if Count > 0 then
                        Search.Select(1)
                    end
                end

                Search.OpenResult = function(Index)
                    local Element = Search.Results[Index]

                    if not Element then
                        return
                    end

                    Search.Close()
                    Library:OpenElement(Element)
                end

                Search.Show = function()
                    if not Cfg.Open then
                        return
                    end

                    if Search.Open then
                        SItems.Input.Instance:CaptureFocus()

                        return
                    end

                    Library:ClosePopups()

                    Search.Open = true
                    Cfg.SearchOpen = true

                    Items.Dark.Instance.Visible = true
                    Items.Dark:Apply({BackgroundTransparency = 0.45})

                    SItems.Holder:Apply({Position = Pos(0.5, 0, 0.5, 0)})
                    SItems.Holder:FadeFrame(true)

                    Search.Refresh()

                    task.defer(function()
                        SItems.Input.Instance:CaptureFocus()
                    end)
                end

                Search.Close = function(Immediate)
                    if not Search.Open then
                        return
                    end

                    Search.Open = false
                    Cfg.SearchOpen = false

                    SItems.Input.Instance:ReleaseFocus()

                    if Cfg.Popups == 0 then
                        Items.Dark:Apply({BackgroundTransparency = 1}, Immediate)
                    end

                    SItems.Holder:Apply({Position = Pos(0.5, 0, 0.5, -12)}, Immediate)
                    SItems.Holder:FadeFrame(false, Immediate)

                    task.delay(Immediate and 0 or Library.TweeningSpeed, function()
                        if Search.Open then
                            return
                        end

                        SItems.Input.Instance.Text = ""

                        if Cfg.Popups == 0 then
                            Items.Dark.Instance.Visible = false
                        end
                    end)
                end

                Cfg.CloseSearch = Search.Close

                Library:Connect(Items.SearchbarInput.Instance.Focused, function()
                    Items.SearchbarInput.Instance:ReleaseFocus()
                    Search.Show()
                end)

                Items.Dark:OnClick(function()
                    if Search.Open and not SItems.Popup:IsPointInside(Library:GetMousePosition()) then
                        Search.Close()
                    end
                end)

                if not Mobile then
                    Library:Connect(Services.UserInputService.InputBegan, function(Input)
                        if not Cfg.Open then
                            return
                        end

                        local Key = Input.KeyCode

                        if Key == Enum.KeyCode.K and (Services.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or Services.UserInputService:IsKeyDown(Enum.KeyCode.RightControl)) then
                            task.defer(Search.Show)
                        elseif Search.Open then
                            if Key == Enum.KeyCode.Escape then
                                Search.Close()
                            elseif Key == Enum.KeyCode.Down then
                                Search.Move(1)
                            elseif Key == Enum.KeyCode.Up then
                                Search.Move(-1)
                            elseif Key == Enum.KeyCode.Return or Key == Enum.KeyCode.KeypadEnter then
                                Search.OpenResult(Search.Selected)
                            end
                        end
                    end)
                end
            end

            Cfg.UpdateIndicator = function(Immediate)
                local Button = Cfg.TabInfo.Items.Button.Instance

                Items.TabIndicator:Apply({Position = Offset(10, Button.AbsolutePosition.Y - Items.TabContent.Instance.AbsolutePosition.Y)}, Immediate or not Cfg.IndicatorPlaced)
                Cfg.IndicatorPlaced = true
            end

            Cfg.UpdateTabFade = function()
                local Scroll = Items.TabScroll.Instance
                local Top = Scroll.AbsolutePosition.Y
                local Bottom = Top + Scroll.AbsoluteWindowSize.Y
                local Position = Scroll.CanvasPosition.Y
                local Max = Scroll.AbsoluteCanvasSize.Y - Scroll.AbsoluteWindowSize.Y
                local FadeTop, FadeBottom = Position > 0.5, Position < Max - 0.5

                for _, Tab in Cfg.Tabs do
                    local TitleFade = rawget(Tab.Items, "TitleFade")

                    if TitleFade then
                        TitleFade.Instance.Transparency = (EdgeFade(Tab.Items.Title.Instance, Top, Bottom, FadeTop, FadeBottom, "Y"))
                    end
                end

                local Sequence, _, Mean = EdgeFade(Items.TabIndicator.Instance, Top, Bottom, FadeTop, FadeBottom, "Y")

                Items.TabIndicatorGradient.Instance.Transparency = Sequence
                Items.TabIndicatorShadow.Instance.Transparency = 0.82 + 0.18 * Mean
                Items.TabAccentGradient.Instance.Transparency = (EdgeFade(Items.TabAccent.Instance, Top, Bottom, FadeTop, FadeBottom, "Y"))
                Items.TabAccentShadow.Instance.Transparency = 0.84 + 0.16 * Mean
            end

            Cfg.ScrollToTab = function(Immediate)
                local Scroll = Items.TabScroll.Instance
                local Height = Scroll.AbsoluteWindowSize.Y
                local Max = math.max(Scroll.AbsoluteCanvasSize.Y - Height, 0)

                if not Cfg.TabInfo or Max <= 0 then
                    return
                end

                local Button = Cfg.TabInfo.Items.Button.Instance
                local Start = 5 + Button.AbsolutePosition.Y - Items.TabContent.Instance.AbsolutePosition.Y
                local Target = Scroll.CanvasPosition.Y
                local Margin = PageFadeSize + 4

                if Start - Margin < Target then
                    Target = Start - Margin
                elseif Start + Button.AbsoluteSize.Y + Margin > Target + Height then
                    Target = Start + Button.AbsoluteSize.Y + Margin - Height
                end

                Items.TabScroll:Apply({CanvasPosition = Vec(0, math.clamp(math.round(Target), 0, Max))}, Immediate)
            end

            Items.TabButtonsLayout:OnPropertyChange("AbsoluteContentSize", function()
                if Cfg.TabInfo then
                    Cfg.UpdateIndicator(true)
                end
            end)

            Items.TabButtonHolder:OnPropertyChange("AbsoluteSize", function()
                Items.TabContent.Instance.Size = Pos(0, Items.TabButtonHolder.Instance.AbsoluteSize.X, 0, 0)
            end)

            for _, Property in {"CanvasPosition", "AbsoluteWindowSize", "AbsoluteCanvasSize"} do
                Items.TabScroll:OnPropertyChange(Property, Cfg.UpdateTabFade)
            end

            for _, Property in {"AbsolutePosition", "AbsoluteSize"} do
                Items.TabIndicator:OnPropertyChange(Property, Cfg.UpdateTabFade)
            end

            local MovingCursor = false

            Library:Connect(Services.RunService.RenderStepped, function()
                if MovingCursor or not Library.Cursor.Instance.Visible then
                    return
                end

                MovingCursor = true
                local Mouse = Services.UserInputService:GetMouseLocation()
                Library.Cursor.Instance.Position = Offset(Mouse.X, Mouse.Y)
                Services.UserInputService.MouseIconEnabled = false
                MovingCursor = false
            end)

            Library:UpdateCursor()

            return Window
        end

        Library.AddTab = function(self, Data)
            Data = Data or {}

            local Window = self

            local Cfg = {
                Text = Data.Title or Data.Text or Data.Name or "Tab",
                Columns = Data.Columns or 2,

                Items = {},
                Pages = {},
                Window = Window,
            }

            local Tab = setmetatable(Cfg, Library)

            Window.TabOrder += 1

            local Items = Cfg.Items; do
                Items.Button = Library:Create("TextButton", {Parent = Window.Items.TabButtons.Instance; LayoutOrder = Window.TabOrder; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 35)})
                Items.Title = Library:Create("TextLabel", {Parent = Items.Button.Instance; Text = Cfg.Text; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0)}):Themify("Unselected", "TextColor3"):Themify("TextColor", "TextColor3")
                Items.TitlePadding = Library:Create("UIPadding", {Parent = Items.Title.Instance; PaddingBottom = UDim.new(0, 2); PaddingLeft = UDim.new(0, 4)})
                Items.TitleFade = Library:Create("UIGradient", {Parent = Items.Title.Instance; Rotation = 90})

                Items.TabPage = Library:Create("Frame", {Parent = Window.Items.Content.Instance; LayoutOrder = 2; Visible = false; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0)})
                Library:Create("UIFlexItem", {Parent = Items.TabPage.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Library:Create("UIListLayout", {Parent = Items.TabPage.Instance; Padding = UDim.new(0, 10); SortOrder = Enum.SortOrder.LayoutOrder})

                Items.PageButtonHolder = Library:Create("Frame", {Parent = Items.TabPage.Instance; LayoutOrder = 1; Visible = Data.Pages ~= nil; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 35)})
                Items.PageScroll = Library:Create("ScrollingFrame", {Parent = Items.PageButtonHolder.Instance; Active = true; BackgroundTransparency = 1; Position = Offset(-PageBleed, -PageBleed); Size = Pos(1, PageBleed * 2, 1, PageBleed * 2); CanvasSize = Pos(0, 0, 1, 0); AutomaticCanvasSize = Enum.AutomaticSize.X; ScrollBarThickness = 0; ScrollingDirection = Enum.ScrollingDirection.X; ElasticBehavior = Enum.ElasticBehavior.Never})
                Library:Create("UIPadding", {Parent = Items.PageScroll.Instance; PaddingBottom = UDim.new(0, PageBleed); PaddingLeft = UDim.new(0, PageBleed); PaddingRight = UDim.new(0, PageBleed); PaddingTop = UDim.new(0, PageBleed)})
                Items.PageContent = Library:Create("Frame", {Parent = Items.PageScroll.Instance; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.X; Size = Pos(0, 0, 1, -PageBleed * 2)})
                Items.PageIndicator = Library:Create("Frame", {Parent = Items.PageContent.Instance; BackgroundColor3 = Preset.SectionBackground; ClipsDescendants = true; Size = Pos(0, 0, 1, 0)}):Themify("SectionBackground", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.PageIndicator.Instance; CornerRadius = UDim.new(0, 4)})
                Items.PageIndicatorShadow = Library:Create("UIShadow", {Parent = Items.PageIndicator.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.82})
                Items.PageIndicatorGradient = Library:Create("UIGradient", {Parent = Items.PageIndicator.Instance; Rotation = 90; Color = Gradients.Button})
                Items.PageAccent = Library:Create("Frame", {Parent = Items.PageIndicator.Instance; BackgroundColor3 = Preset.Accent; Position = Offset(12, -3); Size = Pos(1, -24, 0, 6)}):Themify("Accent", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.PageAccent.Instance; CornerRadius = UDim.new(0, 2)})
                Items.PageAccentShadow = Library:Create("UIShadow", {Parent = Items.PageAccent.Instance; BlurRadius = UDim.new(0, 10); Color = Preset.Accent; Transparency = 0.85}):Themify("Accent", "Color")
                Items.PageAccentGradient = Library:Create("UIGradient", {Parent = Items.PageAccent.Instance; Color = Gradients.Page})
                Items.PageButtons = Library:Create("Frame", {Parent = Items.PageContent.Instance; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.X; Size = Pos(0, 0, 1, 0); ZIndex = 2})
                Items.PageButtonsLayout = Library:Create("UIListLayout", {Parent = Items.PageButtons.Instance; Padding = UDim.new(0, 4); VerticalFlex = Enum.UIFlexAlignment.Fill; FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Items.PageActions = Library:Create("Frame", {Parent = Items.PageButtonHolder.Instance; AnchorPoint = Vec(1, 0); BackgroundTransparency = 1; Position = Pos(1, 0, 0, 0); Size = Pos(0, 0, 1, 0); AutomaticSize = Enum.AutomaticSize.X; ZIndex = 3})

                Items.PageHolder = Library:Create("Frame", {Parent = Items.TabPage.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0)})
                Library:Create("UIFlexItem", {Parent = Items.PageHolder.Instance; FlexMode = Enum.UIFlexMode.Fill})
            end

            Cfg.UpdateFade = function()
                local Scroll = Items.PageScroll.Instance
                local Left = Scroll.AbsolutePosition.X
                local Right = Left + Scroll.AbsoluteWindowSize.X
                local Position = Scroll.CanvasPosition.X
                local Max = Scroll.AbsoluteCanvasSize.X - Scroll.AbsoluteWindowSize.X
                local FadeLeft, FadeRight = Position > 0.5, Position < Max - 0.5

                for _, Page in Cfg.Pages do
                    Page.Items.TitleFade.Instance.Transparency = (EdgeFade(Page.Items.Title.Instance, Left, Right, FadeLeft, FadeRight))
                end

                local Sequence, Highest, Mean = EdgeFade(Items.PageIndicator.Instance, Left, Right, FadeLeft, FadeRight)
                local Gradient = Items.PageIndicatorGradient.Instance

                if Highest > 0 then
                    Gradient.Rotation = 0
                    Gradient.Color = FlatColor
                    Gradient.Transparency = Sequence
                else
                    Gradient.Rotation = 90
                    Gradient.Color = Gradients.Button
                    Gradient.Transparency = SolidFade
                end

                Items.PageIndicatorShadow.Instance.Transparency = 0.82 + 0.18 * Mean
                Items.PageAccentGradient.Instance.Transparency = (EdgeFade(Items.PageAccent.Instance, Left, Right, FadeLeft, FadeRight))
                Items.PageAccentShadow.Instance.Transparency = 0.85 + 0.15 * Mean
            end

            Cfg.UpdateIndicator = function(Immediate)
                local Button = Cfg.PageInfo.Items.Button.Instance

                Items.PageIndicator:Apply({Position = Offset(Button.AbsolutePosition.X - Items.PageButtons.Instance.AbsolutePosition.X, 0), Size = Pos(0, Button.AbsoluteSize.X, 1, 0)}, Immediate or Items.PageIndicator.Instance.AbsoluteSize.X == 0)
            end

            Cfg.ScrollToPage = function(Immediate)
                local Scroll = Items.PageScroll.Instance
                local Window = Scroll.AbsoluteWindowSize.X
                local Max = math.max(Scroll.AbsoluteCanvasSize.X - Window, 0)

                if not Cfg.PageInfo or Max <= 0 then
                    return
                end

                local Button = Cfg.PageInfo.Items.Button.Instance
                local Start = PageBleed + Button.AbsolutePosition.X - Items.PageContent.Instance.AbsolutePosition.X
                local Target = Scroll.CanvasPosition.X
                local Margin = PageFadeSize + 4

                if Start - Margin < Target then
                    Target = Start - Margin
                elseif Start + Button.AbsoluteSize.X + Margin > Target + Window then
                    Target = Start + Button.AbsoluteSize.X + Margin - Window
                end

                Items.PageScroll:Apply({CanvasPosition = Vec(math.clamp(math.round(Target), 0, Max), 0)}, Immediate)
            end

            Items.PageButtonsLayout:OnPropertyChange("AbsoluteContentSize", function()
                if Cfg.PageInfo then
                    Cfg.UpdateIndicator(true)
                end
            end)

            Items.PageActions:OnPropertyChange("AbsoluteSize", function()
                local Width = Items.PageActions.Instance.AbsoluteSize.X

                Items.PageScroll.Instance.Size = Pos(1, PageBleed * 2 - (Width > 0 and Width + PageBleed or 0), 1, PageBleed * 2)
            end)

            for _, Property in {"CanvasPosition", "AbsoluteWindowSize", "AbsoluteCanvasSize"} do
                Items.PageScroll:OnPropertyChange(Property, Cfg.UpdateFade)
            end

            for _, Property in {"AbsolutePosition", "AbsoluteSize"} do
                Items.PageIndicator:OnPropertyChange(Property, Cfg.UpdateFade)
            end

            Library:Connect(Services.UserInputService.InputChanged, function(Input)
                if Input.UserInputType ~= Enum.UserInputType.MouseWheel or not (Window.Open and Items.TabPage.Instance.Visible and Items.PageButtonHolder.Instance.Visible) then
                    return
                end

                local Scroll = Items.PageScroll.Instance
                local Max = Scroll.AbsoluteCanvasSize.X - Scroll.AbsoluteWindowSize.X

                if Max <= 0 or not Items.PageButtonHolder:IsPointInside(Library:GetMousePosition()) then
                    return
                end

                local Before = Scroll.CanvasPosition.X
                local Delta = Input.Position.Z

                task.spawn(function()
                    Services.RunService.RenderStepped:Wait()

                    if Scroll.CanvasPosition.X == Before then
                        Items.PageScroll:Apply({CanvasPosition = Vec(math.clamp(Before - Delta * 60, 0, Max), 0)})
                    end
                end)
            end)

            table.insert(Window.Tabs, Tab)

            Cfg.CreatePage = function(PageData)
                local Index = #Cfg.Pages + 1

                if type(PageData) ~= "table" then
                    PageData = {Text = tostring(PageData)}
                end

                local PageCfg = {
                    Text = PageData.Text or PageData.Name or PageData.Title or ("Page " .. Index),
                    Columns = PageData.Columns or Cfg.Columns,
                    Implicit = Data.Pages == nil,

                    Items = {ColumnPaddings = {}, ColumnLayouts = {}, Columns = {}, ColumnScrolls = {}},
                    Sections = 0,

                    ParentTab = Tab,
                }

                local Page = setmetatable(PageCfg, Library)

                local PageItems = PageCfg.Items; do
                    PageItems.Button = Library:Create("TextButton", {Parent = Items.PageButtons.Instance; LayoutOrder = Index; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.X; Size = Pos(0, 0, 1, 0)})
                    Library:Create("UIPadding", {Parent = PageItems.Button.Instance; PaddingLeft = UDim.new(0, 12); PaddingRight = UDim.new(0, 12)})
                    PageItems.Title = Library:Create("TextLabel", {Parent = PageItems.Button.Instance; Text = PageCfg.Text; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.X; Size = Pos(0, 0, 1, 0)}):Themify("Unselected", "TextColor3"):Themify("TextColor", "TextColor3")
                    PageItems.TitleFade = Library:Create("UIGradient", {Parent = PageItems.Title.Instance})

                    PageItems.Actions = Library:Create("Frame", {Parent = Items.PageActions.Instance; Visible = false; BackgroundTransparency = 1; Size = Pos(0, 0, 1, 0); AutomaticSize = Enum.AutomaticSize.X})
                    Library:Create("UIListLayout", {Parent = PageItems.Actions.Instance; Padding = UDim.new(0, 8); VerticalFlex = Enum.UIFlexAlignment.Fill; FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder})

                    PageItems.Page = Library:Create("ScrollingFrame", {Parent = Items.PageHolder.Instance; Visible = false; Active = true; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); AutomaticCanvasSize = Enum.AutomaticSize.Y; CanvasSize = Pos(0, 0, 0, 0); ScrollBarThickness = 0; ScrollingDirection = Enum.ScrollingDirection.Y})
                    Library:Create("UIPadding", {Parent = PageItems.Page.Instance; PaddingBottom = UDim.new(0, 10)})
                    Library:Create("UIListLayout", {Parent = PageItems.Page.Instance; Padding = UDim.new(0, 10); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder})

                    local Bleed = 10

                    for Column = 1, PageCfg.Columns do
                        PageItems.Columns[Column] = Library:Create("Frame", {Parent = PageItems.Page.Instance; LayoutOrder = Column; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.Y; Size = Pos(0, 0, 0, 0)})
                        PageItems.ColumnScrolls[Column] = Library:Create("ScrollingFrame", {Parent = PageItems.Columns[Column].Instance; BackgroundTransparency = 1; Position = Offset(-Bleed, 0); Size = Pos(1, Bleed * 2, 0, 0); AutomaticSize = Enum.AutomaticSize.Y; AutomaticCanvasSize = Enum.AutomaticSize.Y; CanvasSize = Pos(0, 0, 0, 0); ScrollBarThickness = 0; ScrollingDirection = Enum.ScrollingDirection.Y; ElasticBehavior = Enum.ElasticBehavior.Never; ScrollingEnabled = false})
                        PageItems.ColumnLayouts[Column] = Library:Create("UIListLayout", {Parent = PageItems.ColumnScrolls[Column].Instance; Padding = UDim.new(0, 8); SortOrder = Enum.SortOrder.LayoutOrder})
                        PageItems.ColumnPaddings[Column] = Library:Create("UIPadding", {Parent = PageItems.ColumnScrolls[Column].Instance; PaddingLeft = UDim.new(0, Bleed); PaddingRight = UDim.new(0, Bleed)})
                    end

                    PageCfg.LockScroll = function(FillColumn)
                        local PageFrame = PageItems.Page.Instance

                        PageFrame.AutomaticCanvasSize = Enum.AutomaticSize.None
                        PageFrame.CanvasSize = Pos(0, 0, 0, 0)
                        PageFrame.ScrollingEnabled = false

                        PageCfg.FillColumns = PageCfg.FillColumns or {}

                        if FillColumn then
                            PageCfg.FillColumns[FillColumn] = true
                        end

                        for Column, Slot in PageItems.Columns do
                            local Scroll = PageItems.ColumnScrolls[Column].Instance
                            local Filled = PageCfg.FillColumns[Column] == true

                            Slot.Instance.AutomaticSize = Enum.AutomaticSize.None
                            Slot.Instance.Size = Pos(0, Slot.Instance.Size.X.Offset, 1, 0)

                            Scroll.AutomaticSize = Enum.AutomaticSize.None
                            Scroll.Size = Pos(1, Bleed * 2, 1, Bleed)
                            Scroll.AutomaticCanvasSize = Filled and Enum.AutomaticSize.None or Enum.AutomaticSize.Y
                            Scroll.CanvasSize = Pos(0, 0, 0, 0)
                            Scroll.ScrollingEnabled = not Filled

                            PageItems.ColumnPaddings[Column].Instance.PaddingBottom = UDim.new(0, Bleed)
                            PageItems.ColumnLayouts[Column].Instance.VerticalFlex = Filled and Enum.UIFlexAlignment.Fill or Enum.UIFlexAlignment.None
                        end
                    end

                    PageItems.Page:Spread(10)
                end

                PageItems.Button:OnClick(function()
                    Page:OpenPage()
                end)

                table.insert(Cfg.Pages, Page)

                return Page
            end

            for _, PageData in Data.Pages or {Cfg.Text} do
                Cfg.CreatePage(PageData)
            end

            Items.Button:OnClick(function()
                Tab:OpenTab()
            end)

            if not Window.TabInfo then
                Tab:OpenTab()
            end

            return unpack(Cfg.Pages)
        end

        Library.AddSection = function(self, Data)
            Data = Data or {}

            local Cfg = {
                Text = Data.Title or Data.Text or Data.Name or "Section",
                Side = math.clamp(Data.Side or Data.Column or 1, 1, self.Columns),
                Fill = Data.Fill,
                Scrolling = Data.Scrolling == true and Data.Fill ~= nil,
                Collapsible = Data.Collapsible ~= false and Data.Fill == nil,
                Collapsed = false,
                Padding = Data.Padding or 8,

                Items = {},

                Tab = self,
            }

            Cfg.Section = Cfg

            local Column = self.Items.ColumnScrolls[Cfg.Side]
            local AutomaticSize = Cfg.Fill and Enum.AutomaticSize.None or Enum.AutomaticSize.Y

            self.Sections += 1

            local Items = Cfg.Items; do
                if Cfg.Fill then
                    self.LockScroll(Cfg.Side)
                end

                Items.Section = Library:Create("Frame", {Parent = Column.Instance; LayoutOrder = self.Sections; BackgroundColor3 = Preset.SectionBackground; Size = Pos(1, 0, 0, 0); AutomaticSize = AutomaticSize}):Themify("SectionBackground", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.Section.Instance; CornerRadius = UDim.new(0, 4)})
                Library:Create("UIPadding", {Parent = Items.Section.Instance; PaddingLeft = UDim.new(0, 8); PaddingRight = UDim.new(0, 8)})
                Library:Create("UIListLayout", {Parent = Items.Section.Instance; SortOrder = Enum.SortOrder.LayoutOrder})
                Library:Create("UIShadow", {Parent = Items.Section.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})

                if Cfg.Fill then
                    Library:Create("UIFlexItem", {Parent = Items.Section.Instance; FlexMode = Enum.UIFlexMode.Custom; GrowRatio = Cfg.Fill; ShrinkRatio = Cfg.Fill})
                end

                Items.Topbar = Library:Create("TextButton", {Parent = Items.Section.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 28); AutomaticSize = Enum.AutomaticSize.Y})
                Library:Create("UIListLayout", {Parent = Items.Topbar.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Library:Create("UIPadding", {Parent = Items.Topbar.Instance; PaddingBottom = UDim.new(0, 6); PaddingTop = UDim.new(0, 6)})
                Items.Title = Library:Create("TextLabel", {Parent = Items.Topbar.Instance; LayoutOrder = 1; Text = Cfg.Text; TextTruncate = Enum.TextTruncate.AtEnd; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; Size = Pos(0, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                Library:Create("UIFlexItem", {Parent = Items.Title.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Items.ArrowHolder = Library:Create("Frame", {Parent = Items.Topbar.Instance; LayoutOrder = 2; Visible = Cfg.Collapsible; BackgroundTransparency = 1; Size = Offset(13, 15)})
                Items.Arrow = Library:Create("ImageLabel", {Parent = Items.ArrowHolder.Instance; Image = Images.Chevron; ImageColor3 = Preset.Accent; AnchorPoint = Vec(0.5, 0.5); BackgroundTransparency = 1; Position = Pos(0.5, 0, 0.5, 0); Size = Offset(13, 7)}):Themify("Accent", "ImageColor3")

                Items.Content = Library:Create("Frame", {Parent = Items.Section.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = AutomaticSize})

                if Cfg.Fill then
                    Library:Create("UIFlexItem", {Parent = Items.Content.Instance; FlexMode = Enum.UIFlexMode.Fill})
                end

                Items.Inner = Library:Create("Frame", {Parent = Items.Content.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, Cfg.Fill and 1 or 0, 0); AutomaticSize = AutomaticSize})
                Library:Create("UIListLayout", {Parent = Items.Inner.Instance; SortOrder = Enum.SortOrder.LayoutOrder})
                Library:Create("Frame", {Parent = Items.Inner.Instance; LayoutOrder = 1; BackgroundColor3 = Preset.Outline; Size = Pos(1, 0, 0, 1)}):Themify("Outline", "BackgroundColor3")

                if Cfg.Scrolling then
                    Library:Create("Frame", {Parent = Items.Inner.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 9)})
                    Library:Create("Frame", {Parent = Items.Inner.Instance; LayoutOrder = 4; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 9)})
                end

                local ElementsCfg = Items.Inner:CreateElements({LayoutOrder = 3, Fill = Cfg.Fill ~= nil and not Cfg.Scrolling, Scrolling = Cfg.Scrolling, Padding = Cfg.Padding, PaddingTop = Cfg.Scrolling and 0 or 9, PaddingBottom = Cfg.Scrolling and 0 or 8})

                Items.Elements = ElementsCfg.Items.Elements
                Items.ElementsPadding = ElementsCfg.Items.UIPadding

                if Cfg.Scrolling then
                    local UpdateScrollbar = function()
                        local Frame = Items.Elements.Instance
                        local Overflow = Frame.AbsoluteCanvasSize.Y > Frame.AbsoluteWindowSize.Y + 1

                        Frame.ScrollBarThickness = Overflow and 3 or 0
                        Items.ElementsPadding.Instance.PaddingRight = UDim.new(0, Overflow and 9 or 0)
                    end

                    Items.Elements:OnPropertyChange("AbsoluteCanvasSize", UpdateScrollbar)
                    Items.Elements:OnPropertyChange("AbsoluteWindowSize", UpdateScrollbar)
                    UpdateScrollbar()
                end

                Items.Content.Content = Items.Inner.Instance
                Items.CollapsePad = Library:Create("Frame", {Parent = Items.Section.Instance; LayoutOrder = 3; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0)})
            end

            Cfg.SetCollapsed = function(Bool, Immediate)
                Cfg.Collapsed = Bool == true

                Items.Arrow:Apply({Rotation = Cfg.Collapsed and -90 or 0}, Immediate)
                Items.Content:SetExpanded(not Cfg.Collapsed, Immediate)
                Items.CollapsePad:Apply({Size = Pos(1, 0, 0, Cfg.Collapsed and 3 or 0)}, Immediate)
            end

            if Cfg.Collapsible then
                Items.Topbar:OnClick(function()
                    Cfg.SetCollapsed(not Cfg.Collapsed)
                end)

                if Data.Collapsed then
                    Cfg.SetCollapsed(true, true)
                end
            end

            return setmetatable(Cfg, Library)
        end

        Library.AddGroupBox = function(self, Data)
            Data = Data or {}

            local Cfg = {
                Flag = Data.Flag or Data.Text or Data.Title or Data.Name;
                Value = Data.Value;
                Padding = self.Padding;
                Items = {};

                Tab = self.Tab;
                Section = self.Section;
            }

            local Items = Cfg.Items; do
                Items.GroupBox = Library:Create("Frame", {Parent = self.Items.Elements.Instance; Visible = false; BackgroundTransparency = 1; ClipsDescendants = true; Size = Pos(1, 0, 0, 0)})
                Items.Elements = Items.GroupBox:CreateElements({Padding = self.Padding or 8}).Items.Elements

                Items.GroupBox.Content = Items.Elements.Instance
                Items.Object = Items.GroupBox
            end

            local Initialized = false

            Cfg.SetVisible = function(Bool)
                Items.GroupBox:SetExpanded(Bool, not Initialized or Library.LoadingConfig)
                Initialized = true
            end

            Flags[Cfg.Flag]:OnChanged(function(Value)
                Cfg.SetVisible(Value == Cfg.Value)
            end)

            Cfg.SetVisible(Flags[Cfg.Flag]:Get() == Cfg.Value)

            return setmetatable(Cfg, Library)
        end

        Library.AddHorizontalGroup = function(self, Data)
            Data = Data or {}

            local Cfg = {
                Padding = self.Padding;
                Horizontal = true;
                Items = {};

                Tab = self.Tab;
                Section = self.Section;
            }

            local Items = Cfg.Items; do
                Items.Elements = Library:Create("Frame", {Parent = self.Items.Elements.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y}):Spread(Data.Padding or 8)
                Library:Create("UIListLayout", {Parent = Items.Elements.Instance; Padding = UDim.new(0, Data.Padding or 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})

                Items.Object = Items.Elements
            end

            return setmetatable(Cfg, Library)
        end

        Library.AddDivider = function(self, Data)
            local Cfg = {
                Items = {},
            }

            Cfg.Items.Object = Library:Create("Frame", {Parent = self.Items.Elements.Instance; BackgroundColor3 = Preset.Outline; Size = Pos(1, 0, 0, 1)}):Themify("Outline", "BackgroundColor3")

            Cfg.SetVisible = function(Bool)
                Cfg.Items.Object.Instance.Visible = Bool ~= false
            end

            return setmetatable(Cfg, Library)
        end

        Library.AddToggle = function(self, Data)
            Data = Data or {}

            local Cfg = {
                Text = Data.Text or Data.Title or Data.Name or "Toggle",
                Description = Data.Description,
                Flag = Data.Flag or Data.Text or Library:NextFlag(),
                Enabled = Data.Default or false,
                Callback = Data.Callback or function() end,
                Warning = Data.Warning or Data.Risky,
                Danger = Data.Danger,
                Premium = Data.Premium == true,
                Paid = Data.Paid == true,
                Type = "Toggle",

                Items = {},

                Tab = self.Tab,
                Section = self.Section,
            }

            local Items = Cfg.Items; do
                self:CreateRow(Cfg)

                Items.Switch = Items.Right:CreateSwitch({LayoutOrder = 10})
            end

            local Initialized = false

            local ApplyVisual = function(Immediate)
                Cfg.Dimmed = not Cfg.Enabled or Library:IsLocked(Cfg)
                Cfg.UpdateTitle(Immediate)

                Items.Switch.Set(Cfg.Enabled, Immediate)
            end

            Library:RegisterThemeRefresh(function()
                ApplyVisual(true)
            end)

            Cfg.Set = function(Bool)
                Cfg.Enabled = Bool == true

                ApplyVisual(not Initialized or Library.LoadingConfig)
                Initialized = true

                Flags[Cfg.Flag]:Set(Cfg.Enabled)
                FireCallback(Cfg.Callback, Cfg.Enabled, Cfg.Premium)
            end

            Items.Object:OnTap(function()
                if Library:IsLocked(Cfg) then
                    Library:PremiumBlocked(Cfg)

                    return
                end

                Cfg.Set(not Cfg.Enabled)
            end)

            local Toggle = setmetatable(Cfg, Library)
            Toggle:SetupElement(Cfg.Enabled)

            return Toggle
        end

        Library.CreateValueRoller = function(self, Data)
            Data = Data or {}

            local Roller = {Items = {}, Text = "", Width = 0, Version = 0, Focused = false, Height = Data.Height or 20}
            local Items = Roller.Items
            local Bottom = Data.Bottom or 2

            local Escape = function(Text)
                return (string.gsub(string.gsub(string.gsub(Text, "&", "&amp;"), "<", "&lt;"), ">", "&gt;"))
            end

            local Hide = function(Text)
                return Text ~= "" and ('<font transparency="1">' .. Text .. "</font>") or ""
            end

            Items.Holder = Library:Create("Frame", {Parent = self.Instance; LayoutOrder = Data.LayoutOrder or 0; BackgroundTransparency = 1; Size = Pos(0, 0, 0, Roller.Height)})

            local NewLabel = function()
                local Label = Library:Create("TextLabel", {Parent = Items.Holder.Instance; Text = ""; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Right; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); RichText = true}):Themify("Unselected", "TextColor3")

                Label.Padding = Library:Create("UIPadding", {Parent = Label.Instance; PaddingBottom = UDim.new(0, Bottom)})
                Label.Tweens = {}

                return Label
            end

            local Place = function(Label, X, Y)
                Label.Padding.Instance.PaddingTop = UDim.new(0, Y)
                Label.Padding.Instance.PaddingBottom = UDim.new(0, Bottom - Y)
                Label.Padding.Instance.PaddingRight = UDim.new(0, -X)
            end

            local Move = function(Label, X, Y, Info)
                local Tween = Label.Padding:Tween({PaddingTop = UDim.new(0, Y), PaddingBottom = UDim.new(0, Bottom - Y), PaddingRight = UDim.new(0, -X)}, Info)

                table.insert(Label.Tweens, Tween)

                return Tween
            end

            local Fade = function(Label, Transparency, Info)
                table.insert(Label.Tweens, Label:Tween({TextTransparency = Transparency}, Info))
            end

            Items.Static = NewLabel()
            Items.Incoming = NewLabel()
            Items.Outgoing = NewLabel()

            Items.Input = Library:Create("TextBox", {Parent = Items.Holder.Instance; ClearTextOnFocus = false; Text = ""; TextEditable = Data.Editable ~= false; TextTransparency = 1; TextColor3 = Preset.Accent; TextXAlignment = Enum.TextXAlignment.Right; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); ZIndex = 2; RichText = false}):Themify("Accent", "TextColor3")
            Library:Create("UIPadding", {Parent = Items.Input.Instance; PaddingBottom = UDim.new(0, Bottom)})

            local Resizing = false

            local Resize = function(Width, Immediate)
                if Resizing then
                    return
                end

                Width = tonumber(Width)

                if Width == nil or Width ~= Width then
                    return
                end

                Resizing = true
                Roller.Width = math.max(math.ceil(Width), 0)
                Items.Holder:Apply({Size = Pos(0, Roller.Width, 0, Roller.Height)}, Immediate)
                Resizing = false
            end

            Roller.SetFocused = function(Bool)
                Roller.Focused = Bool

                for _, Label in {Items.Static, Items.Incoming, Items.Outgoing} do
                    Label.Instance.Visible = not Bool
                end

                Items.Input.Instance.TextTransparency = Bool and 0 or 1

                if Bool then
                    Resize(Items.Input.Instance.TextBounds.X, true)
                else
                    Items.Input.Instance.Text = Roller.Text
                    Resize(Items.Static.Instance.TextBounds.X, true)
                end
            end

            Items.Input:OnPropertyChange("TextBounds", function()
                if Roller.Focused then
                    Resize(Items.Input.Instance.TextBounds.X, true)
                end
            end)

            Items.Static:OnPropertyChange("TextBounds", function()
                if not Roller.Focused and not Roller.Animating then
                    Resize(Items.Static.Instance.TextBounds.X, true)
                end
            end)

            Roller.Set = function(Text, Direction, Immediate)
                Text = tostring(Text)

                local Old = Roller.Text

                if Text == Old and Roller.Ready then
                    return
                end

                Roller.Ready = true
                Roller.Text = Text
                Roller.Version += 1

                if not Roller.Focused then
                    Items.Input.Instance.Text = Text
                end

                local Version = Roller.Version
                local OldCharacters = Library:SplitText(Old)
                local NewCharacters = Library:SplitText(Text)
                local Common = 0

                while Common < #OldCharacters and Common < #NewCharacters and OldCharacters[Common + 1] == NewCharacters[Common + 1] do
                    Common += 1
                end

                if not Direction then
                    local OldNumber = tonumber((string.gsub(Old, "[^%d%.%-]", "")))
                    local NewNumber = tonumber((string.gsub(Text, "[^%d%.%-]", "")))

                    if OldNumber and NewNumber and OldNumber ~= NewNumber then
                        Direction = NewNumber > OldNumber and 1 or -1
                    else
                        Direction = #NewCharacters >= #OldCharacters and 1 or -1
                    end
                end

                local Prefix = Escape(table.concat(NewCharacters, "", 1, Common))
                local OldRest = Escape(table.concat(OldCharacters, "", Common + 1))
                local NewRest = Escape(table.concat(NewCharacters, "", Common + 1))
                local OldWidth = Items.Static.Instance.TextBounds.X

                for _, Label in {Items.Incoming, Items.Outgoing, Items.Static} do
                    for _, Tween in Label.Tweens do
                        Tween:Cancel()
                    end

                    table.clear(Label.Tweens)
                end

                if Immediate or Old == "" then
                    Roller.Animating = false
                    Items.Incoming.Instance.Text = ""
                    Items.Outgoing.Instance.Text = ""
                    Items.Static.Instance.Text = Escape(Text)
                    Items.Static.Instance.TextTransparency = 0
                    Place(Items.Static, 0, 0)

                    if not Roller.Focused then
                        Resize(Items.Static.Instance.TextBounds.X, true)
                    end

                    return
                end

                Roller.Animating = true

                Items.Static.Instance.Text = Prefix .. Hide(NewRest)

                local NewWidth = Items.Static.Instance.TextBounds.X
                local Shift = math.floor(Items.Static.Instance.TextSize * 0.9) * Direction
                local Offset = math.round(NewWidth - OldWidth)
                local Info = TweenInfo.new(Library.TweeningSpeed * 0.75, Library.EasingStyle, Enum.EasingDirection.Out)

                Items.Outgoing.Instance.Text = Hide(Prefix) .. OldRest
                Items.Outgoing.Instance.TextTransparency = 0
                Place(Items.Outgoing, 0, 0)
                Move(Items.Outgoing, 0, Shift, Info)
                Fade(Items.Outgoing, 1, Info)

                Items.Incoming.Instance.Text = Hide(Prefix) .. NewRest
                Items.Incoming.Instance.TextTransparency = 1
                Place(Items.Incoming, Offset, -Shift)

                local Arrive = Move(Items.Incoming, 0, 0, Info)

                Fade(Items.Incoming, 0, Info)

                Items.Static.Instance.TextTransparency = 0
                Place(Items.Static, Offset, 0)
                Move(Items.Static, 0, 0, Info)

                if not Roller.Focused then
                    Resize(NewWidth)
                end

                Arrive.Completed:Connect(function()
                    if Roller.Version ~= Version then
                        return
                    end

                    Roller.Animating = false
                    Items.Static.Instance.Text = Escape(Text)
                    Items.Incoming.Instance.Text = ""
                    Items.Outgoing.Instance.Text = ""
                end)
            end

            return Roller
        end

        Library.AddSlider = function(self, Data)
            Data = Data or {}

            local Cfg = {
                Text = Data.Text or Data.Title or Data.Name or "Slider",
                Description = Data.Description,
                Suffix = Data.Suffix or "",
                Flag = Data.Flag or Data.Text or Library:NextFlag(),
                Callback = Data.Callback or function() end,
                Warning = Data.Warning or Data.Risky,
                Danger = Data.Danger,
                Premium = Data.Premium == true,
                Paid = Data.Paid == true,
                Compact = Data.Compact or self.Horizontal == true,
                Type = "Slider",

                Strings = Data.Strings or {},
                Min = tonumber(Data.Min) or 0,
                Max = tonumber(Data.Max) or 100,
                Intervals = tonumber(Data.Decimal or Data.Rounding or Data.Interval) or 1,
                Value = tonumber(Data.Default),

                Items = {},

                Tab = self.Tab,
                Section = self.Section,
            }

            Cfg.Dimmed = Library:IsLocked(Cfg)

            if Cfg.Intervals == 0 or Cfg.Intervals ~= Cfg.Intervals then
                Cfg.Intervals = 1
            end

            if Cfg.Max < Cfg.Min then
                Cfg.Max = Cfg.Min
            end

            if Cfg.Value == nil or Cfg.Value ~= Cfg.Value then
                Cfg.Value = Cfg.Min
            end

            Cfg.Value = math.clamp(Cfg.Value, Cfg.Min, Cfg.Max)

            local Decimals = 0
            local Interval = tostring(Cfg.Intervals)
            local Dot = string.find(Interval, ".", 1, true)

            if Dot then
                Decimals = #Interval - Dot
            end

            local Slider = setmetatable(Cfg, Library)

            local Items = Cfg.Items; do
                self:CreateRow(Cfg)

                if Cfg.Compact and Items.Title then
                    Items.Title.Instance.TextWrapped = false
                    Items.Title.Instance.TextTruncate = Enum.TextTruncate.AtEnd
                end

                if Cfg.Description then
                    Items.Row.Instance:FindFirstChildOfClass("UIListLayout").VerticalAlignment = Enum.VerticalAlignment.Top
                end

                Items.Roller = Items.Right:CreateValueRoller({LayoutOrder = 100, Height = Cfg.Description and 15 or 20, Bottom = Cfg.Description and 0 or 2, Editable = not Library:IsLocked(Cfg)})
                Items.Value = Items.Roller.Items.Input

                Items.Outline = Library:Create("TextButton", {Parent = Items.Object.Instance; LayoutOrder = 2; BackgroundColor3 = Preset.OtherBackgrounds; Size = Pos(1, 0, 0, 12)}):Themify("OtherBackgrounds", "BackgroundColor3")
                Items.Outline:Box()
                Library:Create("UIPadding", {Parent = Items.Outline.Instance; PaddingTop = UDim.new(0, 1); PaddingBottom = UDim.new(0, 1); PaddingLeft = UDim.new(0, 1); PaddingRight = UDim.new(0, 1)})
                Items.Fill = Library:Create("Frame", {Parent = Items.Outline.Instance; BackgroundColor3 = Preset.Accent; Size = Pos(0.5, 0, 1, 0)}):Themify("Accent", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.Fill.Instance; CornerRadius = UDim.new(0, 3)})
                Library:Create("UIGradient", {Parent = Items.Fill.Instance; Color = Gradients.Fill})
                Library:Create("UIShadow", {Parent = Items.Fill.Instance; BlurRadius = UDim.new(0, 10); Color = Preset.Accent; Transparency = 0.85}):Themify("Accent", "Color")
                Items.Handle = Library:Create("Frame", {Parent = Items.Fill.Instance; AnchorPoint = Vec(1, 0); BackgroundColor3 = Preset.Unselected; Position = Pos(1, 0, 0, 0); Size = Pos(0, 7, 1, 0)}):Themify("Unselected", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.Handle.Instance; CornerRadius = UDim.new(0, 2)})
                Library:Create("UIShadow", {Parent = Items.Handle.Instance; BlurRadius = UDim.new(0, 5); Transparency = 0.86})
            end

            local Initialized = false
            local ValueFocused = false

            local GetSize = function()
                local Scale = Cfg.Max == Cfg.Min and 1 or (Cfg.Value - Cfg.Min) / (Cfg.Max - Cfg.Min)
                local Inner = math.max(math.floor(Items.Outline.Instance.AbsoluteSize.X) - 2, 0)

                return Pos(0, math.round(Scale * Inner) + math.round(7 * (1 - Scale)), 1, 0)
            end

            local GetDisplayText = function()
                for String, StringValue in Cfg.Strings do
                    if StringValue == Cfg.Value then
                        return String
                    end
                end

                return string.format("%." .. Decimals .. "f", Cfg.Value) .. Cfg.Suffix
            end

            local ApplyValueColor = function()
                Items.Roller.SetFocused(ValueFocused)
            end

            Cfg.Set = function(Value)
                local Number = tonumber(Value)

                if Number == nil or Number ~= Number then
                    Number = Cfg.Value
                end

                if Number == nil or Number ~= Number then
                    Number = Cfg.Min
                end

                Cfg.Value = math.clamp(Library:Round(Number, Cfg.Intervals), Cfg.Min, Cfg.Max)

                if Cfg.Value ~= Cfg.Value then
                    Cfg.Value = Cfg.Min
                end

                if not ValueFocused then
                    Items.Roller.Set(GetDisplayText(), nil, not Initialized or Library.LoadingConfig)
                end

                Items.Fill:Apply({Size = GetSize()}, not Initialized or Library.LoadingConfig)
                Initialized = true

                Flags[Cfg.Flag]:Set(Cfg.Value)
                FireCallback(Cfg.Callback, Cfg.Value, Cfg.Premium)
            end

            Library:Connect(Items.Value.Instance.Focused, function()
                if Library:IsLocked(Cfg) then
                    Items.Value.Instance:ReleaseFocus()
                    Library:PremiumBlocked(Cfg)

                    return
                end

                ValueFocused = true
                ApplyValueColor()
            end)

            Library:Connect(Items.Value.Instance.FocusLost, function()
                if not ValueFocused then
                    return
                end

                local Input = Items.Value.Instance.Text

                ValueFocused = false
                ApplyValueColor()

                if Cfg.Strings[Input] then
                    Input = Cfg.Strings[Input]
                elseif Cfg.Suffix ~= "" and string.sub(Input, -#Cfg.Suffix) == Cfg.Suffix then
                    Input = string.sub(Input, 1, -#Cfg.Suffix - 1)
                end

                Cfg.Set(Input)
            end)

            Items.Outline:OnPropertyChange("AbsoluteSize", function()
                Items.Fill:Apply({Size = GetSize()}, true)
            end)

            local LastFont = Library.LastFontDropdown
            local FontDropdown = Data.FontDropdown or (LastFont and LastFont.Parent == self and LastFont.Count == Library.SetupCount and string.find(string.lower(Cfg.Text), "size", 1, true) and LastFont.Dropdown)

            if FontDropdown then
                FontDropdown.FontSlider = Slider
                Library.LastFontDropdown = nil
            end

            Cfg.Default = Cfg.Value

            Slider:SetupElement(Cfg.Value)

            Items.Outline:OnDrag(function(Input)
                if not ValueFocused and not Library:IsLocked(Cfg) then
                    Slider:UpdateSlider(Input)
                end
            end, function(Dragging, Input)
                if Library:IsLocked(Cfg) then
                    if Dragging then
                        Library:PremiumBlocked(Cfg)
                    end

                    return
                end

                if Dragging then
                    Slider:UpdateSlider(Input)
                end
            end)

            local ObjectDragging = false

            Items.Object:OnDrag(function(Input)
                if ObjectDragging and not ValueFocused and not Library:IsLocked(Cfg) then
                    Slider:UpdateSlider(Input)
                end
            end, function(Dragging, Input)
                if not Dragging then
                    ObjectDragging = false

                    return
                end

                local Position = Vec(Input.Position.X, Input.Position.Y)

                if ValueFocused or Items.Right:IsPointInside(Position) or Items.Outline:IsPointInside(Position) then
                    return
                end

                if Library:IsLocked(Cfg) then
                    Library:PremiumBlocked(Cfg)

                    return
                end

                ObjectDragging = true
                Slider:UpdateSlider(Input)
            end)

            return Slider
        end

        Library.GetGearPanel = function(self)
            local Window = Library.CurrentWindow

            if Window.GearPanel then
                return Window.GearPanel
            end

            local Panel = {Items = {}, Gap = 10}
            local Items = Panel.Items

            Items.Holder = Library:Create("Frame", {Parent = Window.Items.Menu.Instance; Visible = false; AnchorPoint = Vec(1, 0); BackgroundTransparency = 1; Position = Pos(1, 0, 0, 0); Size = Pos(0, 200, 0, 0); ZIndex = 0})

            Panel.Fit = function(Immediate)
                local Gear = Panel.Active

                if not Gear then
                    return
                end

                local MenuHeight = math.floor(Window.Items.Menu.Instance.AbsoluteSize.Y)
                local Natural = math.ceil(Gear.Items.Topbar.Instance.AbsoluteSize.Y) + 1 + 9 + math.ceil(Gear.Items.Elements.Instance.AbsoluteCanvasSize.Y) + 8
                local Scrolling = Natural > MenuHeight
                local Height = Scrolling and MenuHeight or Natural

                Gear.SetScrolling(Scrolling)

                Items.Holder:Apply({Size = Pos(0, Gear.Width, 0, Height), Position = Pos(1, 0, 0, math.floor((MenuHeight - Height) / 2))}, Immediate)
            end

            Window.Items.Menu:OnPropertyChange("AbsoluteSize", function()
                Panel.Fit(true)
            end)

            Panel.Set = function(Gear, Immediate)
                local Old = Panel.Active

                if Old == Gear then
                    return
                end

                Panel.Active = Gear

                if Old then
                    Old.Items.Card.Instance.Visible = false
                    Old.UpdateGear(Immediate)
                end

                if Gear then
                    Gear.Items.Card.Instance.Visible = true
                    Gear.UpdateGear(Immediate)

                    Items.Holder.Instance.Visible = true
                    Panel.Fit(Immediate or Old == nil)
                    Window.Items.Main:Apply({Size = Pos(1, -(Gear.Width + Panel.Gap), 1, 0)}, Immediate)

                    task.spawn(function()
                        Services.RunService.RenderStepped:Wait()

                        if Panel.Active == Gear then
                            Panel.Fit(Old == nil)
                        end
                    end)

                    return
                end

                Window.Items.Main:Apply({Size = Pos(1, 0, 1, 0)}, Immediate)

                local Tween = Window.Items.Main.ApplyTween

                if not Tween then
                    Items.Holder.Instance.Visible = false

                    return
                end

                Tween.Completed:Connect(function()
                    if not Panel.Active then
                        Items.Holder.Instance.Visible = false
                    end
                end)
            end

            Window.GearPanel = Panel

            return Panel
        end

        Library.AddGear = function(self, Data)
            Data = Data or {}

            if not self.Items.Right then
                self = self:AddLabel({Text = Data.Text or Data.Title or Data.Name or "Settings", Description = Data.Description})
            end

            local Owner = self.Owner or self
            local Panel = Library:GetGearPanel()

            local Cfg = {
                Text = Data.Title or Data.Text or Data.Name or Owner.Text or "Settings",
                Width = Data.Width or 200,
                Padding = Data.Padding or 8,
                IsGear = true,
                Hovered = false,

                Items = {},

                Tab = self.Tab,
                Owner = Owner,
            }

            Cfg.Section = Cfg

            local Gear = setmetatable(Cfg, Library)

            local Items = Cfg.Items; do
                Items.GearHolder = Library:Create("Frame", {Parent = self.Items.Right.Instance; LayoutOrder = -2; BackgroundTransparency = 1; Size = Offset(16, 16)})
                Items.Gear = Library:Create("ImageButton", {Parent = Items.GearHolder.Instance; Image = Images.Gear; ImageColor3 = Preset.Unselected; AnchorPoint = Vec(0.5, 0.5); BackgroundTransparency = 1; Position = Pos(0.5, 0, 0.5, 0); Size = Offset(16, 16)}):Themify("Unselected", "ImageColor3"):Themify("TextColor", "ImageColor3"):Themify("Accent", "ImageColor3")

                Items.Card = Library:Create("Frame", {Parent = Panel.Items.Holder.Instance; Visible = false; BackgroundColor3 = Preset.SectionBackground; Size = Pos(1, 0, 1, 0)}):Themify("SectionBackground", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.Card.Instance; CornerRadius = UDim.new(0, 4)})
                Library:Create("UIPadding", {Parent = Items.Card.Instance; PaddingLeft = UDim.new(0, 8); PaddingRight = UDim.new(0, 8)})
                Library:Create("UIListLayout", {Parent = Items.Card.Instance; SortOrder = Enum.SortOrder.LayoutOrder})
                Library:Create("UIShadow", {Parent = Items.Card.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})

                Items.Topbar = Library:Create("Frame", {Parent = Items.Card.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 28); AutomaticSize = Enum.AutomaticSize.Y})
                Library:Create("UIListLayout", {Parent = Items.Topbar.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Library:Create("UIPadding", {Parent = Items.Topbar.Instance; PaddingBottom = UDim.new(0, 6); PaddingTop = UDim.new(0, 7)})
                Items.Title = Library:Create("TextLabel", {Parent = Items.Topbar.Instance; LayoutOrder = 1; Text = Cfg.Text; TextWrapped = true; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; Size = Pos(0, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                Library:Create("UIFlexItem", {Parent = Items.Title.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Items.CloseHolder = Library:Create("Frame", {Parent = Items.Topbar.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Offset(10, 15)})
                Items.Close = Library:Create("ImageButton", {Parent = Items.CloseHolder.Instance; Image = Images.X; ImageColor3 = Preset.Unselected; BackgroundTransparency = 1; Position = Offset(0, 3); Size = Offset(10, 10)}):Themify("Unselected", "ImageColor3"):Themify("TextColor", "ImageColor3")

                Items.Content = Library:Create("Frame", {Parent = Items.Card.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0)})
                Library:Create("UIFlexItem", {Parent = Items.Content.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Items.Inner = Library:Create("Frame", {Parent = Items.Content.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0)})
                Library:Create("UIListLayout", {Parent = Items.Inner.Instance; SortOrder = Enum.SortOrder.LayoutOrder})
                Library:Create("Frame", {Parent = Items.Inner.Instance; LayoutOrder = 1; BackgroundColor3 = Preset.Outline; Size = Pos(1, 0, 0, 1)}):Themify("Outline", "BackgroundColor3")
                Library:Create("Frame", {Parent = Items.Inner.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 9)})
                Items.BottomSpacer = Library:Create("Frame", {Parent = Items.Inner.Instance; LayoutOrder = 4; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 8)})

                local Elements = Items.Inner:CreateElements({LayoutOrder = 3, Scrolling = true, Padding = Cfg.Padding, PaddingTop = 0, PaddingBottom = 0, PaddingRight = 0}).Items

                Items.Elements = Elements.Elements
                Items.ElementsPadding = Elements.UIPadding
                Items.Content.Content = Items.Inner.Instance
            end

            Cfg.SetScrolling = function(Scrolling)
                Items.Elements.Instance.ScrollBarThickness = Scrolling and 3 or 0
                Items.ElementsPadding.Instance.PaddingRight = UDim.new(0, Scrolling and 9 or 0)
                Items.BottomSpacer.Instance.Size = Pos(1, 0, 0, Scrolling and 9 or 8)
            end

            Items.Elements:OnPropertyChange("AbsoluteCanvasSize", function()
                if Panel.Active == Cfg then
                    Panel.Fit()
                end
            end)

            Cfg.SetScrolling(false)

            Cfg.UpdateGear = function(Immediate)
                local Active = Panel.Active == Cfg

                Items.Gear:Apply({ImageColor3 = Active and Preset.Accent or (Cfg.Hovered and Preset.TextColor or Preset.Unselected), Rotation = Active and 90 or 0}, Immediate)
            end

            Cfg.OpenGear = function(Immediate)
                Panel.Set(Cfg, Immediate)
            end

            Cfg.CloseGear = function(Immediate)
                if Panel.Active == Cfg then
                    Panel.Set(nil, Immediate)
                end
            end

            Cfg.ToggleGear = function()
                Panel.Set(Panel.Active ~= Cfg and Cfg or nil)
            end

            Cfg.SetTitle = function(Text)
                Cfg.Text = Text
                Items.Title.Instance.Text = Text
            end

            Cfg.SetWidth = function(Width)
                Cfg.Width = Width

                if Panel.Active == Cfg then
                    Panel.Fit()
                    Library.CurrentWindow.Items.Main:Apply({Size = Pos(1, -(Width + Panel.Gap), 1, 0)})
                end
            end

            Items.Gear:OnHover(function()
                Cfg.Hovered = true
                Cfg.UpdateGear()
            end, function()
                Cfg.Hovered = false
                Cfg.UpdateGear()
            end)

            Items.Gear:OnClick(Cfg.ToggleGear)

            Items.Close:OnHover(function()
                Items.Close:Apply({ImageColor3 = Preset.TextColor})
            end, function()
                Items.Close:Apply({ImageColor3 = Preset.Unselected})
            end)

            Items.Close:OnClick(function()
                Cfg.CloseGear()
            end)

            Library:RegisterThemeRefresh(function()
                Cfg.UpdateGear(true)
            end)

            Cfg.UpdateGear(true)

            return Gear
        end

        Library.AddDropdown = function(self, Data)
            Data = Data or {}

            local Normalize = function(Options)
                local Normalized = {}

                for _, Option in Options or {} do
                    Normalized[#Normalized + 1] = type(Option) == "table" and (Option.Text or Option.Name) or tostring(Option)
                end

                return Normalized
            end

            local Cfg = {
                Text = Data.Text or Data.Title or Data.Name,
                Description = Data.Description,
                Flag = Data.Flag or Data.Text or Library:NextFlag(),
                Options = Normalize(Data.Options or Data.Values),
                Callback = Data.Callback or function() end,
                Multi = Data.Multi or false,
                Search = Data.Search or Data.Searchable or false,
                MaxOptions = Data.MaxOptions or 4,
                Warning = Data.Warning or Data.Risky,
                Danger = Data.Danger,
                Premium = Data.Premium == true,
                Paid = Data.Paid == true,
                Type = "Dropdown",

                Open = false,
                MultiItems = {},
                Items = {},

                Tab = self.Tab,
                Section = self.Section,
            }

            Cfg.Default = Data.Default or (Cfg.Multi and {} or Cfg.Options[1])
            Cfg.Dimmed = Library:IsLocked(Cfg)

            local Dropdown = setmetatable(Cfg, Library)

            local Items = Cfg.Items; do
                self:CreateRow(Cfg, {Height = 20, Bottom = 6})

                Items.Outline = Library:Create("TextButton", {Parent = Items.Object.Instance; LayoutOrder = 2; BackgroundColor3 = Preset.OtherBackgrounds; Size = Pos(1, 0, 0, 28)}):Themify("OtherBackgrounds", "BackgroundColor3")
                Library:Create("UIListLayout", {Parent = Items.Outline.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Library:Create("UIPadding", {Parent = Items.Outline.Instance; PaddingLeft = UDim.new(0, 6); PaddingRight = UDim.new(0, 10)})
                Items.Outline:Box()
                Items.Value = Library:Create("TextLabel", {Parent = Items.Outline.Instance; LayoutOrder = 1; Text = "None"; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; ClipsDescendants = true; Size = Pos(0, 0, 1, 0); RichText = false})
                Library:Create("UIFlexItem", {Parent = Items.Value.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Items.ValuePadding = Library:Create("UIPadding", {Parent = Items.Value.Instance; PaddingBottom = UDim.new(0, 2); PaddingLeft = UDim.new(0, 2)})
                Items.ValueGradient = Library:Create("UIGradient", {Parent = Items.Value.Instance})
                Items.ArrowHolder = Library:Create("Frame", {Parent = Items.Outline.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(0, 7, 1, 0)})
                Items.Arrow = Library:Create("ImageLabel", {Parent = Items.ArrowHolder.Instance; Image = Images.Arrow; ImageColor3 = Preset.Unselected; AnchorPoint = Vec(0.5, 0.5); BackgroundTransparency = 1; Position = Pos(0.5, 0, 0.5, 0); Size = Offset(7, 13)}):Themify("Unselected", "ImageColor3"):Themify("Accent", "ImageColor3")
                Library:Create("UIShadow", {Parent = Items.Arrow.Instance; BlurRadius = UDim.new(0, 5); Transparency = 0.86})
            end

            table.insert(Library.Marquees, {Label = Items.Value.Instance, Padding = Items.ValuePadding.Instance, Gradient = Items.ValueGradient.Instance, Left = 2, Inset = 2, Offset = 0, Overflow = 0, Direction = 1, Hold = 1})

            Cfg.IsSelected = function(Text)
                return table.find(Cfg.MultiItems, Text) ~= nil
            end

            Cfg.Set = function(Value)
                local Selected = {}
                local IsTable = type(Value) == "table"

                for _, Option in Cfg.Options do
                    if Option == Value or (IsTable and table.find(Value, Option)) then
                        table.insert(Selected, Option)
                    end
                end

                if not Cfg.Multi then
                    Selected = {Selected[1]}
                end

                Cfg.MultiItems = Selected
                Items.Value.Instance.Text = #Selected > 0 and table.concat(Selected, ", ") or "None"

                Flags[Cfg.Flag]:Set(Cfg.Multi and Selected or Selected[1])

                local Popup = Library.DropdownPopup

                if Popup and Popup.Open and Popup.Owner == Cfg then
                    Popup.Render(Library.LoadingConfig)
                end

                FireCallback(Cfg.Callback, Flags[Cfg.Flag]:Get(), Cfg.Premium)
            end

            Cfg.Select = function(Text)
                if Library:IsLocked(Cfg) then
                    Library:PremiumBlocked(Cfg)

                    return
                end

                if Cfg.Multi then
                    local New = table.clone(Cfg.MultiItems)
                    local Index = table.find(New, Text)

                    if Index then
                        table.remove(New, Index)
                    else
                        table.insert(New, Text)
                    end

                    Cfg.Set(New)
                else
                    Cfg.Set(Text)
                    Library:GetDropdownPopup().Close()

                    local Slider = rawget(Cfg, "FontSlider")

                    if Slider then
                        Slider.Set(Library.FontSizes[Text] or Slider.Default)
                    end
                end
            end

            Cfg.SetValues = function(Options)
                Cfg.Options = Normalize(Options)
                Cfg.Set(Cfg.Multi and Cfg.MultiItems or Cfg.MultiItems[1])

                local Popup = Library.DropdownPopup

                if Popup and Popup.Open and Popup.Owner == Cfg then
                    Popup.Render()
                end
            end

            Cfg.Add = function(Option)
                local New = table.clone(Cfg.Options)

                table.insert(New, tostring(Option))
                Cfg.SetValues(New)
            end

            Cfg.Remove = function(Option)
                local New = table.clone(Cfg.Options)
                local Index = table.find(New, tostring(Option))

                if Index then
                    table.remove(New, Index)
                    Cfg.SetValues(New)
                end
            end

            Cfg.OnClose = function()
                Cfg.Open = false
                Items.Arrow:Apply({Rotation = 0, ImageColor3 = Preset.Unselected})
            end

            Cfg.Toggle = function()
                local Popup = Library:GetDropdownPopup()

                if Popup.Open and Popup.Owner == Cfg then
                    Popup.Close()

                    return
                end

                if Library:IsLocked(Cfg) then
                    Library:PremiumBlocked(Cfg)

                    return
                end

                Popup.Show(Cfg)

                Cfg.Open = true
                Items.Arrow:Apply({Rotation = 90, ImageColor3 = Preset.Accent})
            end

            Library:RegisterThemeRefresh(function()
                Items.Arrow.Instance.ImageColor3 = Cfg.Open and Preset.Accent or Preset.Unselected
            end)

            local LastToggle = 0

            local GuardedToggle = function()
                if tick() - LastToggle < 0.05 then
                    return
                end

                LastToggle = tick()
                Cfg.Toggle()
            end

            local IsPress = function(Input)
                return Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch
            end

            if Mobile then
                local Pressed

                local BeginPress = function(Input)
                    if not IsPress(Input) then
                        return
                    end

                    local Position = Vec(Input.Position.X, Input.Position.Y)

                    if Items.Right and Items.Right:IsPointInside(Position) then
                        return
                    end

                    Pressed = Position
                end

                Library:Connect(Items.Outline.Instance.InputBegan, BeginPress)
                Library:Connect(Items.Object.Instance.InputBegan, BeginPress)

                Library:Connect(Services.UserInputService.InputEnded, function(Input)
                    if not (Pressed and IsPress(Input)) then
                        return
                    end

                    local Start = Pressed
                    local Position = Vec(Input.Position.X, Input.Position.Y)

                    Pressed = nil

                    if (Position - Start).Magnitude <= 10 and Items.Object:IsPointInside(Position) then
                        GuardedToggle()
                    end
                end)
            else
                Items.Outline:OnClick(GuardedToggle)

                Library:Connect(Items.Object.Instance.InputBegan, function(Input)
                    if not IsPress(Input) then
                        return
                    end

                    if Items.Right and Items.Right:IsPointInside(Vec(Input.Position.X, Input.Position.Y)) then
                        return
                    end

                    GuardedToggle()
                end)
            end

            Dropdown:SetupElement(Cfg.Default)

            if not Cfg.Multi and Library:IsFontList(Cfg.Options) then
                Library.LastFontDropdown = {Dropdown = Dropdown, Parent = self, Count = Library.SetupCount}
            end

            return Dropdown
        end

        do
            local Keywords = {}
            local Builtins = {}
            local Libraries = {}
            local Constants = {["true"] = true, ["false"] = true, ["nil"] = true}
            local Entities = {["<"] = "&lt;", [">"] = "&gt;", ["&"] = "&amp;", ['"'] = "&quot;", ["'"] = "&apos;"}

            for _, Word in {"and", "break", "continue", "do", "else", "elseif", "end", "for", "function", "if", "in", "local", "not", "or", "repeat", "return", "then", "until", "while"} do
                Keywords[Word] = true
            end

            for _, Word in {"game", "workspace", "script", "shared", "_G", "_VERSION", "print", "warn", "error", "assert", "type", "typeof", "tostring", "tonumber", "pairs", "ipairs", "next", "select", "unpack", "rawget", "rawset", "rawequal", "rawlen", "setmetatable", "getmetatable", "pcall", "xpcall", "require", "loadstring", "getfenv", "setfenv", "getgenv", "getrenv", "getsenv", "getgc", "getconnections", "hookfunction", "hookmetamethod", "newcclosure", "checkcaller", "getnamecallmethod", "readfile", "writefile", "appendfile", "isfile", "isfolder", "makefolder", "listfiles", "delfile", "delfolder", "request", "setclipboard", "identifyexecutor", "gethui", "cloneref", "tick", "time", "wait", "delay", "spawn", "elapsedTime"} do
                Builtins[Word] = true
            end

            for _, Word in {"math", "string", "table", "task", "coroutine", "os", "debug", "utf8", "bit32", "buffer", "Enum", "Instance", "Vector2", "Vector3", "Vector2int16", "Vector3int16", "CFrame", "Color3", "ColorSequence", "ColorSequenceKeypoint", "NumberSequence", "NumberSequenceKeypoint", "NumberRange", "UDim", "UDim2", "Rect", "Ray", "Region3", "BrickColor", "TweenInfo", "Random", "DateTime", "Font", "PhysicalProperties", "RaycastParams", "OverlapParams", "Drawing", "crypt", "cache", "http"} do
                Builtins[Word] = true
                Libraries[Word] = true
            end

            local Escape = function(Text)
                return (string.gsub(Text, "[<>&\"']", Entities))
            end

            Library.SyntaxColors = {
                Keyword = Color3.fromRGB(249, 117, 131),
                Operator = Color3.fromRGB(249, 117, 131),
                Number = Color3.fromRGB(121, 184, 255),
                Constant = Color3.fromRGB(121, 184, 255),
                Builtin = Color3.fromRGB(121, 184, 255),
                String = Color3.fromRGB(158, 203, 255),
                Function = Color3.fromRGB(179, 146, 240),
                Self = Color3.fromRGB(179, 146, 240),
                Comment = Color3.fromRGB(106, 115, 125),
            }

            Library.HighlightLua = function(self, Source)
                local Tags = {}
                local Lines = {}
                local Buffer = {}
                local Length = #Source
                local Position = 1
                local Previous, Before

                for Kind, Color in Library.SyntaxColors do
                    Tags[Kind] = '<font color="#' .. Color:ToHex() .. '">'
                end

                local Emit = function(Text, Kind)
                    local Tag = Kind and Tags[Kind]
                    local Start = 1

                    while true do
                        local Break = string.find(Text, "\n", Start, true)
                        local Piece = string.sub(Text, Start, Break and Break - 1 or -1)

                        if Piece ~= "" then
                            Piece = Escape(Piece)
                            Buffer[#Buffer + 1] = Tag and Tag .. Piece .. "</font>" or Piece
                        end

                        if not Break then
                            return
                        end

                        Lines[#Lines + 1] = table.concat(Buffer)
                        table.clear(Buffer)
                        Start = Break + 1
                    end
                end

                while Position <= Length do
                    local Char = string.sub(Source, Position, Position)
                    local Stop = Position
                    local Kind = nil
                    local Significant = true

                    if Char == "-" and string.sub(Source, Position + 1, Position + 1) == "-" then
                        local Level = string.match(Source, "^%[(=*)%[", Position + 2)

                        if Level then
                            local _, Close = string.find(Source, "]" .. Level .. "]", Position + 4 + #Level, true)

                            Stop = Close or Length
                        else
                            Stop = (string.find(Source, "\n", Position, true) or Length + 1) - 1
                        end

                        Kind = "Comment"
                        Significant = false
                    elseif Char == '"' or Char == "'" or Char == "`" then
                        local Pattern = Char == '"' and '[\\\n"]' or Char == "'" and "[\\\n']" or "[\\\n`]"

                        while true do
                            local Next = string.find(Source, Pattern, Stop + 1)

                            if not Next then
                                Stop = Length

                                break
                            end

                            local Found = string.sub(Source, Next, Next)

                            if Found == "\\" then
                                Stop = Next + 1
                            elseif Found == "\n" then
                                Stop = Next - 1

                                break
                            else
                                Stop = Next

                                break
                            end
                        end

                        Kind = "String"
                    elseif Char == "[" and string.find(Source, "^%[=*%[", Position) then
                        local Level = string.match(Source, "^%[(=*)%[", Position)
                        local _, Close = string.find(Source, "]" .. Level .. "]", Position + 2 + #Level, true)

                        Stop = Close or Length
                        Kind = "String"
                    elseif string.find(Char, "%d") or (Char == "." and string.find(Source, "^%.%d", Position)) then
                        local Number = string.match(Source, "^0[xX][%x_]*", Position) or string.match(Source, "^0[bB][01_]*", Position) or string.match(Source, "^[%d_]*%.?[%d_]*[eE][%+%-]?[%d_]+", Position) or string.match(Source, "^[%d_]*%.?[%d_]*", Position)

                        Stop = Position + #Number - 1
                        Kind = "Number"
                    elseif string.find(Char, "[%a_]") then
                        local Word = string.match(Source, "^[%a_][%w_]*", Position)
                        local Call = string.find(Source, "^%s*[%(\"'{`]", Position + #Word) ~= nil

                        Stop = Position + #Word - 1

                        if Previous == "." or Previous == ":" then
                            Kind = (Previous == "." and Libraries[Before] and "Builtin") or (Call and "Function") or nil
                        elseif Keywords[Word] then
                            Kind = "Keyword"
                        elseif Constants[Word] then
                            Kind = "Constant"
                        elseif Word == "self" then
                            Kind = "Self"
                        elseif Builtins[Word] then
                            Kind = "Builtin"
                        elseif Call then
                            Kind = "Function"
                        end

                        Char = Word
                    elseif string.find(Char, "%s") then
                        Stop = (string.find(Source, "%S", Position) or Length + 1) - 1
                        Significant = false
                    elseif string.byte(Char) >= 128 then
                        Stop = (string.find(Source, "[\1-\127]", Position) or Length + 1) - 1
                    else
                        local Operator = string.match(Source, "^%.%.%.", Position) or string.match(Source, "^%.%.=?", Position) or string.match(Source, "^//=?", Position) or string.match(Source, "^[=~<>]=", Position) or string.match(Source, "^[%+%-%*/%%%^]=?", Position) or string.match(Source, "^[#=<>]", Position)

                        if Operator then
                            Stop = Position + #Operator - 1
                            Kind = "Operator"
                            Char = Operator
                        end
                    end

                    Emit(string.sub(Source, Position, Stop), Kind)

                    if Significant then
                        Before = Previous
                        Previous = Kind == "String" and '"' or Kind == "Number" and "0" or Char
                    end

                    Position = Stop + 1
                end

                Lines[#Lines + 1] = table.concat(Buffer)

                return Lines
            end

            Library.AddCodeEditor = function(self, Data)
                Data = Data or {}

                local Cfg = {
                    Text = Data.Text or Data.Title or Data.Name,
                    Description = Data.Description,
                    Callback = Data.Callback or function() end,

                    Source = "",
                    Lines = {""},
                    Starts = {1},
                    Rich = {""},
                    Columns = 0,
                    Line = 1,
                    Column = 0,
                    Focused = false,

                    Rects = {},
                    Items = {},

                    Tab = self.Tab,
                    Section = self.Section,
                }

                local Editor = setmetatable(Cfg, Library)
                local CodeFont = isfile(Library.Directory .. "/Fonts/" .. Library.Fonts.Consolas.Id) and Library:GetFont("Consolas") or Font.fromEnum(Enum.Font.Code)
                local MetricsCache = {}

                local GetMetrics = function(Size)
                    if not MetricsCache[Size] then
                        local Params = Instance.new("GetTextBoundsParams")

                        Params.Text = string.rep("0", 100)
                        Params.Font = CodeFont
                        Params.Size = Size
                        Params.Width = 100000

                        local Ok, Bounds = pcall(Services.TextService.GetTextBoundsAsync, Services.TextService, Params)

                        MetricsCache[Size] = {Ok and Bounds.X / 100 or Size * 0.55, math.round(Size * 1.35)}
                    end

                    return unpack(MetricsCache[Size])
                end

                local TextSize, Inset, Gap = Library.CodeTextSize or 14, 6, 12
                local CharWidth, LineStep = GetMetrics(TextSize)
                local Dirty, Changed, Following = true, true, false
                local Moved = os.clock()

                local Items = Cfg.Items; do
                    self:CreateRow(Cfg, {Height = 20, Bottom = 6})

                    Items.Object.Instance.AutomaticSize = Enum.AutomaticSize.None
                    Library:Create("UIFlexItem", {Parent = Items.Object.Instance; FlexMode = Enum.UIFlexMode.Fill})

                    Items.Editor = Library:Create("Frame", {Parent = Items.Object.Instance; LayoutOrder = 2; BackgroundColor3 = Preset.Background; Size = Pos(1, 0, 0, 0)}):Themify("Background", "BackgroundColor3")
                    Library:Create("UIFlexItem", {Parent = Items.Editor.Instance; FlexMode = Enum.UIFlexMode.Fill})
                    Library:Create("UICorner", {Parent = Items.Editor.Instance; CornerRadius = UDim.new(0, 4)})
                    Items.Stroke = Library:Create("UIStroke", {Parent = Items.Editor.Instance; ApplyStrokeMode = Enum.ApplyStrokeMode.Border; BorderOffset = UDim.new(0, -1); Color = Preset.Outline; Transparency = 0.75}):Themify("Outline", "Color"):Themify("Accent", "Color")
                    Library:Create("UIShadow", {Parent = Items.Editor.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.82})

                    Items.Viewport = Library:Create("Frame", {Parent = Items.Editor.Instance; BackgroundTransparency = 1; ClipsDescendants = true; Position = Offset(0, Inset); Size = Pos(1, -Inset, 1, -Inset * 2)})
                    Items.Band = Library:Create("Frame", {Parent = Items.Viewport.Instance; Visible = false; BackgroundColor3 = Preset.TextColor; BackgroundTransparency = 0.97; Size = Pos(1, 0, 0, LineStep)}):Themify("TextColor", "BackgroundColor3")
                    Items.Gutter = Library:Create("Frame", {Parent = Items.Viewport.Instance; BackgroundTransparency = 1; ClipsDescendants = true; Size = Pos(0, 0, 1, 0); ZIndex = 2})
                    Items.Numbers = Library:Create("TextLabel", {Parent = Items.Gutter.Instance; FontFace = CodeFont; TextSize = TextSize; LineHeight = LineStep / TextSize; TextColor3 = Preset.Inactive; TextXAlignment = Enum.TextXAlignment.Right; TextYAlignment = Enum.TextYAlignment.Top; BackgroundTransparency = 1; Size = Pos(1, -Gap, 0, 0)}):Themify("Inactive", "TextColor3")
                    Items.Scroller = Library:Create("ScrollingFrame", {Parent = Items.Viewport.Instance; Active = true; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); CanvasSize = Pos(0, 0, 0, 0); ScrollBarThickness = 3; ScrollingDirection = Enum.ScrollingDirection.XY; ElasticBehavior = Enum.ElasticBehavior.Never; VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar; HorizontalScrollBarInset = Enum.ScrollBarInset.ScrollBar; TopImage = Images.Scroll; MidImage = Images.Scroll; BottomImage = Images.Scroll; ZIndex = 2})
                    Items.Selection = Library:Create("Frame", {Parent = Items.Scroller.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0)})
                    Items.Code = Library:Create("TextLabel", {Parent = Items.Scroller.Instance; Localize = false; FontFace = CodeFont; TextSize = TextSize; LineHeight = LineStep / TextSize; TextXAlignment = Enum.TextXAlignment.Left; TextYAlignment = Enum.TextYAlignment.Top; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); ZIndex = 2})
                    Items.Caret = Library:Create("Frame", {Parent = Items.Scroller.Instance; Visible = false; BackgroundColor3 = Preset.Accent; Size = Offset(1, LineStep - 2); ZIndex = 3}):Themify("Accent", "BackgroundColor3")
                    Items.Input = Library:Create("TextBox", {Parent = Items.Scroller.Instance; FontFace = CodeFont; TextSize = TextSize; LineHeight = LineStep / TextSize; MultiLine = true; ClearTextOnFocus = false; RichText = false; Text = ""; TextTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; TextYAlignment = Enum.TextYAlignment.Top; BackgroundTransparency = 1; ZIndex = 4})
                    Library:Create("UIPadding", {Parent = Items.Input.Instance; PaddingTop = UDim.new(0, 2)})
                end

                for _, Object in {Items.Numbers, Items.Code, Items.Input} do
                    Library.FontExempt[Object.Instance] = true
                    Object.Instance.TextSize = TextSize
                end

                local Input = Items.Input.Instance
                local Scroller = Items.Scroller.Instance

                local Split = function()
                    local Source = Cfg.Source
                    local Lines, Starts = {}, {}
                    local Columns = 0
                    local Start = 1

                    while true do
                        local Break = string.find(Source, "\n", Start, true)
                        local Line = string.sub(Source, Start, Break and Break - 1 or -1)

                        Lines[#Lines + 1] = Line
                        Starts[#Starts + 1] = Start
                        Columns = math.max(Columns, #Line + select(2, string.gsub(Line, "\t", "")) * 3)

                        if not Break then
                            break
                        end

                        Start = Break + 1
                    end

                    Cfg.Lines, Cfg.Starts, Cfg.Columns = Lines, Starts, Columns

                    if #Source > 150000 then
                        local Plain = table.create(#Lines)

                        for Index, Line in Lines do
                            Plain[Index] = Escape(Line)
                        end

                        Cfg.Rich = Plain
                    else
                        Cfg.Rich = Library:HighlightLua(Source)
                    end
                end

                local Measure = function(Text)
                    return (utf8.len(Text) or #Text) + select(2, string.gsub(Text, "\t", "")) * 3
                end

                local Locate = function(Position)
                    local Starts = Cfg.Starts
                    local Low, High = 1, #Starts

                    while Low < High do
                        local Middle = math.floor((Low + High + 1) / 2)

                        if Starts[Middle] <= Position then
                            Low = Middle
                        else
                            High = Middle - 1
                        end
                    end

                    return Low, Measure(string.sub(Cfg.Source, Starts[Low], Position - 1))
                end

                local Resize = function()
                    local Digits = math.max(#tostring(#Cfg.Lines), 2)
                    local Width = math.ceil(10 + Digits * CharWidth + Gap)

                    if Cfg.GutterWidth ~= Width then
                        Cfg.GutterWidth = Width
                        Items.Gutter.Instance.Size = Pos(0, Width, 1, 0)
                        Scroller.Position = Offset(Width, 0)
                        Scroller.Size = Pos(1, -Width, 1, 0)
                    end

                    local Window = Scroller.AbsoluteWindowSize
                    local Canvas = Offset(math.max(math.floor(Window.X), math.ceil((Cfg.Columns + 1) * CharWidth + Inset)), math.max(math.floor(Window.Y), #Cfg.Lines * LineStep))

                    Scroller.CanvasSize = Canvas
                    Input.Size = Canvas
                end

                local Follow = function()
                    local Window = Scroller.AbsoluteWindowSize
                    local Canvas = Scroller.CanvasPosition
                    local X, Y = Cfg.Column * CharWidth, (Cfg.Line - 1) * LineStep
                    local NewX, NewY = Canvas.X, Canvas.Y

                    if Y < NewY then
                        NewY = Y
                    elseif Y + LineStep > NewY + Window.Y then
                        NewY = Y + LineStep - Window.Y
                    end

                    if X < NewX then
                        NewX = math.max(X - CharWidth * 4, 0)
                    elseif X + CharWidth > NewX + Window.X then
                        NewX = X + CharWidth * 4 - Window.X
                    end

                    NewX = math.clamp(NewX, 0, math.max(Scroller.AbsoluteCanvasSize.X - Window.X, 0))
                    NewY = math.clamp(NewY, 0, math.max(Scroller.AbsoluteCanvasSize.Y - Window.Y, 0))

                    if NewX ~= Canvas.X or NewY ~= Canvas.Y then
                        Scroller.CanvasPosition = Vec(NewX, NewY)
                    end
                end

                local Render = function()
                    local Count = #Cfg.Lines
                    local Top = Scroller.CanvasPosition.Y
                    local First = math.clamp(math.floor(Top / LineStep) - 4, 0, Count - 1)
                    local Last = math.clamp(math.floor((Top + Scroller.AbsoluteWindowSize.Y) / LineStep) + 4, 0, Count - 1)
                    local Active = Cfg.Focused and Input.CursorPosition > 0
                    local Tag = '<font color="#' .. Preset.Unselected:ToHex() .. '">'
                    local Numbers = table.create(Last - First + 1)

                    for Line = First + 1, Last + 1 do
                        Numbers[#Numbers + 1] = (Active and Line == Cfg.Line) and Tag .. Line .. "</font>" or tostring(Line)
                    end

                    Items.Code.Instance.Position = Offset(0, 2 + First * LineStep)
                    Items.Code.Instance.Size = Pos(1, 0, 0, (Last - First + 1) * LineStep)
                    Items.Code.Instance.Text = table.concat(Cfg.Rich, "\n", First + 1, Last + 1)

                    Items.Numbers.Instance.Position = Offset(0, 2 + First * LineStep - Top)
                    Items.Numbers.Instance.Size = Pos(1, -Gap, 0, (Last - First + 1) * LineStep)
                    Items.Numbers.Instance.Text = table.concat(Numbers, "\n")

                    Items.Band.Instance.Visible = Active
                    Items.Band.Instance.Position = Offset(0, (Cfg.Line - 1) * LineStep - Top)
                    Items.Caret.Instance.Position = Offset(Cfg.Column * CharWidth, (Cfg.Line - 1) * LineStep + 1)

                    local Used = 0
                    local Anchor = Input.SelectionStart

                    if Active and Anchor > 0 and Anchor ~= Input.CursorPosition then
                        local StartLine, StartColumn = Locate(math.min(Anchor, Input.CursorPosition))
                        local EndLine, EndColumn = Locate(math.max(Anchor, Input.CursorPosition))

                        for Line = math.max(StartLine, First + 1), math.min(EndLine, Last + 1) do
                            local From = Line == StartLine and StartColumn or 0
                            local To = Line == EndLine and EndColumn or Measure(Cfg.Lines[Line]) + 1

                            if To > From then
                                Used += 1

                                local Rect = Cfg.Rects[Used]

                                if not Rect then
                                    Rect = Library:Create("Frame", {Parent = Items.Selection.Instance; BackgroundColor3 = Preset.Accent; BackgroundTransparency = 0.7}):Themify("Accent", "BackgroundColor3")
                                    Cfg.Rects[Used] = Rect
                                end

                                Rect.Instance.Visible = true
                                Rect.Instance.Position = Offset(From * CharWidth, (Line - 1) * LineStep)
                                Rect.Instance.Size = Offset((To - From) * CharWidth, LineStep)
                            end
                        end
                    end

                    for Index = Used + 1, #Cfg.Rects do
                        Cfg.Rects[Index].Instance.Visible = false
                    end
                end

                Library:Connect(Input:GetPropertyChangedSignal("Text"), function()
                    local Text = Input.Text

                    if string.find(Text, "\r", 1, true) then
                        local Cursor = Input.CursorPosition
                        local Removed = Cursor > 0 and select(2, string.gsub(string.sub(Text, 1, Cursor - 1), "\r\n", "")) or 0

                        Input.Text = string.gsub(string.gsub(Text, "\r\n", "\n"), "\r", "\n")

                        if Cursor > 0 then
                            Input.CursorPosition = Cursor - Removed
                        end

                        return
                    end

                    Cfg.Source = Text
                    Dirty = true
                    Following = Cfg.Focused
                end)

                Library:Connect(Input:GetPropertyChangedSignal("CursorPosition"), function()
                    Changed = true
                    Following = Cfg.Focused
                    Moved = os.clock()
                end)

                Library:Connect(Input:GetPropertyChangedSignal("SelectionStart"), function()
                    Changed = true
                end)

                Library:Connect(Input.Focused, function()
                    Cfg.Focused = true
                    Changed = true
                    Moved = os.clock()
                    Items.Stroke:Apply({Color = Preset.Accent, Transparency = 0.5})
                end)

                Library:Connect(Input.FocusLost, function()
                    Cfg.Focused = false
                    Changed = true
                    Items.Stroke:Apply({Color = Preset.Outline, Transparency = 0.75})
                    FireCallback(Cfg.Callback, Cfg.Source)
                end)

                Library:Connect(Services.UserInputService.InputBegan, function(InputObject)
                    if InputObject.KeyCode ~= Enum.KeyCode.Tab or not Input:IsFocused() then
                        return
                    end

                    local Text = Input.Text
                    local Cursor = Input.CursorPosition
                    local Anchor = Input.SelectionStart
                    local From, To = Cursor, Cursor

                    if Anchor > 0 and Anchor ~= Cursor then
                        From, To = math.min(Anchor, Cursor), math.max(Anchor, Cursor)
                    end

                    task.defer(function()
                        if not Input:IsFocused() then
                            Input:CaptureFocus()
                        end

                        Input.Text = string.sub(Text, 1, From - 1) .. "    " .. string.sub(Text, To)
                        Input.SelectionStart = -1
                        Input.CursorPosition = From + 4
                    end)
                end)

                Items.Scroller:OnPropertyChange("CanvasPosition", Render)

                Items.Scroller:OnPropertyChange("AbsoluteWindowSize", function()
                    Resize()
                    Changed = true
                end)

                local ApplyZoom = function(Size)
                    local NewWidth, NewStep = GetMetrics(Size)
                    local Canvas = Scroller.CanvasPosition
                    local Column, Line = Canvas.X / CharWidth, Canvas.Y / LineStep

                    TextSize, CharWidth, LineStep = Size, NewWidth, NewStep
                    Library.CodeTextSize = Size

                    for _, Object in {Items.Numbers, Items.Code, Items.Input} do
                        Object.Instance.TextSize = TextSize
                        Object.Instance.LineHeight = LineStep / TextSize
                    end

                    Items.Band.Instance.Size = Pos(1, 0, 0, LineStep)
                    Items.Caret.Instance.Size = Offset(1, LineStep - 2)
                    Cfg.GutterWidth = nil

                    Resize()
                    Scroller.CanvasPosition = Vec(Column * CharWidth, Line * LineStep)
                    Changed = true
                end

                local ZoomTarget
                local Zooming = false

                local Zoom = function(Delta)
                    ZoomTarget = math.clamp((ZoomTarget or TextSize) + Delta, 8, 32)

                    if Zooming then
                        return
                    end

                    Zooming = true

                    while ZoomTarget ~= TextSize do
                        ApplyZoom(ZoomTarget)
                    end

                    Zooming = false
                end

                local CtrlHeld = function()
                    local UserInputService = Services.UserInputService

                    return UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
                end

                local IsCtrl = function(InputObject)
                    return InputObject.KeyCode == Enum.KeyCode.LeftControl or InputObject.KeyCode == Enum.KeyCode.RightControl
                end

                Library:Connect(Services.UserInputService.InputBegan, function(InputObject)
                    if not Mobile and IsCtrl(InputObject) then
                        Scroller.ScrollingEnabled = false
                    end
                end)

                Library:Connect(Services.UserInputService.InputEnded, function(InputObject)
                    if IsCtrl(InputObject) and not CtrlHeld() then
                        Scroller.ScrollingEnabled = true
                    end
                end)

                local BottomZone = 30
                local FrameY, LockY, LockUntil = 0, 0, 0

                local InBottomZone = function(Mouse)
                    local Position, Size = Scroller.AbsolutePosition, Scroller.AbsoluteSize
                    local Bottom = Items.Editor.Instance.AbsolutePosition.Y + Items.Editor.Instance.AbsoluteSize.Y

                    return Scroller.AbsoluteCanvasSize.X > Scroller.AbsoluteWindowSize.X + 1
                        and Mouse.X >= Position.X and Mouse.X <= Position.X + Size.X - 12
                        and Mouse.Y >= Position.Y + Size.Y - BottomZone and Mouse.Y <= Bottom
                end

                Items.Scroller:OnPropertyChange("CanvasPosition", function()
                    local Canvas = Scroller.CanvasPosition

                    if os.clock() < LockUntil and Canvas.Y ~= LockY then
                        Scroller.CanvasPosition = Vec(Canvas.X, LockY)
                    end
                end)

                Library:Connect(Services.RunService.RenderStepped, function()
                    if os.clock() >= LockUntil then
                        FrameY = Scroller.CanvasPosition.Y
                    end
                end)

                Library:Connect(Services.UserInputService.InputChanged, function(InputObject)
                    if Mobile or InputObject.UserInputType ~= Enum.UserInputType.MouseWheel then
                        return
                    end

                    local Window = Library.CurrentWindow
                    local Page = Cfg.Tab

                    if not (Window and Window.Open and Page and Page.Items.Page.Instance.Visible and Page.ParentTab.Items.TabPage.Instance.Visible) then
                        return
                    end

                    local Mouse = Services.UserInputService:GetMouseLocation()
                    local Position, Size = Items.Editor.Instance.AbsolutePosition, Items.Editor.Instance.AbsoluteSize

                    if Mouse.X < Position.X or Mouse.Y < Position.Y or Mouse.X > Position.X + Size.X or Mouse.Y > Position.Y + Size.Y then
                        return
                    end

                    if CtrlHeld() then
                        Zoom(InputObject.Position.Z > 0 and 1 or -1)

                        return
                    end

                    if not InBottomZone(Mouse) then
                        return
                    end

                    local MaxX = math.max(Scroller.AbsoluteCanvasSize.X - Scroller.AbsoluteWindowSize.X, 0)
                    local Step = math.round(CharWidth * 8)

                    LockY, LockUntil = FrameY, os.clock() + 0.05
                    Scroller.CanvasPosition = Vec(math.clamp(Scroller.CanvasPosition.X - InputObject.Position.Z * Step, 0, MaxX), LockY)
                end)

                Library:RegisterThemeRefresh(function()
                    Dirty = true
                end)

                Library:Connect(Services.RunService.RenderStepped, function()
                    if Dirty then
                        Dirty = false
                        Changed = true
                        Split()
                        Resize()
                    end

                    if Changed then
                        Changed = false

                        if Cfg.Focused and Input.CursorPosition > 0 then
                            Cfg.Line, Cfg.Column = Locate(Input.CursorPosition)

                            if Following then
                                Following = false
                                Follow()
                            end
                        end

                        Render()
                    end

                    Items.Caret.Instance.Visible = Cfg.Focused and Input.CursorPosition > 0 and (os.clock() - Moved) % 1 < 0.55
                end)

                Cfg.Get = function()
                    return Input.Text
                end

                Cfg.Set = function(Text)
                    Input.Text = string.gsub(tostring(Text or ""), "\r\n?", "\n")
                    Scroller.CanvasPosition = Vec(0, 0)
                end

                Cfg.Focus = function()
                    Input:CaptureFocus()
                end

                Cfg.Set(Data.Default or Data.Source or "")

                return Editor
            end
        end

        Library.AddList = function(self, Data)
            Data = Data or {}

            local Cfg = {
                Text = Data.Text or Data.Title or Data.Name,
                Description = Data.Description,
                Flag = Data.Flag or Library:NextFlag(),
                Options = {},
                Callback = Data.Callback or function() end,
                Multi = Data.Multi or false,
                Deselect = Data.Deselect or false,
                MaxOptions = Data.MaxOptions or 6,
                Fill = Data.Fill == true,
                Warning = Data.Warning or Data.Risky,
                Danger = Data.Danger,
                Premium = Data.Premium == true,
                Paid = Data.Paid == true,
                Status = Data.Status,

                Rows = {},
                MultiItems = {},
                Items = {},

                Tab = self.Tab,
                Section = self.Section,
            }

            Cfg.Dimmed = Library:IsLocked(Cfg)

            local List = setmetatable(Cfg, Library)

            local Items = Cfg.Items; do
                self:CreateRow(Cfg, {Height = 20, Bottom = 6})

                Items.List = Library:Create("Frame", {Parent = Items.Object.Instance; LayoutOrder = 2; BackgroundColor3 = Preset.Background; Size = Pos(1, 0, 0, 0); AutomaticSize = Cfg.Fill and Enum.AutomaticSize.None or Enum.AutomaticSize.Y}):Themify("Background", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.List.Instance; CornerRadius = UDim.new(0, 4)})
                Library:Create("UIStroke", {Parent = Items.List.Instance; ApplyStrokeMode = Enum.ApplyStrokeMode.Border; BorderOffset = UDim.new(0, -1); Color = Preset.Outline; Transparency = 0.75}):Themify("Outline", "Color")
                Library:Create("UIShadow", {Parent = Items.List.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.82})
                Library:Create("UIPadding", {Parent = Items.List.Instance; PaddingTop = UDim.new(0, 6); PaddingBottom = UDim.new(0, 6); PaddingLeft = UDim.new(0, 6); PaddingRight = UDim.new(0, 6)})
                Items.OptionsHolder = Library:Create("ScrollingFrame", {Parent = Items.List.Instance; Active = true; BackgroundTransparency = 1; Size = Pos(1, 0, Cfg.Fill and 1 or 0, 0); AutomaticCanvasSize = Enum.AutomaticSize.Y; CanvasSize = Pos(0, 0, 0, 0); ScrollBarThickness = 3; ScrollingDirection = Enum.ScrollingDirection.Y; ElasticBehavior = Enum.ElasticBehavior.Never; TopImage = Images.Scroll; MidImage = Images.Scroll; BottomImage = Images.Scroll})
                Library:Create("UIListLayout", {Parent = Items.OptionsHolder.Instance; Padding = UDim.new(0, 2); SortOrder = Enum.SortOrder.LayoutOrder})
                Items.OptionsPadding = Library:Create("UIPadding", {Parent = Items.OptionsHolder.Instance; PaddingRight = UDim.new(0, 9)})

                if Cfg.Fill then
                    Items.Object.Instance.AutomaticSize = Enum.AutomaticSize.None
                    Library:Create("UIFlexItem", {Parent = Items.Object.Instance; FlexMode = Enum.UIFlexMode.Fill})
                    Library:Create("UIFlexItem", {Parent = Items.List.Instance; FlexMode = Enum.UIFlexMode.Fill})
                end
            end

            local Resize = function()
                local Count = #Cfg.Options

                if not Cfg.Fill then
                    local Shown = math.min(Count, Cfg.MaxOptions)

                    Items.OptionsHolder.Instance.Size = Pos(1, 0, 0, Shown > 0 and Shown * 30 + (Shown - 1) * 2 or 0)
                end

                task.defer(function()
                    local Scrolling = Items.OptionsHolder.Instance.AbsoluteCanvasSize.Y > Items.OptionsHolder.Instance.AbsoluteWindowSize.Y + 1

                    Items.OptionsHolder.Instance.ScrollBarThickness = Scrolling and 3 or 0
                    Items.OptionsPadding.Instance.PaddingRight = UDim.new(0, Scrolling and 9 or 0)
                end)
            end

            Items.OptionsHolder:OnPropertyChange("AbsoluteSize", Resize)

            Cfg.IsSelected = function(Text)
                return table.find(Cfg.MultiItems, Text) ~= nil
            end

            Cfg.Set = function(Value)
                local Selected = {}
                local IsTable = type(Value) == "table"

                for _, Option in Cfg.Options do
                    if Option == Value or (IsTable and table.find(Value, Option)) then
                        table.insert(Selected, Option)
                    end
                end

                if not Cfg.Multi then
                    Selected = {Selected[1]}
                end

                Cfg.MultiItems = Selected

                for _, Row in Cfg.Rows do
                    if Row.Text then
                        Row.SetSelected(Cfg.IsSelected(Row.Text), Library.LoadingConfig)
                    end
                end

                Flags[Cfg.Flag]:Set(Cfg.Multi and Selected or Selected[1])
                FireCallback(Cfg.Callback, Flags[Cfg.Flag]:Get(), Cfg.Premium)
            end

            Cfg.Select = function(Text)
                if Library:IsLocked(Cfg) then
                    Library:PremiumBlocked(Cfg)

                    return
                end

                if Cfg.Multi then
                    local New = table.clone(Cfg.MultiItems)
                    local Index = table.find(New, Text)

                    if Index then
                        table.remove(New, Index)
                    else
                        table.insert(New, Text)
                    end

                    Cfg.Set(New)
                elseif Cfg.Deselect and Cfg.IsSelected(Text) then
                    Cfg.Set(nil)
                else
                    Cfg.Set(Text)
                end
            end

            Cfg.SetValues = function(Options)
                local Normalized = {}

                for _, Option in Options or {} do
                    Normalized[#Normalized + 1] = tostring(Option)
                end

                Cfg.Options = Normalized

                for Index, Text in Normalized do
                    local Row = Cfg.Rows[Index]

                    if not Row then
                        Row = Items.OptionsHolder:CreateOption({Height = 30})
                        Row.Callback = Cfg.Select
                        Cfg.Rows[Index] = Row
                    end

                    Row.Items.Option.Instance.LayoutOrder = Index
                    Row.Items.Option.Instance.Visible = true
                    Row.SetText(Text)
                    Row.SetSelected(Cfg.IsSelected(Text), true)
                end

                for Index = #Normalized + 1, #Cfg.Rows do
                    Cfg.Rows[Index].Items.Option.Instance.Visible = false
                    Cfg.Rows[Index].Text = nil
                    Cfg.Rows[Index].SetStatus(nil)
                end

                Resize()
                Cfg.RefreshStatus()
                Cfg.Set(Cfg.Multi and Cfg.MultiItems or Cfg.MultiItems[1])
            end

            Cfg.RefreshStatus = function()
                if not Cfg.Status then
                    return
                end

                for _, Row in Cfg.Rows do
                    if Row.Text then
                        Row.SetStatus(Cfg.Status(Row.Text))
                    end
                end
            end

            List.SetValues(Data.Options or Data.Values or {})
            List:SetupElement(Data.Default or (Cfg.Multi and {} or nil))

            return List
        end

        Library.AddLabel = function(self, Data)
            Data = Data or {}

            local Cfg = {
                Text = Data.Text or Data.Title or Data.Name or "Label",
                Description = Data.Description,
                Warning = Data.Warning or Data.Risky,
                Danger = Data.Danger,
                Items = {},

                Tab = self.Tab,
                Section = self.Section,
            }

            local Items = Cfg.Items

            self:CreateRow(Cfg, {Wrap = true})

            if Data.Seperator or Data.Separator then
                Cfg.Seperator = self:AddDivider()
            end

            Cfg.SetText = function(Text)
                Cfg.Text = tostring(Text)
                Items.Title.Instance.Text = Cfg.Text
            end

            Cfg.SetDescription = function(Text)
                if Items.Description then
                    Items.Description.Instance.Text = tostring(Text)
                end
            end

            Cfg.SetVisible = function(Bool)
                Items.Object.Instance.Visible = Bool ~= false

                if Cfg.Seperator then
                    Cfg.Seperator.SetVisible(Bool)
                end
            end

            local Label = setmetatable(Cfg, Library)
            Label:SetupElement()

            return Label
        end

        Library.AddKeyPicker = function(self, Data)
            Data = Data or {}

            local Cfg = {
                Text = Data.Text or Data.Name or Data.Title or (self.Owner or self).Text or "Keybind",
                Flag = Data.Flag or Library:NextFlag(),
                Callback = Data.Callback or function() end,
                Premium = Data.Premium == true,
                Paid = Data.Paid == true,
                Type = "Keybind",

                Key = Data.Key or Data.Default or "None",
                KeyName = "None",
                Mode = Data.Mode or "Toggle",
                Active = Data.Active or false,
                ShowInList = Data.ShowInList ~= false,
                TapModifiers = Data.TapModifiers or Data.Flag == "Menu Bind",

                Items = {},

                Tab = self.Tab,
                Section = self.Section,
            }

            local Keypicker = setmetatable(Cfg, Library)
            local KeybindListElement = Cfg.Flag ~= "Menu Bind" and Library:AddHotKey(Cfg)

            local Items = Cfg.Items; do
                if not self.Items.Right then
                    self = self:AddLabel({Text = Cfg.Text, Description = Data.Description, Warning = Data.Warning, Danger = Data.Danger})
                end

                Cfg.Owner = self.Owner or self

                Items.Object = self.Items.Object
                Items.Right = self.Items.Right

                Items.Key = Library:Create("TextButton", {Parent = Items.Right.Instance; LayoutOrder = -1; BackgroundColor3 = Preset.OtherBackgrounds; AutomaticSize = Enum.AutomaticSize.X; Size = Pos(0, 0, 0, 18)}):Themify("OtherBackgrounds", "BackgroundColor3")
                Library:Create("UIPadding", {Parent = Items.Key.Instance; PaddingBottom = UDim.new(0, 3); PaddingLeft = UDim.new(0, 6); PaddingRight = UDim.new(0, 6)})
                Library:Create("UIListLayout", {Parent = Items.Key.Instance; FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Items.Key:Box()
                Items.Open = Library:Create("TextLabel", {Parent = Items.Key.Instance; LayoutOrder = 1; Text = "["; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.X; Size = Pos(0, 0, 1, 0); RichText = false}):Themify("Accent", "TextColor3")
                Library:Create("UIPadding", {Parent = Items.Open.Instance; PaddingBottom = UDim.new(0, 1); PaddingTop = UDim.new(0, -1)})
                Items.Value = Library:Create("TextLabel", {Parent = Items.Key.Instance; LayoutOrder = 2; Text = "None"; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.X; Size = Pos(0, 0, 1, 0); RichText = false}):Themify("Accent", "TextColor3")
                Items.Close = Library:Create("TextLabel", {Parent = Items.Key.Instance; LayoutOrder = 3; Text = "]"; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.X; Size = Pos(0, 0, 1, 0); RichText = false}):Themify("Accent", "TextColor3")
                Library:Create("UIPadding", {Parent = Items.Close.Instance; PaddingBottom = UDim.new(0, 1); PaddingTop = UDim.new(0, -1)})
            end

            Cfg.UpdateVisual = function(Immediate)
                local function ApplyVisual()
                    Items.Value.Instance.Text = Cfg.Listening and "..." or Cfg.KeyName

                    for _, Label in {Items.Open, Items.Value, Items.Close} do
                        Label:Apply({TextColor3 = Cfg.Listening and Preset.Accent or Preset.TextColor}, Immediate)
                    end

                    if KeybindListElement then
                        KeybindListElement.Update()
                    end
                end

                local Ok, Err = pcall(ApplyVisual)

                if Ok then
                    return
                end

                if string.find(tostring(Err), "lacking capability", 1, true) == nil then
                    error(Err, 0)
                end

                task.spawn(ApplyVisual)
            end

            Library:RegisterThemeRefresh(function()
                Cfg.UpdateVisual(true)
            end)

            Cfg.Set = function(Input)
                if type(Input) == "boolean" then
                    Cfg.Active = Cfg.Mode == "Always" or Input
                elseif typeof(Input) == "EnumItem" then
                    Cfg.Key = Input == Enum.KeyCode.Escape and "None" or Input
                elseif type(Input) == "string" then
                    Cfg.Mode = Input

                    if Input == "Always" then
                        Cfg.Active = true
                    elseif Input == "Hold" then
                        Cfg.Active = false
                    end
                elseif type(Input) == "table" then
                    local Key = type(Input.Key) == "string" and Library:ConvertEnum(Input.Key) or Input.Key

                    Cfg.Key = typeof(Key) == "EnumItem" and Key ~= Enum.KeyCode.Escape and Key or "None"
                    Cfg.Mode = Input.Mode or "Toggle"

                    if Input.ShowInList ~= nil then
                        Cfg.ShowInList = Input.ShowInList == true
                    end

                    if Cfg.Mode == "Always" then
                        Cfg.Active = true
                    elseif Cfg.Mode == "Hold" then
                        Cfg.Active = false
                    elseif Input.Active ~= nil then
                        Cfg.Active = Input.Active
                    end
                end

                FireCallback(Cfg.Callback, Cfg.Active, Cfg.Premium)
                Cfg.KeyName = typeof(Cfg.Key) == "EnumItem" and (Keys[Cfg.Key] or Cfg.Key.Name) or "None"

                Flags[Cfg.Flag]:Set({Mode = Cfg.Mode, Key = Cfg.Key, Active = Cfg.Active, ShowInList = Cfg.ShowInList})

                Cfg.UpdateVisual()
            end

            Cfg.SetShowInList = function(Bool)
                Cfg.ShowInList = Bool == true

                Flags[Cfg.Flag]:Set({Mode = Cfg.Mode, Key = Cfg.Key, Active = Cfg.Active, ShowInList = Cfg.ShowInList})

                Cfg.UpdateVisual()
            end

            Items.Key:OnClick(function()
                if Library:IsLocked(Cfg) then
                    Library:PremiumBlocked(Cfg)

                    return
                end

                Keypicker:NewKey()
            end)

            if KeybindListElement then
                Items.Key:OnRightClick(function()
                    if not Library:IsLocked(Cfg) then
                        Library:GetKeypickerPopup().Show(Keypicker, Items.Key)
                    end
                end)
            end

            Library:Connect(Services.UserInputService.InputBegan, function(Input, GameProcessedEvent)
                local Key = Input.UserInputType == Enum.UserInputType.Keyboard and Input.KeyCode or Input.UserInputType

                if Cfg.ModifierTap and Key ~= Cfg.Key then
                    Cfg.ModifierTap = nil
                end

                if GameProcessedEvent or Cfg.Binding or Library:IsLocked(Cfg) then
                    return
                end

                if Key ~= Cfg.Key then
                    return
                end

                if Cfg.Mode == "Toggle" and Cfg.Key ~= Enum.UserInputType.Touch then
                    if Cfg.TapModifiers and Modifiers[Cfg.Key] then
                        Cfg.ModifierTap = true
                    else
                        Cfg.Set(not Cfg.Active)
                    end
                elseif Cfg.Mode == "Hold" then
                    Cfg.Set(true)
                end
            end)

            Library:Connect(Services.UserInputService.TouchTap, function(_, GameProcessedEvent)
                if GameProcessedEvent or Cfg.Binding or Library:IsLocked(Cfg) then
                    return
                end

                if Cfg.Key == Enum.UserInputType.Touch and Cfg.Mode == "Toggle" then
                    Cfg.Set(not Cfg.Active)
                end
            end)

            Library:Connect(Services.UserInputService.InputEnded, function(Input)
                local Key = Input.UserInputType == Enum.UserInputType.Keyboard and Input.KeyCode or Input.UserInputType

                if Cfg.ModifierTap and Key == Cfg.Key then
                    Cfg.ModifierTap = nil
                    Cfg.Set(not Cfg.Active)

                    return
                end

                if Cfg.Mode ~= "Hold" or not Cfg.Active then
                    return
                end

                if Key == Cfg.Key then
                    Cfg.Set(false)
                end
            end)

            Keypicker:SetupElement({Mode = Cfg.Mode, Active = Cfg.Active, Key = Cfg.Key, ShowInList = Cfg.ShowInList})

            return Keypicker
        end

        Library.GetFill = function(self)
            local Fill = table.remove(Library.FillPool)

            if Fill then
                return Fill
            end

            Fill = {}
            Fill.Frame = Library:Create("Frame", {Parent = Library.Other.Instance; AnchorPoint = Vec(0.5, 0.5); BackgroundColor3 = Preset.Accent; ClipsDescendants = true; Position = Pos(0.5, 0, 0.5, 0); Size = Pos(1, 0, 1, 0); ZIndex = 2}):Themify("Accent", "BackgroundColor3")
            Library:Create("UICorner", {Parent = Fill.Frame.Instance; CornerRadius = UDim.new(0, 4)})
            Library:Create("UIGradient", {Parent = Fill.Frame.Instance; Rotation = 90; Color = Gradients.Element})
            Fill.Title = Library:Create("TextLabel", {Parent = Fill.Frame.Instance; Text = ""; TextColor3 = Preset.Background; AnchorPoint = Vec(0.5, 0.5); BackgroundTransparency = 1; Position = Pos(0.5, 0, 0.5, 0); ZIndex = 3; RichText = false}):Themify("Background", "TextColor3")
            Library:Create("UIPadding", {Parent = Fill.Title.Instance; PaddingBottom = UDim.new(0, 2)})

            return Fill
        end

        Library.AddButton = function(self, Data)
            Data = Data or {}

            local Cfg = {
                Text = Data.Text or Data.Title or Data.Name or "Button",
                Callback = Data.Callback or function() end,
                Confirmation = Data.Confirmation or false,
                Disabled = Data.Disabled or false,
                Premium = Data.Premium == true,
                Paid = Data.Paid == true,
                Warning = Data.Warning or Data.Risky,
                Danger = Data.Danger,
                Type = "Button",
                Items = {},

                Tab = self.Tab,
                Section = self.Section,
            }

            local Items = Cfg.Items; do
                if self.Type == "Button" then
                    Items.Object = self.Items.Object
                else
                    self:CreateObject(Cfg)

                    Items.Object.Instance.AutomaticSize = Enum.AutomaticSize.None
                    Items.Object.Instance.Size = Pos(self.Horizontal and 0 or 1, 0, 0, 28)
                    Items.ObjectLayout.Instance.FillDirection = Enum.FillDirection.Horizontal
                    Items.Object:Spread(8)
                    Items.ObjectLayout.Instance.VerticalAlignment = Enum.VerticalAlignment.Center
                    Items.ObjectLayout.Instance.Padding = UDim.new(0, 8)
                end

                Items.Outline = Library:Create("TextButton", {Parent = Items.Object.Instance; LayoutOrder = #Items.Object.Instance:GetChildren(); BackgroundColor3 = Preset.OtherBackgrounds; Size = Pos(0, 0, 1, 0)}):Themify("OtherBackgrounds", "BackgroundColor3")
                Items.Outline:Box()
                Items.Title = Library:Create("TextLabel", {Parent = Items.Outline.Instance; Text = Cfg.Text; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); TextTruncate = Enum.TextTruncate.AtEnd}):Themify("TextColor", "TextColor3"):Themify("Unselected", "TextColor3"):Themify("Accent", "TextColor3"):Themify("Warning", "TextColor3"):Themify("Danger", "TextColor3")
                Library:Create("UIPadding", {Parent = Items.Title.Instance; PaddingBottom = UDim.new(0, 2); PaddingLeft = UDim.new(0, 4); PaddingRight = UDim.new(0, 4)})
            end

            local Confirm = false

            local ApplyVisual = function(Immediate)
                Cfg.Dimmed = Cfg.Disabled or Library:IsLocked(Cfg)

                local Color = Library:TitleColor(Cfg)

                if Confirm and not Cfg.Highlighted then
                    Color = Preset.Accent
                end

                Items.Title:Apply({TextColor3 = Color}, Immediate)
            end

            Cfg.UpdateTitle = ApplyVisual

            local PlayFill = function()
                local Fill = Library:GetFill()
                local Outline = Items.Outline.Instance

                Fill.Title.Instance.Text = Items.Title.Instance.Text
                Fill.Title.Instance.Size = Offset(Outline.AbsoluteSize.X, Outline.AbsoluteSize.Y)
                Fill.Frame.Instance.Size = Pos(1, 0, 1, 0)
                Fill.Frame.Instance.Parent = Outline

                Fill.Frame:Tween({Size = Pos(0, 0, 1, 0)}, TweenInfo.new(Library.TweeningSpeed * 1.25, Library.EasingStyle, Enum.EasingDirection.InOut)).Completed:Connect(function()
                    if not Fill.Frame.Instance.Parent then
                        return
                    end

                    Fill.Frame.Instance.Parent = Library.Other.Instance

                    table.insert(Library.FillPool, Fill)
                end)
            end

            Cfg.Fire = function()
                Confirm = false
                Items.Title.Instance.Text = Cfg.Text
                ApplyVisual()

                FireCallback(Cfg.Callback, Cfg.Premium)
            end

            Cfg.SetText = function(Text)
                Cfg.Text = tostring(Text)

                if not Confirm then
                    Items.Title.Instance.Text = Cfg.Text
                end
            end

            Cfg.SetDisabled = function(Bool)
                Cfg.Disabled = Bool == true
                ApplyVisual()
            end

            Cfg.Click = function()
                if Cfg.Disabled then
                    return
                end

                if Library:IsLocked(Cfg) then
                    Library:PremiumBlocked(Cfg)

                    return
                end

                PlayFill()

                if Confirm or not Cfg.Confirmation then
                    Cfg.Fire()

                    return
                end

                Confirm = true
                ApplyVisual()

                for i = 30, 0, -1 do
                    if not Confirm then
                        return
                    end

                    Items.Title.Instance.Text = string.format("Confirm? (%.1fs)", i / 10)
                    task.wait(0.1)
                end

                Confirm = false
                Items.Title.Instance.Text = Cfg.Text
                ApplyVisual()
            end

            Items.Outline:OnClick(Cfg.Click)

            Library:RegisterThemeRefresh(function()
                ApplyVisual(true)
            end)

            ApplyVisual(true)

            local Button = setmetatable(Cfg, Library)
            Button:SetupElement()

            return Button
        end

        Library.AddPageButton = function(self, Data)
            Data = Data or {}

            local Cfg = {
                Text = Data.Text or Data.Title or Data.Name or "Button",
                Callback = Data.Callback or function() end,
                Items = {},
            }

            local Items = Cfg.Items; do
                Items.Outline = Library:Create("TextButton", {Parent = self.Items.Actions.Instance; LayoutOrder = #self.Items.Actions.Instance:GetChildren(); BackgroundColor3 = Preset.OtherBackgrounds; Size = Pos(0, Data.Width or 90, 1, 0)}):Themify("OtherBackgrounds", "BackgroundColor3")
                Items.Outline:Box()
                Items.Title = Library:Create("TextLabel", {Parent = Items.Outline.Instance; Text = Cfg.Text; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); TextTruncate = Enum.TextTruncate.AtEnd}):Themify("TextColor", "TextColor3")
                Library:Create("UIPadding", {Parent = Items.Title.Instance; PaddingBottom = UDim.new(0, 2); PaddingLeft = UDim.new(0, 4); PaddingRight = UDim.new(0, 4)})
            end

            Items.Outline:OnClick(function()
                local Fill = Library:GetFill()
                local Outline = Items.Outline.Instance

                Fill.Title.Instance.Text = Cfg.Text
                Fill.Title.Instance.Size = Offset(Outline.AbsoluteSize.X, Outline.AbsoluteSize.Y)
                Fill.Frame.Instance.Size = Pos(1, 0, 1, 0)
                Fill.Frame.Instance.Parent = Outline

                Fill.Frame:Tween({Size = Pos(0, 0, 1, 0)}, TweenInfo.new(Library.TweeningSpeed * 1.25, Library.EasingStyle, Enum.EasingDirection.InOut)).Completed:Connect(function()
                    if not Fill.Frame.Instance.Parent then
                        return
                    end

                    Fill.Frame.Instance.Parent = Library.Other.Instance

                    table.insert(Library.FillPool, Fill)
                end)

                FireCallback(Cfg.Callback)
            end)

            Cfg.SetText = function(Text)
                Cfg.Text = tostring(Text)
                Items.Title.Instance.Text = Cfg.Text
            end

            return setmetatable(Cfg, Library)
        end

        Library.AddInput = function(self, Data)
            Data = Data or {}

            local Cfg = {
                Text = Data.Text or Data.Title or Data.Name,
                Description = Data.Description,
                Placeholder = Data.Placeholder or Data.PlaceHolder or "...",
                Default = Data.Default or "",
                Flag = Data.Flag or Data.Text or Library:NextFlag(),
                Callback = Data.Callback or function() end,
                FocusLost = Data.FocusLost or false,
                ClearTextOnFocus = Data.ClearTextOnFocus == true,
                TextAccent = Data.TextAccent ~= false,
                Numeric = Data.Numeric == true,
                MaxLength = Data.MaxLength,
                Warning = Data.Warning or Data.Risky,
                Danger = Data.Danger,
                Premium = Data.Premium == true,
                Paid = Data.Paid == true,
                Type = "Textbox",

                Items = {},
                Focused = false,

                Tab = self.Tab,
                Section = self.Section,
            }

            Cfg.Dimmed = Library:IsLocked(Cfg)

            local Items = Cfg.Items; do
                self:CreateRow(Cfg, {Height = 15, Bottom = 0})

                Items.ObjectLayout.Instance.Padding = UDim.new(0, Cfg.Description and 7 or 6)

                Items.Outline = Library:Create("Frame", {Parent = Items.Object.Instance; LayoutOrder = 2; Active = true; BackgroundColor3 = Preset.OtherBackgrounds; Size = Pos(1, 0, 0, 28)}):Themify("OtherBackgrounds", "BackgroundColor3")
                Items.Box = Items.Outline:Box()
                Items.Box.Stroke:Themify("Accent", "Color")
                Items.Input = Library:Create("TextBox", {Parent = Items.Outline.Instance; ClearTextOnFocus = Cfg.ClearTextOnFocus; PlaceholderText = Cfg.Placeholder; PlaceholderColor3 = Preset.Placeholder; Text = ""; TextXAlignment = Enum.TextXAlignment.Left; TextEditable = not Library:IsLocked(Cfg); BackgroundTransparency = 1; ClipsDescendants = true; Size = Pos(1, 0, 1, 0); RichText = false}):Themify("Placeholder", "PlaceholderColor3"):Themify("Accent", "TextColor3")
                Items.InputPadding = Library:Create("UIPadding", {Parent = Items.Input.Instance; PaddingBottom = UDim.new(0, 2); PaddingLeft = UDim.new(0, 8); PaddingRight = UDim.new(0, 8)})
                Items.InputGradient = Library:Create("UIGradient", {Parent = Items.Input.Instance})
            end

            table.insert(Library.Marquees, {Label = Items.Input.Instance, Padding = Items.InputPadding.Instance, Gradient = Items.InputGradient.Instance, Left = 8, Inset = 16, Paused = function()
                return Cfg.Focused
            end, Offset = 0, Overflow = 0, Direction = 1, Hold = 1})

            Cfg.UpdateInput = function(Immediate)
                Items.Input:Apply({TextColor3 = Cfg.Focused and Cfg.TextAccent and Preset.Accent or Preset.TextColor}, Immediate)
                Items.Box.Stroke:Apply({Color = Cfg.Focused and Preset.Accent or Preset.Outline, Transparency = Cfg.Focused and 0.3 or 0.5}, Immediate)
            end

            Cfg.Set = function(Text)
                if type(Text) ~= "string" and type(Text) ~= "number" then
                    return
                end

                Text = tostring(Text)

                if Cfg.Numeric then
                    Text = string.match(Text, "^%-?%d*%.?%d*") or ""
                end

                if Cfg.MaxLength then
                    Text = string.sub(Text, 1, Cfg.MaxLength)
                end

                Flags[Cfg.Flag]:Set(Text)

                Cfg.InputIgnore = true
                Items.Input.Instance.Text = Text
                Cfg.InputIgnore = false

                if not Cfg.CallbackIgnore then
                    FireCallback(Cfg.Callback, Text, Cfg.Premium)
                end
            end

            Items.Outline:OnClick(function()
                if Library:IsLocked(Cfg) then
                    Library:PremiumBlocked(Cfg)

                    return
                end

                Items.Input.Instance:CaptureFocus()
            end)

            Library:Connect(Items.Input.Instance.Focused, function()
                if Library:IsLocked(Cfg) then
                    Items.Input.Instance:ReleaseFocus()

                    return
                end

                Cfg.Focused = true
                Cfg.UpdateInput()
            end)

            Library:Connect(Items.Input.Instance.FocusLost, function()
                if not Cfg.Focused then
                    return
                end

                Cfg.Focused = false
                Cfg.UpdateInput()

                if Cfg.FocusLost then
                    Cfg.Set(Items.Input.Instance.Text)
                end
            end)

            Items.Input:OnPropertyChange("Text", function()
                if not Cfg.InputIgnore and not Cfg.FocusLost and not Library:IsLocked(Cfg) then
                    Cfg.Set(Items.Input.Instance.Text)
                end
            end)

            Library:RegisterThemeRefresh(function()
                Cfg.UpdateInput(true)
            end)

            Cfg.UpdateInput(true)

            local Input = setmetatable(Cfg, Library)

            Cfg.CallbackIgnore = true
            Input:SetupElement(Cfg.Default)
            Cfg.CallbackIgnore = false

            return Input
        end

        Library.AddColorPicker = function(self, Data)
            Data = Data or {}

            local Cfg = {
                Text = Data.Text or Data.Name or Data.Title or (self.Owner or self).Text or "Color",
                Flag = Data.Flag or Data.Text or Library:NextFlag(),
                Callback = Data.Callback or function() end,
                Premium = Data.Premium == true,
                Paid = Data.Paid == true,
                Type = "Colorpicker",

                Color = Data.Color or Data.Default or Color3.new(1, 1, 1),
                Transparency = Data.Transparency or 0,
                AlphaEnabled = Data.Alpha ~= false,
                AnimationsEnabled = Data.Animations ~= false,
                AnimationOptions = Data.AnimationOptions or {"None", "Rainbow", "Breathing", "Rainbow + Fading"},
                Animation = Data.Animation or "None",

                Items = {},

                Tab = self.Tab,
                Section = self.Section,
            }

            if type(Data.Alpha) == "number" then
                Cfg.Transparency = 1 - Data.Alpha
            end

            if not Cfg.AlphaEnabled then
                Cfg.Transparency = 0
            end

            local h, s, v = Cfg.Color:ToHSV()

            h %= 1

            local Base = {h = h, s = s, v = v}
            local Current = {h = h, s = s, v = v}
            local BaseTransparency = Cfg.Transparency
            local Colorpicker = setmetatable(Cfg, Library)

            local Items = Cfg.Items; do
                if not self.Items.Right then
                    self = self:AddLabel({Text = Cfg.Text, Description = Data.Description, Warning = Data.Warning, Danger = Data.Danger})
                end

                Cfg.Owner = self.Owner or self

                Items.Object = self.Items.Object
                Items.Right = self.Items.Right

                Items.Picker = Library:Create("TextButton", {Parent = Items.Right.Instance; LayoutOrder = -1; BackgroundTransparency = 1; Size = Offset(20, 20)})
                Library:Create("UICorner", {Parent = Items.Picker.Instance; CornerRadius = UDim.new(0, 5)})
                Library:Create("UIShadow", {Parent = Items.Picker.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                Library:Create("UIStroke", {Parent = Items.Picker.Instance; ApplyStrokeMode = Enum.ApplyStrokeMode.Border; BorderOffset = UDim.new(0, -1); Color = Preset.Outline; Transparency = 0.5; ZIndex = 2}):Themify("Outline", "Color")
                Items.Checker = Library:Create("ImageLabel", {Parent = Items.Picker.Instance; Visible = Cfg.AlphaEnabled; Image = Images.Checker; ResampleMode = Enum.ResamplerMode.Pixelated; ScaleType = Enum.ScaleType.Tile; TileSize = Offset(8, 8); BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0)})
                Library:Create("UICorner", {Parent = Items.Checker.Instance; CornerRadius = UDim.new(0, 5)})
                Items.Swatch = Library:Create("Frame", {Parent = Items.Picker.Instance; BackgroundColor3 = Cfg.Color; Size = Pos(1, 0, 1, 0)})
                Library:Create("UICorner", {Parent = Items.Swatch.Instance; CornerRadius = UDim.new(0, 5)})
                Library:Create("UIGradient", {Parent = Items.Swatch.Instance; Rotation = 90; Color = Gradients.Picker})
            end

            local Refresh = function(Live)
                Cfg.Color = Color3.fromHSV(Current.h, Current.s, Current.v)

                Items.Swatch.Instance.BackgroundColor3 = Cfg.Color
                Items.Swatch.Instance.BackgroundTransparency = Cfg.Transparency

                Flags[Cfg.Flag]:Set({Color = Cfg.Color, Transparency = BaseTransparency, Animation = Cfg.Animation})

                local Popup = Library.ColorpickerPopup

                if Popup and Popup.Open and Popup.Owner == Cfg then
                    Popup.Sync(Live or Cfg.Animation ~= "None")
                end

                FireCallback(Cfg.Callback, Cfg.Color, Cfg.Transparency, Cfg.Premium)
            end

            Cfg.GetHSV = function()
                return Current.h, Current.s, Current.v
            end

            Cfg.SetHSV = function(NewH, NewS, NewV, Transparency)
                Base.h, Base.s, Base.v = NewH, NewS, NewV
                Current.h, Current.s, Current.v = NewH, NewS, NewV

                if Cfg.AlphaEnabled and Transparency then
                    Cfg.Transparency = Transparency
                    BaseTransparency = Transparency
                end

                Refresh(false)
            end

            Cfg.Fire = function() end

            Cfg.Animate = function(Time)
                Current.h, Current.s, Current.v = Base.h, Base.s, Base.v
                Cfg.Transparency = BaseTransparency

                if Cfg.Animation == "Rainbow" or Cfg.Animation == "Rainbow + Fading" then
                    Current.h = (Time * 0.25) % 1
                end

                if Cfg.Animation == "Breathing" or Cfg.Animation == "Rainbow + Fading" then
                    Cfg.Transparency = BaseTransparency + (1 - BaseTransparency) * 0.85 * (1 - (math.sin(Time * 3) + 1) / 2)
                end

                Refresh(true)
            end

            Cfg.SetAnimation = function(Mode)
                Cfg.Animation = table.find(Cfg.AnimationOptions, Mode) and Mode or "None"

                local Index = table.find(Library.AnimatedColorpickers, Cfg)

                if Cfg.Animation ~= "None" and not Index then
                    table.insert(Library.AnimatedColorpickers, Cfg)
                elseif Cfg.Animation == "None" and Index then
                    table.remove(Library.AnimatedColorpickers, Index)
                end

                Current.h, Current.s, Current.v = Base.h, Base.s, Base.v
                Cfg.Transparency = BaseTransparency

                Refresh(true)
            end

            Cfg.Set = function(Color, Transparency, Animation)
                if typeof(Color) == "Color3" then
                    Base.h, Base.s, Base.v = Color:ToHSV()
                    Base.h %= 1
                    Current.h, Current.s, Current.v = Base.h, Base.s, Base.v
                end

                if Cfg.AlphaEnabled and type(Transparency) == "number" then
                    Cfg.Transparency = math.clamp(Transparency, 0, 1)
                    BaseTransparency = Cfg.Transparency
                end

                if Animation ~= nil and Cfg.AnimationsEnabled then
                    Cfg.SetAnimation(Animation)

                    return
                end

                Refresh(Library.LoadingConfig)
            end

            Items.Picker:OnTap(function()
                if Library:IsLocked(Cfg) then
                    Library:PremiumBlocked(Cfg)

                    return
                end

                Library:GetColorpickerPopup().Show(Cfg)
            end)

            Colorpicker:SetupElement(Cfg.Color)

            if Cfg.Animation ~= "None" and Cfg.AnimationsEnabled then
                Cfg.SetAnimation(Cfg.Animation)
            end

            return Colorpicker
        end

        Library.CreateSelector = function(self, Origin)
            local Cfg = {}

            Cfg.Frame = Library:Create("Frame", {Parent = self.Instance; Visible = false; BackgroundTransparency = 1; ZIndex = 3})
            Library:Create("UICorner", {Parent = Cfg.Frame.Instance; CornerRadius = UDim.new(0, 4)})
            Library:Create("UIStroke", {Parent = Cfg.Frame.Instance; ApplyStrokeMode = Enum.ApplyStrokeMode.Border; BorderOffset = UDim.new(0, -1); Color = Preset.Accent; Transparency = 0.2}):Themify("Accent", "Color")
            Library:Create("UIShadow", {Parent = Cfg.Frame.Instance; BlurRadius = UDim.new(0, 10); Color = Preset.Accent; Transparency = 0.88}):Themify("Accent", "Color")

            Cfg.Move = function(Target)
                local Position = Target and Target.AbsolutePosition - Origin.AbsolutePosition
                local Size = Target and Target.AbsoluteSize

                if Target == Cfg.Target and Position == Cfg.Position and Size == Cfg.Size then
                    return
                end

                local Immediate = Target == Cfg.Target or Cfg.Target == nil

                Cfg.Target = Target
                Cfg.Position = Position
                Cfg.Size = Size

                Cfg.Frame.Instance.Visible = Target ~= nil

                if Target then
                    Cfg.Frame:Apply({Position = Offset(Position.X, Position.Y), Size = Offset(Size.X, Size.Y)}, Immediate)
                end
            end

            return Cfg
        end

        Library.AddTargetHud = function(self, Data)
            Data = Data or {}

            local Viewport = Camera.ViewportSize

            local Cfg = {
                Health = 100,
                MaxHealth = 100,
                Dealt = 0,
                Taken = 0,
                Equipped = 1,
                MinWidth = Data.Width or Data.MinWidth or 330,
                MaxWidth = Data.MaxWidth or 480,

                Weapons = {},
                Slots = {},
                Chips = {},
                Items = {},
            }

            Cfg.MaxWidth = math.max(Cfg.MaxWidth, Cfg.MinWidth)
            Cfg.Width = Cfg.MinWidth

            local TargetHud = setmetatable(Cfg, Library)
            local Padding, SlotSize, SlotGap, ChipGap = 12, 34, 6, 4

            local Items = Cfg.Items; do
                local Panel = Library:CreateHudPanel({KeepVisible = true; Position = Offset(math.floor(Viewport.X / 2) - 185, Viewport.Y - 250)})

                Items.Holder = Panel.Holder:Draggify("Target Hud Position", true, 20)
                Panel.Holder.Instance.Parent = Library.TopHUD.Instance
                Items.Panel = Panel.Panel
                Items.Panel.Instance.AutomaticSize = Enum.AutomaticSize.Y
                Items.Panel.Instance.Size = Offset(Cfg.Width, 0)
                Library:Create("UIPadding", {Parent = Items.Panel.Instance; PaddingBottom = UDim.new(0, Padding); PaddingLeft = UDim.new(0, Padding); PaddingRight = UDim.new(0, Padding); PaddingTop = UDim.new(0, Padding)})
                Library:Create("UIListLayout", {Parent = Items.Panel.Instance; Padding = UDim.new(0, 12); SortOrder = Enum.SortOrder.LayoutOrder})

                Items.Measure = Library:Create("TextLabel", {Parent = Items.Holder.Instance; Text = ""; TextTransparency = 1; BackgroundTransparency = 1; Size = Offset(0, 0)})
                Items.MeasureName = Library:Create("TextLabel", {Parent = Items.Holder.Instance; Text = ""; TextSize = 16; TextTransparency = 1; BackgroundTransparency = 1; Size = Offset(0, 0)})

                Items.Identity = Library:Create("Frame", {Parent = Items.Panel.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 46); AutomaticSize = Enum.AutomaticSize.Y})
                Library:Create("UIListLayout", {Parent = Items.Identity.Instance; Padding = UDim.new(0, 12); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder})
                Library:Create("UIPadding", {Parent = Items.Identity.Instance; PaddingLeft = UDim.new(0, 3)})
                Items.Reticle = Library:Create("Frame", {Parent = Items.Identity.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Offset(46, 46)})
                Items.Avatar = Library:Create("ImageLabel", {Parent = Items.Reticle.Instance; Image = ""; AnchorPoint = Vec(0.5, 0.5); BackgroundColor3 = Preset.OtherBackgrounds; Position = Pos(0.5, 0, 0.5, 0); Size = Offset(52, 52)}):Themify("OtherBackgrounds", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.Avatar.Instance; CornerRadius = UDim.new(0, 4)})
                Library:Create("UIShadow", {Parent = Items.Avatar.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                Library:Create("UIGradient", {Parent = Items.Avatar.Instance; Rotation = 90; Color = Gradients.Element})
                Items.Text = Library:Create("Frame", {Parent = Items.Identity.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(0, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                Library:Create("UIFlexItem", {Parent = Items.Text.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Library:Create("UIListLayout", {Parent = Items.Text.Instance; Padding = UDim.new(0, 7); SortOrder = Enum.SortOrder.LayoutOrder})
                Library:Create("UIPadding", {Parent = Items.Text.Instance; PaddingTop = UDim.new(0, -3)})
                Items.Name = Library:Create("TextLabel", {Parent = Items.Text.Instance; LayoutOrder = 1; Text = ""; TextSize = 16; TextXAlignment = Enum.TextXAlignment.Left; TextTruncate = Enum.TextTruncate.AtEnd; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                Library:Create("UIPadding", {Parent = Items.Name.Instance; PaddingLeft = UDim.new(0, -1); PaddingTop = UDim.new(0, -2)})
                Library:Create("UIShadow", {Parent = Items.Name.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                Items.ChipHolder = Library:Create("Frame", {Parent = Items.Text.Instance; LayoutOrder = 3; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0)})

                Items.Health = Library:Create("Frame", {Parent = Items.Panel.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                Library:Create("UIListLayout", {Parent = Items.Health.Instance; Padding = UDim.new(0, 5); SortOrder = Enum.SortOrder.LayoutOrder})
                Items.HealthRow = Library:Create("Frame", {Parent = Items.Health.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                Library:Create("UIListLayout", {Parent = Items.HealthRow.Instance; Padding = UDim.new(0, 6); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Items.HealthTitle = Library:Create("TextLabel", {Parent = Items.HealthRow.Instance; LayoutOrder = 1; Text = "Health"; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; TextTruncate = Enum.TextTruncate.AtEnd; BackgroundTransparency = 1; Size = Pos(0, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y}):Themify("Unselected", "TextColor3")
                Library:Create("UIFlexItem", {Parent = Items.HealthTitle.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Library:Create("UIShadow", {Parent = Items.HealthTitle.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                Items.HealthValue = Library:Create("Frame", {Parent = Items.HealthRow.Instance; LayoutOrder = 2; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.X; Size = Pos(0, 0, 0, 15)})
                Library:Create("UIListLayout", {Parent = Items.HealthValue.Instance; FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Items.HealthRoller = Items.HealthValue:CreateRoller({LayoutOrder = 1; Text = "100"; Shadow = true})
                Items.MaxHealth = Library:Create("TextLabel", {Parent = Items.HealthValue.Instance; LayoutOrder = 2; Text = " / 100"; TextColor3 = Preset.Unselected; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; RichText = false}):Themify("Unselected", "TextColor3")
                Library:Create("UIShadow", {Parent = Items.MaxHealth.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                Items.HealthBar = Library:Create("Frame", {Parent = Items.Health.Instance; LayoutOrder = 2; BackgroundColor3 = Preset.Background; Size = Pos(1, 0, 0, 6)}):Themify("Background", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.HealthBar.Instance; CornerRadius = UDim.new(0, 2)})
                Library:Create("UIGradient", {Parent = Items.HealthBar.Instance; Rotation = 90; Color = Gradients.Element})
                Library:Create("UIShadow", {Parent = Items.HealthBar.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                Items.HealthFill = Library:Create("Frame", {Parent = Items.HealthBar.Instance; BackgroundColor3 = Preset.Accent; Size = Pos(1, 0, 1, 0)}):Themify("Accent", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.HealthFill.Instance; CornerRadius = UDim.new(0, 2)})
                Library:Create("UIGradient", {Parent = Items.HealthFill.Instance; Color = Gradients.Fill})
                Library:Create("UIShadow", {Parent = Items.HealthFill.Instance; BlurRadius = UDim.new(0, 10); Color = Preset.Accent; Transparency = 0.85}):Themify("Accent", "Color")

                Items.Damage = Library:Create("Frame", {Parent = Items.Panel.Instance; LayoutOrder = 3; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                Library:Create("UIListLayout", {Parent = Items.Damage.Instance; Padding = UDim.new(0, 5); SortOrder = Enum.SortOrder.LayoutOrder})
                Items.DamageRow = Library:Create("Frame", {Parent = Items.Damage.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                Library:Create("UIListLayout", {Parent = Items.DamageRow.Instance; Padding = UDim.new(0, 6); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Items.Dealt = Library:Create("TextLabel", {Parent = Items.DamageRow.Instance; LayoutOrder = 1; Text = ""; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY}):Themify("Unselected", "TextColor3")
                Items.Ratio = Library:Create("TextLabel", {Parent = Items.DamageRow.Instance; LayoutOrder = 2; Text = ""; TextColor3 = Preset.Unselected; BackgroundTransparency = 1; Size = Pos(0, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y}):Themify("Unselected", "TextColor3")
                Library:Create("UIFlexItem", {Parent = Items.Ratio.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Items.Taken = Library:Create("TextLabel", {Parent = Items.DamageRow.Instance; LayoutOrder = 3; Text = ""; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY}):Themify("Unselected", "TextColor3")

                for _, Label in {Items.Dealt, Items.Ratio, Items.Taken} do
                    Library:Create("UIShadow", {Parent = Label.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                end

                Items.DamageBar = Library:Create("Frame", {Parent = Items.Damage.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 6)})
                Library:Create("UIListLayout", {Parent = Items.DamageBar.Instance; Padding = UDim.new(0, 3); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder})
                Items.DealtFill = Library:Create("Frame", {Parent = Items.DamageBar.Instance; LayoutOrder = 1; BackgroundColor3 = Preset.Accent; Size = Pos(0, 0, 1, 0)}):Themify("Accent", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.DealtFill.Instance; CornerRadius = UDim.new(0, 2)})
                Library:Create("UIGradient", {Parent = Items.DealtFill.Instance; Color = Gradients.Fill})
                Library:Create("UIShadow", {Parent = Items.DealtFill.Instance; BlurRadius = UDim.new(0, 10); Color = Preset.Accent; Transparency = 0.85}):Themify("Accent", "Color")
                Items.TakenFill = Library:Create("Frame", {Parent = Items.DamageBar.Instance; LayoutOrder = 2; BackgroundColor3 = Preset.Background; Size = Pos(0, 0, 1, 0)}):Themify("Background", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.TakenFill.Instance; CornerRadius = UDim.new(0, 2)})
                Library:Create("UIGradient", {Parent = Items.TakenFill.Instance; Rotation = 90; Color = Gradients.Element})
                Library:Create("UIShadow", {Parent = Items.TakenFill.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})

                Items.Loadout = Library:Create("Frame", {Parent = Items.Panel.Instance; LayoutOrder = 4; Visible = false; BackgroundTransparency = 1; Size = Pos(1, 0, 0, SlotSize)})
            end

            local Measure = function(Text, Big)
                local Label = Big and Items.MeasureName.Instance or Items.Measure.Instance

                Label.Text = Library:Rich(Text)

                return math.ceil(Label.TextBounds.X)
            end

            local CreateSlot = function()
                local Slot = {}

                Slot.Frame = Library:Create("Frame", {Parent = Items.Loadout.Instance; BackgroundColor3 = Preset.OtherBackgrounds; ClipsDescendants = true; Size = Offset(SlotSize, SlotSize)}):Themify("OtherBackgrounds", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Slot.Frame.Instance; CornerRadius = UDim.new(0, 4)})
                Library:Create("UIGradient", {Parent = Slot.Frame.Instance; Rotation = 90; Color = Gradients.Element})
                Library:Create("UIShadow", {Parent = Slot.Frame.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                Slot.Stroke = Library:Create("UIStroke", {Parent = Slot.Frame.Instance; BorderOffset = UDim.new(0, -1); Color = Preset.Outline; Transparency = 0.5}):Themify("Outline", "Color"):Themify("Accent", "Color")
                Slot.Glow = Library:Create("UIShadow", {Parent = Slot.Frame.Instance; BlurRadius = UDim.new(0, 14); Color = Preset.Accent; Transparency = 1}):Themify("Accent", "Color")
                Slot.Icon = Library:Create("ImageLabel", {Parent = Slot.Frame.Instance; Image = Images.Placeholder; ImageTransparency = 0.6; ScaleType = Enum.ScaleType.Fit; BackgroundTransparency = 1; Position = Offset(3, 3); Size = Offset(28, 28)})
                Slot.Title = Library:Create("TextLabel", {Parent = Slot.Frame.Instance; Text = ""; TextTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; TextTruncate = Enum.TextTruncate.AtEnd; BackgroundTransparency = 1; Position = Offset(36, 8); Size = Offset(0, 0); AutomaticSize = Enum.AutomaticSize.Y; RichText = false})
                Library:Create("UIShadow", {Parent = Slot.Title.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                Slot.Ammo = Library:Create("TextLabel", {Parent = Slot.Frame.Instance; Text = ""; TextTransparency = 1; AnchorPoint = Vec(1, 0); BackgroundTransparency = 1; Position = Pos(1, -10, 0, 9); AutomaticSize = Enum.AutomaticSize.XY})
                Library:Create("UIShadow", {Parent = Slot.Ammo.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})

                return Slot
            end

            Cfg.GetNaturalWidth = function()
                local Chips = 0

                for Index, Chip in Cfg.Chips do
                    Chips += Measure(Chip.Text) + 12 + (Index > 1 and ChipGap or 0)
                end

                local Identity = 3 + 46 + 12 + math.max(Measure(Items.Name.Instance.Text, true), Chips)
                local Health = Measure(Items.HealthTitle.Instance.Text) + 6 + math.ceil(Items.HealthRoller.GetWidth()) + Measure(Items.MaxHealth.Instance.Text)
                local Damage = Measure(Library.RichLabels[Items.Dealt.Instance]) + Measure(Library.RichLabels[Items.Ratio.Instance]) + Measure(Library.RichLabels[Items.Taken.Instance]) + 6 * 2 + 24
                local Loadout = 0

                if #Cfg.Weapons > 0 then
                    local Expanded = 0

                    for Index, Weapon in Cfg.Weapons do
                        local Slot = Cfg.Slots[Index]

                        Expanded = math.max(Expanded, 36 + Measure(Weapon.Name) + 12 + Measure(Library.RichLabels[Slot.Ammo.Instance]) + 10)
                    end

                    Loadout = (#Cfg.Weapons - 1) * (SlotSize + SlotGap) + Expanded
                end

                return math.max(Identity, Health, Damage, Loadout) + Padding * 2
            end

            Cfg.LayoutChips = function()
                local Width = Cfg.Width - Padding * 2 - 3 - 46 - 12
                local X, Y, Row = 0, 0, 0

                for _, Chip in Cfg.Chips do
                    local Bounds = Chip.Title.Instance.TextBounds
                    local ChipWidth = math.ceil(Bounds.X) + 12
                    local ChipHeight = math.ceil(Bounds.Y) + 3

                    if X > 0 and X + ChipWidth > Width then
                        X = 0
                        Y += Row + ChipGap
                        Row = 0
                    end

                    Chip.Instance.Position = Offset(X, Y)

                    X += ChipWidth + ChipGap
                    Row = math.max(Row, ChipHeight)
                end

                Items.ChipHolder.Instance.Size = Pos(1, 0, 0, Y + Row)
                Items.ChipHolder.Instance.Visible = #Cfg.Chips > 0
            end

            local GetExpanded = function()
                return math.max(Cfg.Width - Padding * 2 - (#Cfg.Weapons - 1) * (SlotSize + SlotGap), SlotSize)
            end

            Cfg.LayoutText = function()
                local Expanded = GetExpanded()

                for Index, Slot in Cfg.Slots do
                    if Cfg.Weapons[Index] then
                        local TitleHeight = math.ceil(Slot.Title.Instance.TextBounds.Y)
                        local AmmoHeight = math.ceil(Slot.Ammo.Instance.TextBounds.Y)
                        local AmmoWidth = Measure(Library.RichLabels[Slot.Ammo.Instance])

                        Slot.Title.Instance.Position = Offset(36, math.ceil((SlotSize - TitleHeight) / 2) - 1)
                        Slot.Title.Instance.Size = Offset(math.max(Expanded - 36 - AmmoWidth - 22, 0), 0)
                        Slot.Ammo.Instance.Position = Pos(1, -10, 0, math.ceil((SlotSize - AmmoHeight) / 2))
                    end
                end
            end

            Cfg.Layout = function(Immediate)
                local Count = #Cfg.Weapons
                local Expanded = GetExpanded()
                local X = 0
                local Fast = TweenInfo.new(Library.TweeningSpeed * 0.5, Library.EasingStyle, Enum.EasingDirection.Out)

                Items.Loadout.Instance.Visible = Count > 0
                Cfg.LayoutText()

                for Index, Slot in Cfg.Slots do
                    local Weapon = Cfg.Weapons[Index]
                    local Active = Index == Cfg.Equipped
                    local Changed = Slot.Active ~= Active

                    Slot.Active = Active
                    Slot.Frame.Instance.Visible = Weapon ~= nil

                    if not Weapon then
                        continue
                    end

                    local Size = Active and Expanded or SlotSize

                    local Targets = {
                        {Slot.Frame, {Position = Offset(X, 0), Size = Offset(Size, SlotSize)}},
                        {Slot.Stroke, {Color = Active and Preset.Accent or Preset.Outline, Transparency = Active and 0.2 or 0.5}},
                        {Slot.Glow, {Transparency = Active and 0.8 or 1}},
                        {Slot.Icon, {ImageTransparency = Weapon.Icon and 0 or (Active and 0.4 or 0.6)}},
                    }

                    for _, Target in Targets do
                        Target[1]:Apply(Target[2], Immediate)
                    end

                    if Immediate then
                        Slot.Title.Instance.TextTransparency = Active and 0 or 1
                        Slot.Ammo.Instance.TextTransparency = Active and 0 or 1
                    elseif Changed then
                        for _, Label in {Slot.Title, Slot.Ammo} do
                            if Label.FadeTween then
                                Label.FadeTween:Cancel()
                            end

                            Label.FadeTween = Label:Tween({TextTransparency = Active and 0 or 1}, Active and TweenInfo.new(Library.TweeningSpeed, Library.EasingStyle, Enum.EasingDirection.Out, 0, false, Library.TweeningSpeed * 0.25) or Fast)
                        end
                    end

                    X += Size + SlotGap
                end
            end

            Cfg.UpdateBars = function(Immediate)
                local Inner = Cfg.Width - Padding * 2
                local Total = Cfg.Dealt + Cfg.Taken
                local Free = Inner - 3
                local Dealt = math.round(Free * (Total > 0 and Cfg.Dealt / Total or 0.5))

                Items.HealthFill:Apply({Size = Pos(0, math.round(Inner * (Cfg.MaxHealth > 0 and Cfg.Health / Cfg.MaxHealth or 0)), 1, 0)}, Immediate)
                Items.DealtFill:Apply({Size = Pos(0, Dealt, 1, 0)}, Immediate)
                Items.TakenFill:Apply({Size = Pos(0, Free - Dealt, 1, 0)}, Immediate)
            end

            local Layouts = {}

            for _, Object in Items.Panel.Instance:GetDescendants() do
                if Object:IsA("UIListLayout") then
                    table.insert(Layouts, Object)
                end
            end

            Cfg.RefreshLayouts = function()
                for _, Layout in Layouts do
                    local Original = Layout.Padding

                    Layout.Padding = Original + UDim.new(0, 1)
                    Layout.Padding = Original
                end
            end

            local FitNow = function(Immediate)
                local Width = math.clamp(Cfg.GetNaturalWidth(), Cfg.MinWidth, Cfg.MaxWidth)
                local Changed = Width ~= Cfg.Width

                if Changed then
                    Cfg.Width = Width
                    Items.Panel:Apply({Size = Offset(Width, 0)}, Immediate)
                end

                Items.HealthValue.Instance.Size = Pos(0, 0, 0, math.max(math.ceil(Items.MaxHealth.Instance.TextBounds.Y), 1))

                Cfg.LayoutChips()

                if Changed or Immediate then
                    Cfg.UpdateBars(Immediate)
                    Cfg.Layout(Immediate)
                else
                    Cfg.LayoutText()
                end

                Cfg.RefreshLayouts()
            end

            Cfg.Fit = function(Immediate)
                FitNow(Immediate)

                if Cfg.RefitQueued then
                    return
                end

                Cfg.RefitQueued = true

                task.spawn(function()
                    Services.RunService.RenderStepped:Wait()
                    Cfg.RefitQueued = false
                    FitNow()
                end)
            end

            Cfg.SetWidth = function(Min, Max)
                Cfg.MinWidth = Min or Cfg.MinWidth
                Cfg.MaxWidth = math.max(Max or Cfg.MaxWidth, Cfg.MinWidth)
                Cfg.Fit()
            end

            Cfg.SetWeapons = function(Weapons)
                Cfg.Weapons = {}

                for Index, Weapon in Weapons or {} do
                    if type(Weapon) == "string" then
                        Weapon = {Name = Weapon}
                    end

                    Cfg.Weapons[Index] = {Name = Weapon.Name or Weapon.Text or "Weapon", Icon = Weapon.Icon, Ammo = Weapon.Ammo, MaxAmmo = Weapon.MaxAmmo}

                    local Slot = Cfg.Slots[Index] or CreateSlot()

                    Cfg.Slots[Index] = Slot

                    Slot.Icon.Instance.Image = Weapon.Icon or Images.Placeholder
                    Slot.Title.Instance.Text = Cfg.Weapons[Index].Name
                    Library:SetRich(Slot.Ammo, Weapon.Ammo and (tostring(Weapon.Ammo) .. (Weapon.MaxAmmo and " <dim>/ " .. tostring(Weapon.MaxAmmo) .. "</dim>" or "")) or "")
                end

                Cfg.Equipped = math.clamp(Cfg.Equipped, 1, math.max(#Cfg.Weapons, 1))
                Cfg.Fit(true)
            end

            Cfg.EquipWeapon = function(Index)
                Index = math.clamp(Index, 1, math.max(#Cfg.Weapons, 1))

                if Index == Cfg.Equipped then
                    return
                end

                Cfg.Equipped = Index
                Cfg.Layout(false)
            end

            Cfg.SetAmmo = function(Ammo, MaxAmmo, Index)
                Index = Index or Cfg.Equipped

                local Weapon = Cfg.Weapons[Index]
                local Slot = Cfg.Slots[Index]

                if not (Weapon and Slot) then
                    return
                end

                Weapon.Ammo = Ammo
                Weapon.MaxAmmo = MaxAmmo or Weapon.MaxAmmo

                Library:SetRich(Slot.Ammo, tostring(Ammo) .. (Weapon.MaxAmmo and " <dim>/ " .. tostring(Weapon.MaxAmmo) .. "</dim>" or ""))
                Cfg.Fit()
            end

            Cfg.ChangeHealth = function(Health, MaxHealth)
                Cfg.MaxHealth = MaxHealth or Cfg.MaxHealth
                Cfg.Health = math.clamp(Health, 0, Cfg.MaxHealth)

                Items.HealthRoller.Set(tostring(math.round(Cfg.Health)))
                Items.MaxHealth.Instance.Text = " / " .. tostring(math.round(Cfg.MaxHealth))
                Cfg.UpdateBars()
                Cfg.Fit()
            end

            Cfg.SetDamage = function(Dealt, Taken)
                Cfg.Dealt = Dealt or Cfg.Dealt
                Cfg.Taken = Taken or Cfg.Taken

                Library:SetRich(Items.Dealt, "<accent>" .. math.round(Cfg.Dealt) .. "</accent> dealt")
                Library:SetRich(Items.Ratio, "ratio <text>" .. string.format("%.2f", Cfg.Taken > 0 and Cfg.Dealt / Cfg.Taken or Cfg.Dealt) .. "</text>")
                Library:SetRich(Items.Taken, "taken <text>" .. math.round(Cfg.Taken) .. "</text>")

                Cfg.UpdateBars()
                Cfg.Fit()
            end

            Cfg.AddDamage = function(Amount)
                Cfg.SetDamage(Cfg.Dealt + Amount, Cfg.Taken)
            end

            Cfg.TakeDamage = function(Amount)
                Cfg.SetDamage(Cfg.Dealt, Cfg.Taken + Amount)
            end

            Cfg.SetTarget = function(Target)
                Target = Target or {}

                if Target.Name then
                    Items.Name.Instance.Text = tostring(Target.Name)
                end

                local Picture = Target.Picture or (Target.UserId and "rbxthumb://type=AvatarHeadShot&id=" .. tostring(Target.UserId) .. "&w=150&h=150")

                if Picture and Picture ~= Items.Avatar.Instance.Image then
                    Items.Avatar.Instance.ImageTransparency = 1
                    Items.Avatar.Instance.Image = Picture
                    Items.Avatar:Apply({ImageTransparency = 0})
                end

                if Target.Chips then
                    for _, Chip in Cfg.Chips do
                        Chip.Instance:Destroy()
                    end

                    Cfg.Chips = {}

                    for Index, Text in Target.Chips do
                        local Chip = Items.ChipHolder:CreateChip(Text)

                        Chip.Text = Text
                        Chip.Instance.LayoutOrder = Index
                        Cfg.Chips[Index] = Chip
                    end
                end

                Cfg.Fit()
            end

            Cfg.SetName = function(Name)
                Cfg.SetTarget({Name = Name})
            end

            Cfg.AddChip = function(Text)
                Text = tostring(Text)

                local Chip = Items.ChipHolder:CreateChip(Text)

                Chip.Text = Text
                Chip.Instance.LayoutOrder = #Cfg.Chips + 1
                table.insert(Cfg.Chips, Chip)

                Cfg.Fit()

                return Chip
            end

            Cfg.RemoveChip = function(Index)
                if type(Index) ~= "number" then
                    for Position, Chip in Cfg.Chips do
                        if Chip.Text == tostring(Index) then
                            Index = Position

                            break
                        end
                    end
                end

                local Chip = type(Index) == "number" and Cfg.Chips[Index]

                if not Chip then
                    return
                end

                table.remove(Cfg.Chips, Index)
                Chip.Instance:Destroy()

                for Position, Other in Cfg.Chips do
                    Other.Instance.LayoutOrder = Position
                end

                Cfg.Fit()
            end

            Cfg.ClearChips = function()
                Cfg.SetTarget({Chips = {}})
            end

            Cfg.AddTag = Cfg.AddChip
            Cfg.RemoveTag = Cfg.RemoveChip
            Cfg.ClearTags = Cfg.ClearChips

            Cfg.SetWeaponName = function(Name, Index)
                Index = Index or Cfg.Equipped

                local Weapon = Cfg.Weapons[Index]
                local Slot = Cfg.Slots[Index]

                if not (Weapon and Slot) then
                    return
                end

                Weapon.Name = tostring(Name)
                Slot.Title.Instance.Text = Weapon.Name

                Cfg.Fit()
            end

            Cfg.SetVisible = function(Bool)
                Items.Holder:Fade(Bool == true)
            end

            Library:OnFontChanged(function()
                Services.RunService.RenderStepped:Wait()
                Cfg.Fit(true)
            end)

            Cfg.SetTarget({Name = Data.Name or "Target", UserId = Data.UserId, Picture = Data.Picture, Chips = Data.Chips})
            Cfg.ChangeHealth(Data.Health or 100, Data.MaxHealth or 100)
            Cfg.SetDamage(Data.Dealt or 0, Data.Taken or 0)
            Cfg.SetWeapons(Data.Weapons or {})
            Cfg.Equipped = Data.Equipped or 1
            Cfg.Fit(true)
            Cfg.SetVisible(Data.Visible ~= false)

            task.spawn(function()
                Services.RunService.RenderStepped:Wait()
                Cfg.Fit(true)
            end)

            return TargetHud
        end

        Library.AddCosmeticChanger = function(self, Data)
            Data = Data or {}

            local Viewport = Camera.ViewportSize

            local Cfg = {
                Text = Data.Title or Data.Text or Data.Name or "Cosmetic Changer",
                Flag = Data.Flag or Library:NextFlag(),
                Categories = Data.Categories or {"Skin"},
                Cosmetics = Data.Cosmetics or {},
                Callback = Data.Callback or function() end,
                Size = Data.Size or Offset(440, 626),
                CardSize = Data.CardSize or 92,

                Open = false,
                WeaponQuery = "",
                CosmeticQuery = "",

                Weapons = {},
                Lookup = {},
                Tabs = {},
                Listeners = {},
                Names = setmetatable({}, {__mode = "k"}),
                Items = {},
            }

            Cfg.Size = Offset(math.max(math.min(Cfg.Size.X.Offset, math.floor(Viewport.X) - 40), 300), math.max(math.min(Cfg.Size.Y.Offset, math.floor(Viewport.Y) - GuiInset - 40), 300))
            Cfg.Category = Cfg.Categories[1]

            local Changer = setmetatable(Cfg, Library)
            local Menu = Library.CurrentWindow.Items.Menu.Instance
            local Gap = 6

            local Items = Cfg.Items; do
                Items.Holder = Library:Create("Frame", {Parent = Library.MenuGroup.Instance; Visible = false; BackgroundTransparency = 1; Position = Offset(math.clamp(Menu.Position.X.Offset + Menu.Size.X.Offset + 16, 0, math.max(0, Viewport.X - Cfg.Size.X.Offset)), math.clamp(Menu.Position.Y.Offset, 0, math.max(0, Viewport.Y - Cfg.Size.Y.Offset))); Size = Cfg.Size; ZIndex = 5}):Draggify(Cfg.Flag .. " Position", true)

                if not Mobile then
                    Items.Holder:Resizify(Cfg.Flag .. " Position", Offset(380, 420))
                end

                Items.Clip = Library:Create("Frame", {Parent = Items.Holder.Instance; BackgroundTransparency = 1; ClipsDescendants = true; Position = Offset(-20, -20); Size = Pos(1, 40, 0, 0); ZIndex = 5})
                Items.Changer = Library:Create("Frame", {Parent = Items.Clip.Instance; BackgroundColor3 = Preset.Background; Position = Offset(20, 20); Size = Cfg.Size; ZIndex = 5}):Themify("Background", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.Changer.Instance; CornerRadius = UDim.new(0, 6)})
                Library:Create("UIShadow", {Parent = Items.Changer.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.82})
                Library:Create("UIPadding", {Parent = Items.Changer.Instance; PaddingBottom = UDim.new(0, 10); PaddingLeft = UDim.new(0, 10); PaddingRight = UDim.new(0, 10); PaddingTop = UDim.new(0, 10)})
                Library:Create("UIListLayout", {Parent = Items.Changer.Instance; Padding = UDim.new(0, 8); SortOrder = Enum.SortOrder.LayoutOrder})

                Items.Topbar = Library:Create("Frame", {Parent = Items.Changer.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 20)})
                Library:Create("UIListLayout", {Parent = Items.Topbar.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Items.Logo = Library:Create("ImageLabel", {Parent = Items.Topbar.Instance; LayoutOrder = 1; Image = Library.CurrentWindow.Logo; BackgroundTransparency = 1; Size = Offset(18, 18)}):ApplyLogo(Library.CurrentWindow.Logo)
                Library:Create("UIShadow", {Parent = Items.Logo.Instance; BlurRadius = UDim.new(0, 20); Color = Preset.Accent; Transparency = 0.93}):Themify("Accent", "Color")
                Items.Title = Library:Create("TextLabel", {Parent = Items.Topbar.Instance; LayoutOrder = 2; Text = Cfg.Text; TextXAlignment = Enum.TextXAlignment.Left; TextTruncate = Enum.TextTruncate.AtEnd; BackgroundTransparency = 1; Size = Pos(0, 0, 1, 0)})
                Library:Create("UIPadding", {Parent = Items.Title.Instance; PaddingBottom = UDim.new(0, 2)})
                Library:Create("UIFlexItem", {Parent = Items.Title.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Items.Close = Library:Create("TextButton", {Parent = Items.Topbar.Instance; LayoutOrder = 3; BackgroundTransparency = 1; Size = Pos(0, 9, 1, 0)})
                Items.CloseIcon = Library:Create("ImageLabel", {Parent = Items.Close.Instance; Image = Images.Close; ImageColor3 = Preset.Unselected; AnchorPoint = Vec(0.5, 0.5); BackgroundTransparency = 1; Position = Pos(0.5, 0, 0.5, 0); Size = Offset(9, 9)}):Themify("Unselected", "ImageColor3"):Themify("TextColor", "ImageColor3")

                local Search = Items.Changer:SearchBox({LayoutOrder = 2; Background = "SectionBackground"; Placeholder = "Search weapons..."; Callback = function(Text)
                    Cfg.WeaponQuery = string.lower(Text)
                    Cfg.UpdateVisuals()
                end})

                Items.WeaponSearch = Search.Search
                Items.Weapons = Library:Create("Frame", {Parent = Items.Changer.Instance; LayoutOrder = 3; BackgroundColor3 = Preset.SectionBackground; Size = Pos(1, 0, 0, 158)}):Themify("SectionBackground", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.Weapons.Instance; CornerRadius = UDim.new(0, 4)})
                Library:Create("UIShadow", {Parent = Items.Weapons.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                Library:Create("UIPadding", {Parent = Items.Weapons.Instance; PaddingBottom = UDim.new(0, 8); PaddingLeft = UDim.new(0, 8); PaddingRight = UDim.new(0, 8); PaddingTop = UDim.new(0, 8)})

                Items.Tabs = Library:Create("Frame", {Parent = Items.Changer.Instance; LayoutOrder = 4; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 34)})
                Library:Create("UIListLayout", {Parent = Items.Tabs.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Items.TabHolder = Library:Create("Frame", {Parent = Items.Tabs.Instance; LayoutOrder = 1; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.X; Size = Pos(0, 0, 1, 0)})
                Items.TabIndicator = Library:Create("Frame", {Parent = Items.TabHolder.Instance; BackgroundColor3 = Preset.SectionBackground; ClipsDescendants = true; Size = Pos(0, 0, 1, 0)}):Themify("SectionBackground", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.TabIndicator.Instance; CornerRadius = UDim.new(0, 4)})
                Library:Create("UIShadow", {Parent = Items.TabIndicator.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.82})
                Library:Create("UIGradient", {Parent = Items.TabIndicator.Instance; Rotation = 90; Color = Gradients.Button})
                Items.TabAccent = Library:Create("Frame", {Parent = Items.TabIndicator.Instance; BackgroundColor3 = Preset.Accent; Position = Offset(12, -3); Size = Pos(1, -24, 0, 6)}):Themify("Accent", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.TabAccent.Instance; CornerRadius = UDim.new(0, 2)})
                Library:Create("UIShadow", {Parent = Items.TabAccent.Instance; BlurRadius = UDim.new(0, 10); Color = Preset.Accent; Transparency = 0.85}):Themify("Accent", "Color")
                Library:Create("UIGradient", {Parent = Items.TabAccent.Instance; Color = Gradients.Page})
                Items.TabButtons = Library:Create("Frame", {Parent = Items.TabHolder.Instance; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.X; Size = Pos(0, 0, 1, 0); ZIndex = 2})
                Items.TabLayout = Library:Create("UIListLayout", {Parent = Items.TabButtons.Instance; Padding = UDim.new(0, 4); VerticalFlex = Enum.UIFlexAlignment.Fill; FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})

                for Index, Category in Cfg.Categories do
                    local Tab = {}

                    Tab.Button = Library:Create("TextButton", {Parent = Items.TabButtons.Instance; LayoutOrder = Index; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.X; Size = Pos(0, 0, 1, 0)})
                    Library:Create("UIPadding", {Parent = Tab.Button.Instance; PaddingLeft = UDim.new(0, 12); PaddingRight = UDim.new(0, 12)})
                    Tab.Title = Library:Create("TextLabel", {Parent = Tab.Button.Instance; Text = Category; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.X; Size = Pos(0, 0, 1, 0); RichText = false}):Themify("Unselected", "TextColor3"):Themify("TextColor", "TextColor3")

                    Tab.Button:OnClick(function()
                        Cfg.SetCategory(Category)
                    end)

                    Cfg.Tabs[Category] = Tab
                end

                Items.Randomize = Library:Create("TextButton", {Parent = Items.Tabs.Instance; LayoutOrder = 2; BackgroundColor3 = Preset.OtherBackgrounds; Size = Pos(0, 0, 0, 30)}):Themify("OtherBackgrounds", "BackgroundColor3")
                Library:Create("UIFlexItem", {Parent = Items.Randomize.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Items.Randomize:Box()
                Library:Create("UIPadding", {Parent = Library:Create("TextLabel", {Parent = Items.Randomize.Instance; Text = "Randomize"; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0)}).Instance; PaddingBottom = UDim.new(0, 2)})

                Items.Cosmetics = Library:Create("Frame", {Parent = Items.Changer.Instance; LayoutOrder = 5; BackgroundColor3 = Preset.SectionBackground; Size = Pos(1, 0, 0, 0)}):Themify("SectionBackground", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.Cosmetics.Instance; CornerRadius = UDim.new(0, 4)})
                Library:Create("UIShadow", {Parent = Items.Cosmetics.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                Library:Create("UIPadding", {Parent = Items.Cosmetics.Instance; PaddingBottom = UDim.new(0, 8); PaddingLeft = UDim.new(0, 8); PaddingRight = UDim.new(0, 8); PaddingTop = UDim.new(0, 8)})
                Library:Create("UIFlexItem", {Parent = Items.Cosmetics.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Library:Create("UIListLayout", {Parent = Items.Cosmetics.Instance; Padding = UDim.new(0, 8); SortOrder = Enum.SortOrder.LayoutOrder})

                local CosmeticSearch = Items.Cosmetics:SearchBox({LayoutOrder = 1; Background = "Background"; Size = Pos(1, 0, 0, 30); Placeholder = "Search " .. string.lower(Cfg.Category) .. "s..."; Callback = function(Text)
                    Cfg.CosmeticQuery = string.lower(Text)
                    Cfg.UpdateVisuals()
                end})

                Items.CosmeticInput = CosmeticSearch.Input
                Items.CosmeticArea = Library:Create("Frame", {Parent = Items.Cosmetics.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0)})
                Library:Create("UIFlexItem", {Parent = Items.CosmeticArea.Instance; FlexMode = Enum.UIFlexMode.Fill})

                Items.Buttons = Library:Create("Frame", {Parent = Items.Changer.Instance; LayoutOrder = 6; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 30)})
            end

            local CreateGrid = function(Parent, Hint)
                local Grid = {Entries = {}, Cards = {}, Free = {}, Columns = 1, CellWidth = Cfg.CardSize, CellHeight = Cfg.CardSize}

                Grid.Scroll = Library:Create("ScrollingFrame", {Parent = Parent.Instance; Active = true; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); CanvasSize = Pos(0, 0, 0, 0); ScrollBarThickness = 0; ScrollingDirection = Enum.ScrollingDirection.Y; ElasticBehavior = Enum.ElasticBehavior.Never; TopImage = Images.Scroll; MidImage = Images.Scroll; BottomImage = Images.Scroll})
                Grid.Holder = Library:Create("Frame", {Parent = Grid.Scroll.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0)})
                Grid.Selector = Library:Create("Frame", {Parent = Grid.Holder.Instance; Visible = false; BackgroundTransparency = 1; ZIndex = 3})
                Library:Create("UICorner", {Parent = Grid.Selector.Instance; CornerRadius = UDim.new(0, 4)})
                Library:Create("UIStroke", {Parent = Grid.Selector.Instance; ApplyStrokeMode = Enum.ApplyStrokeMode.Border; BorderOffset = UDim.new(0, -1); Color = Preset.Accent; Transparency = 0.2}):Themify("Accent", "Color")
                Library:Create("UIShadow", {Parent = Grid.Selector.Instance; BlurRadius = UDim.new(0, 10); Color = Preset.Accent; Transparency = 0.88}):Themify("Accent", "Color")
                Grid.Hint = Library:Create("TextLabel", {Parent = Parent.Instance; Visible = false; Text = Hint or ""; TextColor3 = Preset.Unselected; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0)}):Themify("Unselected", "TextColor3")

                local CreateCard = function()
                    local Card = {Hovered = false}

                    Card.Frame = Library:Create("TextButton", {Parent = Grid.Holder.Instance; Visible = false; BackgroundColor3 = Preset.OtherBackgrounds}):Themify("OtherBackgrounds", "BackgroundColor3")
                    Library:Create("UICorner", {Parent = Card.Frame.Instance; CornerRadius = UDim.new(0, 4)})
                    Library:Create("UIGradient", {Parent = Card.Frame.Instance; Rotation = 90; Color = Gradients.Element})
                    Library:Create("UIShadow", {Parent = Card.Frame.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                    Library:Create("UIStroke", {Parent = Card.Frame.Instance; ApplyStrokeMode = Enum.ApplyStrokeMode.Border; BorderOffset = UDim.new(0, -1); Color = Preset.Outline; Transparency = 0.5}):Themify("Outline", "Color")
                    Card.Icon = Library:Create("ImageLabel", {Parent = Card.Frame.Instance; Image = Images.Placeholder; ImageTransparency = 0.6; ScaleType = Enum.ScaleType.Fit; BackgroundTransparency = 1})
                    Card.Title = Library:Create("TextLabel", {Parent = Card.Frame.Instance; Text = ""; TextSize = 13; TextColor3 = Preset.Unselected; TextTruncate = Enum.TextTruncate.AtEnd; AnchorPoint = Vec(0, 1); BackgroundTransparency = 1; Position = Pos(0, 0, 1, 0); Size = Pos(1, 0, 0, 24); RichText = false}):Themify("Unselected", "TextColor3"):Themify("TextColor", "TextColor3")
                    Library:Create("UIPadding", {Parent = Card.Title.Instance; PaddingBottom = UDim.new(0, 5); PaddingLeft = UDim.new(0, 6); PaddingRight = UDim.new(0, 6)})

                    Card.Update = function(Immediate)
                        local Selected = Card.Entry ~= nil and Card.Entry == Grid.Selected

                        Card.Title:Apply({TextColor3 = (Selected or Card.Hovered) and Preset.TextColor or Preset.Unselected}, Immediate)
                    end

                    Card.Bind = function(Entry)
                        Card.Entry = Entry
                        Card.Title.Instance.Text = Entry.Name
                        Card.Icon.Instance.Image = Entry.Icon or Images.Placeholder
                        Card.Icon.Instance.ImageTransparency = Entry.Icon and 0 or 0.6
                        Card.Frame.Instance.Visible = true
                        Card.Update(true)
                    end

                    Card.Frame:OnHover(function()
                        Card.Hovered = true
                        Card.Update()
                    end, function()
                        Card.Hovered = false
                        Card.Update()
                    end)

                    Card.Frame:OnClick(function()
                        if Card.Entry and Grid.OnClick and Grid.Scroll:IsPointInside(Library:GetMousePosition()) then
                            Grid.OnClick(Card.Entry)
                        end
                    end)

                    return Card
                end

                Grid.Release = function(Index)
                    local Card = Grid.Cards[Index]

                    if Card then
                        Grid.Cards[Index] = nil
                        Card.Entry = nil
                        Card.Hovered = false
                        Card.Frame.Instance.Visible = false
                        table.insert(Grid.Free, Card)
                    end
                end

                Grid.Measure = function()
                    local Scroll = Grid.Scroll.Instance
                    local Count = #Grid.Entries
                    local Height = math.floor(Scroll.AbsoluteSize.Y)
                    local Width, Columns, CellWidth, Rows, Total

                    for _, Reserve in {0, 11} do
                        Width = math.floor(Scroll.AbsoluteSize.X) - 2 - Reserve
                        Columns = math.max(1, math.floor((Width + Gap) / (Cfg.CardSize + Gap)))
                        CellWidth = math.max(math.floor((Width - (Columns - 1) * Gap) / Columns), 1)
                        Rows = math.ceil(Count / Columns)
                        Total = Rows > 0 and Rows * (CellWidth + Gap) - Gap + 2 or 0

                        if Total <= Height then
                            break
                        end
                    end

                    local Changed = Columns ~= Grid.Columns or CellWidth ~= Grid.CellWidth

                    Grid.Columns, Grid.CellWidth, Grid.CellHeight = Columns, CellWidth, CellWidth
                    Grid.Holder.Instance.Size = Pos(1, 0, 0, Total)
                    Scroll.CanvasSize = Pos(0, 0, 0, Total)
                    Scroll.ScrollBarThickness = Total > Height and 3 or 0

                    if Changed then
                        for Index in table.clone(Grid.Cards) do
                            Grid.Release(Index)
                        end
                    end
                end

                Grid.PositionOf = function(Index)
                    local Column = (Index - 1) % Grid.Columns
                    local Row = math.floor((Index - 1) / Grid.Columns)

                    return 1 + Column * (Grid.CellWidth + Gap), 1 + Row * (Grid.CellHeight + Gap)
                end

                Grid.Render = function(Immediate)
                    if not Cfg.Open then
                        return
                    end

                    local Scroll = Grid.Scroll.Instance
                    local Step = Grid.CellHeight + Gap
                    local Top = Scroll.CanvasPosition.Y
                    local First = math.max(math.floor(Top / Step) - 1, 0) * Grid.Columns + 1
                    local Last = math.min((math.floor((Top + Scroll.AbsoluteSize.Y) / Step) + 2) * Grid.Columns, #Grid.Entries)
                    local Icon = math.max(math.min(Grid.CellWidth - 24, Grid.CellHeight - 38), 16)

                    for Index, Card in table.clone(Grid.Cards) do
                        if Index < First or Index > Last or Grid.Entries[Index] ~= Card.Entry then
                            Grid.Release(Index)
                        end
                    end

                    for Index = First, Last do
                        local Entry = Grid.Entries[Index]
                        local Card = Grid.Cards[Index]

                        if not Card then
                            Card = table.remove(Grid.Free) or CreateCard()
                            Grid.Cards[Index] = Card
                            Card.Bind(Entry)
                        end

                        local X, Y = Grid.PositionOf(Index)

                        Card.Frame.Instance.Position = Offset(X, Y)
                        Card.Frame.Instance.Size = Offset(Grid.CellWidth, Grid.CellHeight)
                        Card.Icon.Instance.Position = Offset(math.floor((Grid.CellWidth - Icon) / 2), 8)
                        Card.Icon.Instance.Size = Offset(Icon, Icon)
                    end

                    local Selected = Grid.Selected and table.find(Grid.Entries, Grid.Selected)

                    Grid.Selector.Instance.Visible = Selected ~= nil

                    if Selected then
                        local X, Y = Grid.PositionOf(Selected)

                        Grid.Selector:Apply({Position = Offset(X, Y), Size = Offset(Grid.CellWidth, Grid.CellHeight)}, Immediate or not Grid.SelectorShown)
                    end

                    Grid.SelectorShown = Selected ~= nil
                end

                Grid.SetEntries = function(Entries, Selected, Reset)
                    Grid.Entries = Entries
                    Grid.Selected = Selected
                    Grid.Hint.Instance.Visible = #Entries == 0 and Grid.Hint.Instance.Text ~= ""

                    if Reset then
                        Grid.Scroll.Instance.CanvasPosition = Vector2.zero
                        Grid.SelectorShown = false
                    end

                    Grid.Measure()
                    Grid.Render(Reset)

                    for _, Card in Grid.Cards do
                        Card.Update()
                    end
                end

                Grid.Scroll:OnPropertyChange("CanvasPosition", function()
                    Grid.Render(true)
                end)

                Grid.Scroll:OnPropertyChange("AbsoluteSize", function()
                    Grid.Measure()
                    Grid.Render(true)
                end)

                return Grid
            end

            Items.WeaponGrid = CreateGrid(Items.Weapons, "No weapons")
            Items.CosmeticGrid = CreateGrid(Items.CosmeticArea, "Select a weapon")

            Items.Holder:OnPropertyChange("AbsoluteSize", function()
                local Size = Items.Holder.Instance.AbsoluteSize

                Items.Changer.Instance.Size = Offset(Size.X, Size.Y)

                if Cfg.Open and not Cfg.Swiping then
                    Items.Clip.Instance.Size = Pos(1, 40, 1, 40)
                end
            end)

            local Normalize = function(Cosmetic)
                return type(Cosmetic) == "table" and Cosmetic or {Name = tostring(Cosmetic)}
            end

            local GetList = function(Weapon, Category)
                return Weapon.Cosmetics[Category] or Cfg.Cosmetics[Category] or {}
            end

            Cfg.GetCosmetics = function(Weapon, Category)
                Weapon.Entries = Weapon.Entries or {}

                if not Weapon.Entries[Category] then
                    local Cosmetics = {{Name = "Default", Icon = Weapon.Icon}}

                    for _, Cosmetic in GetList(Weapon, Category) do
                        Cosmetics[#Cosmetics + 1] = Normalize(Cosmetic)
                    end

                    Weapon.Entries[Category] = Cosmetics
                end

                return Weapon.Entries[Category]
            end

            Cfg.FindCosmetic = function(Weapon, Category, Name)
                if Name == "Default" then
                    return {Name = "Default", Icon = Weapon.Icon}
                end

                if Name == nil then
                    return nil
                end

                local List = GetList(Weapon, Category)
                local Lookup = Cfg.Names[List]

                if not Lookup then
                    Lookup = {}

                    for _, Cosmetic in List do
                        local Item = Normalize(Cosmetic)

                        Lookup[Item.Name] = Lookup[Item.Name] or Item
                    end

                    Cfg.Names[List] = Lookup
                end

                return Lookup[Name]
            end

            Cfg.UpdateIndicator = function(Immediate)
                local Tab = Cfg.Tabs[Cfg.Category]

                if not Tab then
                    return
                end

                local Button = Tab.Button.Instance

                Items.TabIndicator:Apply({Position = Offset(Button.AbsolutePosition.X - Items.TabButtons.Instance.AbsolutePosition.X, 0), Size = Pos(0, Button.AbsoluteSize.X, 1, 0)}, Immediate or Items.TabIndicator.Instance.AbsoluteSize.X == 0)
            end

            Items.TabLayout:OnPropertyChange("AbsoluteContentSize", function()
                Cfg.UpdateIndicator(true)
            end)

            Cfg.UpdateVisuals = function(Immediate)
                for Category, Tab in Cfg.Tabs do
                    Tab.Title:Apply({TextColor3 = Category == Cfg.Category and Preset.TextColor or Preset.Unselected}, Immediate)
                end

                if not Cfg.Open then
                    return
                end

                Cfg.UpdateIndicator(Immediate)

                local Current = Cfg.Weapon
                local Swapped = Cfg.ShownWeapon ~= Current or Cfg.ShownCategory ~= Cfg.Category
                local Weapons, Cosmetics, Selected = {}, {}, nil

                for _, Weapon in Cfg.Weapons do
                    if Cfg.WeaponQuery == "" or string.find(string.lower(Weapon.Name), Cfg.WeaponQuery, 1, true) then
                        Weapons[#Weapons + 1] = Weapon
                    end
                end

                if Current then
                    for _, Cosmetic in Cfg.GetCosmetics(Current, Cfg.Category) do
                        if Cfg.CosmeticQuery == "" or string.find(string.lower(Cosmetic.Name), Cfg.CosmeticQuery, 1, true) then
                            Cosmetics[#Cosmetics + 1] = Cosmetic

                            if Cosmetic.Name == Current.Selected[Cfg.Category] then
                                Selected = Cosmetic
                            end
                        end
                    end
                end

                Cfg.ShownWeapon = Current
                Cfg.ShownCategory = Cfg.Category

                Items.WeaponGrid.SetEntries(Weapons, Current, false)
                Items.CosmeticGrid.SetEntries(Cosmetics, Selected, Swapped)
            end

            Cfg.Sync = function(Immediate)
                local State = {Weapon = Cfg.Weapon and Cfg.Weapon.Name, Weapons = {}}

                for _, Weapon in Cfg.Weapons do
                    State.Weapons[Weapon.Name] = {Selected = table.clone(Weapon.Selected)}
                end

                Cfg.UpdateVisuals(Immediate)
                Flags[Cfg.Flag]:Set(State)

                for _, Listener in Cfg.Listeners do
                    Listener()
                end
            end

            Cfg.QueueSync = function()
                if Cfg.SyncQueued then
                    return
                end

                Cfg.SyncQueued = true

                task.defer(function()
                    Cfg.SyncQueued = false
                    Cfg.Sync(true)
                end)
            end

            Cfg.Bind = function(Listener)
                table.insert(Cfg.Listeners, Listener)

                Listener()
            end

            Cfg.SetWeapon = function(Name)
                local Weapon = Cfg.Lookup[Name]

                if not Weapon or Weapon == Cfg.Weapon then
                    return
                end

                Cfg.Weapon = Weapon
                Cfg.Sync()
            end

            Cfg.SetCategory = function(Category)
                if Cfg.Category == Category then
                    return
                end

                Cfg.Category = Category
                Items.CosmeticInput.Instance.PlaceholderText = "Search " .. string.lower(Category) .. "s..."
                Cfg.UpdateVisuals()
            end

            Cfg.SetCosmetic = function(Category, Name, WeaponName)
                local Weapon = WeaponName and Cfg.Lookup[WeaponName] or Cfg.Weapon

                if not Weapon or Weapon.Selected[Category] == Name or not Cfg.FindCosmetic(Weapon, Category, Name) then
                    return
                end

                Weapon.Selected[Category] = Name

                FireCallback(Cfg.Callback, Weapon.Name, Weapon.Selected)
                Cfg.Sync()
            end

            Cfg.Randomize = function(Category, WeaponName)
                local Weapon = WeaponName and Cfg.Lookup[WeaponName] or Cfg.Weapon

                if not Weapon then
                    return
                end

                local List = GetList(Weapon, Category)
                local Count = #List + 1
                local Index = math.random(Count)
                local Name = Index == 1 and "Default" or Normalize(List[Index - 1]).Name

                if Count > 1 and Name == Weapon.Selected[Category] then
                    Index = Index % Count + 1
                    Name = Index == 1 and "Default" or Normalize(List[Index - 1]).Name
                end

                Cfg.SetCosmetic(Category, Name, Weapon.Name)
            end

            Cfg.ApplyToAll = function()
                local Current = Cfg.Weapon

                if not Current then
                    return
                end

                for _, Weapon in Cfg.Weapons do
                    if Weapon ~= Current then
                        for _, Category in Cfg.Categories do
                            if Cfg.FindCosmetic(Weapon, Category, Current.Selected[Category]) then
                                Weapon.Selected[Category] = Current.Selected[Category]
                            end
                        end

                        FireCallback(Cfg.Callback, Weapon.Name, Weapon.Selected)
                    end
                end

                Cfg.Sync()
            end

            Cfg.RandomizeAll = function()
                for _, Weapon in Cfg.Weapons do
                    for _, Category in Cfg.Categories do
                        Cfg.Randomize(Category, Weapon.Name)
                    end
                end
            end

            Cfg.Set = function(State)
                if type(State) ~= "table" then
                    return
                end

                local Saved = type(State.Weapons) == "table" and State.Weapons or {}

                for _, Weapon in Cfg.Weapons do
                    local Entry = type(Saved[Weapon.Name]) == "table" and Saved[Weapon.Name] or {}
                    local Selected = type(Entry.Selected) == "table" and Entry.Selected or {}
                    local Changed = false

                    for _, Category in Cfg.Categories do
                        local Name = Cfg.FindCosmetic(Weapon, Category, Selected[Category]) and Selected[Category] or "Default"

                        Changed = Changed or Weapon.Selected[Category] ~= Name
                        Weapon.Selected[Category] = Name
                    end

                    if Changed then
                        FireCallback(Cfg.Callback, Weapon.Name, Weapon.Selected)
                    end
                end

                Cfg.Sync(Library.LoadingConfig)
            end

            Cfg.SetVisible = function(Bool)
                Bool = Bool == true

                if Cfg.Open == Bool then
                    return
                end

                Cfg.Open = Bool
                Cfg.Swiping = true

                if Bool then
                    Items.Holder.Instance.Visible = true
                    Items.Clip.Instance.Size = Pos(1, 40, 0, 0)

                    task.spawn(function()
                        Services.RunService.RenderStepped:Wait()

                        if Cfg.Open then
                            Cfg.UpdateVisuals(true)
                        end
                    end)
                end

                Items.Clip:Tween({Size = Pos(1, 40, Bool and 1 or 0, Bool and 40 or 0)}).Completed:Connect(function()
                    if Cfg.Open == Bool then
                        Cfg.Swiping = false
                    end

                    if not Cfg.Open then
                        Items.Holder.Instance.Visible = false
                    end
                end)
            end

            Cfg.Close = function()
                if Cfg.Toggle then
                    Cfg.Toggle.Set(false)
                else
                    Cfg.SetVisible(false)
                end
            end

            Items.WeaponGrid.OnClick = function(Weapon)
                Cfg.SetWeapon(Weapon.Name)
            end

            Items.CosmeticGrid.OnClick = function(Cosmetic)
                Cfg.SetCosmetic(Cfg.Category, Cosmetic.Name)
            end

            local ButtonRow = setmetatable({Items = {Elements = Items.Buttons}}, Library)
            local First = ButtonRow:AddButton({Text = "Apply To All", Callback = Cfg.ApplyToAll})

            First:AddButton({Text = "Randomize All", Callback = Cfg.RandomizeAll}):AddButton({Text = "Reset Defaults", Confirmation = true, Callback = function()
                Cfg.Set({Weapon = Cfg.Weapon and Cfg.Weapon.Name})
            end})

            First.Items.Object.Instance.Size = Pos(1, 0, 1, 0)

            Items.Randomize:OnClick(function()
                local Fill = Library:GetFill()
                local Outline = Items.Randomize.Instance

                Fill.Title.Instance.Text = "Randomize"
                Fill.Title.Instance.Size = Offset(Outline.AbsoluteSize.X, Outline.AbsoluteSize.Y)
                Fill.Frame.Instance.Size = Pos(1, 0, 1, 0)
                Fill.Frame.Instance.Parent = Outline
                Fill.Frame:Tween({Size = Pos(0, 0, 1, 0)}, TweenInfo.new(Library.TweeningSpeed * 1.25, Library.EasingStyle, Enum.EasingDirection.InOut)).Completed:Connect(function()
                    Fill.Frame.Instance.Parent = Library.Other.Instance
                    table.insert(Library.FillPool, Fill)
                end)

                Cfg.Randomize(Cfg.Category)
            end)

            Items.Close:OnHover(function()
                Items.CloseIcon:Apply({ImageColor3 = Preset.TextColor})
            end, function()
                Items.CloseIcon:Apply({ImageColor3 = Preset.Unselected})
            end)

            Items.Close:OnClick(function()
                Cfg.Close()
            end)

            Library:RegisterThemeRefresh(function()
                for Category, Tab in Cfg.Tabs do
                    Tab.Title.Instance.TextColor3 = Category == Cfg.Category and Preset.TextColor or Preset.Unselected
                end

                for _, Grid in {Items.WeaponGrid, Items.CosmeticGrid} do
                    for _, Card in Grid.Cards do
                        Card.Update(true)
                    end
                end
            end)

            ConfigFlags[Cfg.Flag] = Cfg.Set

            for _, Weapon in Data.Weapons or {} do
                Changer:AddWeapon(Weapon)
            end

            Cfg.Sync(true)

            return Changer
        end

        Library.AddWeapon = function(self, Data)
            Data = Data or {}

            local Cfg = {
                Name = Data.Name or Data.Text or "Weapon",
                Icon = Data.Icon,
                Cosmetics = Data.Cosmetics or {},
                Selected = {},
            }

            for _, Category in self.Categories do
                Cfg.Selected[Category] = "Default"
            end

            table.insert(self.Weapons, Cfg)

            self.Lookup[Cfg.Name] = Cfg
            self.QueueSync()

            return Cfg
        end

        Library.AddCosmeticToggle = function(self, Data)
            local Changer = Data.Changer or Data.CosmeticChanger

            Changer.Toggle = self:AddToggle({Text = Data.Text or Data.Title or Changer.Text, Description = Data.Description, Flag = Data.Flag or Changer.Flag .. " Open_ignore", Default = Data.Default, Callback = function(Bool)
                Changer.SetVisible(Bool)
            end})

            return Changer.Toggle
        end

        Library.AddServerBrowser = function(self, Data)
            Data = Data or {}

            local Page = self
            local Link = Data.Link or "relixend.com"

            local Cfg = {
                PlaceId = Data.PlaceId or game.PlaceId,
                Premium = Data.Premium ~= false,
                Region = Data.Region,
                Callback = Data.Callback or function() end,

                Sort = "Players",
                Query = "",
                Servers = {},
                Rows = {},
                FetchId = 0,
                Items = {},
            }

            local Browser = setmetatable(Cfg, Library)
            local PageFrame = Page.Items.Page.Instance

            for _, Column in Page.Items.Columns do
                Column.Instance.Visible = false
            end

            PageFrame.AutomaticCanvasSize = Enum.AutomaticSize.None
            PageFrame.CanvasSize = Pos(0, 0, 0, 0)
            PageFrame.ScrollingEnabled = false

            local Items = Cfg.Items; do
                Items.Holder = Library:Create("Frame", {Parent = PageFrame; LayoutOrder = 10; BackgroundTransparency = 1; Size = Pos(0, 0, 1, 0)})
                Library:Create("UIListLayout", {Parent = Items.Holder.Instance; ItemLineAlignment = Enum.ItemLineAlignment.Stretch; Padding = UDim.new(0, 10); SortOrder = Enum.SortOrder.LayoutOrder})

                local CreateSection = function(Title, LayoutOrder)
                    local Section = Library:Create("Frame", {Parent = Items.Holder.Instance; LayoutOrder = LayoutOrder; BackgroundColor3 = Preset.SectionBackground; Size = Pos(1, 0, 0, 0)}):Themify("SectionBackground", "BackgroundColor3")
                    Library:Create("UICorner", {Parent = Section.Instance; CornerRadius = UDim.new(0, 4)})
                    Library:Create("UIPadding", {Parent = Section.Instance; PaddingLeft = UDim.new(0, 8); PaddingRight = UDim.new(0, 8)})
                    Library:Create("UIListLayout", {Parent = Section.Instance; SortOrder = Enum.SortOrder.LayoutOrder})
                    Library:Create("UIShadow", {Parent = Section.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                    Library:Create("UIFlexItem", {Parent = Section.Instance; FlexMode = Enum.UIFlexMode.Fill})

                    local Topbar = Library:Create("Frame", {Parent = Section.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 28)})
                    Library:Create("UIListLayout", {Parent = Topbar.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                    Library:Create("UIPadding", {Parent = Topbar.Instance; PaddingBottom = UDim.new(0, 6); PaddingTop = UDim.new(0, 6)})
                    Section.Title = Library:Create("TextLabel", {Parent = Topbar.Instance; LayoutOrder = 1; Text = ""; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; Size = Pos(0, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                    Library:Create("UIFlexItem", {Parent = Section.Title.Instance; FlexMode = Enum.UIFlexMode.Fill})
                    Library:SetRich(Section.Title, Title)
                    Library:Create("Frame", {Parent = Section.Instance; LayoutOrder = 2; BackgroundColor3 = Preset.Outline; Size = Pos(1, 0, 0, 1)}):Themify("Outline", "BackgroundColor3")

                    Section.Elements = Library:Create("Frame", {Parent = Section.Instance; LayoutOrder = 3; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0)})
                    Library:Create("UIFlexItem", {Parent = Section.Elements.Instance; FlexMode = Enum.UIFlexMode.Fill})
                    Library:Create("UIPadding", {Parent = Section.Elements.Instance; PaddingBottom = UDim.new(0, 8); PaddingTop = UDim.new(0, 9)})

                    return Section
                end

                if not Cfg.Premium then
                    local Section = CreateSection("Servers <accent>(Premium)</accent>", 1)

                    Library:Create("UIListLayout", {Parent = Section.Elements.Instance; HorizontalAlignment = Enum.HorizontalAlignment.Center; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                    Library:Create("UIPadding", {Parent = Library:Create("TextLabel", {Parent = Section.Elements.Instance; LayoutOrder = 1; Text = Data.PremiumTitle or "Server browser is a Premium feature."; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY}).Instance; PaddingBottom = UDim.new(0, 5)})

                    local Description = Library:Create("TextLabel", {Parent = Section.Elements.Instance; LayoutOrder = 2; Text = ""; TextSize = 13; TextColor3 = Preset.Unselected; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY}):Themify("Unselected", "TextColor3")

                    Library:Create("UIPadding", {Parent = Description.Instance; PaddingBottom = UDim.new(0, 2); PaddingTop = UDim.new(0, 4)})
                    Library:SetRich(Description, Data.PremiumDescription or ("Buy Premium at <accent>" .. Link .. "</accent>"))
                    Library:Create("Frame", {Parent = Section.Elements.Instance; LayoutOrder = 3; BackgroundTransparency = 1; Size = Offset(1, 16)})

                    Items.Unlock = Library:Create("TextButton", {Parent = Section.Elements.Instance; LayoutOrder = 4; BackgroundColor3 = Preset.Accent; Size = Offset(180, 34)}):Themify("Accent", "BackgroundColor3")
                    Library:Create("UICorner", {Parent = Items.Unlock.Instance; CornerRadius = UDim.new(0, 4)})
                    Library:Create("UIPadding", {Parent = Library:Create("TextLabel", {Parent = Items.Unlock.Instance; Text = Data.UnlockText or "Unlock Premium"; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0)}).Instance; PaddingBottom = UDim.new(0, 2)})
                    Library:Create("UIShadow", {Parent = Items.Unlock.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                    Library:Create("UIGradient", {Parent = Items.Unlock.Instance; Rotation = 90; Color = Gradients.Fill})
                    Library:Create("UIShadow", {Parent = Items.Unlock.Instance; BlurRadius = UDim.new(0, 10); Color = Preset.Accent; Transparency = 0.85}):Themify("Accent", "Color")

                    Items.Unlock:OnClick(function()
                        if Data.Unlock then
                            Data.Unlock()

                            return
                        end

                        setclipboard("https://" .. Link)
                        Library:Notify({Title = "Link Copied", Description = "Copied <accent>" .. Link .. "</accent> to your clipboard", Duration = 3})
                    end)

                    return Browser
                end

                Items.Filters = Library:Create("Frame", {Parent = Items.Holder.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 34)})
                Library:Create("UIListLayout", {Parent = Items.Filters.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})

                Items.Filters:SearchBox({LayoutOrder = 1; Fill = true; Size = Pos(0, 0, 1, 0); Background = "SectionBackground"; Placeholder = "Search by job id..."; Callback = function(Text)
                    Cfg.Query = string.lower(Text)
                    Cfg.Render()
                end})

                Items.Outline = Library:Create("TextButton", {Parent = Items.Filters.Instance; LayoutOrder = 2; BackgroundColor3 = Preset.OtherBackgrounds; Size = Pos(0, 150, 1, 0)}):Themify("OtherBackgrounds", "BackgroundColor3")
                Library:Create("UIListLayout", {Parent = Items.Outline.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Library:Create("UIPadding", {Parent = Items.Outline.Instance; PaddingLeft = UDim.new(0, 9); PaddingRight = UDim.new(0, 10)})
                Items.Outline:Box()
                Items.SortValue = Library:Create("TextLabel", {Parent = Items.Outline.Instance; LayoutOrder = 1; Text = ""; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; Size = Pos(0, 0, 1, 0)})
                Library:Create("UIFlexItem", {Parent = Items.SortValue.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Library:Create("UIPadding", {Parent = Items.SortValue.Instance; PaddingBottom = UDim.new(0, 2); PaddingLeft = UDim.new(0, -1)})
                Items.SortArrowHolder = Library:Create("Frame", {Parent = Items.Outline.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(0, 7, 1, 0)})
                Items.SortArrow = Library:Create("ImageLabel", {Parent = Items.SortArrowHolder.Instance; Image = Images.Arrow; ImageColor3 = Preset.Unselected; AnchorPoint = Vec(0.5, 0.5); BackgroundTransparency = 1; Position = Pos(0.5, 0, 0.5, 0); Size = Offset(7, 13)}):Themify("Unselected", "ImageColor3"):Themify("Accent", "ImageColor3")
                Library:Create("UIShadow", {Parent = Items.SortArrow.Instance; BlurRadius = UDim.new(0, 5); Transparency = 0.86})

                Items.Refresh = Library:Create("TextButton", {Parent = Items.Filters.Instance; LayoutOrder = 3; BackgroundColor3 = Preset.OtherBackgrounds; Size = Pos(0, 90, 1, 0)}):Themify("OtherBackgrounds", "BackgroundColor3")
                Items.Refresh:Box()
                Library:Create("UIPadding", {Parent = Library:Create("TextLabel", {Parent = Items.Refresh.Instance; Text = "Refresh"; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0)}).Instance; PaddingBottom = UDim.new(0, 2)})

                Items.Section = CreateSection("Servers <dim>(0)</dim>", 2)
                Library:Create("UIListLayout", {Parent = Items.Section.Elements.Instance; Padding = UDim.new(0, 4); SortOrder = Enum.SortOrder.LayoutOrder})

                Items.Header = Library:Create("Frame", {Parent = Items.Section.Elements.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 18)})
                Library:Create("UIListLayout", {Parent = Items.Header.Instance; Padding = UDim.new(0, 10); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Library:Create("UIPadding", {Parent = Items.Header.Instance; PaddingLeft = UDim.new(0, 10); PaddingRight = UDim.new(0, 4)})

                for Index, Column in {{"Server", 0}, {"Players", 120}, {"Ping", 60}, {"", 70}} do
                    local Label = Library:Create("TextLabel", {Parent = Items.Header.Instance; LayoutOrder = Index; Text = Column[1]; TextSize = 13; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; Size = Pos(0, Column[2], 1, 0)}):Themify("Unselected", "TextColor3")

                    Library:Create("UIPadding", {Parent = Label.Instance; PaddingBottom = UDim.new(0, 2)})

                    if Column[2] == 0 then
                        Library:Create("UIFlexItem", {Parent = Label.Instance; FlexMode = Enum.UIFlexMode.Fill})
                    end
                end

                Items.Rows = Library:Create("ScrollingFrame", {Parent = Items.Section.Elements.Instance; LayoutOrder = 2; Active = true; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticCanvasSize = Enum.AutomaticSize.Y; CanvasSize = Pos(0, 0, 0, 0); ScrollBarThickness = 0; ScrollingDirection = Enum.ScrollingDirection.Y; ElasticBehavior = Enum.ElasticBehavior.Never})
                Library:Create("UIFlexItem", {Parent = Items.Rows.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Library:Create("UIListLayout", {Parent = Items.Rows.Instance; Padding = UDim.new(0, 4); SortOrder = Enum.SortOrder.LayoutOrder})
            end

            local CreateRow = function(Index)
                local Row = {}

                Row.Frame = Library:Create("Frame", {Parent = Items.Rows.Instance; LayoutOrder = Index; BackgroundColor3 = Preset.OtherBackgrounds; ClipsDescendants = true; Size = Pos(1, 0, 0, 34)}):Themify("OtherBackgrounds", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Row.Frame.Instance; CornerRadius = UDim.new(0, 4)})
                Library:Create("UIGradient", {Parent = Row.Frame.Instance; Rotation = 90; Color = Gradients.Element})
                Library:Create("UIShadow", {Parent = Row.Frame.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                Row.Accent = Library:Create("Frame", {Parent = Row.Frame.Instance; Visible = false; BackgroundColor3 = Preset.Accent; Position = Offset(-3, 10); Size = Offset(6, 15); ZIndex = 2}):Themify("Accent", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Row.Accent.Instance; CornerRadius = UDim.new(0, 2)})
                Library:Create("UIShadow", {Parent = Row.Accent.Instance; BlurRadius = UDim.new(0, 5); Color = Preset.Accent; Transparency = 0.84}):Themify("Accent", "Color")
                Library:Create("UIGradient", {Parent = Row.Accent.Instance; Rotation = 90; Color = Gradients.Bar})

                Row.Content = Library:Create("Frame", {Parent = Row.Frame.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0)})
                Library:Create("UIListLayout", {Parent = Row.Content.Instance; Padding = UDim.new(0, 10); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Row.Padding = Library:Create("UIPadding", {Parent = Row.Content.Instance; PaddingLeft = UDim.new(0, 10); PaddingRight = UDim.new(0, 4)})
                Row.Server = Library:Create("TextLabel", {Parent = Row.Content.Instance; LayoutOrder = 1; Text = ""; TextXAlignment = Enum.TextXAlignment.Left; TextTruncate = Enum.TextTruncate.AtEnd; BackgroundTransparency = 1; Size = Pos(0, 0, 1, 0)})
                Library:Create("UIPadding", {Parent = Row.Server.Instance; PaddingBottom = UDim.new(0, 2)})
                Library:Create("UIFlexItem", {Parent = Row.Server.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Row.Players = Library:Create("Frame", {Parent = Row.Content.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(0, 120, 1, 0)})
                Library:Create("UIListLayout", {Parent = Row.Players.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Row.Count = Library:Create("TextLabel", {Parent = Row.Players.Instance; LayoutOrder = 1; Text = ""; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; Size = Pos(0, 42, 1, 0)})
                Library:Create("UIPadding", {Parent = Row.Count.Instance; PaddingBottom = UDim.new(0, 2)})
                Row.Bar = Library:Create("Frame", {Parent = Row.Players.Instance; LayoutOrder = 2; BackgroundColor3 = Preset.Background; Size = Pos(0, 0, 0, 4)}):Themify("Background", "BackgroundColor3")
                Library:Create("UIFlexItem", {Parent = Row.Bar.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Library:Create("UICorner", {Parent = Row.Bar.Instance; CornerRadius = UDim.new(1, 0)})
                Row.Fill = Library:Create("Frame", {Parent = Row.Bar.Instance; BackgroundColor3 = Preset.Accent; Size = Pos(0, 0, 1, 0)}):Themify("Accent", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Row.Fill.Instance; CornerRadius = UDim.new(1, 0)})
                Library:Create("UIGradient", {Parent = Row.Fill.Instance; Color = Gradients.Fill})
                Row.Ping = Library:Create("TextLabel", {Parent = Row.Content.Instance; LayoutOrder = 3; Text = ""; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; Size = Pos(0, 60, 1, 0)})
                Library:Create("UIPadding", {Parent = Row.Ping.Instance; PaddingBottom = UDim.new(0, 2)})
                Row.Join = Library:Create("TextButton", {Parent = Row.Content.Instance; LayoutOrder = 4; BackgroundColor3 = Preset.Accent; Size = Pos(0, 70, 0, 26)}):Themify("Accent", "BackgroundColor3"):Themify("Background", "BackgroundColor3"):Themify("OtherBackgrounds", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Row.Join.Instance; CornerRadius = UDim.new(0, 4)})
                Row.JoinTitle = Library:Create("TextLabel", {Parent = Row.Join.Instance; Text = "Join"; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0)}):Themify("Unselected", "TextColor3")
                Library:Create("UIPadding", {Parent = Row.JoinTitle.Instance; PaddingBottom = UDim.new(0, 2)})
                Row.JoinGradient = Library:Create("UIGradient", {Parent = Row.Join.Instance; Rotation = 90; Color = Gradients.Fill})
                Row.JoinShadow = Library:Create("UIShadow", {Parent = Row.Join.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                Row.JoinGlow = Library:Create("UIShadow", {Parent = Row.Join.Instance; BlurRadius = UDim.new(0, 10); Color = Preset.Accent; Transparency = 0.85}):Themify("Accent", "Color")
                Row.JoinStroke = Library:Create("UIStroke", {Parent = Row.Join.Instance; ApplyStrokeMode = Enum.ApplyStrokeMode.Border; BorderOffset = UDim.new(0, -1); Color = Preset.Outline; Transparency = 0.5}):Themify("Outline", "Color")
                Row.JoinInline = Library:Create("UIStroke", {Parent = Row.Join.Instance; ApplyStrokeMode = Enum.ApplyStrokeMode.Border; BorderOffset = UDim.new(0, -2); Color = Preset.Outline; Transparency = 0.88}):Themify("Outline", "Color")

                Row.Join:OnClick(function()
                    if Row.Data then
                        Cfg.Join(Row.Data)
                    end
                end)

                return Row
            end

            Cfg.Join = function(Server)
                if Server.Id == game.JobId then
                    Library:Notify({Title = "Server Browser", Description = "You are already in this server", Duration = 2})

                    return
                end

                if Server.Playing >= Server.MaxPlayers then
                    Library:Notify({Title = "Server Browser", Description = "This server is full", Duration = 2})

                    return
                end

                FireCallback(Cfg.Callback, Server)
                Library:Notify({Title = "Joining Server", Description = "Teleporting to <accent>#" .. string.sub(Server.Id, 1, 6) .. "</accent>", Duration = 3})
                Services.TeleportService:TeleportToPlaceInstance(Cfg.PlaceId, Server.Id, LocalPlayer)
            end

            Cfg.Render = function()
                local Shown = {}

                for _, Server in Cfg.Servers do
                    local Name = string.lower((Cfg.Region and Cfg.Region(Server) .. " " or "") .. Server.Id)

                    if Cfg.Query == "" or string.find(Name, Cfg.Query, 1, true) then
                        Shown[#Shown + 1] = Server
                    end
                end

                table.sort(Shown, function(A, B)
                    if (A.Id == game.JobId) ~= (B.Id == game.JobId) then
                        return A.Id == game.JobId
                    end

                    if Cfg.Sort == "Ping" then
                        return A.Ping < B.Ping
                    end

                    return A.Playing > B.Playing
                end)

                for Index, Server in Shown do
                    local Row = Cfg.Rows[Index] or CreateRow(Index)
                    local Current = Server.Id == game.JobId
                    local Full = not Current and Server.Playing >= Server.MaxPlayers

                    Cfg.Rows[Index] = Row
                    Row.Data = Server

                    Row.Frame.Instance.Visible = true
                    Row.Accent.Instance.Visible = Current
                    Row.Padding.Instance.PaddingLeft = UDim.new(0, Current and 11 or 10)

                    Library:SetRich(Row.Server, Cfg.Region and (Cfg.Region(Server) .. "  <dim>" .. Server.Id .. "</dim>") or Server.Id)
                    Library:SetRich(Row.Count, Server.Playing .. "<dim>/" .. Server.MaxPlayers .. "</dim>")
                    Library:SetRich(Row.Ping, Server.Ping .. " <dim>ms</dim>")

                    Row.Fill.Instance.Size = Pos(Server.MaxPlayers > 0 and Server.Playing / Server.MaxPlayers or 0, 0, 1, 0)

                    Row.Join.Instance.BackgroundColor3 = Current and Preset.OtherBackgrounds or (Full and Preset.Background or Preset.Accent)
                    Row.Join.Instance.BackgroundTransparency = Current and 1 or 0
                    Row.JoinTitle.Instance.Text = Current and "Current" or (Full and "Full" or "Join")
                    Row.JoinTitle.Instance.TextColor3 = (Current or Full) and Preset.Unselected or Preset.TextColor
                    Row.JoinGradient.Instance.Color = (Current or Full) and Gradients.Element or Gradients.Fill
                    Row.JoinShadow.Instance.Enabled = not Current
                    Row.JoinGlow.Instance.Enabled = not (Current or Full)
                    Row.JoinStroke.Instance.Enabled = Current or Full
                    Row.JoinInline.Instance.Enabled = Current or Full
                end

                for Index = #Shown + 1, #Cfg.Rows do
                    Cfg.Rows[Index].Frame.Instance.Visible = false
                    Cfg.Rows[Index].Data = nil
                end

                Library:SetRich(Items.Section.Title, "Servers <dim>(" .. (Cfg.Status or #Shown) .. ")</dim>")
            end

            Cfg.Fetch = function()
                Cfg.FetchId += 1
                Cfg.Status = "Loading"
                Cfg.Render()

                local Id = Cfg.FetchId

                task.spawn(function()
                    local Response = request({Url = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&excludeFullGames=false&limit=100", Cfg.PlaceId), Method = "GET"})

                    if Id ~= Cfg.FetchId then
                        return
                    end

                    if not Response or Response.StatusCode ~= 200 then
                        Cfg.Status = "Failed"
                        Cfg.Render()

                        return
                    end

                    local Body = Services.HttpService:JSONDecode(Response.Body)
                    local Servers = {}

                    for _, Server in Body.data or {} do
                        Servers[#Servers + 1] = {Id = Server.id, Playing = Server.playing or 0, MaxPlayers = Server.maxPlayers or 0, Ping = Server.ping or 0, Fps = math.round(Server.fps or 0)}
                    end

                    Cfg.Servers = Servers
                    Cfg.Status = nil
                    Cfg.Render()
                end)
            end

            Cfg.SortDropdown = {
                Options = {"Players", "Ping"},
                MaxOptions = 2,
                ScrollBarThickness = 0,
                Items = {Outline = Items.Outline},

                IsSelected = function(Text)
                    return Cfg.Sort == Text
                end,

                Select = function(Text)
                    Cfg.Sort = Text
                    Library:SetRich(Items.SortValue, "Sort: <dim>" .. Text .. "</dim>")
                    Cfg.Render()
                    Library:GetDropdownPopup().Close()
                end,

                OnClose = function()
                    Items.SortArrow:Apply({Rotation = 0, ImageColor3 = Preset.Unselected})
                end,
            }

            Items.Outline:OnClick(function()
                local Popup = Library:GetDropdownPopup()

                if Popup.Open and Popup.Owner == Cfg.SortDropdown then
                    Popup.Close()

                    return
                end

                Popup.Show(Cfg.SortDropdown)
                Items.SortArrow:Apply({Rotation = 90, ImageColor3 = Preset.Accent})
            end)

            Items.Refresh:OnClick(function()
                local Fill = Library:GetFill()
                local Outline = Items.Refresh.Instance

                Fill.Title.Instance.Text = "Refresh"
                Fill.Title.Instance.Size = Offset(Outline.AbsoluteSize.X, Outline.AbsoluteSize.Y)
                Fill.Frame.Instance.Size = Pos(1, 0, 1, 0)
                Fill.Frame.Instance.Parent = Outline
                Fill.Frame:Tween({Size = Pos(0, 0, 1, 0)}, TweenInfo.new(Library.TweeningSpeed * 1.25, Library.EasingStyle, Enum.EasingDirection.InOut)).Completed:Connect(function()
                    Fill.Frame.Instance.Parent = Library.Other.Instance
                    table.insert(Library.FillPool, Fill)
                end)

                Cfg.Fetch()
            end)

            Library:SetRich(Items.SortValue, "Sort: <dim>Players</dim>")

            Cfg.Fetch()

            return Browser
        end

        Library.AddCloudConfigs = function(self, Data)
            Data = Data or {}

            local Page = self
            local Link = Data.Link or "relixend.com"
            local Sort = Data.Sort or "Updated"
            local Descending = Data.Descending

            if Descending == nil then
                Descending = Sort == "Updated"
            end

            local Cfg = {
                Premium = Data.Premium == true,
                PremiumName = Data.PremiumName or "Premium",
                CanSell = Data.CanSell == true,
                Callbacks = {Load = Data.Load, Download = Data.Download, Like = Data.Like, Create = Data.Create, Update = Data.Update, Edit = Data.Edit, Purchase = Data.Purchase, Showcase = Data.Showcase},

                Configs = {},
                Shown = {},
                Dismissed = {},
                Query = "",
                Filter = "All Configs",
                Sort = Sort,
                Descending = Descending,
                Current = 1,
                PageCount = 1,
                PageSize = 8,
                OrderCount = 0,

                Rows = {},
                Columns = {},
                PageButtons = {},
                Ellipses = {},
                Chips = {},
                Items = {},
            }

            local Cloud = setmetatable(Cfg, Library)
            local PageFrame = Page.Items.Page.Instance

            for _, Column in Page.Items.Columns do
                Column.Instance.Visible = false
            end

            PageFrame.AutomaticCanvasSize = Enum.AutomaticSize.None
            PageFrame.CanvasSize = Pos(0, 0, 0, 0)
            PageFrame.ScrollingEnabled = false

            local FormatNumber = function(Number)
                local Text = string.reverse((string.gsub(string.reverse(tostring(math.floor(Number))), "(%d%d%d)", "%1,")))

                return (string.gsub(Text, "^,", ""))
            end

            local DateKey = function(Value)
                if type(Value) == "number" then
                    return Value
                end

                local Month, Day, Year = string.match(tostring(Value), "(%d+)/(%d+)/(%d+)")

                if not Month then
                    return 0
                end

                Year = tonumber(Year)

                return os.time({year = Year < 100 and Year + 2000 or Year, month = tonumber(Month), day = tonumber(Day), hour = 12})
            end

            local DateText = function(Value)
                return type(Value) == "number" and os.date("%m/%d/%y", Value) or tostring(Value)
            end

            local Headshot = function(UserId, Size)
                return string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=%d&h=%d", UserId, Size, Size)
            end

            local AvatarCache = {}
            local ResolveHttpAvatar = function(Url)
                if type(Url) ~= "string" or Url == "" then
                    return nil
                end
                if string.match(Url, "^rbx") then
                    return Url
                end
                if AvatarCache[Url] then
                    return AvatarCache[Url]
                end
                if not string.match(Url, "^https?://") or type(request) ~= "function" or type(getcustomasset) ~= "function" or type(writefile) ~= "function" then
                    return nil
                end
                local Ok, Asset = pcall(function()
                    local Response = request({ Url = Url, Method = "GET" })
                    if not Response or Response.StatusCode ~= 200 or type(Response.Body) ~= "string" or #Response.Body < 32 then
                        return nil
                    end
                    local Path = (Library.Directory or "solix") .. "/CloudAvatar_" .. tostring(string.len(Url)) .. "_" .. string.gsub(string.sub(Url, -24), "[^%w]", "") .. ".png"
                    writefile(Path, Response.Body)
                    return getcustomasset(Path)
                end)
                if Ok == true and type(Asset) == "string" and Asset ~= "" then
                    AvatarCache[Url] = Asset
                    return Asset
                end
                return nil
            end

            local AvatarImage = function(Config, Size)
                local Picture = Config and (Config.Picture or Config.AvatarUrl)
                if type(Picture) == "string" and Picture ~= "" then
                    local Resolved = ResolveHttpAvatar(Picture)
                    if Resolved then
                        return Resolved
                    end
                end
                return Headshot(tonumber(Config and Config.UserId) or 1, Size or 48)
            end

            local Normalize = function(Config)
                Cfg.OrderCount += 1

                Config.Name = tostring(Config.Name or Config.Title or "Config")
                Config.Creator = tostring(Config.Creator or Config.Author or "Unknown Solix User")
                if Config.Creator == "" or Config.Creator == "You" or Config.Creator == "Solix creator" then
                    Config.Creator = "Unknown Solix User"
                end
                Config.UserId = tonumber(Config.UserId) or 1
                if type(Config.Picture) == "string" and Config.Picture == "" then
                    Config.Picture = nil
                end
                Config.Description = tostring(Config.Description or "")
                Config.Tags = Config.Tags or {}
                Config.Likes = tonumber(Config.Likes) or 0
                Config.Downloads = tonumber(Config.Downloads) or 0
                Config.Updated = Config.Updated or os.time()
                Config.Order = Config.Order or Cfg.OrderCount
                Config.PriceUnits = tonumber(Config.PriceUnits) or 0
                Config.Paid = Config.Paid == true or Config.PriceUnits > 0
                Config.Purchases = tonumber(Config.Purchases or Config.Downloads) or 0
                Config.Own = Config.Own == true
                Config.Owned = Config.Owned == true or Config.Own
                Config.Shop = Config.Shop == true
                Config.Images = Config.Images or {}
                Config.Showcase = tostring(Config.Showcase or "")

                return Config
            end

            local Items = Cfg.Items; do
                Items.Holder = Library:Create("Frame", {Parent = PageFrame; LayoutOrder = 10; BackgroundTransparency = 1; Size = Pos(0, 0, 1, 0)})
                Library:Create("UIListLayout", {Parent = Items.Holder.Instance; Padding = UDim.new(0, 10); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder})

                local CreatePanel = function(LayoutOrder)
                    local Panel = Library:Create("Frame", {Parent = Items.Holder.Instance; LayoutOrder = LayoutOrder; BackgroundColor3 = Preset.SectionBackground; Size = Pos(0, 0, 1, 0)}):Themify("SectionBackground", "BackgroundColor3")
                    Library:Create("UICorner", {Parent = Panel.Instance; CornerRadius = UDim.new(0, 4)})
                    Library:Create("UIPadding", {Parent = Panel.Instance; PaddingLeft = UDim.new(0, 8); PaddingRight = UDim.new(0, 8)})
                    Library:Create("UIListLayout", {Parent = Panel.Instance; SortOrder = Enum.SortOrder.LayoutOrder})
                    Library:Create("UIShadow", {Parent = Panel.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})

                    return Panel
                end

                local CreateLine = function(Parent, LayoutOrder)
                    return Library:Create("Frame", {Parent = Parent.Instance; LayoutOrder = LayoutOrder; BackgroundColor3 = Preset.Outline; Size = Pos(1, 0, 0, 1)}):Themify("Outline", "BackgroundColor3")
                end

                local CreateHeading = function(Parent, Icon, Text, Bottom)
                    local Section = Library:Create("Frame", {Parent = Parent.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                    Library:Create("UIListLayout", {Parent = Section.Instance; Padding = UDim.new(0, 7); SortOrder = Enum.SortOrder.LayoutOrder})
                    local Header = Library:Create("Frame", {Parent = Section.Instance; LayoutOrder = 1; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY})
                    Library:Create("UIListLayout", {Parent = Header.Instance; Padding = UDim.new(0, 7); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                    local IconHolder = Library:Create("Frame", {Parent = Header.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Offset(14, 16 + Bottom)})
                    Library:Create("ImageLabel", {Parent = IconHolder.Instance; Image = Icon; ImageColor3 = Preset.Unselected; BackgroundTransparency = 1; Position = Offset(0, 1 + Bottom); Size = Offset(14, 14)}):Themify("Unselected", "ImageColor3")
                    Library:Create("UIPadding", {Parent = Library:Create("TextLabel", {Parent = Header.Instance; LayoutOrder = 2; Text = Text; TextSize = 16; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY}).Instance; PaddingBottom = UDim.new(0, Bottom)})

                    return Section
                end

                Items.Browser = CreatePanel(1)
                Items.Details = CreatePanel(2)

                Items.Topbar = Library:Create("Frame", {Parent = Items.Browser.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                Library:Create("UIPadding", {Parent = Items.Topbar.Instance; PaddingTop = UDim.new(0, 8); PaddingBottom = UDim.new(0, 8); PaddingLeft = UDim.new(0, 2); PaddingRight = UDim.new(0, 2)})
                Library:Create("UIListLayout", {Parent = Items.Topbar.Instance; Padding = UDim.new(0, 2); SortOrder = Enum.SortOrder.LayoutOrder})
                Items.TitleRow = Library:Create("Frame", {Parent = Items.Topbar.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 28)})
                Library:Create("UIListLayout", {Parent = Items.TitleRow.Instance; Padding = UDim.new(0, 10); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Items.Title = Library:Create("TextLabel", {Parent = Items.TitleRow.Instance; LayoutOrder = 1; Text = Data.Title or (Mobile and "Cloud Configs" or "Cloud Configurations"); TextSize = 16; TextXAlignment = Enum.TextXAlignment.Left; TextTruncate = Enum.TextTruncate.AtEnd; BackgroundTransparency = 1; Size = Pos(0, 0, 1, 0)})
                Library:Create("UIFlexItem", {Parent = Items.Title.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Library:Create("UIPadding", {Parent = Items.Title.Instance; PaddingBottom = UDim.new(0, 1)})
                Items.Create = Library:Create("TextButton", {Parent = Items.TitleRow.Instance; LayoutOrder = 2; BackgroundColor3 = Preset.Accent; AutomaticSize = Enum.AutomaticSize.X; Size = Pos(0, 0, 0, 28)}):Themify("Accent", "BackgroundColor3"):AccentBox()
                Library:Create("UIPadding", {Parent = Items.Create.Instance; PaddingLeft = UDim.new(0, 10); PaddingRight = UDim.new(0, 10)})
                Library:Create("UIListLayout", {Parent = Items.Create.Instance; Padding = UDim.new(0, 6); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Items.CreateLock = Library:Create("ImageLabel", {Parent = Items.Create.Instance; LayoutOrder = 1; Visible = not Cfg.Premium; Image = Images.LockSmall; BackgroundTransparency = 1; Size = Offset(12, 12)})
                Library:Create("UIPadding", {Parent = Library:Create("TextLabel", {Parent = Items.Create.Instance; LayoutOrder = 2; Text = Mobile and "Create" or "Create Config"; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.X; Size = Pos(0, 0, 1, 0)}).Instance; PaddingBottom = UDim.new(0, 2)})
                local SubtitleText = Data.Subtitle
                if SubtitleText == nil then
                    SubtitleText = "Load and share configs"
                end
                Items.Subtitle = Library:Create("TextLabel", {Parent = Items.Topbar.Instance; LayoutOrder = 2; Visible = not Mobile and tostring(SubtitleText) ~= ""; Text = tostring(SubtitleText); FontFace = Fonts.Medium; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; TextWrapped = true; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y}):Themify("Unselected", "TextColor3")
                Library:Create("UIPadding", {Parent = Items.Subtitle.Instance; PaddingBottom = UDim.new(0, 1); PaddingLeft = UDim.new(0, 1); PaddingRight = UDim.new(0, 1)})

                CreateLine(Items.Browser, 2)

                Items.Elements = Library:Create("Frame", {Parent = Items.Browser.Instance; LayoutOrder = 3; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0)})
                Library:Create("UIFlexItem", {Parent = Items.Elements.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Library:Create("UIPadding", {Parent = Items.Elements.Instance; PaddingTop = UDim.new(0, 8); PaddingBottom = UDim.new(0, 8)})
                Library:Create("UIListLayout", {Parent = Items.Elements.Instance; Padding = UDim.new(0, 6); SortOrder = Enum.SortOrder.LayoutOrder})

                Items.Filters = Library:Create("Frame", {Parent = Items.Elements.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 34)})
                Library:Create("UIListLayout", {Parent = Items.Filters.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})

                Items.Filters:SearchBox({LayoutOrder = 1; Fill = true; Size = Pos(0, 0, 1, 0); Background = "Background"; Placeholder = Data.Placeholder or "Search configs..."; Callback = function(Text)
                    Cfg.Query = string.lower(string.match(Text, "^%s*(.-)%s*$") or "")
                    Cfg.Current = 1
                    Cfg.Rebuild()
                end})

                Items.Filter = Library:Create("TextButton", {Parent = Items.Filters.Instance; LayoutOrder = 2; BackgroundColor3 = Preset.OtherBackgrounds; Size = Offset(34, 34)}):Themify("OtherBackgrounds", "BackgroundColor3")
                Items.Filter:Box()
                Items.FilterIcon = Library:Create("ImageLabel", {Parent = Items.Filter.Instance; Image = Images.Filter; ImageColor3 = Preset.Unselected; AnchorPoint = Vec(0.5, 0.5); BackgroundTransparency = 1; Position = Pos(0.5, 0, 0.5, 0); Size = Offset(16, 16)}):Themify("Unselected", "ImageColor3"):Themify("Accent", "ImageColor3")

                Items.Header = Library:Create("Frame", {Parent = Items.Elements.Instance; LayoutOrder = 2; Visible = not Mobile; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 18)})
                Library:Create("UIListLayout", {Parent = Items.Header.Instance; Padding = UDim.new(0, 10); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Library:Create("UIPadding", {Parent = Items.Header.Instance; PaddingLeft = UDim.new(0, 2); PaddingRight = UDim.new(0, 10)})

                for Index, Column in {{"Creator", 76}, {"Config Name", 0}, {"Updated", 62}} do
                    local Header = {Name = Column[1]}

                    Header.Button = Library:Create("TextButton", {Parent = Items.Header.Instance; LayoutOrder = Index; BackgroundTransparency = 1; Size = Pos(0, Column[2], 1, 0)})
                    Library:Create("UIListLayout", {Parent = Header.Button.Instance; Padding = UDim.new(0, 5); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})

                    if Column[2] == 0 then
                        Library:Create("UIFlexItem", {Parent = Header.Button.Instance; FlexMode = Enum.UIFlexMode.Fill})
                    end

                    Header.Title = Library:Create("TextLabel", {Parent = Header.Button.Instance; LayoutOrder = 1; Text = Column[1]; FontFace = Fonts.Medium; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.X; Size = Pos(0, 0, 1, 0); RichText = false}):Themify("Unselected", "TextColor3"):Themify("TextColor", "TextColor3")
                    Library:Create("UIPadding", {Parent = Header.Title.Instance; PaddingBottom = UDim.new(0, 2)})
                    Header.ArrowHolder = Library:Create("Frame", {Parent = Header.Button.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Offset(7, 10)})
                    Header.Arrow = Library:Create("ImageLabel", {Parent = Header.ArrowHolder.Instance; Image = Images.SortBoth; ImageColor3 = Preset.Unselected; BackgroundTransparency = 1; Size = Offset(7, 10)}):Themify("Unselected", "ImageColor3"):Themify("Accent", "ImageColor3")

                    Header.Button:OnClick(function()
                        if Cfg.Sort == Header.Name then
                            Cfg.Descending = not Cfg.Descending
                        else
                            Cfg.Sort = Header.Name
                            Cfg.Descending = Header.Name == "Updated"
                        end

                        Cfg.UpdateHeader()
                        Cfg.Rebuild()
                    end)

                    Cfg.Columns[Index] = Header
                end

                Library:Create("Frame", {Parent = Items.Header.Instance; LayoutOrder = 4; BackgroundTransparency = 1; Size = Pos(0, 14, 1, 0)})

                Items.ListArea = Library:Create("Frame", {Parent = Items.Elements.Instance; LayoutOrder = 3; BackgroundTransparency = 1; ClipsDescendants = true; Size = Pos(1, 0, 0, 0)})
                Library:Create("UIFlexItem", {Parent = Items.ListArea.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Items.List = Library:Create("Frame", {Parent = Items.ListArea.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0)})
                Items.Selector = Library:Create("Frame", {Parent = Items.ListArea.Instance; Visible = false; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 34); ZIndex = 2})
                Library:Create("UICorner", {Parent = Items.Selector.Instance; CornerRadius = UDim.new(0, 4)})
                Items.SelectorStroke = Library:Create("UIStroke", {Parent = Items.Selector.Instance; ApplyStrokeMode = Enum.ApplyStrokeMode.Border; BorderOffset = UDim.new(0, -1); Color = Preset.Accent; Transparency = 1}):Themify("Accent", "Color")
                Library:Create("UIListLayout", {Parent = Items.List.Instance; Padding = UDim.new(0, 4); SortOrder = Enum.SortOrder.LayoutOrder})
                Items.Empty = Library:Create("TextLabel", {Parent = Items.List.Instance; Visible = false; Text = "No configs found"; TextColor3 = Preset.Unselected; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); RichText = false}):Themify("Unselected", "TextColor3")
                Library:Create("UIPadding", {Parent = Items.Empty.Instance; PaddingBottom = UDim.new(0, 2)})

                Items.Footer = Library:Create("Frame", {Parent = Items.Elements.Instance; LayoutOrder = 4; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 24)})
                Library:Create("UIListLayout", {Parent = Items.Footer.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Items.Count = Library:Create("TextLabel", {Parent = Items.Footer.Instance; LayoutOrder = 1; Text = ""; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; TextTruncate = Enum.TextTruncate.AtEnd; BackgroundTransparency = 1; Size = Pos(0, 0, 1, 0); RichText = false}):Themify("Unselected", "TextColor3")
                Library:Create("UIFlexItem", {Parent = Items.Count.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Items.Pages = Library:Create("Frame", {Parent = Items.Footer.Instance; LayoutOrder = 2; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.X; Size = Pos(0, 0, 1, 0)})
                Library:Create("UIListLayout", {Parent = Items.Pages.Instance; Padding = UDim.new(0, 4); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})

                local CreateArrow = function(Image, LayoutOrder, Step)
                    local Arrow = Library:Create("TextButton", {Parent = Items.Pages.Instance; LayoutOrder = LayoutOrder; BackgroundColor3 = Preset.OtherBackgrounds; Size = Offset(24, 24)}):Themify("OtherBackgrounds", "BackgroundColor3")
                    Arrow:Box()
                    Arrow.Icon = Library:Create("ImageLabel", {Parent = Arrow.Instance; Image = Image; ImageColor3 = Preset.Unselected; AnchorPoint = Vec(0.5, 0.5); BackgroundTransparency = 1; Position = Pos(0.5, 0, 0.5, 0); Size = Offset(12, 12)}):Themify("Unselected", "ImageColor3"):Themify("TextColor", "ImageColor3")

                    Arrow:OnHover(function()
                        Arrow.Icon:Apply({ImageColor3 = Preset.TextColor})
                    end, function()
                        Arrow.Icon:Apply({ImageColor3 = Preset.Unselected})
                    end)

                    Arrow:OnClick(function()
                        Cfg.SetPage(Cfg.Current + Step)
                    end)

                    return Arrow
                end

                Items.Previous = CreateArrow(Images.Left, 0, -1)
                Items.Next = CreateArrow(Images.Right, 100, 1)

                for Index = 1, 5 do
                    local Button = {Number = Index, Selected = false, Hovered = false}

                    Button.Frame = Library:Create("TextButton", {Parent = Items.Pages.Instance; LayoutOrder = Index; BackgroundColor3 = Preset.OtherBackgrounds; Size = Offset(24, 24)}):Themify("OtherBackgrounds", "BackgroundColor3"):Themify("Accent", "BackgroundColor3")
                    Button.Box = Button.Frame:Box()
                    Button.Glow = Library:Create("UIShadow", {Parent = Button.Frame.Instance; BlurRadius = UDim.new(0, 10); Color = Preset.Accent; Transparency = 1}):Themify("Accent", "Color")
                    Button.Title = Library:Create("TextLabel", {Parent = Button.Frame.Instance; Text = tostring(Index); TextColor3 = Preset.Unselected; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); RichText = false}):Themify("Unselected", "TextColor3"):Themify("TextColor", "TextColor3")
                    Library:Create("UIPadding", {Parent = Button.Title.Instance; PaddingBottom = UDim.new(0, 1)})

                    Button.Update = function(Immediate)
                        Button.Box.UIGradient.Instance.Color = Button.Selected and Gradients.Fill or Gradients.Element
                        Button.Box.Stroke.Instance.Enabled = not Button.Selected
                        Button.Box.Inline.Instance.Enabled = not Button.Selected

                        Button.Frame:Apply({BackgroundColor3 = Button.Selected and Preset.Accent or Preset.OtherBackgrounds}, Immediate)
                        Button.Glow:Apply({Transparency = Button.Selected and 0.85 or 1}, Immediate)
                        Button.Title:Apply({TextColor3 = (Button.Selected or Button.Hovered) and Preset.TextColor or Preset.Unselected}, Immediate)
                    end

                    Button.Frame:OnHover(function()
                        Button.Hovered = true
                        Button.Update()
                    end, function()
                        Button.Hovered = false
                        Button.Update()
                    end)

                    Button.Frame:OnClick(function()
                        Cfg.SetPage(Button.Number)
                    end)

                    Library:RegisterThemeRefresh(function()
                        Button.Update(true)
                    end)

                    Button.Update(true)

                    Cfg.PageButtons[Index] = Button
                end

                for Index = 1, 2 do
                    Cfg.Ellipses[Index] = Library:Create("TextLabel", {Parent = Items.Pages.Instance; Visible = false; Text = "..."; TextSize = 13; TextColor3 = Preset.Unselected; BackgroundTransparency = 1; Size = Offset(14, 24); RichText = false}):Themify("Unselected", "TextColor3")
                    Library:Create("UIPadding", {Parent = Cfg.Ellipses[Index].Instance; PaddingBottom = UDim.new(0, 3)})
                end

                Items.DetailsTop = Library:Create("Frame", {Parent = Items.Details.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                Library:Create("UIPadding", {Parent = Items.DetailsTop.Instance; PaddingTop = UDim.new(0, 10); PaddingBottom = UDim.new(0, 10); PaddingLeft = UDim.new(0, 2)})
                Library:Create("UIListLayout", {Parent = Items.DetailsTop.Instance; Padding = UDim.new(0, 10); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Items.Avatar = Library:Create("ImageLabel", {Parent = Items.DetailsTop.Instance; LayoutOrder = 1; Image = ""; BackgroundColor3 = Preset.LowContrast; Size = Offset(40, 40)}):Themify("LowContrast", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.Avatar.Instance; CornerRadius = UDim.new(1, 0)})
                Library:Create("UIStroke", {Parent = Items.Avatar.Instance; Color = Preset.Outline; Transparency = 0.5}):Themify("Outline", "Color")
                Library:Create("UIShadow", {Parent = Items.Avatar.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                Items.DetailsInfo = Library:Create("Frame", {Parent = Items.DetailsTop.Instance; LayoutOrder = 2; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.Y})
                Library:Create("UIFlexItem", {Parent = Items.DetailsInfo.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Library:Create("UIListLayout", {Parent = Items.DetailsInfo.Instance; Padding = UDim.new(0, 2); SortOrder = Enum.SortOrder.LayoutOrder})
                Library:Create("UIPadding", {Parent = Items.DetailsInfo.Instance; PaddingBottom = UDim.new(0, 1)})
                Items.Name = Library:Create("TextLabel", {Parent = Items.DetailsInfo.Instance; LayoutOrder = 1; Text = ""; TextSize = 16; TextXAlignment = Enum.TextXAlignment.Left; TextTruncate = Enum.TextTruncate.AtEnd; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y; RichText = false})
                Library:Create("UIPadding", {Parent = Items.Name.Instance; PaddingBottom = UDim.new(0, 1)})
                Items.Creator = Library:Create("TextLabel", {Parent = Items.DetailsInfo.Instance; LayoutOrder = 2; Text = ""; FontFace = Fonts.Medium; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; TextTruncate = Enum.TextTruncate.AtEnd; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y}):Themify("Unselected", "TextColor3")
                Library:Create("UIPadding", {Parent = Items.Creator.Instance; PaddingBottom = UDim.new(0, 1)})
                Items.Badge = Library:Create("Frame", {Parent = Items.DetailsTop.Instance; LayoutOrder = 3; Visible = false; BackgroundColor3 = Preset.OtherBackgrounds; AutomaticSize = Enum.AutomaticSize.XY}):Themify("OtherBackgrounds", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.Badge.Instance; CornerRadius = UDim.new(0, 3)})
                Library:Create("UIStroke", {Parent = Items.Badge.Instance; Color = Preset.Accent; Transparency = 0.6}):Themify("Accent", "Color")
                Items.BadgePadding = Library:Create("UIPadding", {Parent = Items.Badge.Instance; PaddingTop = UDim.new(0, 4); PaddingBottom = UDim.new(0, 4); PaddingLeft = UDim.new(0, 8); PaddingRight = UDim.new(0, 8)})
                Library:Create("UIListLayout", {Parent = Items.Badge.Instance; Padding = UDim.new(0, 5); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Items.BadgeIcon = Library:Create("ImageLabel", {Parent = Items.Badge.Instance; LayoutOrder = 1; Image = Images.CrownSmall; ImageColor3 = Preset.Accent; BackgroundTransparency = 1; Size = Offset(12, 12)}):Themify("Accent", "ImageColor3")
                Items.BadgeTitle = Library:Create("TextLabel", {Parent = Items.Badge.Instance; LayoutOrder = 2; Text = "Paid"; FontFace = Fonts.Medium; TextColor3 = Preset.Accent; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; RichText = false}):Themify("Accent", "TextColor3")
                Library:Create("UIPadding", {Parent = Items.BadgeTitle.Instance; PaddingBottom = UDim.new(0, 1)})
                Library:Create("UIGradient", {Parent = Items.Badge.Instance; Rotation = 90; Color = Gradients.Element})
                Library:Create("UIShadow", {Parent = Items.Badge.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})

                CreateLine(Items.Details, 2)

                Items.Body = Library:Create("Frame", {Parent = Items.Details.Instance; LayoutOrder = 3; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0)})
                Library:Create("UIFlexItem", {Parent = Items.Body.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Library:Create("UIPadding", {Parent = Items.Body.Instance; PaddingTop = UDim.new(0, 10); PaddingBottom = UDim.new(0, 8)})
                Library:Create("UIListLayout", {Parent = Items.Body.Instance; Padding = UDim.new(0, 14); SortOrder = Enum.SortOrder.LayoutOrder})

                Items.Scroll = Library:Create("ScrollingFrame", {Parent = Items.Body.Instance; LayoutOrder = 1; Active = true; BackgroundTransparency = 1; ClipsDescendants = false; Size = Pos(1, 0, 0, 0); AutomaticCanvasSize = Enum.AutomaticSize.Y; CanvasSize = Pos(0, 0, 0, 0); ScrollBarThickness = 0; ScrollingDirection = Enum.ScrollingDirection.Y; ElasticBehavior = Enum.ElasticBehavior.Never; TopImage = Images.Scroll; MidImage = Images.Scroll; BottomImage = Images.Scroll})
                Library:Create("UIFlexItem", {Parent = Items.Scroll.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Library:Create("UIListLayout", {Parent = Items.Scroll.Instance; Padding = UDim.new(0, 14); SortOrder = Enum.SortOrder.LayoutOrder})
                Items.ScrollPadding = Library:Create("UIPadding", {Parent = Items.Scroll.Instance})

                Items.Stats = Library:Create("Frame", {Parent = Items.Scroll.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                Library:Create("UIListLayout", {Parent = Items.Stats.Instance; FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})

                for Index, Stat in {{"Updated", Images.Calendar, 85, 0}, {"Likes", Images.Like, 84, 9}, {"Downloads", Images.Download, 85, 9}} do
                    if Index > 1 then
                        Library:Create("Frame", {Parent = Items.Stats.Instance; LayoutOrder = Index * 2 - 1; BackgroundColor3 = Preset.Outline; Size = Offset(1, 30)}):Themify("Outline", "BackgroundColor3")
                    end

                    local Cell = Library:Create("Frame", {Parent = Items.Stats.Instance; LayoutOrder = Index * 2; BackgroundTransparency = 1; Size = Pos(0, Stat[3], 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                    Library:Create("UIListLayout", {Parent = Cell.Instance; Padding = UDim.new(0, 5); SortOrder = Enum.SortOrder.LayoutOrder})
                    Library:Create("UIPadding", {Parent = Cell.Instance; PaddingLeft = UDim.new(0, Stat[4])})
                    Library:Create("UIPadding", {Parent = Library:Create("TextLabel", {Parent = Cell.Instance; LayoutOrder = 1; Text = Stat[1]; FontFace = Fonts.Medium; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; RichText = false}):Themify("Unselected", "TextColor3").Instance; PaddingBottom = UDim.new(0, 1)})

                    local Value = Library:Create("Frame", {Parent = Cell.Instance; LayoutOrder = 2; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY})
                    Library:Create("UIListLayout", {Parent = Value.Instance; Padding = UDim.new(0, 6); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                    Library:Create("UIPadding", {Parent = Value.Instance; PaddingBottom = UDim.new(0, 1)})
                    Library:Create("ImageLabel", {Parent = Value.Instance; LayoutOrder = 1; Image = Stat[2]; ImageColor3 = Preset.Unselected; BackgroundTransparency = 1; Size = Offset(14, 14)}):Themify("Unselected", "ImageColor3")

                    Items[Stat[1] .. "Value"] = Library:Create("TextLabel", {Parent = Value.Instance; LayoutOrder = 2; Text = "-"; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; RichText = false})
                    Library:Create("UIPadding", {Parent = Items[Stat[1] .. "Value"].Instance; PaddingBottom = UDim.new(0, 1)})
                end

                Items.About = CreateHeading(Items.Scroll, Images.File, "Description", 0)
                Items.About.Instance.LayoutOrder = 2
                Items.Description = Library:Create("TextLabel", {Parent = Items.About.Instance; LayoutOrder = 2; Text = ""; FontFace = Fonts.Medium; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; TextWrapped = true; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y; RichText = false}):Themify("Unselected", "TextColor3")
                Library:Create("UIPadding", {Parent = Items.Description.Instance; PaddingBottom = UDim.new(0, 1); PaddingLeft = UDim.new(0, 1)})

                Items.TagSection = CreateHeading(Items.Scroll, Images.Tag, "Tags", 1)
                Items.TagSection.Instance.LayoutOrder = 3
                Items.TagList = Library:Create("Frame", {Parent = Items.TagSection.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                Library:Create("UIListLayout", {Parent = Items.TagList.Instance; Padding = UDim.new(0, 6); Wraps = true; FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder})

                Items.Card = Library:Create("Frame", {Parent = Items.Body.Instance; LayoutOrder = 2; BackgroundColor3 = Preset.Background; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y}):Themify("Background", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.Card.Instance; CornerRadius = UDim.new(0, 4)})
                Library:Create("UIGradient", {Parent = Items.Card.Instance; Rotation = 90; Color = Gradients.Button})
                Library:Create("UIShadow", {Parent = Items.Card.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                Library:Create("UIStroke", {Parent = Items.Card.Instance; ApplyStrokeMode = Enum.ApplyStrokeMode.Border; BorderOffset = UDim.new(0, -1); Color = Preset.Outline; Transparency = 0.5}):Themify("Outline", "Color")
                Library:Create("UIPadding", {Parent = Items.Card.Instance; PaddingTop = UDim.new(0, 10); PaddingBottom = UDim.new(0, 10); PaddingLeft = UDim.new(0, 10); PaddingRight = UDim.new(0, 10)})
                Library:Create("UIListLayout", {Parent = Items.Card.Instance; Padding = UDim.new(0, 10); SortOrder = Enum.SortOrder.LayoutOrder})
                Items.CardTop = Library:Create("Frame", {Parent = Items.Card.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                Library:Create("UIListLayout", {Parent = Items.CardTop.Instance; Padding = UDim.new(0, 10); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder})
                Items.Crown = Library:Create("ImageLabel", {Parent = Items.CardTop.Instance; LayoutOrder = 1; Image = Images.Crown; ImageColor3 = Preset.Accent; BackgroundTransparency = 1; Size = Offset(26, 26)}):Themify("Accent", "ImageColor3")
                Library:Create("UIShadow", {Parent = Items.Crown.Instance; BlurRadius = UDim.new(0, 10); Color = Preset.Accent; Transparency = 0.85}):Themify("Accent", "Color")
                Items.CardInfo = Library:Create("Frame", {Parent = Items.CardTop.Instance; LayoutOrder = 2; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.Y})
                Library:Create("UIFlexItem", {Parent = Items.CardInfo.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Library:Create("UIListLayout", {Parent = Items.CardInfo.Instance; Padding = UDim.new(0, 3); SortOrder = Enum.SortOrder.LayoutOrder})
                Items.CardTitle = Library:Create("TextLabel", {Parent = Items.CardInfo.Instance; LayoutOrder = 1; Text = "Premium Configuration"; TextSize = 16; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; RichText = false})
                Library:Create("UIPadding", {Parent = Items.CardTitle.Instance; PaddingBottom = UDim.new(0, 2)})
                Items.CardDescription = Library:Create("TextLabel", {Parent = Items.CardInfo.Instance; LayoutOrder = 2; Text = "This configuration is premium and requires a purchase to use."; FontFace = Fonts.Medium; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; TextWrapped = true; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y; RichText = false}):Themify("Unselected", "TextColor3")
                Library:Create("UIPadding", {Parent = Items.CardDescription.Instance; PaddingBottom = UDim.new(0, 1)})
                Items.CardClose = Library:Create("ImageButton", {Parent = Items.CardTop.Instance; LayoutOrder = 3; Image = Images.X; ImageColor3 = Preset.Unselected; BackgroundTransparency = 1; Size = Offset(10, 10)}):Themify("Unselected", "ImageColor3"):Themify("TextColor", "ImageColor3")
                Items.CardButtons = Library:Create("Frame", {Parent = Items.Card.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 28)}):Spread(8)
                Library:Create("UIListLayout", {Parent = Items.CardButtons.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})

                Items.Tertiary = Items.CardButtons:CreateActionButton({LayoutOrder = 1})
                Items.Secondary = Items.CardButtons:CreateActionButton({LayoutOrder = 2})
                Items.Primary = Items.CardButtons:CreateActionButton({LayoutOrder = 3; Accent = true})
            end

            local Split = function()
                local Width = math.floor(Items.Holder.Instance.AbsoluteSize.X) - 10
                local Left = math.floor(Width * 315 / 587 + 0.5)

                Items.Browser.Instance.Size = Pos(0, Left, 1, 0)
                Items.Details.Instance.Size = Pos(0, Width - Left, 1, 0)
            end

            Items.Holder:OnPropertyChange("AbsoluteSize", Split)
            Split()

            local CreateRow = function(Index)
                local Row = {Hovered = false}

                Row.Frame = Library:Create("TextButton", {Parent = Items.List.Instance; LayoutOrder = Index; Visible = false; BackgroundColor3 = Preset.OtherBackgrounds; Size = Pos(1, 0, 0, 34)}):Themify("OtherBackgrounds", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Row.Frame.Instance; CornerRadius = UDim.new(0, 4)})
                Library:Create("UIGradient", {Parent = Row.Frame.Instance; Rotation = 90; Color = Gradients.Element})
                Library:Create("UIShadow", {Parent = Row.Frame.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})
                Row.Stroke = Library:Create("UIStroke", {Parent = Row.Frame.Instance; ApplyStrokeMode = Enum.ApplyStrokeMode.Border; BorderOffset = UDim.new(0, -1); Color = Preset.Accent; Transparency = 1}):Themify("Accent", "Color")

                Row.Content = Library:Create("Frame", {Parent = Row.Frame.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0)})
                Library:Create("UIListLayout", {Parent = Row.Content.Instance; Padding = UDim.new(0, 10); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Library:Create("UIPadding", {Parent = Row.Content.Instance; PaddingLeft = UDim.new(0, 6); PaddingRight = UDim.new(0, 10)})
                Row.User = Library:Create("Frame", {Parent = Row.Content.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(0, 76, 1, 0)})
                Library:Create("UIListLayout", {Parent = Row.User.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Row.Avatar = Library:Create("ImageLabel", {Parent = Row.User.Instance; LayoutOrder = 1; Image = ""; BackgroundColor3 = Preset.LowContrast; Size = Offset(22, 22)}):Themify("LowContrast", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Row.Avatar.Instance; CornerRadius = UDim.new(1, 0)})
                Library:Create("UIStroke", {Parent = Row.Avatar.Instance; Color = Preset.Outline; Transparency = 0.5}):Themify("Outline", "Color")

                for _, Info in {{"Creator", Row.User, 2, 0}, {"Title", Row.Content, 2, 0}, {"Date", Row.Content, 3, 62}} do
                    local Label = Library:Create("TextLabel", {Parent = Info[2].Instance; LayoutOrder = Info[3]; Text = ""; TextColor3 = Info[1] == "Date" and Preset.Unselected or Preset.TextColor; TextXAlignment = Enum.TextXAlignment.Left; TextTruncate = Enum.TextTruncate.AtEnd; BackgroundTransparency = 1; Size = Pos(0, Info[4], 1, 0); RichText = false}):Themify(Info[1] == "Date" and "Unselected" or "TextColor", "TextColor3")
                    Library:Create("UIPadding", {Parent = Label.Instance; PaddingBottom = UDim.new(0, 2)})

                    if Info[4] == 0 then
                        Library:Create("UIFlexItem", {Parent = Label.Instance; FlexMode = Enum.UIFlexMode.Fill})
                    end

                    Row[Info[1]] = Label
                end

                Row.Status = Library:Create("ImageButton", {Parent = Row.Content.Instance; LayoutOrder = 4; Image = Images.Lock; ImageColor3 = Preset.Accent; BackgroundTransparency = 1; Size = Offset(14, 14)}):Themify("Accent", "ImageColor3"):Themify("Unselected", "ImageColor3"):Themify("TextColor", "ImageColor3")
                Row.Glow = Library:Create("UIShadow", {Parent = Row.Status.Instance; BlurRadius = UDim.new(0, 10); Color = Preset.Accent; Transparency = 0.85}):Themify("Accent", "Color")

                Row.Update = function(Immediate)
                    local Selected = Row.Data ~= nil and Row.Data == Cfg.Selected

                    Row.Status.Instance.Image = Cfg.Premium and Images.Download or Images.Lock
                    Row.Glow.Instance.Enabled = not Cfg.Premium

                    Row.Stroke:Apply({Transparency = (not Selected and Row.Hovered) and 0.7 or 1}, Immediate)
                    Row.Status:Apply({ImageColor3 = not Cfg.Premium and Preset.Accent or ((Selected or Row.StatusHovered) and Preset.TextColor or Preset.Unselected)}, Immediate)
                end

                Row.Set = function(Config)
                    Row.Data = Config
                    Row.Frame.Instance.Visible = Config ~= nil

                    if not Config then
                        return
                    end

                    Row.Avatar.Instance.Image = AvatarImage(Config, 48)
                    Row.Creator.Instance.Text = Config.Creator
                    Row.Title.Instance.Text = Config.Name
                    Row.Date.Instance.Text = DateText(Config.Updated)

                    Row.Update(true)
                end

                Row.Frame:OnHover(function()
                    Row.Hovered = true
                    Row.Update()
                end, function()
                    Row.Hovered = false
                    Row.Update()
                end)

                Row.Status:OnHover(function()
                    Row.StatusHovered = true
                    Row.Update()
                end, function()
                    Row.StatusHovered = false
                    Row.Update()
                end)

                Row.Frame:OnClick(function()
                    if not Row.Data then
                        return
                    end

                    local Double = Row.LastData == Row.Data and tick() - (Row.LastClick or 0) < 0.35

                    Row.LastData = Row.Data
                    Row.LastClick = Double and 0 or tick()

                    Cfg.Select(Row.Data)

                    if Double and Cfg.Premium then
                        Cfg.ConfirmLoad(Row.Data)
                    end
                end)

                Row.Status:OnClick(function()
                    if not Row.Data then
                        return
                    end

                    Cfg.Select(Row.Data)
                    Cfg.Download(Row.Data)
                end)

                Library:RegisterThemeRefresh(function()
                    Row.Update(true)
                end)

                Cfg.Rows[Index] = Row

                return Row
            end

            local CreateChip = function(Parent, Text, Removable)
                local Chip = Library:Create("Frame", {Parent = Parent.Instance; BackgroundColor3 = Preset.OtherBackgrounds; AutomaticSize = Enum.AutomaticSize.XY}):Themify("OtherBackgrounds", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Chip.Instance; CornerRadius = UDim.new(0, 3)})
                Library:Create("UIStroke", {Parent = Chip.Instance; ApplyStrokeMode = Enum.ApplyStrokeMode.Border; BorderOffset = UDim.new(0, -1); Color = Preset.Outline}):Themify("Outline", "Color")
                Library:Create("UIPadding", {Parent = Chip.Instance; PaddingTop = UDim.new(0, Removable and 4 or 5); PaddingBottom = UDim.new(0, Removable and 5 or 4); PaddingLeft = UDim.new(0, 7); PaddingRight = UDim.new(0, Removable and 6 or 8)})
                Library:Create("UIListLayout", {Parent = Chip.Instance; Padding = UDim.new(0, 5); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                Chip.Title = Library:Create("TextLabel", {Parent = Chip.Instance; LayoutOrder = 2; Text = Text; FontFace = Fonts.Medium; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; RichText = false})
                Library:Create("UIPadding", {Parent = Chip.Title.Instance; PaddingBottom = UDim.new(0, Removable and 0 or 1)})
                Library:Create("UIGradient", {Parent = Chip.Instance; Rotation = 90; Color = Gradients.Element})
                Library:Create("UIShadow", {Parent = Chip.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.86})

                if Removable then
                    local Holder = Library:Create("Frame", {Parent = Chip.Instance; LayoutOrder = 3; BackgroundTransparency = 1; Size = Offset(10, 15)})
                    Chip.Remove = Library:Create("ImageButton", {Parent = Holder.Instance; Image = Images.X; ImageColor3 = Preset.Unselected; BackgroundTransparency = 1; Position = Offset(0, 3); Size = Offset(10, 10)}):Themify("Unselected", "ImageColor3"):Themify("TextColor", "ImageColor3")

                    Chip.Remove:OnHover(function()
                        Chip.Remove:Apply({ImageColor3 = Preset.TextColor})
                    end, function()
                        Chip.Remove:Apply({ImageColor3 = Preset.Unselected})
                    end)
                end

                return Chip
            end

            local Compare = function(A, B)
                local KeyA, KeyB

                if Cfg.Sort == "Creator" then
                    KeyA, KeyB = string.lower(A.Creator), string.lower(B.Creator)
                elseif Cfg.Sort == "Config Name" then
                    KeyA, KeyB = string.lower(A.Name), string.lower(B.Name)
                else
                    KeyA, KeyB = DateKey(A.Updated), DateKey(B.Updated)
                end

                if KeyA ~= KeyB then
                    if Cfg.Descending then
                        return KeyA > KeyB
                    end

                    return KeyA < KeyB
                end

                local DateA, DateB = DateKey(A.Updated), DateKey(B.Updated)

                if DateA ~= DateB then
                    return DateA > DateB
                end

                return A.Order < B.Order
            end

            local Matches = function(Config)
                if Cfg.Filter == "My Configs" and Config.Own ~= true and Config.UserId ~= LocalPlayer.UserId and Config.Creator ~= LocalPlayer.Name then
                    return false
                end

                if Cfg.Filter == "Liked" and not Config.Liked then
                    return false
                end

                local Query = Cfg.Query

                if Query == "" or string.find(string.lower(Config.Name), Query, 1, true) or string.find(string.lower(Config.Creator), Query, 1, true) then
                    return true
                end

                for _, Tag in Config.Tags do
                    if string.find(string.lower(tostring(Tag)), Query, 1, true) then
                        return true
                    end
                end

                return false
            end

            Cfg.UpdateHeader = function(Immediate)
                for _, Header in Cfg.Columns do
                    local Sorted = Cfg.Sort == Header.Name

                    Header.Arrow.Instance.Image = Sorted and Images.SortUp or Images.SortBoth
                    Header.Arrow.Instance.Size = Sorted and Offset(7, 4) or Offset(7, 10)
                    Header.Arrow.Instance.Position = Sorted and Offset(0, 3) or Offset(0, 0)
                    Header.Arrow.Instance.Rotation = Sorted and Cfg.Descending and 180 or 0

                    Header.Arrow:Apply({ImageColor3 = Sorted and Preset.Accent or Preset.Unselected}, Immediate)
                    Header.Title:Apply({TextColor3 = Sorted and Preset.TextColor or Preset.Unselected}, Immediate)
                end
            end

            Cfg.RenderPages = function()
                local Total, Current = Cfg.PageCount, Cfg.Current
                local Slots

                if Total <= 5 then
                    Slots = {}

                    for Number = 1, Total do
                        Slots[Number] = Number
                    end
                elseif Current <= 3 then
                    Slots = {1, 2, 3, false, Total}
                elseif Current >= Total - 2 then
                    Slots = {1, false, Total - 2, Total - 1, Total}
                else
                    Slots = {1, false, Current, false, Total}
                end

                local Buttons, Ellipses = 0, 0

                for Order, Number in Slots do
                    if Number then
                        Buttons += 1

                        local Button = Cfg.PageButtons[Buttons]
                        local Selected = Number == Current

                        Button.Number = Number
                        Button.Frame.Instance.Visible = true
                        Button.Frame.Instance.LayoutOrder = Order
                        Button.Title.Instance.Text = tostring(Number)

                        if Button.Selected ~= Selected then
                            Button.Selected = Selected
                            Button.Update()
                        end
                    else
                        Ellipses += 1

                        Cfg.Ellipses[Ellipses].Instance.Visible = true
                        Cfg.Ellipses[Ellipses].Instance.LayoutOrder = Order
                    end
                end

                for Index = Buttons + 1, #Cfg.PageButtons do
                    Cfg.PageButtons[Index].Frame.Instance.Visible = false
                end

                for Index = Ellipses + 1, #Cfg.Ellipses do
                    Cfg.Ellipses[Index].Instance.Visible = false
                end
            end

            Cfg.Render = function()
                local Start = (Cfg.Current - 1) * Cfg.PageSize
                local Total = #Cfg.Shown

                for Index = 1, math.max(Cfg.PageSize, #Cfg.Rows) do
                    local Row = Cfg.Rows[Index] or (Index <= Cfg.PageSize and CreateRow(Index))

                    if Row then
                        Row.Set(Index <= Cfg.PageSize and Cfg.Shown[Start + Index] or nil)
                    end
                end

                Items.Count.Instance.Text = Total == 0 and "0 configs" or string.format("%d-%d of %d %s", Start + 1, math.min(Start + Cfg.PageSize, Total), Total, Total == 1 and "config" or "configs")
                Items.Empty.Instance.Visible = Total == 0

                Cfg.UpdateSelector(true)
                Cfg.RenderPages()
            end

            Cfg.UpdateSelector = function(Immediate)
                local Index

                for RowIndex, Row in Cfg.Rows do
                    if Row.Data ~= nil and Row.Data == Cfg.Selected and Row.Frame.Instance.Visible then
                        Index = RowIndex
                    end
                end

                local Shown = Index ~= nil
                local Position = Offset(0, ((Index or 1) - 1) * 38)

                if Shown and not Cfg.SelectorShown then
                    Items.Selector.Instance.Position = Position
                end

                Cfg.SelectorShown = Shown
                Items.Selector.Instance.Visible = true

                if Shown then
                    Items.Selector:Apply({Position = Position}, Immediate)
                end

                Items.SelectorStroke:Apply({Transparency = Shown and 0 or 1}, Immediate)
            end

            Cfg.Rebuild = function()
                local Shown = {}

                for _, Config in Cfg.Configs do
                    if Matches(Config) then
                        Shown[#Shown + 1] = Config
                    end
                end

                table.sort(Shown, Compare)

                Cfg.Shown = Shown
                Cfg.PageCount = math.max(1, math.ceil(#Shown / Cfg.PageSize))
                Cfg.Current = math.clamp(Cfg.Current, 1, Cfg.PageCount)

                Cfg.Render()
            end

            Cfg.SetPage = function(Number)
                Number = math.clamp(Number, 1, Cfg.PageCount)

                if Number == Cfg.Current then
                    return
                end

                Cfg.Current = Number
                Cfg.Render()
            end

            Cfg.RenderChips = function(Config)
                local Tags = Config and Config.Tags or {}

                for Index, Text in Tags do
                    local Chip = Cfg.Chips[Index]

                    if not Chip then
                        Chip = CreateChip(Items.TagList, "")
                        Chip.Instance.LayoutOrder = Index
                        Cfg.Chips[Index] = Chip
                    end

                    Chip.Instance.Visible = true
                    Chip.Title.Instance.Text = tostring(Text)
                end

                for Index = #Tags + 1, #Cfg.Chips do
                    Cfg.Chips[Index].Instance.Visible = false
                end

                Items.TagSection.Instance.Visible = #Tags > 0
            end

            Cfg.RenderCard = function()
                local Config = Cfg.Selected
                local Premium = Cfg.Premium
                local Own = Config and Config.Own == true
                local Shop = Config and Config.Shop == true and not Own
                local Paid = Config and Config.Paid == true
                local CanGet = Config and (Config.Owned == true or Config.CanLoad == true or (Shop and not Paid))

                Items.Card.Instance.Visible = not Premium and Config ~= nil and not Cfg.Dismissed[Config]
                Items.CardButtons.Instance.Parent = Premium and Items.Body.Instance or Items.Card.Instance
                Items.CardButtons.Instance.Visible = Config ~= nil

                Items.Tertiary.Instance.Visible = Own == true
                Items.Tertiary.Title.Instance.Text = "Edit"

                if Own then
                    Items.Secondary.Title.Instance.Text = Mobile and "Update" or "Update Config"
                    Items.Secondary.Title:Apply({TextColor3 = Preset.TextColor}, true)
                    Items.Primary.Title.Instance.Text = Mobile and "Load" or "Load Config"
                elseif Shop then
                    Items.Secondary.Title.Instance.Text = "Showcase"
                    Items.Secondary.Title:Apply({TextColor3 = Preset.TextColor}, true)
                    if Paid then
                        Items.Primary.Title.Instance.Text = "Purchase"
                    else
                        Items.Primary.Title.Instance.Text = Mobile and "Get" or "Get Config"
                    end
                else
                    Items.Secondary.Title.Instance.Text = Premium and (Config and Config.Liked and "Liked" or "Like") or "Showcase"
                    Items.Secondary.Title:Apply({TextColor3 = Premium and Config and Config.Liked and Preset.Accent or Preset.TextColor}, true)
                    if CanGet or Premium then
                        Items.Primary.Title.Instance.Text = Premium and (Mobile and "Load" or "Load Config") or (Mobile and "Get" or "Get Config")
                    else
                        Items.Primary.Title.Instance.Text = "Purchase"
                    end
                end
            end

            Cfg.RenderDetails = function(Immediate)
                local Config = Cfg.Selected

                Items.Avatar.Instance.Image = Config and AvatarImage(Config, 150) or ""
                Items.Name.Instance.Text = Config and Config.Name or "No Config Selected"
                Library:SetRich(Items.Creator, Config and ("by <text>" .. Config.Creator .. "</text>") or "Pick a config from the list")

                -- Paid marketplace listings only — free/personal sync configs stay clean.
                Items.Badge.Instance.Visible = Config ~= nil and Config.Paid == true and not Mobile
                Items.BadgeIcon.Instance.Image = Images.CrownSmall
                Items.BadgeTitle.Instance.Text = "Paid"
                Items.BadgePadding.Instance.PaddingLeft = UDim.new(0, 8)

                Items.UpdatedValue.Instance.Text = Config and DateText(Config.Updated) or "-"
                Items.LikesValue.Instance.Text = Config and FormatNumber(Config.Likes) or "-"
                Items.DownloadsValue.Instance.Text = Config and FormatNumber(Config.Downloads) or "-"

                Items.About.Instance.Visible = Config ~= nil
                Items.Description.Instance.Text = Config and (Config.Description ~= "" and Config.Description or "No description.") or ""

                Cfg.RenderChips(Config)
                Cfg.RenderCard()
            end

            Cfg.Select = function(Config, Immediate)
                local Changed = Cfg.Selected ~= Config

                Cfg.Selected = Config

                for _, Row in Cfg.Rows do
                    Row.Update(Immediate)
                end

                Cfg.UpdateSelector(Immediate)

                if Changed then
                    Items.Scroll.Instance.CanvasPosition = Vector2.zero
                end

                Cfg.RenderDetails(Immediate)
            end

            Cfg.SetConfigs = function(Configs)
                Cfg.Configs = {}

                for _, Config in Configs or {} do
                    table.insert(Cfg.Configs, Normalize(Config))
                end

                Cfg.Rebuild()

                if not (Cfg.Selected and table.find(Cfg.Configs, Cfg.Selected)) then
                    Cfg.Select(Cfg.Shown[1], true)
                end
            end

            Cfg.AddConfig = function(Config)
                table.insert(Cfg.Configs, Normalize(Config))

                Cfg.Rebuild()

                return Config
            end

            Cfg.RemoveConfig = function(Config)
                local Index = table.find(Cfg.Configs, Config)

                if not Index then
                    return
                end

                table.remove(Cfg.Configs, Index)
                Cfg.Rebuild()

                if Cfg.Selected == Config then
                    Cfg.Select(Cfg.Shown[1])
                end
            end

            Cfg.Reveal = function(Config)
                local Index = table.find(Cfg.Shown, Config)

                if Index then
                    Cfg.SetPage(math.ceil(Index / Cfg.PageSize))
                end

                Cfg.Select(Config)
            end

            Cfg.SetPremium = function(Bool)
                Cfg.Premium = Bool == true
                Items.CreateLock.Instance.Visible = not Cfg.Premium

                for _, Row in Cfg.Rows do
                    Row.Update(true)
                end

                Cfg.RenderDetails(true)
            end

            Cfg.SetCanSell = function(Bool)
                Cfg.CanSell = Bool == true

                if Cfg.CreatePopup and Cfg.CreatePopup.SyncSeller then
                    Cfg.CreatePopup.SyncSeller()
                end
            end

            Cfg.Alert = function(Title, Description)
                Library:Notify({Title = Title, Description = Description, Duration = 3})
            end

            Cfg.Locked = function(Config)
                if tick() - (Cfg.LockedTick or 0) < 2 then
                    return
                end

                Cfg.LockedTick = tick()
                Cfg.Alert(Config.Name .. " is a Premium config", "Buy " .. Cfg.PremiumName .. " at <accent>" .. Link .. "</accent> to load it")
            end

            Cfg.Download = function(Config)
                if not Config then
                    return
                end

                if not Cfg.Premium then
                    Cfg.Locked(Config)

                    return
                end

                local Data = Config.Data
                if Cfg.Callbacks.Download then
                    local Result = Cfg.Callbacks.Download(Config)
                    if Result == false then
                        return
                    end
                    if Result ~= nil then
                        Data = Result
                    end
                end
                if type(Data) ~= "table" and type(Data) ~= "string" then
                    return
                end
                local Saved = type(Data) == "table" and table.clone(Data) or Services.HttpService:JSONDecode(Data)
                local Name = Library:DoPathParts(Config.Name)

                Saved._author = Config.Creator
                Saved._date = os.date("%d/%m/%Y %H:%M")

                writefile(Library:GetConfigPath(Name), Services.HttpService:JSONEncode(Saved))

                Config.Downloads += 1

                if Cfg.Selected == Config then
                    Items.DownloadsValue.Instance.Text = FormatNumber(Config.Downloads)
                end

                if Library.ConfigList then
                    Library.ConfigList:UpdateConfigList()
                    Library.ConfigList.Set(Name)
                end

                Cfg.Alert("Config Downloaded", "Saved <accent>" .. Config.Name .. "</accent> to your configs")
            end

            Cfg.LoadCloud = function(Config)
                if not Config then
                    return
                end

                if not Cfg.Premium then
                    Cfg.Locked(Config)

                    return
                end

                if Cfg.Callbacks.Load then
                    if Cfg.Callbacks.Load(Config) == false then
                        return
                    end
                elseif Config.Data then
                    Library:LoadConfig(type(Config.Data) == "table" and Services.HttpService:JSONEncode(Config.Data) or Config.Data)
                end

                Cfg.Alert("Config Loaded", "Loaded <accent>" .. Config.Name .. "</accent> by " .. Config.Creator)
            end

            Cfg.ConfirmLoad = function(Config)
                local Popup = Library:AddPopUp({Title = "Load " .. Config.Name .. "?", Description = "This replaces your current settings with the config by " .. Config.Creator .. "."})

                Popup:AddButton({Text = "Load", Callback = function()
                    Popup.Close()
                    Cfg.LoadCloud(Config)
                end}):AddButton({Text = "Cancel", Callback = function()
                    Popup.Close()
                end})
            end

            Cfg.Like = function(Config)
                Config.Liked = not Config.Liked
                Config.Likes = math.max(0, Config.Likes + (Config.Liked and 1 or -1))

                if Cfg.Selected == Config then
                    Items.LikesValue.Instance.Text = FormatNumber(Config.Likes)
                    Cfg.RenderCard()
                end

                if Cfg.Callbacks.Like then
                    Cfg.Callbacks.Like(Config, Config.Liked)
                end

                if Cfg.Filter == "Liked" then
                    Cfg.Rebuild()
                end
            end

            Cfg.Purchase = function(Config)
                if Cfg.Callbacks.Purchase then
                    Cfg.Callbacks.Purchase(Config)

                    return
                end

                setclipboard("https://" .. Link)
                Cfg.Alert("Link Copied", "Copied <accent>" .. Link .. "</accent> to your clipboard")
            end

            Cfg.Showcase = function(Config)
                if Cfg.Callbacks.Showcase then
                    Cfg.Callbacks.Showcase(Config)

                    return
                end

                if Config.Showcase then
                    setclipboard(Config.Showcase)
                    Cfg.Alert("Showcase Copied", "Copied the <accent>" .. Config.Name .. "</accent> showcase link")

                    return
                end

                Cfg.Alert(Config.Name .. " Showcase", Config.Description ~= "" and Config.Description or "This config has no showcase yet")
            end

            Cfg.UpdateCloud = function(Config)
                if not Config or Config.Own ~= true then
                    return
                end

                if Cfg.Callbacks.Update and Cfg.Callbacks.Update(Config) == false then
                    return
                end
            end

            Cfg.EditCloud = function(Config)
                if not Config or Config.Own ~= true then
                    return
                end

                if Cfg.CreatePopup and Cfg.CreatePopup.Show then
                    Cfg.CreatePopup.Show(Config)
                end
            end

            Items.Tertiary:OnClick(function()
                local Config = Cfg.Selected

                if not Config or Config.Own ~= true then
                    return
                end

                Items.Tertiary.Press()
                Cfg.EditCloud(Config)
            end)

            Items.Secondary:OnClick(function()
                local Config = Cfg.Selected

                if not Config then
                    return
                end

                Items.Secondary.Press()

                if Config.Own == true then
                    Cfg.UpdateCloud(Config)
                elseif Config.Shop == true then
                    -- Shop secondary is always Showcase (never Like).
                    Cfg.Showcase(Config)
                elseif Cfg.Premium then
                    Cfg.Like(Config)
                else
                    Cfg.Showcase(Config)
                end
            end)

            Items.Primary:OnClick(function()
                local Config = Cfg.Selected

                if not Config then
                    return
                end

                Items.Primary.Press()

                local Shop = Config.Shop == true and Config.Own ~= true
                local Paid = Config.Paid == true

                if Shop and Paid then
                    Cfg.Purchase(Config)
                elseif Config.Own == true or Config.Owned == true or Config.CanLoad == true or (Shop and not Paid) or Cfg.Premium then
                    -- Free shop configs claim + load on the server fetch path.
                    Cfg.LoadCloud(Config)
                else
                    Cfg.Purchase(Config)
                end
            end)

            Items.CardClose:OnHover(function()
                Items.CardClose:Apply({ImageColor3 = Preset.TextColor})
            end, function()
                Items.CardClose:Apply({ImageColor3 = Preset.Unselected})
            end)

            Items.CardClose:OnClick(function()
                if Cfg.Selected then
                    Cfg.Dismissed[Cfg.Selected] = true
                    Cfg.RenderCard()
                end
            end)

            Items.Scroll:OnPropertyChange("AbsoluteCanvasSize", function()
                local Scroll = Items.Scroll.Instance
                local Overflow = Scroll.AbsoluteCanvasSize.Y > Scroll.AbsoluteWindowSize.Y + 1

                Scroll.ClipsDescendants = Overflow
                Scroll.ScrollBarThickness = Overflow and 3 or 0
                Items.ScrollPadding.Instance.PaddingRight = UDim.new(0, Overflow and 9 or 0)
            end)

            Items.List:OnPropertyChange("AbsoluteSize", function()
                local Size = math.max(1, math.floor((Items.List.Instance.AbsoluteSize.Y + 4) / 38))

                if Size ~= Cfg.PageSize then
                    local First = (Cfg.Current - 1) * Cfg.PageSize + 1

                    Cfg.PageSize = Size
                    Cfg.Current = math.ceil(First / Size)
                    Cfg.Rebuild()
                end
            end)

            Cfg.FilterDropdown = {
                Options = {"All Configs", "My Configs", "Liked"},
                MaxOptions = 3,
                MinWidth = 150,
                ScrollBarThickness = 0,
                Items = {Outline = Items.Filter},

                IsSelected = function(Text)
                    return Cfg.Filter == Text
                end,

                Select = function(Text)
                    Cfg.Filter = Text
                    Cfg.Current = 1
                    Cfg.Rebuild()

                    Library:GetDropdownPopup().Close()
                end,

                OnClose = function()
                    Items.FilterIcon:Apply({ImageColor3 = Cfg.Filter ~= "All Configs" and Preset.Accent or Preset.Unselected})
                end,
            }

            Items.Filter:OnClick(function()
                local Popup = Library:GetDropdownPopup()

                if Popup.Open and Popup.Owner == Cfg.FilterDropdown then
                    Popup.Close()

                    return
                end

                Popup.Show(Cfg.FilterDropdown)
                Popup.Place = function()
                    local Anchor = Items.Filter.Instance
                    local Size = Popup.Popup.Instance.AbsoluteSize
                    local Viewport = Camera.ViewportSize
                    local X = math.clamp(Anchor.AbsolutePosition.X + Anchor.AbsoluteSize.X - Size.X, 4, math.max(4, Viewport.X - Size.X - 4))
                    local Y = Anchor.AbsolutePosition.Y + Anchor.AbsoluteSize.Y + GuiInset + 6

                    Popup.Holder.Instance.Position = Offset(X - Popup.Pad, Y - Popup.Pad)
                end

                Items.FilterIcon:Apply({ImageColor3 = Preset.Accent})
            end)

            Library:RegisterThemeRefresh(function()
                Cfg.UpdateHeader(true)
                Cfg.RenderCard()
                Items.FilterIcon.Instance.ImageColor3 = Cfg.Filter ~= "All Configs" and Preset.Accent or Preset.Unselected
            end)

            do
                local Window = Library.CurrentWindow
                local Dark = Window.Items.Dark
                local MaxTags = 5
                local MaxImages = 4
                local Popup = {Open = false, Paid = false, Tags = {}, Images = {}, TagChips = {}, ImageChips = {}, Items = {}}
                local PItems = Popup.Items

                PItems.Holder = Library:Create("Frame", {Parent = Dark.Instance; Visible = false; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY; ZIndex = 60})
                Library:Create("UIPadding", {Parent = PItems.Holder.Instance; PaddingTop = UDim.new(0, 20); PaddingBottom = UDim.new(0, 20); PaddingRight = UDim.new(0, 20); PaddingLeft = UDim.new(0, 20)})
                PItems.Popup = Library:Create("Frame", {Parent = PItems.Holder.Instance; Active = true; BackgroundColor3 = Preset.SectionBackground; Size = Pos(0, 340, 0, 0); AutomaticSize = Enum.AutomaticSize.Y}):Themify("SectionBackground", "BackgroundColor3")
                PItems.Popup:Panel()
                Library:Create("UIPadding", {Parent = PItems.Popup.Instance; PaddingTop = UDim.new(0, 10); PaddingBottom = UDim.new(0, 11); PaddingRight = UDim.new(0, 10); PaddingLeft = UDim.new(0, 10)})
                Library:Create("UIListLayout", {Parent = PItems.Popup.Instance; Padding = UDim.new(0, 10); SortOrder = Enum.SortOrder.LayoutOrder})
                PItems.Slide = Library:Create("NumberValue", {Parent = PItems.Holder.Instance; Value = -12})

                PItems.Header = Library:Create("Frame", {Parent = PItems.Popup.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 16)})
                Library:Create("UIListLayout", {Parent = PItems.Header.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                PItems.Title = Library:Create("TextLabel", {Parent = PItems.Header.Instance; LayoutOrder = 1; Text = "Create Config"; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; Size = Pos(0, 0, 1, 0); RichText = false})
                Library:Create("UIPadding", {Parent = PItems.Title.Instance; PaddingBottom = UDim.new(0, 1)})
                Library:Create("UIFlexItem", {Parent = PItems.Title.Instance; FlexMode = Enum.UIFlexMode.Fill})
                PItems.Close = Library:Create("ImageButton", {Parent = PItems.Header.Instance; LayoutOrder = 2; Image = Images.X; ImageColor3 = Preset.Unselected; BackgroundTransparency = 1; Size = Offset(10, 10)}):Themify("Unselected", "ImageColor3"):Themify("TextColor", "ImageColor3")

                PItems.Line = Library:Create("Frame", {Parent = PItems.Popup.Instance; LayoutOrder = 2; BackgroundColor3 = Preset.Accent; Size = Pos(1, 0, 0, 1)}):Themify("Accent", "BackgroundColor3")
                Library:Create("UIGradient", {Parent = PItems.Line.Instance; Transparency = Gradients.LineCenter})
                Library:Create("UIShadow", {Parent = PItems.Line.Instance; BlurRadius = UDim.new(0, 10); Color = Preset.Accent; Transparency = 0.85}):Themify("Accent", "Color")

                local CreateField = function(Text, Max, LayoutOrder)
                    local Field = {Max = Max}

                    Field.Frame = Library:Create("Frame", {Parent = PItems.Popup.Instance; LayoutOrder = LayoutOrder; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                    Library:Create("UIListLayout", {Parent = Field.Frame.Instance; Padding = UDim.new(0, 6); SortOrder = Enum.SortOrder.LayoutOrder})
                    Field.Label = Library:Create("Frame", {Parent = Field.Frame.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 16)})
                    Library:Create("UIListLayout", {Parent = Field.Label.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                    Field.Title = Library:Create("TextLabel", {Parent = Field.Label.Instance; LayoutOrder = 1; Text = Text; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; Size = Pos(0, 0, 1, 0); RichText = false})
                    Library:Create("UIPadding", {Parent = Field.Title.Instance; PaddingBottom = UDim.new(0, 2)})
                    Library:Create("UIFlexItem", {Parent = Field.Title.Instance; FlexMode = Enum.UIFlexMode.Fill})

                    if Max then
                        Field.Counter = Library:Create("TextLabel", {Parent = Field.Label.Instance; LayoutOrder = 2; Text = "0/" .. Max; TextColor3 = Preset.Unselected; TextXAlignment = Enum.TextXAlignment.Left; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.X; Size = Pos(0, 0, 1, 0); RichText = false}):Themify("Unselected", "TextColor3")
                        Library:Create("UIPadding", {Parent = Field.Counter.Instance; PaddingTop = UDim.new(0, 1); PaddingBottom = UDim.new(0, 2)})
                    end

                    return Field
                end

                local CreateInput = function(Parent, Data)
                    local Input = {}

                    Input.Outline = Library:Create("Frame", {Parent = Parent.Instance; LayoutOrder = Data.LayoutOrder or 2; Active = true; BackgroundColor3 = Preset.OtherBackgrounds; Size = Data.Size}):Themify("OtherBackgrounds", "BackgroundColor3")
                    Input.Box = Input.Outline:Box()
                    Input.Box.Stroke:Themify("Accent", "Color"):Themify("Danger", "Color")
                    Input.Input = Library:Create("TextBox", {Parent = Input.Outline.Instance; ClearTextOnFocus = false; PlaceholderText = Data.Placeholder; PlaceholderColor3 = Preset.Placeholder; Text = ""; TextXAlignment = Enum.TextXAlignment.Left; TextYAlignment = Data.MultiLine and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center; TextWrapped = Data.MultiLine == true; MultiLine = Data.MultiLine == true; BackgroundTransparency = 1; ClipsDescendants = true; Size = Pos(1, 0, 1, 0); RichText = false}):Themify("Placeholder", "PlaceholderColor3")
                    Library:Create("UIPadding", {Parent = Input.Input.Instance; PaddingTop = UDim.new(0, Data.MultiLine and 6 or 0); PaddingBottom = UDim.new(0, 2); PaddingLeft = UDim.new(0, 8); PaddingRight = UDim.new(0, 8)})

                    if Data.Fill then
                        Library:Create("UIFlexItem", {Parent = Input.Outline.Instance; FlexMode = Enum.UIFlexMode.Fill})
                    end

                    Input.Focused = false

                    Input.Update = function(Immediate)
                        Input.Box.Stroke:Apply({Color = Input.Error and Preset.Danger or (Input.Focused and Preset.Accent or Preset.Outline), Transparency = (Input.Error or Input.Focused) and 0.3 or 0.5}, Immediate)
                    end

                    Input.Flash = function()
                        Input.Error = true
                        Input.Update()

                        task.delay(1, function()
                            Input.Error = false
                            Input.Update()
                        end)
                    end

                    Input.Outline:OnClick(function()
                        Input.Input.Instance:CaptureFocus()
                    end)

                    Library:Connect(Input.Input.Instance.Focused, function()
                        Input.Focused = true
                        Input.Update()
                    end)

                    Library:Connect(Input.Input.Instance.FocusLost, function(Enter)
                        Input.Focused = false
                        Input.Update()

                        if Enter and Data.Enter then
                            Data.Enter()
                        end
                    end)

                    Input.Input:OnPropertyChange("Text", function()
                        local Text = Input.Input.Instance.Text

                        if Data.Max and utf8.len(Text) and utf8.len(Text) > Data.Max then
                            Input.Input.Instance.Text = string.sub(Text, 1, utf8.offset(Text, Data.Max + 1) - 1)

                            return
                        end

                        if Data.Changed then
                            Data.Changed(Text)
                        end
                    end)

                    Library:RegisterThemeRefresh(function()
                        Input.Update(true)
                    end)

                    return Input
                end

                local CreateKindButton = function(Parent, LayoutOrder, Text)
                    local Button = Library:Create("TextButton", {Parent = Parent.Instance; LayoutOrder = LayoutOrder; BackgroundColor3 = Preset.OtherBackgrounds; Size = Pos(0, 0, 1, 0)}):Themify("OtherBackgrounds", "BackgroundColor3"):Themify("Accent", "BackgroundColor3")
                    Button:Box()
                    Library:Create("UIFlexItem", {Parent = Button.Instance; FlexMode = Enum.UIFlexMode.Fill})
                    Library:Create("UIPadding", {Parent = Library:Create("TextLabel", {Parent = Button.Instance; Text = Text; TextXAlignment = Enum.TextXAlignment.Center; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0)}).Instance; PaddingBottom = UDim.new(0, 2)})

                    return Button
                end

                PItems.NameField = CreateField("Name", 80, 4)
                PItems.Name = CreateInput(PItems.NameField.Frame, {Size = Pos(1, 0, 0, 28); Placeholder = "My config..."; Max = 80; Changed = function(Text)
                    PItems.NameField.Counter.Instance.Text = (utf8.len(Text) or 0) .. "/80"
                end})

                PItems.DescriptionField = CreateField("Description", 280, 5)
                PItems.Description = CreateInput(PItems.DescriptionField.Frame, {Size = Pos(1, 0, 0, 56); Placeholder = "One short line buyers will see"; Max = 280; MultiLine = true; Changed = function(Text)
                    PItems.DescriptionField.Counter.Instance.Text = (utf8.len(Text) or 0) .. "/280"
                end})

                PItems.KindField = CreateField("Listing", nil, 6)
                PItems.KindField.Frame.Instance.Visible = false
                PItems.KindRow = Library:Create("Frame", {Parent = PItems.KindField.Frame.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 28)})
                Library:Create("UIListLayout", {Parent = PItems.KindRow.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                PItems.Free = CreateKindButton(PItems.KindRow, 1, "Free")
                PItems.Paid = CreateKindButton(PItems.KindRow, 2, "Paid")

                PItems.PriceField = CreateField("Price (tokens)", nil, 7)
                PItems.PriceField.Frame.Instance.Visible = false
                PItems.Price = CreateInput(PItems.PriceField.Frame, {Size = Pos(1, 0, 0, 28); Placeholder = "2"; Max = 8})

                PItems.TagField = CreateField("Tags", MaxTags, 8)
                PItems.Add = Library:Create("Frame", {Parent = PItems.TagField.Frame.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 28)})
                Library:Create("UIListLayout", {Parent = PItems.Add.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                PItems.Tag = CreateInput(PItems.Add, {LayoutOrder = 1; Size = Pos(0, 0, 1, 0); Fill = true; Placeholder = "Type a tag, press Enter"; Max = 24; Enter = function()
                    Popup.AddTag()
                end})
                PItems.AddTag = Library:Create("TextButton", {Parent = PItems.Add.Instance; LayoutOrder = 2; BackgroundColor3 = Preset.Accent; Size = Offset(28, 28)}):Themify("Accent", "BackgroundColor3"):AccentBox()
                Library:Create("ImageLabel", {Parent = PItems.AddTag.Instance; Image = Images.Plus; AnchorPoint = Vec(0.5, 0.5); BackgroundTransparency = 1; Position = Pos(0.5, 0, 0.5, 0); Size = Offset(12, 12)})
                PItems.TagList = Library:Create("Frame", {Parent = PItems.TagField.Frame.Instance; LayoutOrder = 3; Visible = false; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                Library:Create("UIListLayout", {Parent = PItems.TagList.Instance; Padding = UDim.new(0, 6); Wraps = true; FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder})

                PItems.ShowcaseField = CreateField("YouTube", 300, 9)
                PItems.Showcase = CreateInput(PItems.ShowcaseField.Frame, {Size = Pos(1, 0, 0, 28); Placeholder = "https://youtu.be/…"; Max = 300; Changed = function(Text)
                    PItems.ShowcaseField.Counter.Instance.Text = (utf8.len(Text) or 0) .. "/300"
                end})

                PItems.ImageField = CreateField("Images", MaxImages, 10)
                PItems.ImageAdd = Library:Create("Frame", {Parent = PItems.ImageField.Frame.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 28)})
                Library:Create("UIListLayout", {Parent = PItems.ImageAdd.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})
                PItems.Image = CreateInput(PItems.ImageAdd, {LayoutOrder = 1; Size = Pos(0, 0, 1, 0); Fill = true; Placeholder = "https://… image link, press Enter"; Max = 500; Enter = function()
                    Popup.AddImage()
                end})
                PItems.AddImage = Library:Create("TextButton", {Parent = PItems.ImageAdd.Instance; LayoutOrder = 2; BackgroundColor3 = Preset.Accent; Size = Offset(28, 28)}):Themify("Accent", "BackgroundColor3"):AccentBox()
                Library:Create("ImageLabel", {Parent = PItems.AddImage.Instance; Image = Images.Plus; AnchorPoint = Vec(0.5, 0.5); BackgroundTransparency = 1; Position = Pos(0.5, 0, 0.5, 0); Size = Offset(12, 12)})
                PItems.ImageList = Library:Create("Frame", {Parent = PItems.ImageField.Frame.Instance; LayoutOrder = 3; Visible = false; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); AutomaticSize = Enum.AutomaticSize.Y})
                Library:Create("UIListLayout", {Parent = PItems.ImageList.Instance; Padding = UDim.new(0, 6); Wraps = true; FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder})

                PItems.Buttons = Library:Create("Frame", {Parent = PItems.Popup.Instance; LayoutOrder = 11; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 28)}):Spread(8)
                Library:Create("UIListLayout", {Parent = PItems.Buttons.Instance; Padding = UDim.new(0, 8); FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder; VerticalAlignment = Enum.VerticalAlignment.Center})

                local Place = function()
                    local Area = Dark.Instance.AbsoluteSize
                    local Size = PItems.Holder.Instance.AbsoluteSize

                    PItems.Holder.Instance.Position = Offset(math.floor((Area.X - Size.X) / 2), math.floor((Area.Y - Size.Y) / 2) + math.round(PItems.Slide.Instance.Value))
                end

                PItems.Slide:OnPropertyChange("Value", Place)
                PItems.Holder:OnPropertyChange("AbsoluteSize", Place)
                Dark:OnPropertyChange("AbsoluteSize", Place)

                local ShortUrl = function(Url)
                    if utf8.len(Url) and utf8.len(Url) > 28 then
                        return string.sub(Url, 1, 25) .. "…"
                    end

                    return Url
                end

                local IsHttps = function(Url)
                    return string.match(Url, "^https://[%w%p]+") ~= nil
                end

                local IsYoutube = function(Url)
                    local Host = string.match(string.lower(Url), "^https?://([^/]+)")

                    if not Host then
                        return false
                    end

                    Host = string.gsub(Host, "^www%.", "")

                    return Host == "youtube.com" or Host == "m.youtube.com" or Host == "youtu.be" or Host == "youtube-nocookie.com"
                end

                Popup.SyncKind = function()
                    local CanSell = Cfg.CanSell == true

                    PItems.KindField.Frame.Instance.Visible = CanSell
                    PItems.PriceField.Frame.Instance.Visible = CanSell and Popup.Paid

                    if not CanSell then
                        Popup.Paid = false
                    end

                    PItems.Free:Apply({BackgroundColor3 = Popup.Paid and Preset.OtherBackgrounds or Preset.Accent})
                    PItems.Paid:Apply({BackgroundColor3 = Popup.Paid and Preset.Accent or Preset.OtherBackgrounds})
                end

                Popup.SyncSeller = Popup.SyncKind

                Popup.RenderTags = function()
                    for Index = 1, #Popup.Tags do
                        local Text = Popup.Tags[Index]
                        local Chip = Popup.TagChips[Index]

                        if not Chip then
                            Chip = CreateChip(PItems.TagList, "", true)
                            Chip.Instance.LayoutOrder = Index

                            Chip.Remove:OnClick(function()
                                local Found = table.find(Popup.Tags, Chip.Value)

                                if Found then
                                    table.remove(Popup.Tags, Found)
                                    Popup.RenderTags()
                                end
                            end)

                            Popup.TagChips[Index] = Chip
                        end

                        Chip.Value = Text
                        Chip.Instance.Visible = true
                        Chip.Title.Instance.Text = Text
                    end

                    for Index = #Popup.Tags + 1, #Popup.TagChips do
                        Popup.TagChips[Index].Instance.Visible = false
                    end

                    PItems.TagList.Instance.Visible = #Popup.Tags > 0
                    PItems.TagField.Counter.Instance.Text = #Popup.Tags .. "/" .. MaxTags
                end

                Popup.RenderImages = function()
                    for Index = 1, #Popup.Images do
                        local Url = Popup.Images[Index]
                        local Chip = Popup.ImageChips[Index]

                        if not Chip then
                            Chip = CreateChip(PItems.ImageList, "", true)
                            Chip.Instance.LayoutOrder = Index

                            Chip.Remove:OnClick(function()
                                local Found = table.find(Popup.Images, Chip.Value)

                                if Found then
                                    table.remove(Popup.Images, Found)
                                    Popup.RenderImages()
                                end
                            end)

                            Popup.ImageChips[Index] = Chip
                        end

                        Chip.Value = Url
                        Chip.Instance.Visible = true
                        Chip.Title.Instance.Text = ShortUrl(Url)
                    end

                    for Index = #Popup.Images + 1, #Popup.ImageChips do
                        Popup.ImageChips[Index].Instance.Visible = false
                    end

                    PItems.ImageList.Instance.Visible = #Popup.Images > 0
                    PItems.ImageField.Counter.Instance.Text = #Popup.Images .. "/" .. MaxImages
                end

                Popup.AddTag = function()
                    local Text = string.lower(string.match(PItems.Tag.Input.Instance.Text, "^%s*(.-)%s*$") or "")

                    if Text == "" then
                        return
                    end

                    if #Popup.Tags >= MaxTags then
                        PItems.Tag.Flash()
                        Cfg.Alert("Tags", "A config can have up to " .. MaxTags .. " tags")

                        return
                    end

                    if not table.find(Popup.Tags, Text) then
                        table.insert(Popup.Tags, Text)
                    end

                    PItems.Tag.Input.Instance.Text = ""
                    Popup.RenderTags()
                end

                Popup.AddImage = function()
                    local Text = string.match(PItems.Image.Input.Instance.Text, "^%s*(.-)%s*$") or ""

                    if Text == "" then
                        return
                    end

                    if not IsHttps(Text) then
                        PItems.Image.Flash()
                        Cfg.Alert("Images", "Use an https:// image link")

                        return
                    end

                    if #Popup.Images >= MaxImages then
                        PItems.Image.Flash()
                        Cfg.Alert("Images", "A config can have up to " .. MaxImages .. " images")

                        return
                    end

                    if not table.find(Popup.Images, Text) then
                        table.insert(Popup.Images, Text)
                    end

                    PItems.Image.Input.Instance.Text = ""
                    Popup.RenderImages()
                end

                Popup.Show = function(Existing)
                    if Popup.Open then
                        return
                    end

                    Popup.Open = true
                    Popup.Editing = type(Existing) == "table" and Existing.Own == true and Existing or nil
                    Popup.Paid = false
                    Popup.Tags = {}
                    Popup.Images = {}

                    if Popup.Editing then
                        local Edit = Popup.Editing
                        local Tokens = math.max(1, math.floor((tonumber(Edit.PriceUnits) or 0) / 1000 + 1e-9))

                        Popup.Paid = Edit.Paid == true and Cfg.CanSell == true
                        Popup.Tags = table.clone(Edit.Tags or {})
                        Popup.Images = table.clone(Edit.Images or {})
                        PItems.Title.Instance.Text = "Edit Config"
                        PItems.SubmitBtn.Title.Instance.Text = "Save"
                        PItems.Name.Input.Instance.Text = tostring(Edit.Name or "")
                        PItems.Description.Input.Instance.Text = tostring(Edit.Description or "")
                        PItems.Showcase.Input.Instance.Text = tostring(Edit.Showcase or "")
                        PItems.Price.Input.Instance.Text = tostring(Tokens)
                        -- Name is locked once buyers exist so shop links stay stable.
                        PItems.Name.Input.Instance.TextEditable = not ((tonumber(Edit.Purchases) or 0) > 0 and Edit.Paid == true)
                    else
                        PItems.Title.Instance.Text = "Create Config"
                        PItems.SubmitBtn.Title.Instance.Text = "Create"
                        PItems.Name.Input.Instance.Text = ""
                        PItems.Description.Input.Instance.Text = ""
                        PItems.Showcase.Input.Instance.Text = ""
                        PItems.Price.Input.Instance.Text = "2"
                        PItems.Name.Input.Instance.TextEditable = true
                    end

                    PItems.Tag.Input.Instance.Text = ""
                    PItems.Image.Input.Instance.Text = ""
                    PItems.NameField.Counter.Instance.Text = (utf8.len(PItems.Name.Input.Instance.Text) or 0) .. "/80"
                    PItems.DescriptionField.Counter.Instance.Text = (utf8.len(PItems.Description.Input.Instance.Text) or 0) .. "/280"
                    PItems.ShowcaseField.Counter.Instance.Text = (utf8.len(PItems.Showcase.Input.Instance.Text) or 0) .. "/300"
                    Popup.RenderTags()
                    Popup.RenderImages()
                    Popup.SyncKind()

                    Window.Popups += 1

                    Library:ClosePopups()

                    Dark.Instance.Visible = true
                    Dark:Apply({BackgroundTransparency = 0.45})

                    PItems.Holder:FadeFrame(true)
                    PItems.Slide:Apply({Value = 0})
                end

                Popup.Close = function()
                    if not Popup.Open then
                        return
                    end

                    Popup.Open = false
                    Popup.Editing = nil
                    Window.Popups -= 1

                    for _, Input in {PItems.Name, PItems.Description, PItems.Tag, PItems.Showcase, PItems.Image, PItems.Price} do
                        Input.Input.Instance:ReleaseFocus()
                    end

                    if Window.Popups == 0 and not Window.SearchOpen then
                        Dark:Apply({BackgroundTransparency = 1})
                    end

                    PItems.Holder:FadeFrame(false)
                    PItems.Slide:Apply({Value = -12})

                    task.delay(Library.TweeningSpeed, function()
                        if Popup.Open then
                            return
                        end

                        if Window.Popups == 0 and not Window.SearchOpen then
                            Dark.Instance.Visible = false
                        end
                    end)
                end

                Popup.Submit = function()
                    local Editing = Popup.Editing
                    local Name = string.match(PItems.Name.Input.Instance.Text, "^%s*(.-)%s*$") or ""

                    if Name == "" or utf8.len(Name) < 3 then
                        PItems.Name.Flash()
                        Cfg.Alert(Editing and "Edit Config" or "Create Config", "Name must be at least 3 characters")

                        return
                    end

                    local Showcase = string.match(PItems.Showcase.Input.Instance.Text, "^%s*(.-)%s*$") or ""

                    if Showcase ~= "" and not IsYoutube(Showcase) then
                        PItems.Showcase.Flash()
                        Cfg.Alert("YouTube", "Use a youtube.com or youtu.be link")

                        return
                    end

                    local Paid = Cfg.CanSell == true and Popup.Paid == true
                    local Tokens = 0

                    if Paid then
                        Tokens = math.floor(tonumber(PItems.Price.Input.Instance.Text) or 0)

                        if Tokens < 1 then
                            PItems.Price.Flash()
                            Cfg.Alert("Price", "Paid configs need at least 1 token")

                            return
                        end
                    end

                    if Editing then
                        Editing.Name = Name
                        Editing.Description = string.match(PItems.Description.Input.Instance.Text, "^%s*(.-)%s*$") or ""
                        Editing.Tags = table.clone(Popup.Tags)
                        Editing.Images = table.clone(Popup.Images)
                        Editing.Showcase = Showcase
                        Editing.PriceUnits = Tokens * 1000
                        Editing.Paid = Paid

                        if Cfg.Callbacks.Edit and Cfg.Callbacks.Edit(Editing) == false then
                            return
                        end

                        Popup.Close()
                        Cfg.RenderDetails(true)
                        Cfg.Alert("Config Saved", "Updated <accent>" .. Editing.Name .. "</accent>")

                        return
                    end

                    local Config = {
                        Name = Name,
                        Description = string.match(PItems.Description.Input.Instance.Text, "^%s*(.-)%s*$") or "",
                        Tags = table.clone(Popup.Tags),
                        Images = table.clone(Popup.Images),
                        Showcase = Showcase,
                        PriceUnits = Tokens * 1000,
                        Paid = Paid,
                        Creator = LocalPlayer.Name,
                        UserId = LocalPlayer.UserId,
                        Updated = os.time(),
                        Likes = 0,
                        Downloads = 0,
                        Own = true,
                        Owned = true,
                        Data = Services.HttpService:JSONEncode(Library:GetConfigTable()),
                    }

                    if Cfg.Callbacks.Create and Cfg.Callbacks.Create(Config) == false then
                        return
                    end

                    Popup.Close()

                    Cfg.AddConfig(Config)
                    Cfg.Reveal(Config)
                    Cfg.Alert("Config Created", "Shared <accent>" .. Config.Name .. "</accent> to the cloud")
                end

                PItems.Buttons:CreateActionButton({LayoutOrder = 1; Text = "Cancel"; Callback = Popup.Close})
                PItems.SubmitBtn = PItems.Buttons:CreateActionButton({LayoutOrder = 2; Text = "Create"; Accent = true; Callback = Popup.Submit})

                PItems.Free:OnClick(function()
                    Popup.Paid = false
                    Popup.SyncKind()
                end)

                PItems.Paid:OnClick(function()
                    if Cfg.CanSell ~= true then
                        Cfg.Alert("Seller Required", "Paid listings need seller approval on solixhub.com")

                        return
                    end

                    Popup.Paid = true

                    if PItems.Price.Input.Instance.Text == "" or PItems.Price.Input.Instance.Text == "0" then
                        PItems.Price.Input.Instance.Text = "2"
                    end

                    Popup.SyncKind()
                end)

                PItems.AddTag:OnClick(function()
                    Popup.AddTag()
                end)

                PItems.AddImage:OnClick(function()
                    Popup.AddImage()
                end)

                PItems.Close:OnHover(function()
                    PItems.Close:Apply({ImageColor3 = Preset.TextColor})
                end, function()
                    PItems.Close:Apply({ImageColor3 = Preset.Unselected})
                end)

                PItems.Close:OnClick(Popup.Close)

                Cfg.CanSell = Data.CanSell == true
                Cfg.CreatePopup = Popup
                Popup.SyncKind()
            end

            Items.Create:OnClick(function()
                if not Cfg.Premium then
                    if tick() - (Cfg.LockedTick or 0) < 2 then
                        return
                    end

                    Cfg.LockedTick = tick()
                    Cfg.Alert("Premium Required", "Buy " .. Cfg.PremiumName .. " at <accent>" .. Link .. "</accent> to create configs")

                    return
                end

                Cfg.CreatePopup.Show()
            end)

            Cfg.UpdateHeader(true)
            Cfg.SetConfigs(Data.Configs)

            return Cloud
        end

        Library.AddPreview = function(self, Data)
            Data = Data or {}

            local Page = self.Tab
            local Tab = Page and Page.ParentTab
            local Black = Color3.fromRGB(0, 0, 0)

            local Cfg = {
                Height = Data.Height or 300,
                Fill = Data.Fill == true,
                UserId = Data.UserId or LocalPlayer.UserId,
                Zoom = Data.Zoom or 10,
                MinZoom = Data.MinZoom or 4,
                PlayerName = Data.Name or LocalPlayer.Name,
                DisplayName = Data.DisplayName or Data.Name or LocalPlayer.DisplayName,
                Holding = Data.Weapon or "Assault Rifle",
                WeaponImage = Data.WeaponIcon,
                FlagList = Data.Flags or {"Visible"},
                Health = 100,
                MaxHealth = 100,
                BarValues = Data.BarValues or {},
                RotationSpeed = Data.RotationSpeed or 0.6,
                AutoRotate = Data.AutoRotate ~= false,
                EspEnabled = Data.Esp ~= false,
                ZoomMultiplier = 2,
                LoadId = 0,

                Settings = Data.Settings or {
                    Enabled = true,
                    Font = Data.Font or "Tahoma",
                    FontSize = Data.FontSize or 12,
                    FontType = "none",

                    BoundingBox = {
                        Enabled = true,
                        DynamicBox = false,
                        IncludeAccessories = false,
                        Type = "2D",
                        Rotation = 90,
                        Animation = false,
                        AnimationSpeed = 1,
                        Color = {White, White},
                        Transparency = {0, 0},
                        Glow = {Enabled = true, Rotation = 90, Color = {White, White}, Transparency = {0.35, 0.5}},
                        Fill = {Enabled = true, Image = false, Rotation = 90, Color = {White, White}, Transparency = {0.85, 0.9}, Asset = "", ImageTransparency = 0, ImageRotation = 0, ScaleType = "Stretch"},
                    },

                    Bars = {
                        HealthBar = {Enabled = true, Position = "Left", Color = {Color3.fromRGB(255, 0, 0), Color3.fromRGB(250, 225, 0), Color3.fromRGB(20, 255, 0)}, Animation = false, Text = {Enabled = false, FollowBar = false, Ending = "", Position = "Left", Color = White, Transparency = 0}},
                    },

                    Name = {Enabled = true, UseDisplay = false, Position = "Top", Color = White, Transparency = 0},
                    Distance = {Enabled = true, Ending = "m", Position = "Bottom", Color = White, Transparency = 0},
                    Weapon = {Enabled = false, Position = "Bottom", Color = White, Transparency = 0, Icon = {Enabled = false, Side = "right", Size = 14, Transparency = 0}},
                    Flags = {Enabled = false, Position = "Right", Color = White, Transparency = 0, DeadColor = White, FriendColor = White, Selected = {}},
                    Tracers = {Enabled = false, Origin = "Bottom", Color = White, Thickness = 1, Transparency = 0, Outline = {Enabled = true, Color = Black, Thickness = 1}},
                    Skeleton = {Enabled = false, Color = White, Thickness = 1, Transparency = 0, Outline = {Enabled = true, Color = Black, Thickness = 1}},
                    VisibilityCheck = {Enabled = false, VisibleColor = White, OccludedColor = White},
                },

                Items = {},
                Objects = {},
                Parts = {},
                PartsByName = {},
                SkeletonLines = {},
                TextLayout = {},
                BarParents = {},
                AnimatedBars = {},
                BarGradientTime = {},
                BoxGradientTime = 0,
            }

            local Preview = setmetatable(Cfg, Library)
            local Items, Objects = Cfg.Items, Cfg.Objects
            local Sequences = {}
            local Model, Root

            local Layout = {
                {Pos(0, -1, 0, -1), Pos(0.3, 0, 0, 1), Vec(0, 0), 0},
                {Pos(0, -1, 0, -1), Pos(0, 1, 0.3, 0), Vec(0, 0), 180},
                {Pos(1, 1, 0, -1), Pos(0.3, 0, 0, 1), Vec(1, 0), 0},
                {Pos(1, 1, 0, -1), Pos(0, 1, 0.3, 0), Vec(1, 0), 180},
                {Pos(0, -1, 1, 1), Pos(0.3, 0, 0, 1), Vec(0, 1), 0},
                {Pos(0, -1, 1, 1), Pos(0, 1, 0.3, 0), Vec(0, 1), -180},
                {Pos(1, 1, 1, 1), Pos(0.3, 0, 0, 1), Vec(1, 1), 0},
                {Pos(1, 1, 1, 1), Pos(0, 1, 0.3, 0), Vec(1, 1), -180},
            }

            local TextAlignments = {Left = Enum.TextXAlignment.Right, Right = Enum.TextXAlignment.Left, Top = Enum.TextXAlignment.Center, Bottom = Enum.TextXAlignment.Center}
            local ScaleTypes = {Stretch = Enum.ScaleType.Stretch, Fit = Enum.ScaleType.Fit, Tile = Enum.ScaleType.Tile, Crop = Enum.ScaleType.Crop}

            local BonesR15 = {
                {"Head", "UpperTorso"}, {"UpperTorso", "LowerTorso"},
                {"UpperTorso", "LeftUpperArm"}, {"LeftUpperArm", "LeftLowerArm"}, {"LeftLowerArm", "LeftHand"},
                {"UpperTorso", "RightUpperArm"}, {"RightUpperArm", "RightLowerArm"}, {"RightLowerArm", "RightHand"},
                {"LowerTorso", "LeftUpperLeg"}, {"LeftUpperLeg", "LeftLowerLeg"}, {"LeftLowerLeg", "LeftFoot"},
                {"LowerTorso", "RightUpperLeg"}, {"RightUpperLeg", "RightLowerLeg"}, {"RightLowerLeg", "RightFoot"},
            }

            local BonesR6 = {
                {"Head", "Torso"},
                {"Torso", "Left Arm"}, {"Torso", "Right Arm"}, {"Torso", "Left Leg"}, {"Torso", "Right Leg"},
                {"Head", "Left Arm"}, {"Head", "Right Arm"},
                {"Left Arm", "Right Arm"},
                {"Left Leg", "Right Leg"},
            }

            do
                local Font = Library:GetFont(Cfg.Settings.Font)
                local FontSize = Cfg.Settings.FontSize

                Cfg.FontName, Cfg.FontSize, Cfg.FlagsSize = Cfg.Settings.Font, FontSize, Cfg.Settings.Flags.FontSize or FontSize

                Items.Object = Library:Create("TextButton", {Parent = self.Items.Elements.Instance; BackgroundColor3 = Preset.Background; ClipsDescendants = true; Size = Pos(1, 0, 0, Cfg.Fill and 0 or Cfg.Height)}):Themify("Background", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Items.Object.Instance; CornerRadius = UDim.new(0, 4)})
                Library:Create("UIStroke", {Parent = Items.Object.Instance; ApplyStrokeMode = Enum.ApplyStrokeMode.Border; BorderOffset = UDim.new(0, -1); Color = Preset.Outline; Transparency = 0.75}):Themify("Outline", "Color")
                Library:Create("UIShadow", {Parent = Items.Object.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.82})
                Library:Create("UIGradient", {Parent = Items.Object.Instance; Rotation = 90; Color = Gradients.Button})

                if Cfg.Fill then
                    Library:Create("UIFlexItem", {Parent = Items.Object.Instance; FlexMode = Enum.UIFlexMode.Fill})
                end

                Items.Viewport = Library:Create("ViewportFrame", {Parent = Items.Object.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0)})
                Items.WorldModel = Library:Create("WorldModel", {Parent = Items.Viewport.Instance})
                Items.Camera = Library:Create("Camera", {Parent = Items.Viewport.Instance; FieldOfView = 60})
                Items.Viewport.Instance.CurrentCamera = Items.Camera.Instance

                Objects.FillLayer = Library:Create("Frame", {Parent = Items.Viewport.Instance; Visible = false; BackgroundTransparency = 1; ZIndex = 1}).Instance
                Objects.RenderFrame = Library:Create("Frame", {Parent = Items.Viewport.Instance; Visible = false; BackgroundTransparency = 1; ZIndex = 2}).Instance
                Objects.Tracers = Library:Create("Frame", {Parent = Items.Viewport.Instance; Visible = false; AnchorPoint = Vec(0.5, 0.5); Size = Offset(1, 1); ZIndex = 3}).Instance
                Objects.TracerStroke = Library:Create("UIStroke", {Parent = Objects.Tracers; Color = Black; Thickness = 1; LineJoinMode = Enum.LineJoinMode.Miter}).Instance
                Objects.SkeletonLayer = Library:Create("Frame", {Parent = Items.Viewport.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); ZIndex = 4}).Instance
                Objects.CornerLayer = Library:Create("Frame", {Parent = Items.Viewport.Instance; Visible = false; BackgroundTransparency = 1; ZIndex = 5}).Instance
                Objects.HolderLayer = Library:Create("Frame", {Parent = Items.Viewport.Instance; Visible = false; BackgroundTransparency = 1; ZIndex = 6}).Instance
                Objects.CornerFillLayer = Library:Create("Frame", {Parent = Items.Viewport.Instance; Visible = false; BackgroundTransparency = 1; ZIndex = 7}).Instance

                Objects.TopHolder = Library:Create("Frame", {Parent = Objects.HolderLayer; AutomaticSize = Enum.AutomaticSize.Y; BackgroundTransparency = 1; AnchorPoint = Vec(0, 1); Position = Pos(0, -2, 0, -5); Size = Pos(1, 4, 0, 0)}).Instance
                Objects.BottomHolder = Library:Create("Frame", {Parent = Objects.HolderLayer; AutomaticSize = Enum.AutomaticSize.Y; BackgroundTransparency = 1; Position = Pos(0, -2, 1, 3); Size = Pos(1, 4, 0, 0)}).Instance
                Objects.LeftHolder = Library:Create("Frame", {Parent = Objects.HolderLayer; AutomaticSize = Enum.AutomaticSize.X; BackgroundTransparency = 1; AnchorPoint = Vec(1, 0); Position = Pos(0, -4, 0, -2); Size = Pos(0, 0, 1, 4)}).Instance
                Objects.RightHolder = Library:Create("Frame", {Parent = Objects.HolderLayer; AutomaticSize = Enum.AutomaticSize.X; BackgroundTransparency = 1; Position = Pos(1, 8, 0, -2); Size = Pos(0, 0, 1, 4)}).Instance

                Objects.TopTextHolder = Library:Create("Frame", {Parent = Objects.TopHolder; AutomaticSize = Enum.AutomaticSize.Y; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0)}).Instance
                Library:Create("UIListLayout", {Parent = Objects.TopTextHolder; VerticalAlignment = Enum.VerticalAlignment.Bottom; HorizontalAlignment = Enum.HorizontalAlignment.Center; Padding = UDim.new(0, 0); SortOrder = Enum.SortOrder.LayoutOrder})
                Library:Create("UIPadding", {Parent = Objects.TopTextHolder; PaddingBottom = UDim.new(0, 2)})
                Objects.BottomTextHolder = Library:Create("Frame", {Parent = Objects.BottomHolder; LayoutOrder = 2; AutomaticSize = Enum.AutomaticSize.Y; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0)}).Instance
                Library:Create("UIListLayout", {Parent = Objects.BottomTextHolder; HorizontalAlignment = Enum.HorizontalAlignment.Center; Padding = UDim.new(0, 0); SortOrder = Enum.SortOrder.LayoutOrder})
                Library:Create("UIPadding", {Parent = Objects.BottomTextHolder; PaddingTop = UDim.new(0, 2)})
                Objects.LeftTextHolder = Library:Create("Frame", {Parent = Objects.LeftHolder; AutomaticSize = Enum.AutomaticSize.XY; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0)}).Instance
                Library:Create("UIListLayout", {Parent = Objects.LeftTextHolder; HorizontalAlignment = Enum.HorizontalAlignment.Right; Padding = UDim.new(0, 0); SortOrder = Enum.SortOrder.LayoutOrder})
                Library:Create("UIPadding", {Parent = Objects.LeftTextHolder; PaddingTop = UDim.new(0, -3)})
                Objects.RightTextHolder = Library:Create("Frame", {Parent = Objects.RightHolder; LayoutOrder = 2; AutomaticSize = Enum.AutomaticSize.XY; BackgroundTransparency = 1}).Instance
                Library:Create("UIListLayout", {Parent = Objects.RightTextHolder; HorizontalAlignment = Enum.HorizontalAlignment.Left; Padding = UDim.new(0, 0); SortOrder = Enum.SortOrder.LayoutOrder})
                Library:Create("UIPadding", {Parent = Objects.RightTextHolder; PaddingTop = UDim.new(0, -3)})

                Objects.TopBarHolder = Library:Create("Frame", {Parent = Objects.TopHolder; Visible = false; AutomaticSize = Enum.AutomaticSize.Y; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0)}).Instance
                Library:Create("UIListLayout", {Parent = Objects.TopBarHolder; HorizontalAlignment = Enum.HorizontalAlignment.Center; Padding = UDim.new(0, 1); VerticalAlignment = Enum.VerticalAlignment.Bottom; SortOrder = Enum.SortOrder.LayoutOrder})
                Objects.BottomBarHolder = Library:Create("Frame", {Parent = Objects.BottomHolder; Visible = false; AutomaticSize = Enum.AutomaticSize.Y; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0)}).Instance
                Library:Create("UIListLayout", {Parent = Objects.BottomBarHolder; HorizontalAlignment = Enum.HorizontalAlignment.Center; Padding = UDim.new(0, 1); VerticalAlignment = Enum.VerticalAlignment.Bottom; SortOrder = Enum.SortOrder.LayoutOrder})
                Library:Create("UIPadding", {Parent = Objects.BottomBarHolder; PaddingTop = UDim.new(0, 2)})
                Objects.LeftBarHolder = Library:Create("Frame", {Parent = Objects.LeftHolder; Visible = false; AutomaticSize = Enum.AutomaticSize.X; BackgroundTransparency = 1; Size = Pos(0, 0, 1, 0)}).Instance
                Library:Create("UIListLayout", {Parent = Objects.LeftBarHolder; FillDirection = Enum.FillDirection.Horizontal; HorizontalAlignment = Enum.HorizontalAlignment.Right; Padding = UDim.new(0, 1); SortOrder = Enum.SortOrder.LayoutOrder})
                Library:Create("UIPadding", {Parent = Objects.LeftBarHolder; PaddingRight = UDim.new(0, 1)})
                Objects.RightBarHolder = Library:Create("Frame", {Parent = Objects.RightHolder; Visible = false; AutomaticSize = Enum.AutomaticSize.X; BackgroundTransparency = 1; Size = Pos(0, 0, 1, 0)}).Instance
                Library:Create("UIPadding", {Parent = Objects.RightBarHolder; PaddingLeft = UDim.new(0, -3)})

                Library:Create("UIListLayout", {Parent = Objects.TopHolder; VerticalAlignment = Enum.VerticalAlignment.Bottom; Padding = UDim.new(0, 3); SortOrder = Enum.SortOrder.LayoutOrder})
                Library:Create("UIListLayout", {Parent = Objects.BottomHolder; Padding = UDim.new(0, 1); SortOrder = Enum.SortOrder.LayoutOrder})
                Library:Create("UIPadding", {Parent = Objects.LeftHolder; PaddingRight = UDim.new(0, 1)})
                Library:Create("UIListLayout", {Parent = Objects.LeftHolder; FillDirection = Enum.FillDirection.Horizontal; HorizontalAlignment = Enum.HorizontalAlignment.Left; Padding = UDim.new(0, 5); SortOrder = Enum.SortOrder.LayoutOrder})
                Library:Create("UIListLayout", {Parent = Objects.RightHolder; FillDirection = Enum.FillDirection.Horizontal; HorizontalAlignment = Enum.HorizontalAlignment.Left; Padding = UDim.new(0, 2); SortOrder = Enum.SortOrder.LayoutOrder})

                Objects.BoxGlow = Library:Create("ImageLabel", {Parent = Objects.RenderFrame; Image = Images.Glow; ScaleType = Enum.ScaleType.Slice; SliceCenter = Rect.new(Vec(21, 21), Vec(79, 79)); AutomaticSize = Enum.AutomaticSize.XY; ImageTransparency = 0.65; ResampleMode = Enum.ResamplerMode.Pixelated; BackgroundTransparency = 1; Position = Pos(0, -21, 0, -21)}).Instance
                Objects.BoxGlowGradient = Library:Create("UIGradient", {Parent = Objects.BoxGlow; Rotation = 90; Color = ColorSeq(Black)}).Instance
                Library:Create("UIPadding", {Parent = Objects.BoxGlow; PaddingTop = UDim.new(0, 21); PaddingBottom = UDim.new(0, 19); PaddingLeft = UDim.new(0, 21); PaddingRight = UDim.new(0, 19)})
                Objects.BoxOutlineHolder = Library:Create("Frame", {Parent = Objects.BoxGlow; Visible = false; BackgroundTransparency = 1}).Instance
                Objects.BoxOutline = Library:Create("UIStroke", {Parent = Objects.BoxOutlineHolder; Color = White; Thickness = 3; LineJoinMode = Enum.LineJoinMode.Miter}).Instance
                Objects.BoxInlineHolder = Library:Create("Frame", {Parent = Objects.BoxGlow; Visible = false; BackgroundTransparency = 1; Position = Offset(-1, -1)}).Instance
                Objects.BoxInline = Library:Create("UIStroke", {Parent = Objects.BoxInlineHolder; Color = White; LineJoinMode = Enum.LineJoinMode.Miter}).Instance
                Objects.CornerHolder = Library:Create("Frame", {Parent = Objects.BoxGlow; Visible = false; BackgroundTransparency = 1; Position = Offset(-1, -1)}).Instance

                Objects.BoxFill = Library:Create("Frame", {Parent = Objects.FillLayer; Visible = false}).Instance
                Objects.BoxFillGradient = Library:Create("UIGradient", {Parent = Objects.BoxFill; Rotation = 90; Color = ColorSeq(Black, White); Transparency = NumSeq(1)}).Instance
                Objects.BoxFillImage = Library:Create("ImageLabel", {Parent = Objects.FillLayer; Visible = false; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); Image = "rbxassetid://0"; ScaleType = Enum.ScaleType.Stretch}).Instance

                for Index, Info in Layout do
                    local Line = Library:Create("Frame", {Parent = Objects.CornerLayer; ZIndex = 1 + Index; Visible = false; Position = Info[1]; Size = Info[2]; AnchorPoint = Info[3]; Rotation = Info[4]}).Instance

                    Objects["Line_" .. Index .. "_stroke"] = Library:Create("UIStroke", {Parent = Line; Color = Black; Thickness = 1; LineJoinMode = Enum.LineJoinMode.Miter}).Instance
                    Objects["Line_" .. Index] = Line
                end

                for Index, Info in Layout do
                    Objects["Line_" .. Index .. "_fill"] = Library:Create("Frame", {Parent = Objects.CornerFillLayer; ZIndex = 9 + Index; Visible = false; Position = Info[1]; Size = Info[2]; AnchorPoint = Info[3]; Rotation = Info[4]}).Instance
                end

                for BarName, Bar in Cfg.Settings.Bars do
                    local Outline = Library:Create("Frame", {Parent = Objects[Bar.Position .. "BarHolder"]; ZIndex = 5; BackgroundColor3 = Black; Size = Pos(1, 0, 0, 1)}).Instance
                    local Fill = Library:Create("Frame", {Parent = Outline; ZIndex = 6; Size = Pos(1, 0, 0, 1)}).Instance
                    local Text = Library:Create("TextLabel", {Parent = Objects[Bar.Position .. "TextHolder"]; FontFace = Font; TextSize = FontSize; LayoutOrder = 2; TextColor3 = White; Text = ""; AnchorPoint = Vec(0, 1); Visible = false; BackgroundTransparency = 1; ZIndex = 5; AutomaticSize = Enum.AutomaticSize.Y; Size = Pos(1, 0, 0, 0); RichText = false}).Instance

                    Library:Create("UIStroke", {Parent = Outline; Color = Black; Thickness = 1; LineJoinMode = Enum.LineJoinMode.Miter})
                    Library.FontExempt[Text] = true

                    Objects[BarName .. "Outline"] = Outline
                    Objects[BarName] = Fill
                    Objects[BarName .. "Gradient"] = Library:Create("UIGradient", {Parent = Fill; Rotation = 90}).Instance
                    Objects[BarName .. "Text"] = Text
                    Objects[BarName .. "TextStroke"] = Library:Create("UIStroke", {Parent = Text; Color = Black; LineJoinMode = Enum.LineJoinMode.Miter}).Instance
                    Objects[BarName .. "TextPadding"] = Library:Create("UIPadding", {Parent = Text}).Instance
                end

                for _, Info in {{"Name", "TopTextHolder"}, {"Distance", "BottomTextHolder"}, {"Flags", "RightTextHolder"}, {"Weapon", "BottomTextHolder"}} do
                    local Label = Library:Create("TextLabel", {Parent = Objects[Info[2]]; FontFace = Font; TextSize = Info[1] == "Flags" and Cfg.FlagsSize or FontSize; LayoutOrder = 2; TextColor3 = White; Text = Info[1] == "Weapon" and "none" or ""; AnchorPoint = Vec(0, 1); Visible = false; BackgroundTransparency = 1; ZIndex = 5; AutomaticSize = Enum.AutomaticSize.Y; Size = Pos(1, 0, 0, 0); RichText = false}).Instance

                    Library.FontExempt[Label] = true

                    Objects[Info[1]] = Label
                    Objects[Info[1] .. "Stroke"] = Library:Create("UIStroke", {Parent = Label; Color = Black; LineJoinMode = Enum.LineJoinMode.Miter}).Instance
                end

                Objects.WeaponIcon = Library:Create("ImageLabel", {Parent = Objects.Weapon; Visible = false; BackgroundTransparency = 1; AnchorPoint = Vec(1, 0.5); Position = Pos(1, 2, 0.5, 0); ScaleType = Enum.ScaleType.Fit; Size = Offset(22, 22); ZIndex = 6}).Instance

                for Index = 1, 15 do
                    local Line = Library:Create("Frame", {Parent = Objects.SkeletonLayer; Visible = false; AnchorPoint = Vec(0.5, 0.5); Size = Offset(1, 1)}).Instance

                    Cfg.SkeletonLines[Index] = {Line = Line, Stroke = Library:Create("UIStroke", {Parent = Line; Color = White; Thickness = 1; LineJoinMode = Enum.LineJoinMode.Miter}).Instance}
                end

                for _, Name in {"Name", "Distance", "Weapon", "Flags"} do
                    if not Cfg.Settings[Name].Enabled then
                        Objects[Name].Parent = nil
                    end
                end
            end

            local Set = function(Object, Property, Value)
                if Object[Property] ~= Value then
                    Object[Property] = Value
                end
            end

            local Sequence2 = function(First, Second)
                local Key = tostring(First) .. "|" .. tostring(Second)

                if not Sequences[Key] then
                    Sequences[Key] = ColorSeq{ColorKey(0, First), ColorKey(1, Second)}
                end

                return Sequences[Key]
            end

            local Sequence3 = function(First, Second, Third)
                local Key = tostring(First) .. "|" .. tostring(Second) .. "|" .. tostring(Third)

                if not Sequences[Key] then
                    Sequences[Key] = ColorSeq{ColorKey(0, First), ColorKey(0.5, Second), ColorKey(1, Third)}
                end

                return Sequences[Key]
            end

            local Numbers2 = function(First, Second)
                local Key = "n|" .. First .. "|" .. Second

                if not Sequences[Key] then
                    Sequences[Key] = NumSeq{NumKey(0, First), NumKey(1, Second)}
                end

                return Sequences[Key]
            end

            local LerpNumber = function(Current, Target, Speed, Delta)
                if Speed == 0 or Delta <= 0 then
                    return Target
                end

                local Decay = 1 - math.exp(-Speed * math.min(Delta, 0.05))

                return Current + (Target - Current) * math.clamp(Decay * Decay, 0, 1)
            end

            local GradientColors = function(Colors, Enabled, Time, Speed)
                if not Enabled then
                    return Sequence3(Colors[1], Colors[2], Colors[3])
                end

                local Phase = (Time * (Speed or 1.2) * 0.4) % 1
                local Keypoints = {}

                for Index = 0, 6 do
                    local Position = Index / 6
                    local Alpha = (Position + Phase) % 1
                    local Color = Alpha < 1 / 3 and Colors[1]:Lerp(Colors[2], Alpha * 3) or (Alpha < 2 / 3 and Colors[2]:Lerp(Colors[3], (Alpha - 1 / 3) * 3) or Colors[3]:Lerp(Colors[1], (Alpha - 2 / 3) * 3))

                    table.insert(Keypoints, ColorKey(Position, Color))
                end

                return ColorSeq(Keypoints)
            end

            local GradientColors2 = function(Colors, Enabled, Time, Speed)
                if not Enabled or Enabled == "Vortex" or #Colors < 2 then
                    return Sequence2(Colors[1], Colors[2])
                end

                local Phase = (Time * (Speed or 1.2) * 0.4) % 1
                local Keypoints = {}

                for Index = 0, 5 do
                    local Position = Index / 5
                    local Alpha = (Position + Phase) % 1
                    local Color = Alpha < 0.5 and Colors[1]:Lerp(Colors[2], Alpha * 2) or Colors[2]:Lerp(Colors[1], (Alpha - 0.5) * 2)

                    table.insert(Keypoints, ColorKey(Position, Color))
                end

                return ColorSeq(Keypoints)
            end

            local Case = function(Text)
                local Mode = string.lower(tostring(Cfg.Settings.FontType or ""))

                if Mode == "uppercase" then
                    return string.upper(Text)
                elseif Mode == "lowercase" then
                    return string.lower(Text)
                end

                return Text
            end

            local Project = function(Position, Check)
                local Camera = Items.Camera.Instance
                local Size = Items.Viewport.Instance.AbsoluteSize
                local HalfX, HalfY = Size.X * 0.5, Size.Y * 0.5
                local Projected = Camera.CFrame:PointToObjectSpace(Position)
                local Depth = -Projected.Z

                if Depth <= 1e-4 then
                    return HalfX, HalfY, Depth, false
                end

                local FrustumY = math.tan(math.rad(Camera.FieldOfView) * 0.5)
                local FrustumX = Size.Y ~= 0 and Size.X / Size.Y * FrustumY or FrustumY
                local X = HalfX + Projected.X / Depth * (Size.X / (FrustumX * 2))
                local Y = HalfY - Projected.Y / Depth * (Size.Y / (FrustumY * 2))

                return X, Y, Depth, Check == true and X >= 0 and X <= Size.X and Y >= 0 and Y <= Size.Y
            end

            local Corners = {Vector3.new(1, 1, 1), Vector3.new(-1, 1, 1), Vector3.new(1, -1, 1), Vector3.new(-1, -1, 1), Vector3.new(1, 1, -1), Vector3.new(-1, 1, -1), Vector3.new(1, -1, -1), Vector3.new(-1, -1, -1)}

            Cfg.CalculateBox = function()
                local MinX, MinY, MaxX, MaxY = math.huge, math.huge, -math.huge, -math.huge

                for _, Part in Cfg.Parts do
                    local Half = Part.Size / 2
                    local PartCFrame = Part.CFrame

                    for _, Corner in Corners do
                        local X, Y, Depth = Project(PartCFrame * (Half * Corner))

                        if Depth > 0.05 then
                            MinX, MinY = math.min(MinX, X), math.min(MinY, Y)
                            MaxX, MaxY = math.max(MaxX, X), math.max(MaxY, Y)
                        end
                    end
                end

                if MinX == math.huge then
                    return 0, 0, 0, 0, false
                end

                return math.floor(MaxX - MinX), math.floor(MaxY - MinY), math.floor(MinX), math.floor(MinY), true
            end

            Cfg.ApplyFont = function(Font, FontSize, FlagsSize)
                for _, Name in {"Name", "Distance", "Flags", "Weapon"} do
                    Objects[Name].FontFace = Font
                    Objects[Name].TextSize = Name == "Flags" and FlagsSize or FontSize
                end

                for BarName in Cfg.Settings.Bars do
                    local Text = Objects[BarName .. "Text"]

                    if Text then
                        Text.FontFace = Font
                        Text.TextSize = FontSize
                    end
                end
            end

            Cfg.EnsureTextParent = function(Key, Position)
                if Cfg.TextLayout[Key] == Position then
                    return
                end

                local Holder = Objects[Position .. "TextHolder"]

                if Holder then
                    Objects[Key].Parent = Holder
                    Cfg.TextLayout[Key] = Position
                end
            end

            Cfg.HideText = function(Key)
                Set(Objects[Key], "Visible", false)

                Objects[Key].Parent = nil
                Cfg.TextLayout[Key] = nil
            end

            Cfg.QuickHide = function()
                for _, Name in {"FillLayer", "RenderFrame", "CornerLayer", "HolderLayer", "CornerFillLayer", "Tracers"} do
                    Set(Objects[Name], "Visible", false)
                end

                for _, Bone in Cfg.SkeletonLines do
                    Set(Bone.Line, "Visible", false)
                end
            end

            Cfg.BarValue = function(BarName)
                if BarName == "HealthBar" then
                    return Cfg.Health / Cfg.MaxHealth, Cfg.Health, Cfg.Health ~= Cfg.MaxHealth
                end

                local Value = Cfg.BarValues[BarName] or 1

                return Value, Value * 100, Value ~= 1
            end

            Cfg.Render = function(Delta)
                local S = Cfg.Settings
                local Box = S.BoundingBox

                if not (Cfg.EspEnabled and S.Enabled and Model and Root and Root.Parent) then
                    Cfg.QuickHide()

                    return
                end

                local FontSize = S.FontSize
                local FlagsSize = S.Flags.FontSize or FontSize

                if Cfg.FontName ~= S.Font or Cfg.FontSize ~= FontSize or Cfg.FlagsSize ~= FlagsSize then
                    Cfg.FontName, Cfg.FontSize, Cfg.FlagsSize = S.Font, FontSize, FlagsSize
                    Cfg.ApplyFont(Library:GetFont(S.Font), FontSize, FlagsSize)
                end

                local RootX, RootY, _, RootOn = Project(Root.Position, true)

                if not RootOn then
                    Cfg.QuickHide()

                    return
                end

                local BoxW, BoxH, BoxX, BoxY, OnScreen = Cfg.CalculateBox()

                if not OnScreen then
                    Cfg.QuickHide()

                    return
                end

                local Width, Height, X, Y = math.floor(BoxW), math.floor(BoxH), math.floor(BoxX), math.floor(BoxY)
                local Distance = (Items.Camera.Instance.CFrame.Position - Root.Position).Magnitude
                local VC = S.VisibilityCheck
                local VisibilityColor = (VC and VC.Enabled) and VC.VisibleColor or nil

                for _, Name in {"FillLayer", "RenderFrame", "HolderLayer"} do
                    Set(Objects[Name], "Position", Offset(X, Y))
                    Set(Objects[Name], "Size", Offset(Width, Height))
                    Set(Objects[Name], "Visible", true)
                end

                for _, Name in {"CornerLayer", "CornerFillLayer"} do
                    Set(Objects[Name], "Position", Offset(X - 1, Y - 1))
                    Set(Objects[Name], "Size", Offset(Width + 2, Height + 2))
                end

                do
                    local Tracer = S.Tracers
                    local Frame = Objects.Tracers

                    if Tracer and Tracer.Enabled and Tracer.Thickness > 0 then
                        local Size = Items.Viewport.Instance.AbsoluteSize
                        local OriginX, OriginY = Size.X * 0.5, Size.Y

                        if Tracer.Origin == "Top" then
                            OriginY = 0
                        elseif Tracer.Origin == "Center" then
                            OriginY = Size.Y * 0.5
                        end

                        local DeltaX, DeltaY = RootX - OriginX, RootY - OriginY
                        local Length = math.floor(math.sqrt(DeltaX * DeltaX + DeltaY * DeltaY))

                        if Length > 1 then
                            local Outline = Tracer.Outline

                            Set(Frame, "Position", Offset(math.floor((OriginX + RootX) * 0.5), math.floor((OriginY + RootY) * 0.5)))
                            Set(Frame, "Size", Offset(Length, math.max(1, math.floor(Tracer.Thickness))))
                            Set(Frame, "Rotation", math.deg(math.atan2(DeltaY, DeltaX)))
                            Set(Frame, "Visible", true)
                            Set(Frame, "BackgroundColor3", VisibilityColor or Tracer.Color)
                            Set(Frame, "BackgroundTransparency", Tracer.Transparency)
                            Set(Objects.TracerStroke, "Enabled", Outline ~= nil and Outline.Enabled == true)

                            if Outline and Outline.Enabled then
                                Set(Objects.TracerStroke, "Color", VisibilityColor or Outline.Color)
                                Set(Objects.TracerStroke, "Thickness", Outline.Thickness)
                            end
                        else
                            Set(Frame, "Visible", false)
                        end
                    else
                        Set(Frame, "Visible", false)
                    end
                end

                do
                    local Skeleton = S.Skeleton
                    local Bones = Cfg.PartsByName.UpperTorso and BonesR15 or BonesR6
                    local Count = 0

                    if Skeleton and Skeleton.Enabled then
                        local OutlineEnabled = Skeleton.Outline and Skeleton.Outline.Enabled
                        local FillThickness = math.max(1, math.floor(Skeleton.Thickness or 1))
                        local OutlineThickness = OutlineEnabled and math.max(1, math.floor(Skeleton.Outline.Thickness or 1)) or 0
                        local FillColor = Skeleton.Color or White
                        local OutlineColor = OutlineEnabled and (Skeleton.Outline.Color or Black) or FillColor
                        local LineColor = (VC and VC.Enabled) and (VisibilityColor or FillColor) or FillColor
                        local LineTransparency = Skeleton.Transparency or 0

                        Count = #Bones

                        for Index, Pair in Bones do
                            local Bone = Cfg.SkeletonLines[Index]
                            local PartA, PartB = Cfg.PartsByName[Pair[1]], Cfg.PartsByName[Pair[2]]
                            local Shown = false

                            if Bone and PartA and PartB then
                                local X1, Y1, _, OnA = Project(PartA.Position, true)
                                local X2, Y2, _, OnB = Project(PartB.Position, true)
                                local DeltaX, DeltaY = X2 - X1, Y2 - Y1
                                local Length = math.floor(math.sqrt(DeltaX * DeltaX + DeltaY * DeltaY))

                                if OnA and OnB and Length >= 1 then
                                    Shown = true

                                    Set(Bone.Line, "Position", Offset(math.floor((X1 + X2) * 0.5), math.floor((Y1 + Y2) * 0.5)))
                                    Set(Bone.Line, "Size", Offset(Length, FillThickness))
                                    Set(Bone.Line, "Rotation", math.deg(math.atan2(DeltaY, DeltaX)))
                                    Set(Bone.Line, "BackgroundColor3", LineColor)
                                    Set(Bone.Line, "BackgroundTransparency", LineTransparency)
                                    Set(Bone.Stroke, "Color", OutlineColor)
                                    Set(Bone.Stroke, "Thickness", OutlineThickness)
                                    Set(Bone.Stroke, "Transparency", LineTransparency)
                                end
                            end

                            if Bone then
                                Set(Bone.Line, "Visible", Shown)
                            end
                        end
                    end

                    for Index = Count + 1, #Cfg.SkeletonLines do
                        Set(Cfg.SkeletonLines[Index].Line, "Visible", false)
                    end
                end

                do
                    local Animation = Box.Animation ~= "" and Box.Animation or false
                    local Speed = (type(Animation) == "table" and Animation.AnimationSpeed) or Box.AnimationSpeed or 1.2

                    if Box.Enabled and Animation then
                        Cfg.BoxGradientTime += Delta * Speed
                    end

                    local Vortex = Animation == "Vortex"
                    local VortexRotation = Vortex and (Cfg.BoxGradientTime * Speed * 120) % 360 or 0

                    local Paint = function(Gradient, Colors)
                        Set(Gradient, "Color", VisibilityColor and Sequence2(VisibilityColor, VisibilityColor) or GradientColors2(Colors, Animation, Cfg.BoxGradientTime, Speed))
                    end

                    if Box.Enabled then
                        local Glow = Box.Glow
                        local FillSettings = Box.Fill
                        local ImageMode = type(FillSettings.Image) == "table" or FillSettings.Image == true or (type(FillSettings.Image) ~= "boolean" and FillSettings.Mode == "Image")

                        if Glow.Enabled then
                            Set(Objects.BoxGlow, "ImageTransparency", 0)
                            Set(Objects.BoxGlowGradient, "Rotation", Glow.Rotation + VortexRotation)
                            Set(Objects.BoxGlowGradient, "Transparency", Numbers2(Glow.Transparency[1], Glow.Transparency[2]))
                            Paint(Objects.BoxGlowGradient, Glow.Color)
                        else
                            Set(Objects.BoxGlow, "ImageTransparency", 1)
                        end

                        if Box.Type == "2D" then
                            Set(Objects.CornerHolder, "Visible", false)
                            Set(Objects.CornerLayer, "Visible", false)
                            Set(Objects.CornerFillLayer, "Visible", false)

                            Set(Objects.BoxOutlineHolder, "Visible", true)
                            Set(Objects.BoxOutlineHolder, "Size", Offset(Width, Height))
                            Set(Objects.BoxInlineHolder, "Visible", true)
                            Set(Objects.BoxInlineHolder, "Size", Offset(Width + 2, Height + 2))

                            Set(Objects.BoxOutline, "Thickness", 3)
                            Set(Objects.BoxOutline, "Color", Black)
                            Set(Objects.BoxOutline, "Transparency", math.clamp(0.25 + Box.Transparency[1] * 0.5, 0, 1))
                            Set(Objects.BoxInline, "Thickness", 1)
                            Set(Objects.BoxInline, "Color", VisibilityColor or Box.Color[1])
                            Set(Objects.BoxInline, "Transparency", Box.Transparency[2] or Box.Transparency[1])
                        else
                            local LineColor = VisibilityColor or Box.Color[1]
                            local LineTransparency = Box.Transparency[1]
                            local FillVisible = not (FillSettings.Enabled and ImageMode)

                            Set(Objects.BoxOutlineHolder, "Visible", false)
                            Set(Objects.BoxInlineHolder, "Visible", false)
                            Set(Objects.CornerHolder, "Visible", true)
                            Set(Objects.CornerHolder, "Size", Offset(Width + 2, Height + 2))
                            Set(Objects.CornerLayer, "Visible", true)
                            Set(Objects.CornerFillLayer, "Visible", true)

                            for Index = 1, 8 do
                                local Line, LineFill = Objects["Line_" .. Index], Objects["Line_" .. Index .. "_fill"]

                                Set(Objects["Line_" .. Index .. "_stroke"], "Transparency", LineTransparency)
                                Set(Line, "BackgroundColor3", LineColor)
                                Set(Line, "BackgroundTransparency", LineTransparency)
                                Set(Line, "Visible", true)
                                Set(LineFill, "BackgroundColor3", LineColor)
                                Set(LineFill, "BackgroundTransparency", LineTransparency)
                                Set(LineFill, "Visible", FillVisible)
                            end
                        end

                        if FillSettings.Enabled and ImageMode then
                            local Image = type(FillSettings.Image) == "table" and FillSettings.Image or {}
                            local Asset = Image.Asset or FillSettings.Asset
                            local Rotation = Image.Rotation or FillSettings.ImageRotation or 0
                            local Rotated = Rotation ~= 0

                            Set(Objects.BoxFill, "Visible", false)
                            Set(Objects.BoxFillImage, "Visible", true)
                            Set(Objects.BoxFillImage, "Image", (type(Asset) ~= "string" or Asset == "") and "rbxassetid://0" or (string.find(Asset, "rbxasset") and Asset or "rbxassetid://" .. Asset))
                            Set(Objects.BoxFillImage, "ImageTransparency", Image.Transparency or FillSettings.ImageTransparency or 0)
                            Set(Objects.BoxFillImage, "AnchorPoint", Rotated and Vec(0.5, 0.5) or Vec(0, 0))
                            Set(Objects.BoxFillImage, "Position", Rotated and Pos(0.5, 0, 0.5, 0) or Pos(0, 0, 0, 0))
                            Set(Objects.BoxFillImage, "Rotation", Rotation)
                            Set(Objects.BoxFillImage, "ScaleType", ScaleTypes[Image.ScaleType or FillSettings.ScaleType or "Stretch"] or Enum.ScaleType.Stretch)
                        elseif FillSettings.Enabled then
                            Set(Objects.BoxFillImage, "Visible", false)
                            Set(Objects.BoxFill, "Visible", true)

                            if Box.Type == "2D" then
                                Set(Objects.BoxFill, "Position", Offset(0, 0))
                                Set(Objects.BoxFill, "Size", Offset(Width + 1, Height + 1))
                                Set(Objects.BoxFill, "BackgroundColor3", VisibilityColor or FillSettings.Color[1])
                                Set(Objects.BoxFill, "BackgroundTransparency", FillSettings.Transparency[1])
                                Set(Objects.BoxFillGradient, "Enabled", false)
                            else
                                Set(Objects.BoxFill, "Position", Offset(0, 0))
                                Set(Objects.BoxFill, "Size", Offset(Width, Height))
                                Set(Objects.BoxFill, "BackgroundColor3", White)
                                Set(Objects.BoxFill, "BackgroundTransparency", 0)
                                Set(Objects.BoxFillGradient, "Enabled", true)
                                Set(Objects.BoxFillGradient, "Rotation", FillSettings.Rotation + VortexRotation)
                                Set(Objects.BoxFillGradient, "Transparency", Numbers2(FillSettings.Transparency[1], FillSettings.Transparency[2]))
                                Paint(Objects.BoxFillGradient, FillSettings.Color)
                            end
                        else
                            Set(Objects.BoxFill, "Visible", false)
                            Set(Objects.BoxFillImage, "Visible", false)
                        end
                    else
                        Set(Objects.BoxGlow, "ImageTransparency", 1)
                        Set(Objects.BoxOutlineHolder, "Visible", false)
                        Set(Objects.BoxInlineHolder, "Visible", false)
                        Set(Objects.BoxFill, "Visible", false)
                        Set(Objects.BoxFillImage, "Visible", false)
                        Set(Objects.CornerHolder, "Visible", false)
                        Set(Objects.CornerLayer, "Visible", false)
                        Set(Objects.CornerFillLayer, "Visible", false)
                    end
                end

                do
                    local Shown = {}

                    for BarName, BarInfo in S.Bars do
                        local Bar, Outline, Gradient, Text = Objects[BarName], Objects[BarName .. "Outline"], Objects[BarName .. "Gradient"], Objects[BarName .. "Text"]
                        local Holder = Objects[(BarInfo.Position or "Left") .. "BarHolder"]

                        if Bar and Holder then
                            local Value, TextValue, TextVisible = Cfg.BarValue(BarName)

                            if BarInfo.Enabled then
                                local Animation = BarInfo.Animation ~= "" and BarInfo.Animation or false
                                local AnimationInfo = type(BarInfo.Animation) == "table" and BarInfo.Animation or {}
                                local GradientSpeed = AnimationInfo.GradientSpeed or 1.2
                                local Vertical = BarInfo.Position == "Left" or BarInfo.Position == "Right"

                                Cfg.AnimatedBars[BarName] = LerpNumber(Cfg.AnimatedBars[BarName] or Value, Value, Animation and (AnimationInfo.BarFillSpeed or 18) or 0, Delta)
                                Cfg.BarGradientTime[BarName] = (Cfg.BarGradientTime[BarName] or 0) + Delta * GradientSpeed

                                local Current = Cfg.AnimatedBars[BarName]

                                Shown[Holder] = true

                                if Cfg.BarParents[BarName] ~= Holder then
                                    Outline.Parent = Holder
                                    Cfg.BarParents[BarName] = Holder
                                end

                                Set(Bar, "AnchorPoint", Vertical and Vec(0, 1) or Vec(0, 0))
                                Set(Bar, "Position", Vertical and Pos(0, 0, 1, 0) or Pos(0, 0, 0, 0))
                                Set(Bar, "Size", Vertical and Pos(0, 1, Current, 0) or Pos(Current, 0, 0, 1))
                                Set(Outline, "Size", Vertical and Pos(0, 1, 1, 0) or Pos(1, 0, 0, 1))
                                Set(Gradient, "Rotation", Vertical and 90 or -180)
                                Set(Gradient, "Offset", Vertical and Vec(0, Current - 1) or Vec(1 - Current, 0))
                                Set(Gradient, "Color", VisibilityColor and Sequence2(VisibilityColor, VisibilityColor) or GradientColors(BarInfo.Color, Animation, Cfg.BarGradientTime[BarName], GradientSpeed))
                            end

                            local TextInfo = BarInfo.Text

                            if TextInfo and TextInfo.Enabled then
                                local Stroke = Objects[BarName .. "TextStroke"]
                                local Padding = Objects[BarName .. "TextPadding"]

                                Set(Text, "Text", tostring(math.floor(TextValue)) .. (TextInfo.Ending or ""))
                                Set(Text, "TextColor3", VisibilityColor or TextInfo.Color)
                                Set(Text, "TextTransparency", TextInfo.Transparency)
                                Set(Stroke, "Transparency", TextInfo.Transparency)

                                if TextInfo.FollowBar then
                                    local Vertical = BarInfo.Position == "Left" or BarInfo.Position == "Right"

                                    Set(Text, "Visible", TextVisible)

                                    if Text.Parent ~= Bar then
                                        Text.Parent = Bar
                                    end

                                    Set(Text, "ZIndex", 10)
                                    Set(Text, "TextXAlignment", Vertical and Enum.TextXAlignment.Center or Enum.TextXAlignment.Right)
                                    Set(Text, "AnchorPoint", Vertical and Vec(0.5, 0) or Vec(0, 0.5))
                                    Set(Text, "Position", Pos(0, 0, 0, -2))
                                    Set(Padding, "PaddingTop", UDim.new(0, 0))
                                    Set(Padding, "PaddingBottom", UDim.new(0, 0))
                                else
                                    local TextHolder = Objects[(TextInfo.Position or "Left") .. "TextHolder"]

                                    Set(Text, "Visible", true)

                                    if Text.Parent ~= TextHolder then
                                        Text.Parent = TextHolder
                                    end

                                    Set(Text, "ZIndex", 5)
                                    Set(Text, "TextXAlignment", TextAlignments[TextInfo.Position or "Left"])
                                    Set(Text, "AnchorPoint", Vec(0, 0))
                                    Set(Padding, "PaddingTop", UDim.new(0, 1))
                                    Set(Padding, "PaddingBottom", UDim.new(0, -1))
                                end
                            else
                                Set(Text, "Visible", false)
                            end
                        end
                    end

                    for _, Side in {"Top", "Bottom", "Left", "Right"} do
                        Set(Objects[Side .. "BarHolder"], "Visible", Shown[Objects[Side .. "BarHolder"]] == true)
                    end
                end

                do
                    local Info = S.Name

                    if Info.Enabled then
                        Set(Objects.Name, "Visible", true)
                        Cfg.EnsureTextParent("Name", Info.Position or "Top")
                        Set(Objects.Name, "Text", Case(Info.UseDisplay and Cfg.DisplayName or Cfg.PlayerName))
                        Set(Objects.Name, "TextXAlignment", TextAlignments[Info.Position or "Top"])
                        Set(Objects.Name, "TextColor3", Info.Color)
                        Set(Objects.Name, "TextTransparency", Info.Transparency)
                        Set(Objects.NameStroke, "Transparency", Info.Transparency)
                    elseif Objects.Name.Parent then
                        Cfg.HideText("Name")
                    end
                end

                do
                    local Info = S.Distance

                    if Info.Enabled then
                        Set(Objects.Distance, "Visible", true)
                        Cfg.EnsureTextParent("Distance", Info.Position or "Bottom")
                        Set(Objects.Distance, "TextXAlignment", TextAlignments[Info.Position or "Bottom"])
                        Set(Objects.Distance, "TextColor3", Info.Color)
                        Set(Objects.Distance, "TextTransparency", Info.Transparency)
                        Set(Objects.DistanceStroke, "Transparency", Info.Transparency)
                        Set(Objects.Distance, "Text", Case(tostring(math.floor(Distance)) .. (Info.Ending or "")))
                    elseif Objects.Distance.Parent then
                        Cfg.HideText("Distance")
                    end
                end

                do
                    local Info = S.Weapon
                    local Icon = Info.Icon or {}
                    local IconImage = Icon.Enabled == true and Cfg.WeaponImage or nil

                    if Info.Enabled then
                        Set(Objects.Weapon, "Visible", true)
                        Cfg.EnsureTextParent("Weapon", Info.Position or "Bottom")
                        Set(Objects.Weapon, "TextXAlignment", TextAlignments[Info.Position or "Bottom"])
                        Set(Objects.Weapon, "TextColor3", VisibilityColor or Info.Color)
                        Set(Objects.Weapon, "TextTransparency", Info.Transparency)
                        Set(Objects.WeaponStroke, "Transparency", Info.Transparency)
                        Set(Objects.Weapon, "Text", Case(Cfg.Holding))

                        if IconImage then
                            local Size = tonumber(Icon.Size) or 14
                            local Left = Icon.Side == "left"

                            Set(Objects.WeaponIcon, "Visible", true)
                            Set(Objects.WeaponIcon, "Size", Offset(Size, Size))
                            Set(Objects.WeaponIcon, "ImageTransparency", tonumber(Icon.Transparency) or Info.Transparency or 0)
                            Set(Objects.WeaponIcon, "AnchorPoint", Left and Vec(0, 0.5) or Vec(1, 0.5))
                            Set(Objects.WeaponIcon, "Position", Left and Pos(0, -2, 0.5, 0) or Pos(1, 2, 0.5, 0))
                            Set(Objects.WeaponIcon, "Image", IconImage)
                        else
                            Set(Objects.WeaponIcon, "Visible", false)
                        end
                    elseif Objects.Weapon.Parent then
                        Cfg.HideText("Weapon")
                        Set(Objects.WeaponIcon, "Visible", false)
                    end
                end

                do
                    local Info = S.Flags

                    if Info.Enabled then
                        local Dead = table.find(Cfg.FlagList, "Dead") ~= nil
                        local Friend = table.find(Cfg.FlagList, "Friend") ~= nil
                        local Target = Info.TargetColor and table.find(Cfg.FlagList, "Target")

                        Set(Objects.Flags, "Visible", true)
                        Cfg.EnsureTextParent("Flags", Info.Position or "Right")
                        Set(Objects.Flags, "TextXAlignment", TextAlignments[Info.Position or "Right"])
                        Set(Objects.Flags, "TextColor3", Dead and (Info.DeadColor or Color3.fromRGB(255, 60, 60)) or (Target and Info.TargetColor) or (Friend and (Info.FriendColor or Color3.fromRGB(80, 255, 80)) or Info.Color))
                        Set(Objects.Flags, "TextTransparency", Info.Transparency)
                        Set(Objects.FlagsStroke, "Transparency", Info.Transparency)
                        Set(Objects.Flags, "Text", table.concat(Cfg.FlagList, "\n"))
                    elseif Objects.Flags.Parent then
                        Cfg.HideText("Flags")
                    end
                end
            end

            Cfg.Update = function()
                Cfg.FontName = nil
            end

            Cfg.IsActive = function()
                local Window = Library.CurrentWindow

                if not (Window and Window.Open) then
                    return false
                end

                if Tab and (Window.TabInfo ~= Tab or Tab.PageInfo ~= Page) then
                    return false
                end

                local Instance = Items.Object.Instance

                if Instance.AbsoluteSize.Y <= 0 then
                    return false
                end

                while Instance and Instance:IsA("GuiObject") do
                    if not Instance.Visible then
                        return false
                    end

                    Instance = Instance.Parent
                end

                return true
            end

            Cfg.Prepare = function(Avatar)
                local Humanoid = Avatar:FindFirstChildOfClass("Humanoid")

                if Humanoid then
                    Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
                    Humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
                end

                Cfg.Parts, Cfg.PartsByName = {}, {}

                for _, Part in Avatar:GetDescendants() do
                    if Part:IsA("BasePart") then
                        Part.Anchored = true
                        Part.CanCollide = false

                        if Part.Name ~= "HumanoidRootPart" and Part.Transparency < 1 then
                            table.insert(Cfg.Parts, Part)
                        end
                    elseif Part:IsA("Script") or Part:IsA("LocalScript") then
                        Part:Destroy()
                    end
                end

                for _, Part in Avatar:GetChildren() do
                    if Part:IsA("BasePart") then
                        Cfg.PartsByName[Part.Name] = Part
                    end
                end

                Root = Avatar:FindFirstChild("HumanoidRootPart") or Avatar.PrimaryPart or Avatar:FindFirstChildWhichIsA("BasePart", true)

                if Root then
                    local Joints, Placed, Changed = {}, {[Root] = true}, true
                    local WeldRels, Rigids = {}, {}

                    for _, Joint in Avatar:GetDescendants() do
                        if Joint:IsA("JointInstance") and Joint.Part0 and Joint.Part1 then
                            table.insert(Joints, Joint)
                        elseif Joint:IsA("WeldConstraint") and Joint.Part0 and Joint.Part1 then
                            -- Capture relative before Root snaps; WeldConstraints are common in Rivals.
                            WeldRels[#WeldRels + 1] = {
                                Part0 = Joint.Part0,
                                Part1 = Joint.Part1,
                                Rel = Joint.Part0.CFrame:Inverse() * Joint.Part1.CFrame,
                            }
                        elseif (Joint:IsA("RigidConstraint") or Joint:IsA("AnimationConstraint")) and Joint.Attachment0 and Joint.Attachment1 then
                            -- Rivals / modern avatars weld accessories with RigidConstraint, not JointInstance.
                            Rigids[#Rigids + 1] = Joint
                        end
                    end

                    Avatar.PrimaryPart = Root
                    Root.CFrame = CFrame.new()

                    while Changed do
                        Changed = false

                        for _, Joint in Joints do
                            local Part0, Part1 = Joint.Part0, Joint.Part1

                            if Placed[Part0] and not Placed[Part1] then
                                Part1.CFrame = Part0.CFrame * Joint.C0 * Joint.C1:Inverse()
                                Placed[Part1], Changed = true, true
                            elseif Placed[Part1] and not Placed[Part0] then
                                Part0.CFrame = Part1.CFrame * Joint.C1 * Joint.C0:Inverse()
                                Placed[Part0], Changed = true, true
                            end
                        end

                        for Index = 1, #WeldRels do
                            local Entry = WeldRels[Index]
                            local Part0, Part1 = Entry.Part0, Entry.Part1

                            if Placed[Part0] and not Placed[Part1] then
                                Part1.CFrame = Part0.CFrame * Entry.Rel
                                Placed[Part1], Changed = true, true
                            elseif Placed[Part1] and not Placed[Part0] then
                                Part0.CFrame = Part1.CFrame * Entry.Rel:Inverse()
                                Placed[Part0], Changed = true, true
                            end
                        end

                        for Index = 1, #Rigids do
                            local Rigid = Rigids[Index]
                            local Acc0, Acc1 = Rigid.Attachment0, Rigid.Attachment1
                            local Part0 = Acc0 and Acc0.Parent
                            local Part1 = Acc1 and Acc1.Parent

                            if Part0 and Part1 and Part0:IsA("BasePart") and Part1:IsA("BasePart") then
                                if Placed[Part0] and not Placed[Part1] then
                                    Part1.CFrame = Part0.CFrame * Acc0.CFrame * Acc1.CFrame:Inverse()
                                    Placed[Part1], Changed = true, true
                                elseif Placed[Part1] and not Placed[Part0] then
                                    Part0.CFrame = Part1.CFrame * Acc1.CFrame * Acc0.CFrame:Inverse()
                                    Placed[Part0], Changed = true, true
                                end
                            end
                        end
                    end

                    -- Fallback: snap any still-unplaced accessory Handle via matching attachments.
                    for _, Accessory in Avatar:GetChildren() do
                        if Accessory:IsA("Accoutrement") then
                            local Handle = Accessory:FindFirstChild("Handle")

                            if Handle and Handle:IsA("BasePart") and not Placed[Handle] then
                                for _, AccAttachment in Handle:GetChildren() do
                                    if AccAttachment:IsA("Attachment") then
                                        local Matched = false

                                        for _, Desc in Avatar:GetDescendants() do
                                            if Desc:IsA("Attachment") and Desc.Name == AccAttachment.Name and Desc.Parent and Desc.Parent:IsA("BasePart") and not Desc:IsDescendantOf(Accessory) then
                                                Handle.CFrame = Desc.Parent.CFrame * Desc.CFrame * AccAttachment.CFrame:Inverse()
                                                Placed[Handle] = true
                                                Matched = true
                                                break
                                            end
                                        end

                                        if Matched then
                                            break
                                        end
                                    end
                                end
                            end
                        end
                    end
                end

                Avatar.Parent = Items.WorldModel.Instance
                Model = Avatar
            end

            Cfg.Clear = function()
                Cfg.LoadId += 1
                Cfg.ClearAnimation()

                if Model then
                    Model:Destroy()
                end

                Model, Root = nil, nil
                Cfg.Parts, Cfg.PartsByName = {}, {}
            end

            Cfg.LoadAvatar = function(UserId)
                Cfg.Clear()
                Cfg.UserId = UserId or Cfg.UserId

                local LoadId = Cfg.LoadId

                task.spawn(function()
                    local Created, Avatar = pcall(function()
                        return Services.Players:CreateHumanoidModelFromDescription(Services.Players:GetHumanoidDescriptionFromUserId(Cfg.UserId), Enum.HumanoidRigType.R15)
                    end)

                    Avatar = Created and Avatar or nil

                    if not Avatar and LocalPlayer.Character then
                        local Character = LocalPlayer.Character
                        local Archivable = Character.Archivable

                        Character.Archivable = true
                        Avatar = Character:Clone()
                        Character.Archivable = Archivable
                    end

                    if LoadId ~= Cfg.LoadId then
                        if Avatar then
                            Avatar:Destroy()
                        end

                        return
                    end

                    if Avatar then
                        Cfg.Prepare(Avatar)
                    end
                end)
            end

            Cfg.LoadModel = function(Source)
                if typeof(Source) ~= "Instance" then
                    return
                end

                Cfg.Clear()

                local Archivable = Source.Archivable

                Source.Archivable = true

                local Avatar = Source:Clone()

                Source.Archivable = Archivable

                if not Avatar:IsA("Model") then
                    local Holder = Instance.new("Model")

                    Avatar.Parent = Holder
                    Avatar = Holder
                end

                Cfg.Prepare(Avatar)
            end

            Cfg.ClearAnimation = function()
                if Cfg.Track then
                    Cfg.Track:Stop(0)
                    Cfg.Track:Destroy()
                    Cfg.Track = nil
                end
            end

            Cfg.PlayAnimation = function(Id)
                local Humanoid = Model and Model:FindFirstChildOfClass("Humanoid")
                local Asset = string.match(tostring(Id or ""), "(%d+)")

                if not (Humanoid and Asset) then
                    return
                end

                Cfg.ClearAnimation()

                local Animation = Instance.new("Animation")
                Animation.AnimationId = "rbxassetid://" .. Asset

                local Animator = Humanoid:FindFirstChildOfClass("Animator") or Instance.new("Animator", Humanoid)
                local Track = Animator:LoadAnimation(Animation)

                for _, Part in Model:GetDescendants() do
                    if Part:IsA("BasePart") and Part ~= Root then
                        Part.Anchored = false
                    end
                end

                Cfg.Track = Track
                Cfg.AutoRotate = false
                Track:Play()
            end

            Cfg.StopAnimation = function()
                Cfg.AutoRotate = true
                Cfg.LoadAvatar()
            end

            do
                local TargetX, TargetY = 0, 0
                local RotationX, RotationY = 0, 0
                local TargetDistance, Distance = Cfg.Zoom, Cfg.Zoom
                local Dragging, Last = false, Vector3.zero
                local Clock = 0
                local Locked = {}

                local LockScrolling = function(Bool)
                    for _, Frame in Locked do
                        Frame.ScrollingEnabled = true
                    end

                    table.clear(Locked)

                    if not Bool then
                        return
                    end

                    local Parent = Items.Object.Instance.Parent

                    while Parent do
                        if Parent:IsA("ScrollingFrame") and Parent.ScrollingEnabled then
                            Parent.ScrollingEnabled = false
                            table.insert(Locked, Parent)
                        end

                        Parent = Parent.Parent
                    end
                end

                Items.Object:OnDrag(function(Input)
                    local Delta = Input.Position - Last

                    Last = Input.Position
                    TargetY -= Delta.X * 0.01
                    TargetX = math.clamp(TargetX - Delta.Y * 0.01, -math.pi / 2 + 0.1, math.pi / 2 - 0.1)
                end, function(State, Input)
                    Dragging = State
                    LockScrolling(State)

                    if State then
                        Last = Input.Position
                    else
                        TargetX, TargetY, TargetDistance = 0, 0, Cfg.Zoom
                    end
                end)

                Library:Connect(Services.UserInputService.InputChanged, function(Input)
                    if Dragging and Input.UserInputType == Enum.UserInputType.MouseWheel then
                        TargetDistance = math.max(TargetDistance - Input.Position.Z * Cfg.ZoomMultiplier, Cfg.MinZoom)
                    end
                end)

                Library:Connect(Services.UserInputService.InputBegan, function(Input)
                    if Input.KeyCode == Enum.KeyCode.LeftShift then
                        Cfg.ZoomMultiplier = 10
                    end
                end)

                Library:Connect(Services.UserInputService.InputEnded, function(Input)
                    if Input.KeyCode == Enum.KeyCode.LeftShift then
                        Cfg.ZoomMultiplier = 2
                    end
                end)

                Cfg.Step = function(Delta)
                    local Active = Cfg.IsActive()

                    Items.Viewport.Instance.Visible = Active

                    if not (Active and Model and Root and Root.Parent) then
                        return
                    end

                    Clock += Delta

                    if not Dragging and Cfg.AutoRotate then
                        TargetY += Cfg.RotationSpeed * Delta
                    end

                    local Alpha = 1 - 0.82 ^ (Delta * 60)

                    RotationX = Library:Lerp(RotationX, TargetX, Alpha)
                    RotationY = Library:Lerp(RotationY, TargetY, Alpha)
                    Distance = Library:Lerp(Distance, TargetDistance, Alpha)

                    local Center = Root.Position
                    local Orbit = CFrame.new(Center) * CFrame.Angles(0, RotationY + math.pi, 0) * CFrame.Angles(RotationX, 0, 0) * CFrame.new(0, 0, Distance)

                    Items.Camera.Instance.CFrame = CFrame.lookAt(Orbit.Position, Center - Vector3.new(0, 0.5, 0))

                    if Cfg.SimulateHealth ~= false then
                        Cfg.Health = 55 + 45 * math.cos(Clock * 0.8)
                    end

                    Cfg.Render(Delta)
                end
            end

            Items.Object:OnRightClick(function()
                local Popup = Library:AddPopUp({Title = "Preview Animation", Description = "Play an animation on the preview character by its id.", Width = 280})
                local Id = Popup:AddInput({Text = "Animation Id", Flag = "Preview Animation_ignore", Placeholder = "rbxassetid://...", FocusLost = true})

                Popup:AddButton({Text = "Play", Callback = function()
                    Cfg.PlayAnimation(Id.Items.Input.Instance.Text)
                    Popup.Close()
                end}):AddButton({Text = "Stop", Callback = function()
                    Cfg.StopAnimation()
                    Popup.Close()
                end})
            end)

            Cfg.SetVisible = function(Bool)
                Items.Object.Instance.Visible = Bool ~= false
            end

            table.insert(Library.Previews, Cfg)

            if Data.Avatar ~= false then
                Cfg.LoadAvatar()
            end

            return Preview
        end
    end

    do
        Library.SetCustomBackground = function(self, Bool, Link)
            Library.CustomBackground = Bool == true

            if Library.CustomBackground and Link and Library.BackgroundLink == nil then
                Library:SetBackgroundImage(Link)
            end

            Library:UpdateBackground()
        end

        Library.SetBackgroundColor = function(self, Color, Transparency)
            Library.BackgroundColor = Color
            Library.BackgroundTransparency = Transparency
            Library:UpdateBackground()
        end

        Library.UpdateBackground = function(self)
            local Window = Library.CurrentWindow

            if not Window then
                return
            end

            local Image = Window.Items.BackgroundImage.Instance

            Image.ImageColor3 = Library.BackgroundColor or Color3.fromRGB(255, 255, 255)
            Image.ImageTransparency = Library.BackgroundTransparency or 0.5
            Image.Visible = Library.CustomBackground == true and Library.BackgroundAsset ~= nil
            Image.Image = Library.BackgroundAsset or ""
        end

        Library.SetBackgroundImage = function(self, Link)
            Link = string.match(tostring(Link or ""), "^%s*(.-)%s*$")

            Library.BackgroundLink = Link

            if Link == "" then
                Library.BackgroundAsset = nil
                Library:UpdateBackground()

                return
            end

            local Extension = string.match(string.lower(string.match(Link, "^[^%?#]+") or Link), "%.(%a+)$")

            if Extension ~= "png" and Extension ~= "jpg" and Extension ~= "jpeg" then
                Extension = "png"
            end

            local Path = Library.Directory .. "/Background." .. Extension

            task.spawn(function()
                local Ok, Response = pcall(request, {Url = Link, Method = "GET"})

                if Library.BackgroundLink ~= Link then
                    return
                end

                if not (Ok and Response and Response.StatusCode == 200 and Response.Body and #Response.Body > 0) then
                    Library:Notify({Title = "Background", Description = "Couldn't download that image", Duration = 3})

                    return
                end

                writefile(Path, Response.Body)

                if not isfile(Path) or #readfile(Path) == 0 then
                    Library:Notify({Title = "Background", Description = "Couldn't save that image", Duration = 3})

                    return
                end

                Library.BackgroundAsset = getcustomasset(Path)
                Library:UpdateBackground()
            end)
        end

        Library.InitPanels = function(self)
            local LuaExecutor, LuaSettings = self:AddTab({Title = "Lua", Pages = {{Text = "Executor", Columns = 1}, {Text = "Settings"}}})
            local LuaName
            local LuaAutoLoad
            local LuaSelected
            local LuaDraft
            local LuaSyncing = false
            local PendingSave = false

            self.LuaTab = LuaExecutor.ParentTab

            local ExecutorSection = LuaExecutor:AddSection({Title = "Executor", Side = 1, Fill = 1})
            local LuaEditor = ExecutorSection:AddCodeEditor({})

            self.LuaEditor = LuaEditor

            Library.LuaElements = LuaSettings:AddSection({Title = "Elements", Side = 1, Fill = 1, Scrolling = true})

            local LuaSection = LuaSettings:AddSection({Title = "Luas", Side = 2, Fill = 1})

            local GetLuaName = function()
                local Text = string.match(LuaName.Items.Input.Instance.Text, "^%s*(.-)%s*$")

                return Text ~= "" and Text or nil
            end

            local SyncLuaAutoLoad = function()
                local Name = GetLuaName()

                LuaSyncing = true
                LuaAutoLoad.Set(Name ~= nil and Library:GetLuaAutoloads()[Library:DoPathParts(Name)] == true)
                LuaSyncing = false
            end

            local LuaHolder = LuaSection:AddList({Text = "Luas", Flag = "LuaList_ignore", Fill = true, Deselect = true, Status = function(Option)
                return Library:ListStatus(Library.LoadedLuas[Option], Library:GetLuaAutoloads()[Option])
            end, Callback = function(Option)
                if Option == LuaSelected or not LuaName then
                    return
                end

                PendingSave = false

                if Option and not LuaSelected then
                    LuaDraft = {Code = LuaEditor.Get(), Name = LuaName.Items.Input.Instance.Text}
                end

                LuaSelected = Option

                if Option then
                    local Path = Library:GetLuaPath(Option)

                    LuaName.Set(Option)

                    if isfile(Path) then
                        LuaEditor.Set(readfile(Path))
                    end
                else
                    LuaName.Set(LuaDraft and LuaDraft.Name or "")

                    if LuaDraft then
                        LuaEditor.Set(LuaDraft.Code)
                    end

                    LuaDraft = nil
                end
            end})

            Library.LuaList = LuaHolder

            LuaName = LuaSection:AddInput({Text = "Lua Name", Flag = "LuaName_ignore", Placeholder = "Name...", FocusLost = true, Callback = function()
                if LuaAutoLoad then
                    SyncLuaAutoLoad()
                end
            end})

            local SaveCurrentLua = function(Name)
                PendingSave = false

                local Saved = Library:SaveLua(Name, LuaEditor.Get())

                LuaHolder:UpdateLuaList()
                LuaSelected = Saved
                LuaHolder.Set(Saved)
                LuaName.Set(Saved)
            end

            Library:Connect(LuaName.Items.Input.Instance.FocusLost, function(EnterPressed)
                if not PendingSave then
                    return
                end

                local Name = GetLuaName()

                if EnterPressed and Name then
                    SaveCurrentLua(Name)
                    LuaExecutor:OpenPage()
                end
            end)

            LuaSection:AddButton({Text = "Save", Confirmation = true, Callback = function()
                local Name = GetLuaName()

                if not Name then
                    Library:Notify({Title = "Luas", Description = "Lua name cannot be empty", Duration = 2})

                    return
                end

                SaveCurrentLua(Name)
            end}):AddButton({Text = "Execute", Callback = function()
                Library:ExecuteLua(LuaEditor.Get(), GetLuaName())
            end})

            LuaExecutor:AddPageButton({Text = "Save", Callback = function()
                if LuaSelected then
                    SaveCurrentLua(LuaSelected)

                    return
                end

                PendingSave = true
                LuaSettings:OpenPage()
                Library:Notify({Title = "Luas", Description = "Type a lua name and press Enter to save", Duration = 3})

                task.defer(function()
                    LuaName.Items.Input.Instance:CaptureFocus()
                end)
            end})

            LuaExecutor:AddPageButton({Text = "Execute", Callback = function()
                Library:ExecuteLua(LuaEditor.Get(), GetLuaName())
            end})

            LuaSection:AddButton({Text = "Delete", Confirmation = true, Callback = function()
                local Name = GetLuaName()

                if not Name then
                    Library:Notify({Title = "Luas", Description = "Select or type a lua to delete", Duration = 2})

                    return
                end

                if Library:DeleteLua(Name) then
                    if Library:DoPathParts(Name) == LuaSelected then
                        LuaSelected = nil
                        LuaDraft = nil
                    end

                    LuaName.Set(LuaSelected or "")
                end

                LuaHolder:UpdateLuaList()
            end}):AddButton({Text = "Refresh", Callback = function()
                LuaHolder:UpdateLuaList()
            end})

            LuaAutoLoad = LuaSection:AddToggle({Text = "Auto Load", Flag = "LuaAutoLoad_ignore", Callback = function(Bool)
                if LuaSyncing or Library.LoadingConfig then
                    return
                end

                local Name = GetLuaName()

                if not (Name and isfile(Library:GetLuaPath(Name))) then
                    if Bool then
                        Library:Notify({Title = "Luas", Description = "Select or save a lua to auto load", Duration = 2})
                        task.defer(SyncLuaAutoLoad)
                    end

                    return
                end

                Library:SetLuaAutoload(Name, Bool)
            end})

            if not isfile(Library.Directory .. "/Luas/.example") then
                if not isfile(Library.Directory .. "/Luas/Example.lua") then
                    writefile(Library.Directory .. "/Luas/Example.lua", Library.ExampleLua)
                end

                writefile(Library.Directory .. "/Luas/.example", "")
            end

            LuaHolder:UpdateLuaList()

            local ConfigsPage, ThemesPage, MenuPage = self:AddTab({Title = "Settings", Pages = {{Text = "Configs", Columns = 1}, {Text = "Themes"}, {Text = "Menu"}}})

            self.SettingsTab = ConfigsPage.ParentTab

            if self.LuaTab and self.LuaTab.Items and self.LuaTab.Items.Button then
                self.LuaTab.Items.Button.Instance.Visible = false

                if self.TabInfo == self.LuaTab then
                    self.SettingsTab:OpenTab()
                end
            end

            local ConfigName
            local AutoLoadToggle

            local ConfigSection = ConfigsPage:AddSection({Title = "Configs", Side = 1, Fill = not Mobile and 1 or nil})

            local PickConfig = function(Option)
                if Option and ConfigName then
                    ConfigName.Set(Option)
                end
            end

            local ConfigHolder

            if Mobile then
                ConfigHolder = ConfigSection:AddDropdown({Text = "Configs", Flag = "ConfigList_ignore", Options = {}, Callback = PickConfig})
                ConfigHolder.RefreshStatus = function() end
            else
                ConfigHolder = ConfigSection:AddList({Text = "Configs", Flag = "ConfigList_ignore", Fill = true, Status = function(Option)
                    return Library:ListStatus(Library.LoadedConfig == Option, Library:GetAutoloadName() == Option)
                end, Callback = PickConfig})
            end

            Library.ConfigList = ConfigHolder

            ConfigName = ConfigSection:AddInput({Text = "Config Name", Flag = "ConfigName_ignore", Placeholder = "Name...", FocusLost = true})

            local GetConfigName = function()
                local Text = string.match(ConfigName.Items.Input.Instance.Text, "^%s*(.-)%s*$")

                return Text ~= "" and Text or nil
            end

            ConfigSection:AddButton({Text = "Save", Confirmation = true, Callback = function()
                local Name = GetConfigName()

                if not Name then
                    Library:Notify({Title = "Configs", Description = "Config name cannot be empty", Duration = 2})

                    return
                end

                ConfigName.Set(Library:SaveConfig(Name))
                ConfigHolder:UpdateConfigList()
            end}):AddButton({Text = "Load", Confirmation = true, Callback = function()
                local Name = GetConfigName()

                if not (Name and isfile(Library:GetConfigPath(Name))) then
                    Library:Notify({Title = "Configs", Description = "Select or type a config to load", Duration = 2})

                    return
                end

                Library:LoadConfig(readfile(Library:GetConfigPath(Name)))
                Library:SetLoaded("Config", Name)
                Library:Notify({Title = "Config Loaded", Description = "Loaded config '" .. Library:DoPathParts(Name) .. "'", Duration = 2})

                if FlagsCache["Auto Load Config"] then
                    Library:SetAutoloadName(Name)
                end
            end})

            ConfigSection:AddButton({Text = "Delete", Confirmation = true, Callback = function()
                local Name = GetConfigName()

                if not Name then
                    Library:Notify({Title = "Configs", Description = "Select or type a config to delete", Duration = 2})

                    return
                end

                if Library:DeleteConfig(Name) then
                    if Library.LoadedConfig == Library:DoPathParts(Name) then
                        Library:SetLoaded("Config", nil)
                    end

                    ConfigName.Set("")

                    if Library:GetAutoloadName() == Library:DoPathParts(Name) then
                        AutoLoadToggle.Set(false)
                    end
                end

                ConfigHolder:UpdateConfigList()
            end}):AddButton({Text = "Refresh", Callback = function()
                ConfigHolder:UpdateConfigList()
            end})

            local LoadPastedConfig = function(Text)
                local Ok, Config = pcall(Services.HttpService.JSONDecode, Services.HttpService, Text)

                if not Ok or type(Config) ~= "table" then
                    Library:Notify({Title = "Configs", Description = "That isn't a valid config", Duration = 2})

                    return false
                end

                Library:LoadConfig(Config)
                Library:Notify({Title = "Config Loaded", Description = "Loaded the pasted config", Duration = 2})

                return true
            end

            ConfigSection:AddButton({Text = "Copy Config", Callback = function()
                setclipboard(Library:GetConfig())
                Library:Notify({Title = "Configs", Description = "Copied the current config to your clipboard", Duration = 2})
            end}):AddButton({Text = "Paste Config", Callback = function()
                local Clipboard = Library:GetClipboard()

                if Clipboard then
                    LoadPastedConfig(Clipboard)

                    return
                end

                local Popup = Library:AddPopUp({Title = "Paste Config", Description = "Paste a copied config to load it.", Width = 280})
                local Input = Popup:AddInput({Text = "Config", Flag = "Paste Config_ignore", Placeholder = "Paste config here...", FocusLost = true})

                Popup:AddButton({Text = "Load", Callback = function()
                    if LoadPastedConfig(Input.Items.Input.Instance.Text) then
                        Popup.Close()
                    end
                end}):AddButton({Text = "Cancel", Callback = function()
                    Popup.Close()
                end})
            end})

            AutoLoadToggle =ConfigSection:AddToggle({Text = "Auto Load Config", Flag = "Auto Load Config", Default = Library:GetAutoloadName() ~= "", Callback = function(Bool)
                if Library.LoadingConfig then
                    return
                end

                local Name = Bool and (GetConfigName() or Library:GetAutoloadName()) or ""

                if Bool and Name == "" then
                    Library:Notify({Title = "Configs", Description = "Select or type a config to auto load", Duration = 2})

                    task.defer(AutoLoadToggle.Set, false)

                    return
                end

                Library:SetAutoloadName(Name)
            end})

            ConfigHolder:UpdateConfigList()

            local ThemeName
            local ThemeAutoLoad

            local ThemeSection = ThemesPage:AddSection({Title = "Themes", Side = 1, Fill = not Mobile and 1 or nil})

            local PickTheme = function(Option)
                if Option and ThemeName then
                    ThemeName.Set(Option)
                end
            end

            local ThemeHolder

            if Mobile then
                ThemeHolder = ThemeSection:AddDropdown({Text = "Themes", Flag = "ThemeList_ignore", Options = {}, Callback = PickTheme})
                ThemeHolder.RefreshStatus = function() end
            else
                ThemeHolder = ThemeSection:AddList({Text = "Themes", Flag = "ThemeList_ignore", Fill = true, Status = function(Option)
                    return Library:ListStatus(Library.LoadedTheme == Option, Library:GetThemeAutoloadName() == Option)
                end, Callback = PickTheme})
            end

            Library.ThemeList = ThemeHolder

            ThemeName = ThemeSection:AddInput({Text = "Theme Name", Flag = "ThemeName_ignore", Placeholder = "Name...", FocusLost = true})

            local GetThemeName = function()
                local Text = string.match(ThemeName.Items.Input.Instance.Text, "^%s*(.-)%s*$")

                return Text ~= "" and Text or nil
            end

            ThemeSection:AddButton({Text = "Save", Confirmation = true, Callback = function()
                local Name = GetThemeName()

                if not Name then
                    Library:Notify({Title = "Themes", Description = "Theme name cannot be empty", Duration = 2})

                    return
                end

                Library:SaveTheme(Name)
                ThemeHolder:UpdateThemingList()
            end}):AddButton({Text = "Load", Confirmation = true, Callback = function()
                local Name = GetThemeName()

                if not (Name and isfile(Library:GetThemePath(Name))) then
                    Library:Notify({Title = "Themes", Description = "Select or type a theme to load", Duration = 2})

                    return
                end

                Library:LoadConfig(readfile(Library:GetThemePath(Name)))
                Library:Refresh()
                Library:SetLoaded("Theme", Name)

                if FlagsCache["ThemeAutoLoad_ignore"] then
                    Library:SetThemeAutoloadName(Name)
                end
            end})

            ThemeSection:AddButton({Text = "Delete", Confirmation = true, Callback = function()
                local Name = GetThemeName()

                if not Name then
                    Library:Notify({Title = "Themes", Description = "Select or type a theme to delete", Duration = 2})

                    return
                end

                Library:DeleteTheme(Name)

                if Library.LoadedTheme == Library:DoPathParts(Name) then
                    Library:SetLoaded("Theme", nil)
                end
                ThemeName.Set("")

                if Library:GetThemeAutoloadName() == Library:DoPathParts(Name) then
                    ThemeAutoLoad.Set(false)
                end

                ThemeHolder:UpdateThemingList()
            end}):AddButton({Text = "Refresh", Callback = function()
                ThemeHolder:UpdateThemingList()
            end})

            ThemeAutoLoad = ThemeSection:AddToggle({Text = "Auto Load Theme", Flag = "ThemeAutoLoad_ignore", Default = Library:GetThemeAutoloadName() ~= "" and isfile(Library:GetThemePath(Library:GetThemeAutoloadName())), Callback = function(Bool)
                if Library.LoadingConfig then
                    return
                end

                local Name = Bool and (GetThemeName() or Library:GetThemeAutoloadName()) or ""

                if Bool and not isfile(Library:GetThemePath(Name)) then
                    Library:Notify({Title = "Themes", Description = "Select or save a theme to auto load", Duration = 2})

                    task.defer(ThemeAutoLoad.Set, false)

                    return
                end

                Library:SetThemeAutoloadName(Name)
            end})

            ThemeHolder:UpdateThemingList()

            local ColorSection = ThemesPage:AddSection({Title = "Colors", Side = 2, Fill = 1, Scrolling = true})

            for _, Name in Themes.Order do
                local Picker

                Picker = ColorSection:AddColorPicker({Text = string.gsub(Name, "(%l)(%u)", "%1 %2"), Default = Preset[Name], Flag = Name, Alpha = false, Animations = Name == "Accent", AnimationOptions = {"None", "Rainbow"}, Callback = function(Color)
                    Library:Refresh(Name, Color, Picker ~= nil and Picker.Animation ~= "None")
                end})
            end

            local HudSection = MenuPage:AddSection({Title = "HUD", Side = 1})

            HudSection:AddToggle({Text = "Watermark", Flag = "Watermark Visible", Default = self.WatermarkVisible, Callback = function(Bool)
                self:SetWatermarkVisibility(Bool)
            end})

            HudSection:AddToggle({Text = "Keybind List", Flag = "Keybind List Visible", Default = self.KeybindListVisible, Callback = function(Bool)
                self:SetKeybindListVisibility(Bool)
            end})

            HudSection:AddToggle({Text = "Spectator List", Flag = "Spectator List Visible", Default = self.SpectatorListVisible, Callback = function(Bool)
                self:SetSpectatorListVisibility(Bool)
            end})

            HudSection:AddToggle({Text = "Mobile Toggle", Flag = "Mobile Toggle Visible", Default = self.MobileButtonVisible, Callback = function(Bool)
                self:SetMobileButtonVisibility(Bool)
            end})

            HudSection:AddToggle({Text = "Snowfall", Flag = "Snowfall", Default = Library.Snow.Enabled, Callback = function(Bool)
                Library:SetSnow({Enabled = Bool})
            end})

            do
                local Snow = Library.Snow
                local SnowGroup = HudSection:AddGroupBox({Flag = "Snowfall", Value = true})

                SnowGroup:AddSlider({Text = "Amount", Flag = "Snowfall Amount", Min = 10, Max = 400, Default = Snow.Amount, Callback = function(Value)
                    Library:SetSnow({Amount = Value})
                end})

                SnowGroup:AddSlider({Text = "Speed", Flag = "Snowfall Speed", Min = 0.1, Max = 3, Default = Snow.Speed, Decimal = 0.1, Suffix = "x", Callback = function(Value)
                    Library:SetSnow({Speed = Value})
                end})

                SnowGroup:AddSlider({Text = "Size", Flag = "Snowfall Size", Min = 1, Max = 12, Default = Snow.Size, Suffix = "px", Callback = function(Value)
                    Library:SetSnow({Size = Value})
                end})

                SnowGroup:AddSlider({Text = "Sway", Flag = "Snowfall Sway", Min = 0, Max = 100, Default = Snow.Sway, Suffix = "px", Callback = function(Value)
                    Library:SetSnow({Sway = Value})
                end})

                SnowGroup:AddSlider({Text = "Opacity", Flag = "Snowfall Opacity", Min = 0, Max = 100, Default = Snow.Opacity, Suffix = "%", Callback = function(Value)
                    Library:SetSnow({Opacity = Value})
                end})
            end

            HudSection:AddDropdown({Text = "Notification Origin", Flag = "Notification Origin", Options = Library.NotificationOrigins, Default = Library.NotificationOrigin, Callback = function(Option)
                Library.NotificationOrigin = Option or Library.NotificationOrigin
            end})

            HudSection:AddButton({Text = "Reset Positions", Callback = function()
                Library:ResetMenuPositions()
            end}):AddButton({Text = "Test Notification", Callback = function()
                Library:Notify({Title = "Notification", Description = "This is what notifications look like", Duration = 4})
            end})

            local MenuSection = MenuPage:AddSection({Title = "Menu", Side = 2, Fill = 1, Scrolling = true})

            self.MenuBindKeypicker = MenuSection:AddKeyPicker({Text = "Menu Bind", Flag = "Menu Bind", Default = self.MenuBind, Active = true, Callback = function(Bool)
                self:SetMenuVisible(Bool)
            end})

            Library.SavedMenuBind = Library:GetSavedMenuBind()

            Flags["Menu Bind"]:OnChanged(function(Value)
                if type(Value) == "table" then
                    Library:SaveMenuBind(Value.Key)
                end
            end)

            MenuSection:AddDropdown({Text = "Easing Style", Flag = "Easing Style", Options = Library.EasingStyleNames, Default = Library.EasingStyle.Name, Callback = function(Option)
                Library.EasingStyle = Enum.EasingStyle[Option or "Exponential"]
            end})

            MenuSection:AddSlider({Text = "Tweening Speed", Flag = "Tweening Speed", Min = 0, Max = 2, Default = Library.TweeningSpeed, Suffix = "s", Decimal = 0.01, Callback = function(Value)
                Library.TweeningSpeed = Value
            end})

            MenuSection:AddDropdown({Text = "Menu Font", Flag = "Menu Font", Options = Library.FontNames, Default = Library.MenuFont or "Inter", Callback = function(Option)
                Library:SetMenuFont(Option or "Inter")
            end})

            MenuSection:AddSlider({Text = "Font Size", Flag = "Menu Font Size", Min = 8, Max = 18, Default = 15 + Library.FontSizeOffset, Callback = function(Value)
                Library:SetFontSize(Value)
            end})

            MenuSection:AddDropdown({Text = "Language", Flag = "Language_ignore", Options = Library.LanguageNames, Default = Library.LanguagePreset, Callback = function(Option)
                Library:ApplyLanguagePreset(Option or "Auto")
            end})

            MenuSection:AddToggle({Text = "Custom Cursor", Flag = "Custom Cursor", Default = Library.CustomCursor, Callback = function(Bool)
                Library.CustomCursor = Bool
                Library:UpdateCursor()
            end})

            MenuSection:AddToggle({Text = "Optimised Dragging", Flag = "Optimised Dragging", Default = Library.OptimisedDragging, Callback = function(Bool)
                Library.OptimisedDragging = Bool
            end})

            MenuSection:AddToggle({Text = "Optimised Resizing", Flag = "Optimised Resizing", Default = Library.OptimisedResizing, Callback = function(Bool)
                Library.OptimisedResizing = Bool
            end})

            local BackgroundLink

            MenuSection:AddToggle({Text = "Custom Background", Flag = "Custom Background", Default = false, Callback = function(Bool)
                Library:SetCustomBackground(Bool, BackgroundLink and BackgroundLink.Items.Input.Instance.Text)
            end}):AddColorPicker({Text = "Background Color", Flag = "Custom Background Color", Default = Color3.fromRGB(255, 255, 255), Transparency = 0.5, Animations = false, Callback = function(Color, Transparency)
                Library:SetBackgroundColor(Color, Transparency)
            end})

            do
                local BackgroundGroup = MenuSection:AddGroupBox({Flag = "Custom Background", Value = true})

                BackgroundLink = BackgroundGroup:AddInput({Text = "Image Link", Flag = "Custom Background Link", Placeholder = "https://...", Default = "https://images-wixmp-ed30a86b8c4ca887773594c2.wixmp.com/f/afd9b266-7be7-49fb-a3f9-b2b040ea5aef/dctepii-ed96a7ff-ae3b-40f3-9d56-3e4ed2c1f9ea.png?token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJ1cm46YXBwOjdlMGQxODg5ODIyNjQzNzNhNWYwZDQxNWVhMGQyNmUwIiwiaXNzIjoidXJuOmFwcDo3ZTBkMTg4OTgyMjY0MzczYTVmMGQ0MTVlYTBkMjZlMCIsIm9iaiI6W1t7InBhdGgiOiIvZi9hZmQ5YjI2Ni03YmU3LTQ5ZmItYTNmOS1iMmIwNDBlYTVhZWYvZGN0ZXBpaS1lZDk2YTdmZi1hZTNiLTQwZjMtOWQ1Ni0zZTRlZDJjMWY5ZWEucG5nIn1dXSwiYXVkIjpbInVybjpzZXJ2aWNlOmZpbGUuZG93bmxvYWQiXX0.xT40dSGQGXZC425IiT3tZayxghg9WZnxJ6om6n1X9yY", FocusLost = true, Callback = function(Link)
                    Library:SetBackgroundImage(Link)
                end})
            end

            MenuSection:AddButton({Text = "Unload", Danger = true, Callback = function()
                local Popup = Library:AddPopUp({Title = "Unload UI?"})

                Popup:AddToggle({Text = "Clear all data", Flag = "Clear Data_ignore", Default = false})

                Popup:AddButton({Text = "Yes", Callback = function()
                    Popup.Close()

                    if Flags["Clear Data_ignore"]:Get() then
                        for _, Folder in Library.Folders do
                            for _, File in listfiles(Library.Directory .. Folder) do
                                delfile(File)
                            end
                        end

                        writefile(Library.Directory .. "/Autoload.txt", "")
                        writefile(Library.Directory .. "/ThemeAutoload.txt", "")
                        writefile(Library.Directory .. "/LuaAutoload.txt", "")
                        writefile(Library.Directory .. "/Language.txt", "Auto")
                    end

                    task.delay(Library.TweeningSpeed, function()
                        Library:Unload()
                    end)
                end}):AddButton({Text = "No", Callback = function()
                    Popup.Close()
                end})
            end})

            task.defer(function()
                if Library:AutoLoad() then
                    ConfigName.Set(Library:GetAutoloadName())
                end

                if Library:AutoLoadTheme() then
                    ThemeName.Set(Library:GetThemeAutoloadName())
                end

                Library:AutoLoadLuas()
            end)
        end
    end

    do
        local CategoryFlags = {}
        local ConfigLoadedCallbacks = {}
        local ConfigFlagCallbacks = {}
        local HttpService = Services.HttpService

        local MouseKeys = {MB1 = "MouseButton1", MB2 = "MouseButton2", MB3 = "MouseButton3", MouseButton1 = "MouseButton1", MouseButton2 = "MouseButton2", MouseButton3 = "MouseButton3"}
        local ThemeKeys = {Accent = "Accent", Text = "TextColor", TextColor = "TextColor", Background = "Background", Inline = "SectionBackground", Section = "SectionBackground", Element = "OtherBackgrounds", Border = "Outline", Outline = "Outline", ["Dark Text"] = "Unselected", Placeholder = "Placeholder"}

        local ToKey = function(Key)
            if typeof(Key) == "EnumItem" then
                return Key
            end

            if type(Key) == "table" then
                Key = Key.Key
            end

            if type(Key) ~= "string" or Key == "" or Key == "None" then
                return nil
            end

            if MouseKeys[Key] then
                return Enum.UserInputType[MouseKeys[Key]]
            end

            for Item, Short in Keys do
                if Short == Key and Item.EnumType == Enum.KeyCode then
                    return Item
                end
            end

            local Name = string.match(Key, "([%w_]+)$")

            for _, Item in Enum.KeyCode:GetEnumItems() do
                if Item.Name == Name then
                    return Item
                end
            end

            return nil
        end

        local KeyName = function(Key)
            return typeof(Key) == "EnumItem" and (Keys[Key] or Key.Name) or "None"
        end

        local Name = function(Data, Fallback)
            return tostring(Data.Name or Data.name or Data.Title or Data.Text or Fallback)
        end

        local Premium = function(Data)
            return Data.Premium == true or Data.premium == true or (Data.Callback ~= nil and Data.Callback == Library.PlaceholderElement)
        end

        local Paid = function(Data)
            return Data.Paid == true or Data.paid == true
        end

        local Increment = function(Data, Min, Max)
            local Raw = tonumber(Data.Increment or Data.increment or Data.Step or Data.Rounding or Data.Decimals or Data.decimals)

            if Raw == nil then
                local Range = Max - Min

                return Range <= 1 and 0.01 or (Range <= 10 and 0.1 or 1)
            end

            if Raw == 0 then
                return 1
            end

            return Raw < 0 and 10 ^ Raw or Raw
        end

        Library.FlagValue = function(self, Flag)
            local Value = FlagsCache[Flag]

            if type(Value) == "table" then
                if typeof(Value.Color) == "Color3" then
                    return {Color = Value.Color, Alpha = Value.Transparency or 0, HexValue = Value.Color:ToHex(), Transparency = 1 - (Value.Transparency or 0)}
                elseif Value.Mode ~= nil and Value.Key ~= nil then
                    return {Key = KeyName(Value.Key), Mode = Value.Mode, Toggled = Value.Active == true}
                end
            end

            return Value
        end

        Library.Flags = setmetatable({}, {
            __index = function(_, Key)
                local Category = CategoryFlags[Key]

                if Category then
                    return setmetatable({}, {__index = function(_, Flag)
                        if Category[Flag] then
                            return Library:FlagValue(Flag)
                        end

                        return nil
                    end})
                end

                return Library:FlagValue(Key)
            end,

            __newindex = function(_, Key, Value)
                local Element = Library.Elements[Key]

                if Element and Element.SetValue then
                    Element:SetValue(Value)
                else
                    FlagsCache[Key] = Value
                end
            end,
        })

        Library.ToElementValue = function(self, Element, Value)
            local Type = rawget(Element, "Type")

            if Type == "Colorpicker" then
                if type(Value) == "table" and Value.Color then
                    return Value.Color, Value.Alpha or Value.Transparency
                elseif type(Value) == "string" then
                    return Color3.fromHex(string.gsub(Value, "^#", ""))
                end
            elseif Type == "Keybind" then
                if type(Value) == "table" then
                    return {Key = ToKey(Value.Key) or "None", Mode = Value.Mode == "Click" and "Toggle" or Value.Mode or Element.Mode, Active = Value.Toggled, ShowInList = Value.ShowInList}
                elseif typeof(Value) == "EnumItem" or type(Value) == "string" then
                    return {Key = ToKey(Value) or "None", Mode = Element.Mode}
                end
            elseif Type == "Dropdown" and type(Value) == "table" and #Value == 0 then
                local List = {}

                for Key, Enabled in Value do
                    if Enabled == true then
                        table.insert(List, Key)
                    end
                end

                return List
            end

            return Value
        end

        local ElementMeta = {__index = function(Self, Key)
            if Key == "Value" then
                return Self:GetValue()
            end

            return Library[Key]
        end}

        local DecorateElement
        local DecorateSection

        local Attach = function(Element, Kind, Data)
            Data = Data or {}

            local Child

            if Kind == "Colorpicker" then
                Child = Element:AddColorPicker({Text = Data.Name or Data.Title, Flag = Data.Flag or Data.flag, Default = Data.Default or Data.default or Data.Color or Color3.new(1, 1, 1), Transparency = type(Data.Alpha) == "number" and Data.Alpha or Data.Transparency, Callback = Data.Callback or Data.callback, Premium = Premium(Data), Paid = Paid(Data)})
            else
                local Default = Data.Default or Data.default or Data.Key

                Child = Element:AddKeyPicker({Text = Data.Name or Data.name, Flag = Data.Flag or Data.flag, Default = ToKey(Default), Mode = (Data.Mode == "Click" and "Toggle") or Data.Mode or (type(Default) == "table" and Default.Mode) or "Toggle", ShowInList = Data.ShowInList, Callback = Data.Callback or Data.callback, Premium = Premium(Data), Paid = Paid(Data)})
            end

            return DecorateElement(Child, rawget(Element, "SolixCategory"))
        end

        DecorateElement = function(Element, Category)
            if type(Element) ~= "table" or rawget(Element, "SolixDecorated") then
                return Element
            end

            Element.SolixDecorated = true
            Element.SolixCategory = Category

            setmetatable(Element, ElementMeta)

            Element.SetValue = function(_, Value, Silent)
                if not rawget(Element, "Set") then
                    return
                end

                local Callback = Element.Callback

                if Silent == true then
                    Element.Callback = function() end
                end

                Element.Set(Library:ToElementValue(Element, Value))
                Element.Callback = Callback
            end

            Element.GetValue = function()
                local Flag = rawget(Element, "Flag")

                return Flag and Library:FlagValue(Flag) or nil
            end

            Element.Get = Element.GetValue
            Element.SetColor = Element.SetValue

            Element.SetVisibility = function(_, Bool)
                if Element.SetVisible then
                    Element.SetVisible(Bool ~= false)
                end
            end

            Element.Colorpicker = function(_, Data)
                return Attach(Element, "Colorpicker", Data)
            end

            Element.Keybind = function(_, Data)
                return Attach(Element, "Keybind", Data)
            end

            Element.Gear = function(_, Data)
                return DecorateSection(Element:AddGear(Data or {}), Category)
            end

            Element.CreateColorpicker = Element.Colorpicker
            Element.Hotkey = Element.Keybind
            Element.CreateHotkey = Element.Keybind

            Element.RegisterVisibleChildren = function(_, Children)
                Element.VisibleChildren = type(Children) == "table" and Children or {}

                local Sync = function(Value)
                    for _, Child in Element.VisibleChildren do
                        if type(Child) == "table" and Child.SetVisible then
                            Child.SetVisible(Value == true)
                        end
                    end
                end

                if not rawget(Element, "SolixChildrenHooked") and rawget(Element, "Flag") then
                    Element.SolixChildrenHooked = true
                    Flags[Element.Flag]:OnChanged(Sync)
                end

                Sync(FlagsCache[Element.Flag])

                return Element
            end

            local Flag = rawget(Element, "Flag")

            if Category and Flag then
                CategoryFlags[Category] = CategoryFlags[Category] or {}
                CategoryFlags[Category][Flag] = true
            end

            return Element
        end

        DecorateSection = function(Section, Category)
            local Create = function(Builder, Data)
                return DecorateElement(Builder(Data or {}), Category)
            end

            Section.SolixCategory = Category

            Section.Toggle = function(_, Data)
                Data = Data or {}

                return Create(function()
                    return Section:AddToggle({Text = Name(Data, "Toggle"), Flag = Data.Flag or Data.flag, Default = Data.Default or Data.default or Data.Value or false, Description = Data.Description, Warning = Data.Warning, Danger = Data.Danger, Callback = Data.Callback or Data.callback, Premium = Premium(Data), Paid = Paid(Data)})
                end)
            end

            Section.Checkbox = Section.Toggle

            Section.Slider = function(_, Data)
                Data = Data or {}

                local Min, Max = Data.Min or Data.min or 0, Data.Max or Data.max or 100

                return Create(function()
                    return Section:AddSlider({Text = Name(Data, "Slider"), Flag = Data.Flag or Data.flag, Min = Min, Max = Max, Default = Data.Default or Data.default or Data.Value or Min, Decimal = Increment(Data, Min, Max), Suffix = Data.Suffix or Data.suffix or "", Description = Data.Description, Warning = Data.Warning, Danger = Data.Danger, Callback = Data.Callback or Data.callback, Premium = Premium(Data), Paid = Paid(Data)})
                end)
            end

            Section.Dropdown = function(_, Data)
                Data = Data or {}

                local Options = {}

                for _, Item in Data.Items or Data.items or Data.Options or Data.Values or {} do
                    table.insert(Options, type(Item) == "table" and tostring(Item.Name or Item.name or Item.Value or Item[1]) or tostring(Item))
                end

                local Default = Data.Default or Data.default or Data.Value

                if Data.Multi and type(Default) ~= "table" and Default ~= nil then
                    Default = {Default}
                end

                return Create(function()
                    return Section:AddDropdown({Text = Name(Data, "Dropdown"), Flag = Data.Flag or Data.flag, Options = Options, Default = Default, Multi = Data.Multi == true or Data.multi == true, Search = Data.Search or Data.Searchable or #Options > 8, MaxOptions = Data.MaxOptions, Description = Data.Description, Warning = Data.Warning, Danger = Data.Danger, Callback = Data.Callback or Data.callback, Premium = Premium(Data), Paid = Paid(Data)})
                end)
            end

            Section.Label = function(_, First, Description)
                local Data = type(First) == "table" and First or {Title = First, Description = Description}

                return Create(function()
                    return Section:AddLabel({Text = Name(Data, "Label"), Description = Data.Description or Data.description, Warning = Data.Warning, Danger = Data.Danger})
                end)
            end

            Section.Textbox = function(_, Data)
                Data = Data or {}

                return Create(function()
                    return Section:AddInput({Text = Name(Data, "Textbox"), Flag = Data.Flag or Data.flag, Placeholder = Data.Placeholder or Data.placeholder or "", Default = tostring(Data.Default or Data.default or Data.Value or ""), FocusLost = Data.Finished == true or Data.finished == true, Description = Data.Description, Warning = Data.Warning, Danger = Data.Danger, Callback = Data.Callback or Data.callback, Premium = Premium(Data), Paid = Paid(Data)})
                end)
            end

            Section.ImageTextbox = function(_, Data)
                Data = Data or {}

                local Callback = Data.Callback or Data.callback or function() end
                local Preview

                local Resolve = function(Value)
                    Value = string.match(tostring(Value or ""), "^%s*(.-)%s*$")

                    if string.match(Value, "^%d+$") then
                        return "rbxassetid://" .. Value
                    elseif string.match(Value, "^rbxassetid://%d+$") or string.match(Value, "^rbxthumb://") or string.match(Value, "^rbxasset://") then
                        return Value
                    elseif string.match(Value, "^https?://") and request and getcustomasset then
                        local Response = request({Url = Value, Method = "GET"})

                        if Response and Response.StatusCode == 200 and #Response.Body > 0 then
                            local Path = Library.Directory .. "/Image_" .. tostring(#Value) .. "_" .. string.gsub(string.sub(Value, -12), "[^%w]", "") .. ".png"

                            writefile(Path, Response.Body)

                            return getcustomasset(Path)
                        end
                    end

                    return nil
                end

                local Input = Section:AddInput({Text = Name(Data, "Image"), Flag = Data.Flag or Data.flag, Placeholder = Data.Placeholder or "rbxassetid://", Default = tostring(Data.Default or ""), FocusLost = Data.Finished ~= false, Callback = function(Value)
                    local Image = Resolve(Value)

                    if Preview then
                        Preview.Image.Instance.Image = Image or ""
                    end

                    Callback(Value, Image ~= nil)
                end})

                if Data.Preview ~= false then
                    Preview = {}
                    Preview.Frame = Library:Create("Frame", {Parent = Input.Items.Object.Instance; LayoutOrder = 3; BackgroundColor3 = Preset.Background; Size = Pos(1, 0, 0, Data.PreviewHeight or 100)}):Themify("Background", "BackgroundColor3")
                    Library:Create("UICorner", {Parent = Preview.Frame.Instance; CornerRadius = UDim.new(0, 4)})
                    Library:Create("UIStroke", {Parent = Preview.Frame.Instance; ApplyStrokeMode = Enum.ApplyStrokeMode.Border; BorderOffset = UDim.new(0, -1); Color = Preset.Outline; Transparency = 0.75}):Themify("Outline", "Color")
                    Library:Create("UIShadow", {Parent = Preview.Frame.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.82})
                    Library:Create("UIPadding", {Parent = Preview.Frame.Instance; PaddingTop = UDim.new(0, 6); PaddingBottom = UDim.new(0, 6); PaddingLeft = UDim.new(0, 6); PaddingRight = UDim.new(0, 6)})
                    Preview.Image = Library:Create("ImageLabel", {Parent = Preview.Frame.Instance; Image = Resolve(Data.Default) or ""; ScaleType = Enum.ScaleType.Fit; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0)})
                end

                local Element = DecorateElement(Input, Category)

                Element.IsValid = function(_, Value)
                    return Resolve(Value or Element:GetValue()) ~= nil
                end

                return Element
            end

            Section.SubSlider = function(_, Data)
                Data = Data or {}

                local SubSlider = {Entries = {}, Order = {}}
                local Callback = Data.Callback or Data.callback or function() end

                if Data.Title or Data.Name then
                    Section:AddLabel({Text = Name(Data, "Sub Slider")})
                end

                SubSlider.GetValue = function()
                    local Out = {}

                    for _, Entry in SubSlider.Order do
                        Out[Entry.Name] = {Speed = Entry.Speed, Start = Entry.Start, ["End"] = Entry["End"]}
                    end

                    return Out
                end

                SubSlider.Get = SubSlider.GetValue

                SubSlider.Add = function(_, Info)
                    Info = Info or {}

                    local Entry = {Name = Info.Name or ("Entry " .. (#SubSlider.Order + 1)), Callback = Info.Callback or function() end}
                    local Flag = Info.Flag or (Data.Flag and (Data.Flag .. "_" .. Entry.Name))
                    local SpeedMin = Info.SpeedMin or Info.Min or 0
                    local SpeedMax = Info.SpeedMax or Info.Max or 100
                    local SpeedStep = Info.SpeedDecimals ~= nil and (10 ^ -Info.SpeedDecimals) or Increment(Info, SpeedMin, SpeedMax)
                    local RangeStep = Info.RangeDecimals ~= nil and (10 ^ -Info.RangeDecimals) or 1

                    local Fire = function()
                        if Info.HideRange then
                            Entry.Callback(Entry.Speed)
                        else
                            Entry.Callback(Entry.Speed, Entry.Start, Entry["End"])
                        end

                        Callback(SubSlider.GetValue())
                    end

                    Entry.Speed = Info.SpeedDefault or Info.Default or SpeedMin
                    Entry.Slider = Section:AddSlider({Text = Info.HideRange and Entry.Name or (Entry.Name .. " Speed"), Flag = Flag, Min = SpeedMin, Max = SpeedMax, Default = Entry.Speed, Decimal = SpeedStep, Suffix = Info.Suffix or Info.SpeedSuffix or "", Callback = function(Value)
                        Entry.Speed = Value
                        Fire()
                    end})

                    if not Info.HideRange then
                        local Group = Section:AddHorizontalGroup()

                        Entry.Start = Info.StartDefault or Info.StartMin or 0
                        Entry["End"] = Info.EndDefault or Info.EndMax or 100

                        Group:AddSlider({Text = "Start", Flag = Flag and (Flag .. " Start"), Min = Info.StartMin or 0, Max = Info.StartMax or 100, Default = Entry.Start, Decimal = RangeStep, Callback = function(Value)
                            Entry.Start = Value
                            Fire()
                        end})

                        Group:AddSlider({Text = "End", Flag = Flag and (Flag .. " End"), Min = Info.EndMin or 0, Max = Info.EndMax or 100, Default = Entry["End"], Decimal = RangeStep, Callback = function(Value)
                            Entry["End"] = Value
                            Fire()
                        end})
                    end

                    Entry.Set = function(_, Value, Silent)
                        local Speed = type(Value) == "table" and Value.Speed or Value

                        if type(Speed) == "number" then
                            DecorateElement(Entry.Slider, Category):SetValue(Speed, Silent)
                        end
                    end

                    Entry.Get = function()
                        return Entry.Speed, Entry.Start, Entry["End"]
                    end

                    Entry.GetValue = function()
                        return {Speed = Entry.Speed, Start = Entry.Start, ["End"] = Entry["End"]}
                    end

                    Entry.SetValue = Entry.Set

                    table.insert(SubSlider.Order, Entry)
                    SubSlider.Entries[Entry.Name] = Entry

                    if Category and Flag then
                        CategoryFlags[Category] = CategoryFlags[Category] or {}
                        CategoryFlags[Category][Flag] = true
                    end

                    return Entry
                end

                return SubSlider
            end

            Section.Button = function(_, Data)
                Data = Data or {}

                local Row = {Buttons = {}}

                Row.Add = function(_, Text, Callback)
                    local First = #Row.Buttons == 0
                    local Info = {Text = tostring(Text or "Button"), Callback = Callback or function() end, Premium = First and Premium(Data), Paid = First and Paid(Data), Confirmation = First and Data.Confirmation, Warning = First and Data.Warning, Danger = First and Data.Danger, Disabled = First and Data.Disabled}
                    local Button = Row.Last and Row.Last:AddButton(Info) or Section:AddButton(Info)

                    Row.Last = Button
                    table.insert(Row.Buttons, Button)

                    return Row
                end

                Row.SetVisible = function(_, Bool)
                    if Row.Last then
                        Row.Last.Items.Object.Instance.Visible = Bool ~= false
                    end
                end

                Row.SetVisibility = Row.SetVisible

                local Text = Data.Name or Data.name or Data.Title

                if Text ~= nil and Text ~= "" then
                    Row:Add(Text, Data.Callback or Data.callback)
                end

                return Row
            end

            Section.CreateToggle = Section.Toggle
            Section.CreateCheckbox = Section.Toggle
            Section.CreateSlider = Section.Slider
            Section.CreateDropdown = Section.Dropdown
            Section.CreateLabel = Section.Label
            Section.CreateTextbox = Section.Textbox
            Section.CreateImageTextbox = Section.ImageTextbox
            Section.CreateSubSlider = Section.SubSlider
            Section.CreateButton = Section.Button

            local SetCollapsed = rawget(Section, "SetCollapsed")

            if SetCollapsed then
                Section.SetCollapsed = function(First, ...)
                    if First == Section then
                        return SetCollapsed(...)
                    end

                    return SetCollapsed(First, ...)
                end
            end

            return Section
        end

        local DecoratePage

        local ViewerSection = function(Page, Data, Kind)
            Data = Data or {}

            local Section = Page:AddSection({Title = Name(Data, Kind == "Model" and "Model" or "Image"), Side = math.clamp((tonumber(Data.Side) or 1) == 0 and 1 or (tonumber(Data.Side) or 1), 1, Page.Columns), Collapsible = false})

            if Kind == "Model" then
                local Preview = Section:AddPreview({Height = Data.Height or 220, Esp = false, Avatar = false, Zoom = Data.Zoom, MinZoom = Data.MinZoom, RotationSpeed = Data.RotationSpeed, AutoRotate = Data.AutoRotate})

                Section.Preview = Preview

                Section.ViewModel = function(_, Model)
                    Preview.LoadModel(Model)
                end

                Section.StopViewModel = function()
                    Preview.Clear()
                end

                Section.SetAutoRotate = function(_, Bool)
                    Preview.AutoRotate = Bool == true
                end

                Section.SetHeight = function(_, Height)
                    Preview.Items.Object.Instance.Size = Pos(1, 0, 0, Height)
                end
            else
                local Frame = Library:Create("Frame", {Parent = Section.Items.Elements.Instance; BackgroundColor3 = Preset.Background; Size = Pos(1, 0, 0, Data.Height or 220)}):Themify("Background", "BackgroundColor3")
                Library:Create("UICorner", {Parent = Frame.Instance; CornerRadius = UDim.new(0, 4)})
                Library:Create("UIStroke", {Parent = Frame.Instance; ApplyStrokeMode = Enum.ApplyStrokeMode.Border; BorderOffset = UDim.new(0, -1); Color = Preset.Outline; Transparency = 0.75}):Themify("Outline", "Color")
                Library:Create("UIShadow", {Parent = Frame.Instance; BlurRadius = UDim.new(0, 20); Transparency = 0.82})
                Library:Create("UIPadding", {Parent = Frame.Instance; PaddingTop = UDim.new(0, 6); PaddingBottom = UDim.new(0, 6); PaddingLeft = UDim.new(0, 6); PaddingRight = UDim.new(0, 6)})

                local Image = Library:Create("ImageLabel", {Parent = Frame.Instance; Image = Data.Image or ""; ScaleType = Data.ScaleType or Enum.ScaleType.Fit; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0)})

                Section.SetImage = function(_, Value)
                    Value = tostring(Value or "")
                    Image.Instance.Image = string.match(Value, "^%d+$") and ("rbxassetid://" .. Value) or Value
                end

                Section.ViewImage = Section.SetImage

                Section.ClearImage = function()
                    Image.Instance.Image = ""
                end

                Section.StopViewImage = Section.ClearImage

                Section.SetHeight = function(_, Height)
                    Frame.Instance.Size = Pos(1, 0, 0, Height)
                end

                Section.SetScaleType = function(_, ScaleType)
                    Image.Instance.ScaleType = ScaleType
                end
            end

            Section.SetPreviewTitle = function(_, Title)
                Section.Items.Title.Instance.Text = tostring(Title)
            end

            return DecorateSection(Section)
        end

        DecoratePage = function(Page)
            Page.Section = function(_, Data)
                Data = Data or {}

                local Side = tonumber(Data.Side or Data.side) or 1
                local Section = Page:AddSection({Title = Name(Data, "Section"), Side = math.clamp(Side == 0 and 1 or Side, 1, Page.Columns), Collapsed = Data.Collapsed ~= false, Fill = Data.Fill, Scrolling = Data.Scrolling, Padding = Data.Padding})

                return DecorateSection(Section, Data.Category)
            end

            Page.SubPage = function(_, Data)
                Data = Data or {}

                local Tab = Page.ParentTab
                local Text = Name(Data, "Tab")
                local SubPage

                if not Tab.SolixSubPages and Page.Implicit and Page.Sections == 0 then
                    SubPage = Page
                    SubPage.Text = Text
                    SubPage.Items.Title.Instance.Text = Text
                else
                    SubPage = DecoratePage(Tab.CreatePage({Text = Text}))
                end

                SubPage.Implicit = false
                Tab.SolixSubPages = true
                Tab.Items.PageButtonHolder.Instance.Visible = true

                return SubPage
            end

            Page.ModelViewerSection = function(_, Data)
                return ViewerSection(Page, Data, "Model")
            end

            Page.ImageViewerSection = function(_, Data)
                return ViewerSection(Page, Data, "Image")
            end

            Page.CreateSection = Page.Section
            Page.CreateSubPage = Page.SubPage
            Page.ImagePreviewSection = Page.ImageViewerSection

            Page.Open = function()
                Page.ParentTab:OpenTab()
                Page:OpenPage()
            end

            return Page
        end

        Library.PlaceholderElement = function() end

        Library.Window = function(self, Data)
            Data = Data or {}

            local Text = tostring(Data.Name or Data.name or Data.Title or "Relixend")
            local Title, Game = string.match(Text, "^(.-)%s*|%s*(.+)$")

            -- Free/keysystem keys carry a note. No note = purchased key.
            do
                local Genv = type(getgenv) == "function" and getgenv() or nil
                local Note = ""
                local HasKey = false

                if Genv then
                    local Raw = Genv.PolSec_Note or Genv.PolSec_Key_Note or Genv.key_note
                    if type(Raw) == "string" then
                        Note = string.gsub(string.gsub(Raw, "^%s+", ""), "%s+$", "")
                    end

                    local Key = Genv.script_key or Genv.key
                    HasKey = type(Key) == "string" and Key ~= "" and Key ~= "trail"
                end

                local Bought = HasKey and Note == ""
                Library.Premium = Bought
                Library.Paid = Bought
            end

            local Window = Library:CreateWindow({Title = Title or Text, Subtitle = Data.Game or Data.game or Game or "", AccentText = Data.AccentText, Logo = Data.Logo, Size = Data.Size, MenuBind = Data.MenuBind or Data.MenuKey, Mobile = Data.Mobile, MobileButton = Data.MobileButton})

            Window.Page = function(_, PageData)
                PageData = PageData or {}

                return DecoratePage(Window:AddTab({Title = Name(PageData, "Page"), Columns = PageData.Columns}))
            end

            Window.SetOpen = function(_, Bool)
                Bool = Bool ~= false

                if Window.MenuBindKeypicker then
                    Window.MenuBindKeypicker.Set(Bool)
                else
                    Window:SetMenuVisible(Bool)
                end
            end

            Window.ChangeSize = function(_, X, Y)
                Window.Items.Menu.Instance.Size = Offset(X, Y)
            end

            Window.SetCenter = function()
                local Viewport = Camera.ViewportSize
                local Size = Window.Items.Menu.Instance.AbsoluteSize

                Window.Items.Menu.Instance.Position = Offset(math.floor((Viewport.X - Size.X) / 2), math.floor((Viewport.Y - Size.Y) / 2))
            end

            Window.UpdateSearchResults = function(_, Query)
                Window.SearchState.Show()
                Window.SearchState.Items.Input.Instance.Text = tostring(Query or "")
            end

            Window.CreatePage = Window.Page
            Window.SetVisible = Window.SetOpen
            Window.SetMainOpen = Window.SetOpen
            Window.SetEnabled = Window.SetOpen
            Window.SetTransparency = function() end
            Window.Refresh = function() end
            Window.Init = function() end

            Window.Destroy = function()
                Library:Unload()
            end

            return Window
        end

        Library.Notification = function(self, Data)
            Data = type(Data) == "table" and Data or {Title = tostring(Data)}

            return Library:Notify({Title = Data.Title or Data.Name or Data.Text or "Notification", Description = Data.Description or Data.Desc or Data.Content, Duration = Data.Duration or Data.Time or Data.Lifetime, Color = Data.Color})
        end

        Library.ConfirmDialog = function(self, Data)
            Data = Data or {}

            local Popup = Library:AddPopUp({Title = Data.Message or Data.Title or "Are you sure?", Description = Data.Description})

            Popup:AddButton({Text = Data.Yes or "Yes", Callback = function()
                Popup.Close()

                if Data.OnConfirm then
                    Data.OnConfirm()
                end
            end}):AddButton({Text = Data.No or "No", Callback = function()
                Popup.Close()

                if Data.OnCancel then
                    Data.OnCancel()
                end
            end})

            return Popup
        end

        Library.Config = {
            Save = function(_, Config)
                return Library:SaveConfig(Config) ~= nil
            end,

            Load = function(_, Config)
                local Path = Library:GetConfigPath(Config)

                if not isfile(Path) then
                    return false
                end

                Library:LoadConfig(readfile(Path))
                Library:SetLoaded("Config", Config)

                return true
            end,
        }

        Library.GetConfig = function(self)
            return HttpService:JSONEncode(self:GetConfigTable())
        end

        do
            local LoadConfig = Library.LoadConfig

            Library.LoadConfig = function(self, Config)
                Config = type(Config) == "table" and Config or HttpService:JSONDecode(Config)

                LoadConfig(self, Config)

                WithPluginIdentity(function()
                    for _, Callback in ConfigLoadedCallbacks do
                        Library:SafeCall(Callback, true, {})
                    end

                    for Flag, Callbacks in ConfigFlagCallbacks do
                        if Config[Flag] ~= nil then
                            for _, Callback in Callbacks do
                                Library:SafeCall(Callback, Library.Flags[Flag])
                            end
                        end
                    end
                end)

                return true
            end
        end

        Library.OnConfigLoaded = function(self, Callback)
            table.insert(ConfigLoadedCallbacks, Callback)
        end

        Library.RegisterConfigPostLoadSync = function(Callback)
            table.insert(ConfigLoadedCallbacks, Callback)
        end

        Library.RegisterConfigFlagCallback = function(self, Flag, Callback)
            ConfigFlagCallbacks[Flag] = ConfigFlagCallbacks[Flag] or {}
            table.insert(ConfigFlagCallbacks[Flag], Callback)
        end

        Library.InvokeElementCallback = function(self, Element)
            if type(Element) == "table" and Element.Callback and Element.GetValue then
                local Value = Element:GetValue()

                if type(Value) == "table" and Value.Color then
                    Library:SafeCall(Element.Callback, Value.Color, Value.Alpha)
                elseif type(Value) == "table" and Value.Mode then
                    Library:SafeCall(Element.Callback, Value.Toggled)
                else
                    Library:SafeCall(Element.Callback, Value)
                end
            end
        end

        Library.SafeCall = function(self, Function, ...)
            if type(Function) ~= "function" then
                return false
            end

            return WithPluginIdentity(Function, ...)
        end

        Library.ChangeTheme = function(self, Key, Color)
            Key = Preset[Key] and Key or ThemeKeys[Key]

            if Key and typeof(Color) == "Color3" then
                Library:Refresh(Key, Color)
            end
        end

        Library.GetTheme = function(self)
            local Theme = {}

            for Key, Color in Preset do
                Theme[Key] = Color:ToHex()
            end

            return HttpService:JSONEncode(Theme)
        end

        Library.LoadTheme = function(self, Theme)
            Theme = type(Theme) == "table" and Theme or HttpService:JSONDecode(Theme)

            for Key, Color in Theme do
                if type(Color) == "string" then
                    Color = Color3.fromHex(string.gsub(Color, "^#", ""))
                elseif type(Color) == "table" and Color.Color then
                    Color = type(Color.Color) == "string" and Color3.fromHex(Color.Color) or Color.Color
                end

                Library:ChangeTheme(Key, Color)
            end
        end

        Library.Themes = {Relixend = table.clone(Preset)}

        Library.GetFontNames = function()
            return table.clone(Library.FontNames)
        end

        Library.EnsureFontRegistered = function(self, Name)
            return Library:GetFont(Name)
        end

        Library.ApplyFont = function(self, Name)
            Library:SetMenuFont(Name)
        end

        Library.SetTextSizes = function() end
        Library.SetScaleNumeric = function() end
        Library.SetScaleFromScreenPercent = function() end
        Library.SetBackgroundEffect = function() end

        Library.Hook = {
            Ids = {},

            Add = function(Hook, Event, Id, Callback)
                local Signals = {
                    InputBegan = Services.UserInputService.InputBegan,
                    InputEnded = Services.UserInputService.InputEnded,
                    InputChanged = Services.UserInputService.InputChanged,
                    RenderStepped = Services.RunService.RenderStepped,
                    Heartbeat = Services.RunService.Heartbeat,
                }

                local Handler = Callback

                if Event == "Mouse.Move" then
                    Handler = function(Input)
                        if Input.UserInputType == Enum.UserInputType.MouseMovement then
                            Callback(Input)
                        end
                    end
                end

                local Signal = Signals[Event] or (Event == "Mouse.Move" and Services.UserInputService.InputChanged)

                if not Signal then
                    return
                end

                Hook:Remove(nil, Id)
                Hook.Ids[Id] = Library:Connect(Signal, Handler)
            end,

            Remove = function(Hook, _, Id)
                local Info = Hook.Ids[Id]

                if Info and Info.Connection then
                    Info.Connection:Disconnect()
                end

                Hook.Ids[Id] = nil
            end,
        }

        Library.Watermark = function(self, Data)
            Data = type(Data) == "table" and Data or {Name = Data}

            local Watermark = {}
            local Window = function()
                return Library.CurrentWindow
            end

            Watermark.SetText = function(_, Text)
                local Current = Window()

                if Current then
                    local Accent = Current.AccentText
                    local Title = tostring(Text)
                    local HasAccent = Accent ~= nil and string.find(Title, Accent, 1, true) ~= nil

                    if HasAccent then
                        Title = string.match(string.gsub(Title, string.gsub(Accent, "%p", "%%%0"), ""), "^%s*(.-)%s*$")
                    end

                    Current.Items.WatermarkTitle.Instance.Text = Title
                    Current.Items.WatermarkTitle.Instance.Visible = Title ~= ""
                    Current.Items.WatermarkAccent.Instance.Visible = HasAccent
                end
            end

            Watermark.SetVisibility = function(_, Bool)
                if Window() then
                    Library:SetWatermarkVisibility(Bool ~= false)
                end
            end

            Watermark.SetCenter = function()
                local Current = Window()

                if Current then
                    local Holder = Current.Items.WatermarkHolder.Instance

                    Holder.Position = Offset(math.floor((Camera.ViewportSize.X - Holder.AbsoluteSize.X) / 2), Holder.Position.Y.Offset)
                end
            end

            Watermark.SetVisible = Watermark.SetVisibility
            Watermark.Center = Watermark.SetCenter
            Watermark.SetDynamic = function() end
            Watermark.SetTransparency = function() end

            if Data.Name then
                Watermark:SetText(Data.Name)
            end

            return Watermark
        end

        Library.KeybindList = function(self, Text)
            local List = {}

            List.SetVisibility = function(_, Bool)
                if Library.CurrentWindow then
                    Library:SetKeybindListVisibility(Bool ~= false)
                end
            end

            List.SetText = function(_, Value)
                if Library.CurrentWindow then
                    Library.CurrentWindow.Items.KeybindTitle.Instance.Text = tostring(Value)
                end
            end

            List.SyncEntries = function()
                Library:RefreshKeybindList()
            end

            List.Add = function(_, Key, BindName, Mode)
                local Fake = {Text = tostring(BindName or "Keybind"), KeyName = KeyName(ToKey(Key)), Mode = Mode or "Toggle", Active = false, ShowInList = true}
                local Row = Library:AddHotKey(Fake)
                local Entry = {}

                Entry.Set = function(_, NewKey, NewName, NewMode)
                    Fake.KeyName = NewKey and KeyName(ToKey(NewKey)) or Fake.KeyName
                    Fake.Text = NewName or Fake.Text
                    Fake.Mode = NewMode or Fake.Mode
                    Row.Update()
                end

                Entry.SetStatus = function(_, Bool)
                    Fake.Active = Bool == true
                    Row.Update()
                end

                Entry.SetVis = function(_, Bool)
                    Fake.ShowInList = Bool ~= false
                    Row.Update()
                end

                Row.Update()

                return Entry
            end

            List.SetVisible = List.SetVisibility
            List.Center = function() end
            List.SetCenter = List.Center
            List.SetTransparency = function() end
            List.Resize = function() end

            if Text then
                List:SetText(Text)
            end

            return List
        end

        Library.SpectatorList = function(self, Text)
            local List = {Entries = {}}

            List.Add = function(_, Info)
                Info = Info or {}

                local Player = Info.Player
                local Chips = {}

                for _, Value in Info.Data or {} do
                    table.insert(Chips, tostring(Value))
                end

                local Spectator = Library:AddSpectator({Name = Info.Title or (Player and Player.DisplayName) or "Player", User = Player and Player.Name or Info.Title or "player", UserId = Player and Player.UserId or Info.UserId or 1, Chips = Chips})
                local Entry = {Spectator = Spectator, Player = Player}

                Entry.Destroy = function()
                    Spectator.Remove()

                    local Index = table.find(List.Entries, Entry)

                    if Index then
                        table.remove(List.Entries, Index)
                    end
                end

                Entry.SetData = function(_, Key, Value)
                    Info.Data = Info.Data or {}
                    Info.Data[Key] = Value

                    local New = {}

                    for _, Item in Info.Data do
                        table.insert(New, tostring(Item))
                    end

                    Spectator.SetChips(New)
                end

                Entry.RemoveData = function(_, Key)
                    Entry:SetData(Key, nil)
                end

                Entry.Update = function(_, Payload)
                    if type(Payload) == "table" and Payload.Title then
                        Spectator.SetName(Payload.Title)
                    end
                end

                Entry.SetVisible = function() end

                table.insert(List.Entries, Entry)

                return Entry
            end

            List.Remove = function(_, Target)
                for _, Entry in table.clone(List.Entries) do
                    if Entry == Target or Entry.Player == Target then
                        Entry:Destroy()
                    end
                end
            end

            List.Clear = function()
                for _, Entry in table.clone(List.Entries) do
                    Entry:Destroy()
                end
            end

            List.SetVisibility = function(_, Bool)
                if Library.CurrentWindow then
                    Library:SetSpectatorListVisibility(Bool ~= false)
                end
            end

            List.SetText = function(_, Value)
                if Library.CurrentWindow then
                    Library.CurrentWindow.Items.SpectatorTitle.Instance.Text = tostring(Value) .. " "
                end
            end

            List.SetVisible = List.SetVisibility
            List.Center = function() end
            List.SetCenter = List.Center
            List.SetTransparency = function() end

            if Text then
                List:SetText(Text)
            end

            return List
        end

        Library.TargetIndicator = function(self, Data)
            Data = Data or {}

            local Hud = Library:AddTargetHud({Name = Data.Title or "Target", Visible = false})
            local Lines, Order = {}, {}
            local Indicator = {Hud = Hud}

            local Refresh = function()
                local Chips = {}

                for _, Key in Order do
                    table.insert(Chips, Key .. " <dim>" .. tostring(Lines[Key]) .. "</dim>")
                end

                Hud.SetTarget({Chips = Chips})
            end

            Indicator.SetTitle = function(_, Text)
                Hud.SetTarget({Name = Text})
            end

            Indicator.SetSubtitle = function(_, Text)
                Indicator:SetLine("Subtitle", Text)
            end

            Indicator.SetAvatar = function(_, Image)
                Hud.SetTarget({Picture = Image})
            end

            Indicator.SetHealth = function(_, Current, Maximum)
                Hud.ChangeHealth(Current, Maximum or 100)
            end

            Indicator.SetLine = function(_, Key, Value)
                if Lines[Key] == nil then
                    table.insert(Order, Key)
                end

                Lines[Key] = Value
                Refresh()
            end

            Indicator.RemoveLine = function(_, Key)
                Lines[Key] = nil

                local Index = table.find(Order, Key)

                if Index then
                    table.remove(Order, Index)
                end

                Refresh()
            end

            Indicator.ClearInfo = function()
                Lines, Order = {}, {}
                Refresh()
            end

            Indicator.SetTarget = function(_, Target)
                if typeof(Target) == "Instance" and Target:IsA("Player") then
                    Hud.SetTarget({Name = Target.DisplayName, UserId = Target.UserId})
                end
            end

            Indicator.Show = function()
                Hud.SetVisible(true)
            end

            Indicator.Hide = function()
                Hud.SetVisible(false)
            end

            Indicator.SetVisibility = function(_, Bool)
                Hud.SetVisible(Bool ~= false)
            end

            Indicator.ClearTarget = Indicator.Hide
            Indicator.Center = function() end
            Indicator.SetPosition = function() end

            return Indicator
        end

        Library.CreateQuickConfigs = function()
            return {SetVisibility = function() end, SetVisible = function() end, SetTransparency = function() end, Refresh = function() end}
        end

        Library.ResetPositions = function(self)
            Library:ResetMenuPositions()
        end

        Library.CreateSettingsPage = function(self, Window)
            Window = Window or Library.CurrentWindow

            if Window and not Window.SettingsTab then
                Window:InitPanels()
            end
        end

        Library.CreateServersPage = function(self, Window)
            Window = Window or Library.CurrentWindow

            local Page = Window:AddTab({Title = "Servers"})

            return Page:AddServerBrowser({Premium = true})
        end

        Library.FinalizeMenuSettings = function() end
    end

    Library:Connect(Services.RunService.Heartbeat, function()
        Library:LerpObjects()
    end)

    Library:Connect(Services.RunService.RenderStepped, function(dt)
        Library:UpdateMarquees(dt)
        Library:UpdateSnow(dt)
        Library:UpdateAnimatedColorpickers(dt)
        Library:UpdateWatermark(dt)
        Library:UpdatePreviews(dt)
    end)

    for _, Face in Fonts do
        Library:PreloadFont(Face)
    end
end