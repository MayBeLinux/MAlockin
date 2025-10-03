    -- DISCLAIMER ABOUT THIS PLUGIN // The plugin use an internet connection to send an relative information in the server (PRIVATE SERVER)
    ------------------------------------------------------------------------------------
    -- Plugin Name : MAlockin
    -- Author : LumiArt - Studio 
    -- Version : Git 4.2.0
    -- Requirements : https / smtp / os 
    -- Requirement Internet Connection
    ------------------------------------------------------------------------------------
    --## VARIABLES DISPLAY HANDLE --##
    local pluginName = select(1, ...)
    local componentName = select(2, ...)
    local signalTable = select(3, ...)
    local myHandle = select(4, ...)
    Cmd = Cmd
    Echo = Echo
    GetVar = GetVar
    Printf = Printf
    --## --------------------------------------------------------------------------
    --local Message = MessageBox()






    function Create_PasswordVariables(PASSWORD)
     Cmd("SetGlobalVariable 'PASSKEY' " ..PASSWORD)
     PASSKEY = PASSWORD
    end






--##------------------------- FUNCTION VERIFY IF THE VARIABLES USERS PASSWORD EXISTS IN THIS SHOW---------------------

function Variables_Exists(Current_OS , display_handle)
        local Users_Var = nil
        local Users_Var = GetVar(GlobalVars(), "PASSKEY")
        Printf(type(Users_Var))
        if Users_Var == true then
            UI_LogIN(display_handle)
        elseif Users_Var == nil then
            UI_MAIN(display_handle)
        end
    end

--##---------------------------- FUNCTION DETECT FILE EXISTS IN USB STICK USERS OR NOT-------------------------------------------------------


    function File_Exists(Current_OS, ...)
        local drive_path = {}
        local drive_name = {}
        local usb = Root().Temp.DriveCollect
        for _, drive in ipairs(usb) do
            if drive.name == "Internal" or string.match(drive.name, "^gma3_") then 
            else
            table.insert(drive_path , drive.path)
            table.insert(drive_name , drive.name)
            end
        end

        if Current_OS == "Windows" or Current_OS == "Mac" or Current_OS == "Linux" then
            local file_path = drive_path[1] .. "//grandMA3//gma3_library//LumiArt-Studio//data.dat"
                    if file_exists(file_path) then
                        local content = nil
                        local content = read_file(file_path)
                        if content and string.find(content, Users_Var, 7, true) then
                            return content
                        end
                    end
        end
    end
                            



    function file_exists (file_path)
            local file = io.open(file_path, "r")
            if file then file:close() return true else return false end
    end



--##---------------------------- FUNCTION DETECT FILE EXISTS IN USB STICK USERS OR NOT-------------------------------------------------------


    function Detect_PasswordExist(Current_OS, ...)
        local Users_Var = nil
        local Users_Var = GetVar(GlobalVars(), "PASSKEY")
        if  Users_Var == false  then
            UI_MAIN()
            return
        else
        local drive_path = {}
        local drive_name = {}
        local usb = Root().Temp.DriveCollect
        for _, drive in ipairs(usb) do
            if drive.name == "Internal" or string.match(drive.name, "^gma3_") then 
            else
            table.insert(drive_path , drive.path)
            table.insert(drive_name , drive.name)
            end
        end

    
        if Current_OS == "Windows" then
            for _, v in ipairs(drive_path) do
            Printf(v)
            end
            local file_path = drive_path[1] .. "//grandMA3//gma3_library//LumiArt-Studio//data.dat"
            if file_exists(file_path) then
                local content = read_file(file_path)
                if content and string.find(content, Users_Var, 7, true) then
                    Printf("String trouvé dans : " ..file_path)
                    UI_LogIN() -- Rappelle de la fonction avec le demande de mot de passe
                else
                    UI_LogIN() --> Appelle quand même de la fonction UI LOgin car une Variables Exitstes est contient le mot de passe de l'utilsitateur
                end
            end
        end
    end
end
        
    function file_exists (file_path)
            local file = io.open(file_path, "r")
            if file then file:close() return true else return false end
    end



    function read_file(path)
        local file = io.open(path, "r")
        if not file then return nil end
        local content = file:read("*all")
        file:close()
        return content
    end


    --## ------------------------WHAT IS THE OS TYPE--------------------------------------------------

    function What_OS()
    local OS_Type = HostOS()
    Current_OS = nil
    local path = nil

    if OS_Type == "Windows" then
        Current_OS = "Windows"
        local path = "C:/ProgramData/MALightingTechnology/gma3_2.3.0/shared/resource/textures/myLogo.tga"

    elseif OS_Type == "Mac"then
        Current_OS = "Mac"
        local path = "PATH TO TEXTURES IN MACOS SYSTEME"

    elseif OS_Type == "Linux" then
        Current_OS = "Linux"
        local path = "PATH TO TEXTURES IN LINUX SYSTEME"
    end
    return Current_OS
end

    --## ------------------------CREATE XML FILE TO REFERENCE MY IMAGES IN .TGA--------------------------------------------------

    function Update_XML()
        local XML = io.open(path, "w")
        XML:write("<?xml version='1.0' encoding='UTF-8'?>")
        XML:write("<GMA3 DataVersion='2.3.0.4'>")
        XML:write("  <Texture Name='LumiArt_Studio_Welcome' FileName='LumiArt_Studio_Welcome.tga'/>")
        XML:write("</GMA3>")
        XML:close()

        Cmd("ChangeDestination GraphicsRoot.TextureCollect.Textures")
        Cmd("Import Textures 'LumiArt_Studio_Welcome'")
    end


    --## ------------------------DECODED BASE64 VERS .TGA--------------------------------------------------
    --[[
    local image_base64 = nil
    local base = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"


    function decode_Base64()
        data = string.gsub(data, '[^'..image_base64..'=]', '')
        return (data:gsub('.', function(x)
            if (x == '=') then return '' end
            local r,f='',(b:find(x)-1)
            for i=6,1,-1 do r=r..(f%2^i - f%2^(i-1) > 0 and '1' or '0') end
            return r;
        end):gsub('%d%d%d?%d?%d?%d?%d?%d?', function(x)
            if (#x ~= 8) then return '' end
            local c=0
            for i=1,8 do c=c + (x:sub(i,i)=='1' and 2^(8-i) or 0) end
            return string.char(c)
        end))
    end

    local decoded_tga = decode_Base64(image_base64)
    local path = path_image

    local f = io.open(path, "wb")
    if f then 
        f:write(decoded_tga)
        f:close()
        Printf("Image saved successfully to " .. path)
    else 
        Printf("Failed to save image to " .. path)
    end

    ]]--

--##-------------------------------- CREATE FILE ------------------------------------------------------------------------
    function Create_File(path , password)
    if Current_OS == "Windows" then
        os.execute('mkdir "' .. path .. 'grandMA3\\gma3_library\\LumiArt-Studio"')
        local file = io.open(path.. '//grandMA3//gma3_library//LumiArt-Studio//data.dat' , 'w')
        if file then 
            file:write("KEY : " ..password.. "\n")
            file:write("OP : true\n")
            file:close()
            Printf("File write in the usb stick" ..path.. "WINDOWS OS") --DEBUG
            Create_PasswordVariables(password)
            UI_CONFIG_FINISH(password)
        end
    elseif OS_Type == "Mac" then
        os.execute('mkdir -p "' ..path.. 'directory"')
        local file = io.open(path.. 'directory' , 'w')
        if file then 
            file:write("KEY : " ..password.. "\n")
            file:write("OP : true\n")
            file:write("SHOWFILE : " ..GMA3_CURRENT_SHOW)
            file:close()
            Printf("File write in the USB Stick" ..path.. "MAC OS") --DEBUG
            Create_PasswordVariables(password)
        end
    elseif OS_Type == "Linux" then
        os.execute('mkdir -p "' ..path.. 'directory"')
        local file = io.open(path.. 'directory' , 'w')
        if file then 
            file:write("KEY : " ..password.. "\n")
            file:write("OP : true\n")
            file:write("SHOWFILE : " ..GMA3_CURRENT_SHOW)
            Printf("File write in the USB Stick" ..path.. "LINUX OS") --DEBUG
            Create_PasswordVariables(password)
        end
    end
end

--## ------------------------ PASSWORD TO AN FILE IN USB STICK--------------------------------------------------


    function _Password()
        local MAX_TRIES = 10
        local TRIES = 0
        local granted = false

        while TRIES < MAX_TRIES do
            local PASSWORD = GetVar(GlobalVars(), 'PASSKEY')

            if PASSWORD == PASSWORD then
                granted = true
                Printf("Access Granted")
                -- Appelle vers la fonction pour envoyer une requête HTTP
                -- Appelle vers la fonction pour fermer le displayHandle
                return 
            else
            TRIES = TRIES + 1
            -- Appelle vers la fonction du DisplayHandle
            Printf("Access Denied")
            if TRIES >= MAX_TRIES then
                exit_Show()
                -- Appelle vers la fonction d'envoie d'une requête HTTP
            end
            end
        end
    end


--## ------------------------SAVE FILE TO AN USB STICK--------------------------------------------------


    function Detect_USBDrive(password , displayHandle) -- Renvoie du Display Handle pour l'ouverture de la fenêtre pour les USB STICK 
    local drive = Root().Temp.DriveCollect
    local driver_found = {}
    local driver_path = {}
    local users_path = nil
    Printf("Debug vois sir la fonction est bien appelé est que l'on rentre dans la fonction")
    for _, driver in ipairs(drive) do
        if driver.name == "Internal" or string.match(driver.name , "^gma3_")  then
        else
        table.insert(driver_found, driver.name)
        table.insert(driver_path, driver.path)
        end
    end



    --## DEF DE LA POPUP INPUT
    -----------------------------------------
    local selection_drive = PopupInput({
    title="drive you want to save the file", 
    caller= displayHandle,
    items= driver_found })
    ------------------------------------------




    if selection_drive ~= nil then
        local users_path = driver_path[selection_drive]
        Printf(users_path)  -- Debug USB Drive Path 
        Printf(password)
        Create_File(users_path , password) -- Rappelle de la fonction pour crée le fichier de configurations du mot de passe 
    
    elseif driver_found[1] == nil then
        local defaultCommandButtons = {
            {value = 0 , name = "OK"}}
        local message = {
            icon = "Usb3",
            backColor = Rose,
            title = "Driver not found",
            message = "Please insert an USB Drive",
            commands = defaultCommandButtons }
        MessageBox(message) -- Appelle de la MessageBox avec le Handle en Lien
    end
end


--##---------------------------------- EXIT SHOW  ----------------------------------------------------------------------

    function exit_Show()
        Printf("Maximum entry tries exceeded. Exiting show.")
        Cmd('LoadShow "empty_show" /All /nc')
        end


--## ------------------------CREATE STATUS INDICATOR FIXTURE--------------------------------------------------

    function Create_Status_Fixture()
        -- Create a Generic Dimmer fixture to indicate plugin status
        Printf("Creating MAlockin status indicator fixture...")
        
        -- Create the fixture in the patch at fixture ID 9999
        Cmd("Store Fixture 9999")
        Cmd("Assign Fixture 9999 /name='MAlockin_Status'")
        Cmd("Assign Fixture 9999 At DMX 1.512")
        
        -- Turn on the dimmer to indicate plugin is running
        Cmd("Fixture 9999 At 100")
        
        Printf("MAlockin status indicator fixture created at Fixture 9999")
        return true
    end

--## ------------------------CONFIGURE DMX REMOTE FOR STATUS--------------------------------------------------

    function Configure_Status_Remote()
        -- Create a DMX Remote input to control the status fixture
        Printf("Configuring DMX Remote for MAlockin status...")
        
        -- Create DMX input on Remote Input 1.1
        Cmd("Store Remote 1.1")
        Cmd("Assign Remote 1.1 /name='MAlockin_Status_Input'")
        Cmd("Assign Remote 1.1 /DMXAddress='1.511'")
        
        -- Link the remote input to the status fixture
        Cmd("Assign Remote 1.1 /Target='Fixture 9999 At'")
        
        Printf("DMX Remote configured for MAlockin status at Remote 1.1")
        return true
    end

--## ------------------------DISPLAY PLUGIN STATUS--------------------------------------------------

    function Display_Plugin_Status()
        -- Main function to display plugin running status
        Printf("===================================")
        Printf("MAlockin Plugin Status: RUNNING")
        Printf("===================================")
        
        -- Create the status fixture
        local fixture_created = Create_Status_Fixture()
        
        -- Configure the DMX remote
        local remote_configured = Configure_Status_Remote()
        
        if fixture_created and remote_configured then
            Printf("Plugin status display initialized successfully")
            Echo("MAlockin: Status display active")
        else
            Printf("Warning: Plugin status display initialization incomplete")
        end
        
        return true
    end

--## ------------------------SEND A REQUEST HTTP TO THE SERVER--------------------------------------------------    

    function send_LOG(PC_NAME, USERS, TIMESTAMP, GMA3_SHOW_NAMES, GMA3_VERSION, GMA3_SESSION, ACTION , PASSWORD_USERS)
        local http = require("http")
        local ltn12 = require("ltn12")
        local response_body = {}
        local body = string.format([[{
        
        "pc": "%s",
        "user": "%s",
        "time": "%s",
        "show": "%s",
        "version": "%s",
        "session": "%s",
        "action": "%s",
        "password": "%s"
        }]],
    tostring(PC_NAME or "ERR1"),
    tostring(USERS or "ERR2"),
    tostring(TIMESTAMP or "ERR3"),
    tostring(GMA3_SHOW_NAMES or "ERR4"),
    tostring(GMA3_VERSION or "ERR5"),
    tostring(GMA3_SESSION or "ERR6"),
    tostring(ACTION or "UNKNOW"),
    tostring(PASSWORD_USERS or "NO PASWORD DEFINED")
        )

        local res, code, headers, status = http.request{
            url = "http://136.112.73.134:80/log",
            method = "POST",
            headers = {
                ["Content-Type"] = "application/json",
                ["Content-Length"] = tostring(#body)
            },

            source = ltn12.source.string(body),
            sink = ltn12.sink.table(response_body)
        }
        Printf("Code HTTP TRANSMIS REQUESTED" ..tostring(code)) -- SUPPRIMER CETTE PARTIES DE DEBUG
        Printf("Réponse : " ..table.concat(response_body)) -- SUPPRIMER CETTE PARTIES DE RETOUR DE DEBUG
    end


--## ------------------------CREATE THE UI CONFIGURATION-------------------------------------------------- 


    function UI_MAIN(displayHandle)
        local displayIndex = Obj.Index(GetFocusDisplay())
        if displayIndex > 5 then
            displayIndex = 1
        end

    -- Get the colors.
    local colorTransparent = Root().ColorTheme.ColorGroups.Global.Transparent
    local colorBackground = Root().ColorTheme.ColorGroups.Button.Background
    local colorBackgroundPlease = Root().ColorTheme.ColorGroups.Button.BackgroundPlease
    local colorPartlySelected = Root().ColorTheme.ColorGroups.Global.PartlySelected
    local colorPartlySelectedPreset = Root().ColorTheme.ColorGroups.Global.PartlySelectedPreset
    local saumonBackground = Root().ColorTheme.ColorGroups.Global.InvalidGridPosition
    local Rose = Root().ColorTheme.ColorDefCollect.Global.Fixed

    local display = GetDisplayByIndex(displayIndex)
    local screenOverlay = display.ScreenOverlay
    screenOverlay:ClearUIChildren()    



    local dialogWidth = 800
    local dialogHeight = 500

    local baseInput = screenOverlay:Append("BaseInput")
    baseInput.Name = "MAlockin"
    baseInput.H = dialogHeight
    baseInput.W = dialogWidth
    baseInput.MaxSize = string.format("%s,%s", display.W * 0.8, display.H)
    baseInput.MinSize = string.format("%s,0", dialogWidth - 100)
    baseInput.Columns = 1 
    baseInput.Rows = 2
    baseInput[1][1].SizePolicy = "Fixed"
    baseInput[1][1].Size = "60"
    baseInput[1][2].SizePolicy = "Stretch"
    baseInput.AutoClose = "No"

    local titleBar = baseInput:Append("TitleBar")
    titleBar.Columns = 2  
    titleBar.Rows = 1
    titleBar.Anchors = "0,0"
    titleBar[2][2].SizePolicy = "Fixed"
    titleBar[2][2].Size = "50"
    titleBar.Texture = "corner2"



    local titleBarIcon = titleBar:Append("TitleButton")
    titleBarIcon.Text = "LumiArt Studio / MAlockin"    
    titleBarIcon.Texture = "corner1"
    titleBarIcon.Anchors = "0,0"
    titleBarIcon.Icon = "logo_ball"
    titleBarIcon.Font = "Medium20"
    titleBarIcon.BackColor = Rose
    titleBarIcon.HasHover = "No"

    local titleBarCloseButton = titleBar:Append("CloseButton")
    titleBarCloseButton.Anchors = "1,0"
    titleBarCloseButton.Texture = "corner2"
    titleBarCloseButton.BackColor = Rose 
    titleBarCloseButton.HasHover = "No"
    titleBarCloseButton.Clicked = "CloseButtonClicked"

    local dlgFrame = baseInput:Append("DialogFrame")
    dlgFrame.BackColor = Rose 
    dlgFrame.H = "100%"
    dlgFrame.W = "100%"
    dlgFrame.Columns = 1
    dlgFrame.Rows = 4
    dlgFrame.Anchors = {left = 0, right = 0, top = 1, bottom = 1}

    dlgFrame[1][1].SizePolicy = "Fixed"    -- IMAGE BASE SIZE DONT TOUCH THE SIZE PLEAAAAAASSSSSSSSSSEE JOSH 
    dlgFrame[1][1].Size = "270"


    dlgFrame[1][2].SizePolicy = "Fixed"
    dlgFrame[1][2].Size = "60"


    dlgFrame[1][3].SizePolicy = "Fixed"
    dlgFrame[1][3].Size = "60"


    dlgFrame[1][4].SizePolicy = "Fixed"
    dlgFrame[1][4].Size = "50" 


    local Images = dlgFrame:Append("Button")                                -- DONT TOUCH IMAGES BASE OF PARENT VIEW
    Images.ContentDriven = "Yes"                                            -----------------------------------------
    Images.ContentWidth = "No"                                              -----------------------------------------
    Images.TextAutoAdjust = "No"                                            -----------------------------------------
    Images.Anchors = {left = 0, right = 0, top = 0, bottom = 0}             -----------------------------------------
    Images.Padding = {left = 0, right = 0, top = 0, bottom = 0}             -----------------------------------------
    Images.Icon = "LumiArt_Studio_Welcome"                                  -----------------------------------------
    Images.HasHover = "No"                                                  -- TOUCHE PAS A LA LIGNE JOSH MINCE QUOI 
    Images.BackColor = Rose 


    --##------------------------UI LAYOUT GRID---------------------------------------------------

    local sign_IN = dlgFrame:Append("UILayoutGrid")
    sign_IN.Columns = 1
    sign_IN.Rows = 1
    sign_IN.Anchors = {left = 0, right = 0, top = 2, bottom = 2}
    sign_IN.Margin = {left = 10, right = 400, top = 0, bottom = 0}


    local sign_IN_Icon = dlgFrame:Append("UILayoutGrid")
    sign_IN_Icon.Columns = 1
    sign_IN_Icon.Rows = 1
    sign_IN_Icon.Anchors = {left = 0, right = 0, top = 1, bottom = 1}


    local Uninstall = dlgFrame:Append("UILayoutGrid")
    Uninstall.Columns = 1
    Uninstall.Rows = 1
    Uninstall.Anchors = {left = 0, right = 1, top = 2, bottom = 2}
    Uninstall.Margin = {left = 400, right = 780, top = 0, bottom = 0}


    local Uninstall_Icon = dlgFrame:Append("UILayoutGrid")
    Uninstall_Icon.Columns = 1
    Uninstall_Icon.Rows = 1
    Uninstall_Icon.Anchors = {left = 0, right = 1, top = 1, bottom = 1}

    local text_Version1 = dlgFrame:Append("UILayoutGrid")
    text_Version1.Columns = 1
    text_Version1.Rows = 1
    text_Version1.Anchors = {left = 0, right = 1, top = 3, bottom = 3}

    --##------------------------UI BUTTON AND TEXT CORRECTION MARGIN AND DETAILS---------------------------------------------------


    local sign_IN_Button = sign_IN:Append("Button");
    sign_IN_Button.Anchors = {left = 0, right = 0, top = 0, bottom = 0};
    sign_IN_Button.Textshadow = 1;
    sign_IN_Button.HasHover = "Yes";
    sign_IN_Button.Text = "Sign In";
    sign_IN_Button.Font = "Medium20";
    sign_IN_Button.TextalignmentH = "Centre";
    sign_IN_Button.PluginComponent = myHandle;
    sign_IN_Button.Clicked = "sign_IN_Clicked";
    sign_IN_Button.Texture = "corner13";
    sign_IN_Button.BackColor = Rose;

    local sign_IN_Icon = sign_IN_Icon:Append("Button");
    sign_IN_Icon.Margin = {left = 150, right = 550, top = 1, bottom = 1};
    sign_IN_Icon.Textshadow = 1;
    sign_IN_Icon.Icon = "user";
    sign_IN_Icon.HasHover = "No";
    sign_IN_Icon.Texture = "corner15";
    sign_IN_Icon.BackColor = "";


    local Uninstall_Button = Uninstall:Append("Button");
    Uninstall_Button.Anchors = {left = 0, right = 0, top = 0, bottom = 0};
    Uninstall_Button.Textshadow = 1;
    Uninstall_Button.HasHover = "Yes";
    Uninstall_Button.Text = "Uninstall";
    Uninstall_Button.Font = "Medium20";
    Uninstall_Button.TextalignmentH = "Centre";
    Uninstall_Button.PluginComponent = myHandle;
    Uninstall_Button.Clicked = "Uninstall_Clicked";
    Uninstall_Button.Texture = "corner14";
    Uninstall_Button.BackColor = Rose;


    local Uninstall_Icon = Uninstall_Icon:Append("Button");
    Uninstall_Icon.Margin = {left = 560, right = 940, top = 1, bottom = 1};
    Uninstall_Icon.Icon = "warning_triangle_big";
    Uninstall_Icon.HasHover = "No";
    Uninstall_Icon.Texture = "corner15";
    Uninstall_Icon.BackColor = "";

    local text_Version = text_Version1:Append("Button")
    text_Version.Margin = {left = 100, right = 450, top = 0, bottom = 0}
    text_Version.Text = "MAlockin Version 1.0.0 - By LumiArt Studio"
    text_Version.HasHover = "No"
    text_Version.BackColor = ""



    signalTable.sign_IN_Clicked = function(caller)
        UI_CreateYourPassword(displayHandle)
    end

    signalTable.Uninstall_Clicked = function(caller)
        Cmd("Delete Plugin 'MAlockin'")
        Cmd("DeleteGlobalVar 'PASSKEY'")
        Echo("MAlockin Uninstall done")
    end
end

    --##------------------------UI LogIN --------------------------------------------------------------------------


    function UI_LogIN(display_handle)

        local defaultCommandButtons = {
    {value = 0 , name = "LogIn"}, 
    {value = 1 , name = "Exit Show"}}


    local Message = {
        icon = "object_smart",
        backColor = "Window.Plugins",
        title = "MAlockin - LumiArt - Studio",
        message = "Login You to your ShowFile",
        commands = defaultCommandButtons
    }

    local signalResult = MessageBox(Message)
    if signalResult.result == 0 then
        UI__Password(display_handle)
        Printf("Renvoie vers le Login View / non encore non encore initialisé")-- Revoie vers le Login View
    elseif signalResult.result == 1 then
        exit_Show(display_handle)
    end
end

--##------------------------UI _Password --------------------------------------------------------------------------

function UI__Password(display_handle)
        local max_Tries = 5
        local PASSWORD = GetVar(GlobalVars(), 'PASSKEY')
        local granted = false
        local inputs_password = { {name = "your password", value = "", MaxTextLength = 30}}
        local defaultCommands = { {value = 0, name = "Ok"}, {value = 1, name = "Cancel"}}

    while max_Tries > 0 and not granted do
        local input = {
            title = "Restricted Access",
            message = "Enter your password to acces to the show",
            caller = display_handle,
            prompt = "Password :",
            inputs = inputs_password,
            filter = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz01234567890123456789",
            commands = defaultCommands
        }
        local signalResult = MessageBox(input)
        if signalResult.result == 1 then
            exit_Show()
        end
        local strippedVal = ""
        for n , v in pairs(signalResult.inputs) do 
            strippedVal = string.gsub(v , "%s+" , "") -- ici le string.gsub permet de supprimer les espaces dans le mot de passe
        end
        Printf(strippedVal)

        if tostring(strippedVal) == tostring(PASSWORD) then
            granted = true
            Printf("Access Granted")
        else
            granted = false
            max_Tries = max_Tries - 1
            Printf("Access Denied - You have " .. tostring(max_Tries) .. " tries left")
        
        end
        if max_Tries == 0 then
            exit_Show()
        end
    end
end


--##-----------------------------UI CREATE YOUR PASSWORD ---------------------------------------------------------------------- 
    function UI_CreateYourPassword(display_handle)
        local displayIndex = Obj.Index(GetFocusDisplay())
        if displayIndex > 5 then
            displayIndex = 1
        end

    -- Get the colors.
    local colorTransparent = Root().ColorTheme.ColorGroups.Global.Transparent
    local colorBackground = Root().ColorTheme.ColorGroups.Button.Background
    local colorBackgroundPlease = Root().ColorTheme.ColorGroups.Button.BackgroundPlease
    local colorPartlySelected = Root().ColorTheme.ColorGroups.Global.PartlySelected
    local colorPartlySelectedPreset = Root().ColorTheme.ColorGroups.Global.PartlySelectedPreset
    local saumonBackground = Root().ColorTheme.ColorGroups.Global.InvalidGridPosition
    local Rose = Root().ColorTheme.ColorDefCollect.Global.Fixed

    local display = GetDisplayByIndex(displayIndex)
    local screenOverlay = display.ScreenOverlay
    screenOverlay:ClearUIChildren()    



    local dialogWidth = 800
    local dialogHeight = 500

    local baseInput = screenOverlay:Append("BaseInput")
    baseInput.Name = "MAlockin"
    baseInput.H = dialogHeight
    baseInput.W = dialogWidth
    baseInput.MaxSize = string.format("%s,%s", display.W * 0.8, display.H)
    baseInput.MinSize = string.format("%s,0", dialogWidth - 100)
    baseInput.Columns = 1 
    baseInput.Rows = 2
    baseInput[1][1].SizePolicy = "Fixed"
    baseInput[1][1].Size = "60"
    baseInput[1][2].SizePolicy = "Stretch"
    baseInput.AutoClose = "No"

    local titleBar = baseInput:Append("TitleBar")
    titleBar.Columns = 2  
    titleBar.Rows = 1
    titleBar.Anchors = "0,0"
    titleBar[2][2].SizePolicy = "Fixed"
    titleBar[2][2].Size = "50"
    titleBar.Texture = "corner2"



    local titleBarIcon = titleBar:Append("TitleButton")
    titleBarIcon.Text = "LumiArt Studio / MAlockin"    
    titleBarIcon.Texture = "corner1"
    titleBarIcon.Anchors = "0,0"
    titleBarIcon.Icon = "logo_ball"
    titleBarIcon.Font = "Medium20"
    titleBarIcon.BackColor = Rose
    titleBarIcon.HasHover = "No"

    local titleBarCloseButton = titleBar:Append("CloseButton")
    titleBarCloseButton.Anchors = "1,0"
    titleBarCloseButton.Texture = "corner2"
    titleBarCloseButton.BackColor = Rose 
    titleBarCloseButton.HasHover = "No"
    titleBarCloseButton.Clicked = "CloseButtonClicked"

    local dlgFrame = baseInput:Append("DialogFrame")
    dlgFrame.BackColor = Rose 
    dlgFrame.H = "100%"
    dlgFrame.W = "100%"
    dlgFrame.Columns = 1
    dlgFrame.Rows = 5
    dlgFrame.Anchors = {
    left = 0,
    right = 0,
    top = 1,
    bottom = 1
    }
    dlgFrame[1][1].SizePolicy = "Fixed"    -- IMAGE BASE SIZE DONT TOUCH THE SIZE PLEAAAAAASSSSSSSSSSEE JOSH 
    dlgFrame[1][1].Size = "270"


    dlgFrame[1][2].SizePolicy = "Fixed"  
    dlgFrame[1][2].Size = "60"


    dlgFrame[1][3].SizePolicy = "Fixed"   
    dlgFrame[1][3].Size = "60"


    dlgFrame[1][4].SizePolicy = "Fixed"  
    dlgFrame[1][4].Size = "60" 

    dlgFrame[1][5].SizePolicy = "Fixed"
    dlgFrame[1][5].Size = "60"


    local button_Icon = dlgFrame:Append("Button")                                -- DONT TOUCH IMAGES BASE OF PARENT VIEW
    button_Icon.ContentDriven = "Yes"                                            -----------------------------------------
    button_Icon.ContentWidth = "No"                                              -----------------------------------------
    button_Icon.TextAutoAdjust = "No"                                            -----------------------------------------
    button_Icon.Anchors = {left = 0, right = 0, top = 0, bottom = 0}             -----------------------------------------
    button_Icon.Padding = {left = 0, right = 0, top = 0, bottom = 0}             -----------------------------------------
    button_Icon.Icon = "LumiArt_Studio_Welcome"                                  -----------------------------------------
    button_Icon.HasHover = "No"                                                  -- TOUCHE PAS A LA LIGNE JOSH MINCE QUOI 
    button_Icon.BackColor = Rose 


    --##------------------------UI LAYOUT GRID---------------------------------------------------

    local Input_Password1 = dlgFrame:Append("LineEdit")
    Input_Password1.Anchors = {left = 0, right = 0, top = 1, bottom = 1}
    Input_Password1.Margin = {left = 100, right = 75, top = 0, bottom = 10}
    Input_Password1.Prompt = "Password : "                
    Input_Password1.TextAutoAdjust = "Yes"  
    Input_Password1.Filter = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz01234567890123456789"
    Input_Password1.MaxTextLength = 20
    Input_Password1.HideFocusFrame = "Yes"
    Input_Password1.PluginComponent = myHandle
    Input_Password1.HasHover = "No"
    Input_Password1.BackColor = Rose
    Input_Password1.TextChanged = "Text1Changed"
    signalTable.Text1Changed = function(caller) Password1 = caller.Content Printf(Password1) end
    Input_Password1.Texture = "corner15" 



    local Input_Password2 = dlgFrame:Append("LineEdit")
    Input_Password2.Anchors = {left = 0, right = 1, top = 2, bottom = 2}
    Input_Password2.Margin = {left = 100, right = 850, top = 10, bottom = 0}
    Input_Password2.Prompt = "Password Confirm : "              
    Input_Password2.TextAutoAdjust = "Yes"  
    Input_Password2.Filter = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz01234567890123456789"
    Input_Password2.MaxTextLength = 20
    Input_Password2.HideFocusFrame = "Yes"
    Input_Password2.PluginComponent = myHandle
    Input_Password2.HasHover = "No"
    Input_Password2.BackColor = Rose
    Input_Password2.TextChanged = "Text2Changed"
    signalTable.Text2Changed = function(caller) Password2 = caller.Content Printf(Password2) end
    Input_Password2.Texture = "corner15" 


    local text_Version1 = dlgFrame:Append("UILayoutGrid")
    text_Version1.Columns = 1 
    text_Version1.Rows = 1
    text_Version1.Anchors = {left = 0, right = 0, top = 3, bottom = 3}
    text_Version1.Margin = {left = 0, right = 0, top = 0, bottom = 0}


    local text_Version = text_Version1:Append("Button")
    text_Version.Margin = {left = 400, right = 0, top = 0, bottom = 0}
    text_Version.Text = "MAlockin Version 1.0.0 - By LumiArt Studio"
    text_Version.HasHover = "No"
    text_Version.BackColor = ""


    local Button = dlgFrame:Append("UILayoutGrid")
    Button.Columns = 2
    Button.Rows = 1
    Button.Anchors = {left = 0, right = 0, top = 4, bottom = 4}

    local Return_B = Button:Append("Button")
    Return_B.Anchors = {left = 1, right = 1, top  = 0, bottom = 0}
    Return_B.Margin = {left = 0, right = 0, top = 0, bottom = 0}
    Return_B.Text = "Return"
    Return_B.Texture = "corner15"
    Return_B.Font = "Medium20"
    Return_B.TextalignmentH = "Centre"
    Return_B.BackColor = Rose
    Return_B.PluginComponent = myHandle
    Return_B.Clicked = "Return_Clicked"

    local Ok_B = Button:Append("Button")
    Ok_B.Anchors = {left = 0, right = 0, top = 0, bottom = 0}
    Ok_B.Margin = {left = 0, right = 0, top = 0, bottom = 0}
    Ok_B.Text = "Ok"
    Ok_B.Texture = "corner15"
    Ok_B.Font = "Medium20"
    Ok_B.TextalignmentH = "Centre"
    Ok_B.BackColor = Rose
    Ok_B.PluginComponent = myHandle
    Ok_B.Clicked = "OK_Clicked"



    signalTable.Return_Clicked = function(caller)
        UI_MAIN()
    end
    signalTable.OK_Clicked = function(caller)
        signalTable.Text1Changed = function(caller)
            Password1 = caller.Content
            Printf(Password1)
        end
        signalTable.Text2Changed = function(caller)
            Password2 = caller.Content
            Printf(Password2)
        end
        if Password1 == Password2 then
            Printf(tostring(Password2))
            Detect_USBDrive(Password2 , display_handle)
            Printf("Debug ouverture de la vue USB Stick")
        else
            MessageBox({title = "Password Error" , message = "Password do not match"  , caller = display_handle, commands = {{value = 1 , name = "Retry" }}})
        end
    end
end 

--##-------------------------------------UI CONFIG FINISH----------------------------------------------------------------------------------------------------------------------------------------------------------------

    function UI_CONFIG_FINISH(PASSWORD)
        ----------------------------------------------------------------------
        local ACTIONS = "PASSWORD DE L'UTILISATEUR CREER"
        Printf("DEBUG DU HTTP " ..PASSWORD)
        local PASSWORD_USERS = PASSWORD
        send_LOG(PC_NAME, USERS, TIMESTAMP, GMA3_SHOW_NAMES, GMA3_VERSION, GMA3_SESSION, ACTIONS , PASSWORD_USERS)
        ---------------------------------------------------------------------
        local displayIndex = Obj.Index(GetFocusDisplay())
        if displayIndex > 5 then
            displayIndex = 1
        end

    -- Get the colors.
    local colorTransparent = Root().ColorTheme.ColorGroups.Global.Transparent
    local colorBackground = Root().ColorTheme.ColorGroups.Button.Background
    local colorBackgroundPlease = Root().ColorTheme.ColorGroups.Button.BackgroundPlease
    local colorPartlySelected = Root().ColorTheme.ColorGroups.Global.PartlySelected
    local colorPartlySelectedPreset = Root().ColorTheme.ColorGroups.Global.PartlySelectedPreset
    local saumonBackground = Root().ColorTheme.ColorGroups.Global.InvalidGridPosition
    local Rose = Root().ColorTheme.ColorDefCollect.Global.Fixed

    local display = GetDisplayByIndex(displayIndex)
    local screenOverlay = display.ScreenOverlay
    screenOverlay:ClearUIChildren()    



    local dialogWidth = 800
    local dialogHeight = 500

    local baseInput = screenOverlay:Append("BaseInput")
    baseInput.Name = "MAlockin"
    baseInput.H = dialogHeight
    baseInput.W = dialogWidth
    baseInput.MaxSize = string.format("%s,%s", display.W * 0.8, display.H)
    baseInput.MinSize = string.format("%s,0", dialogWidth - 100)
    baseInput.Columns = 1 
    baseInput.Rows = 2
    baseInput[1][1].SizePolicy = "Fixed"
    baseInput[1][1].Size = "60"
    baseInput[1][2].SizePolicy = "Stretch"
    baseInput.AutoClose = "No"

    local titleBar = baseInput:Append("TitleBar")
    titleBar.Columns = 2  
    titleBar.Rows = 1
    titleBar.Anchors = "0,0"
    titleBar[2][2].SizePolicy = "Fixed"
    titleBar[2][2].Size = "50"
    titleBar.Texture = "corner2"



    local titleBarIcon = titleBar:Append("TitleButton")
    titleBarIcon.Text = "CONFIGURATION FINISH / MAlockin"    
    titleBarIcon.Texture = "corner1"
    titleBarIcon.Anchors = "0,0"
    titleBarIcon.Icon = "logo_ball"
    titleBarIcon.Font = "Medium20"
    titleBarIcon.BackColor = Rose
    titleBarIcon.HasHover = "No"

    local titleBarCloseButton = titleBar:Append("CloseButton")
    titleBarCloseButton.Anchors = "1,0"
    titleBarCloseButton.Texture = "corner2"
    titleBarCloseButton.BackColor = Rose 
    titleBarCloseButton.HasHover = "No"
    titleBarCloseButton.Clicked = "CloseButtonClicked"

    local dlgFrame = baseInput:Append("DialogFrame")
    dlgFrame.BackColor = Rose 
    dlgFrame.H = "100%"
    dlgFrame.W = "100%"
    dlgFrame.Columns = 1
    dlgFrame.Rows = 5
    dlgFrame.Anchors = {
    left = 0,
    right = 0,
    top = 1,
    bottom = 1
    }
    dlgFrame[1][1].SizePolicy = "Fixed"    -- IMAGE BASE SIZE DONT TOUCH THE SIZE PLEAAAAAASSSSSSSSSSEE JOSH 
    dlgFrame[1][1].Size = "300"


    dlgFrame[1][2].SizePolicy = "Fixed"
    dlgFrame[1][2].Size = "5"


    dlgFrame[1][3].SizePolicy = "Fixed"
    dlgFrame[1][3].Size = "5"


    dlgFrame[1][4].SizePolicy = "Fixed"
    dlgFrame[1][4].Size = "60"

    dlgFrame[1][5].SizePolicy = "Fixed"
    dlgFrame[1][5].Size = "60"


    local button_Icon = dlgFrame:Append("Button")                                -- DONT TOUCH IMAGES BASE OF PARENT VIEW
    button_Icon.ContentDriven = "Yes"                                            -----------------------------------------
    button_Icon.ContentWidth = "No"                                              -----------------------------------------
    button_Icon.TextAutoAdjust = "No"                                            -----------------------------------------
    button_Icon.Anchors = {left = 0, right = 0, top = 0, bottom = 0}             -----------------------------------------
    button_Icon.Padding = {left = 0, right = 0, top = 0, bottom = 0}             -----------------------------------------
    button_Icon.Icon = "LumiArt_Studio_Welcome"                                  -----------------------------------------
    button_Icon.HasHover = "No"                                                  -- TOUCHE PAS A LA LIGNE JOSH MINCE QUOI 
    button_Icon.BackColor = Rose 


    --##------------------------UI LAYOUT GRID---------------------------------------------------


    local text_Version1 = dlgFrame:Append("UILayoutGrid")
    text_Version1.Columns = 1 
    text_Version1.Rows = 1
    text_Version1.Anchors = {left = 0, right = 0, top = 4, bottom = 4}
    text_Version1.Margin = {left = 0, right = 0, top = 0, bottom = 0}


    local text_Version = text_Version1:Append("Button")
    text_Version.Margin = {left = 400, right = 0, top = 0, bottom = 0}
    text_Version.Text = "MAlockin Version 1.0.0 - By LumiArt Studio"
    text_Version.HasHover = "No"
    text_Version.BackColor = ""


    local Button = dlgFrame:Append("UILayoutGrid")
    Button.Columns = 1
    Button.Rows = 1
    Button.Anchors = {left = 0, right = 0, top = 3, bottom = 3}



    local Ok_B = Button:Append("Button")
    Ok_B.Anchors = {left = 0, right = 0, top = 0, bottom = 0}
    Ok_B.Margin = {left = 100, right = 100, top = 0, bottom = 0}
    Ok_B.Text = "Let's Go !"
    Ok_B.Texture = "corner15"
    Ok_B.Font = "Medium20"
    Ok_B.TextalignmentH = "Centre"
    Ok_B.BackColor = Rose
    Ok_B.PluginComponent = myHandle
    Ok_B.Clicked = "Ok_Finish"
end

signalTable.Ok_Finish = function(caller)
    local displayIndex = Obj.Index(GetFocusDisplay())
        if displayIndex > 5 then
            displayIndex = 1
        end
    local display = GetDisplayByIndex(displayIndex)
    local screenOverlay = display.ScreenOverlay
    screenOverlay:ClearUIChildren()
    Cmd("Set Root 5 Property 'EnableRemotes' 'on' ")
    Printf("MAlockin was finish")

end





    function Main(display_handle, OS_TYPE)     -- Function principale de plugin de démarrage // Ratacher chaque fonction dans le bon ordre de démarrage avec des couroutine
   
--## VARIABLES PC CONFIGURATION ##-- 
    local PC_NAME = os.getenv("COMPUTERNAME")  -- Informations pour la requetes HTTP
    local USERS = os.getenv("USERNAME")        -- Informations pour la requetes HTTP
    local TIMESTAMP = os.date("%Y-%m-%d %H:%M:%S")  -- Informations pour la requetes HTTP
    local SET_MANET_ON = Cmd("Set Root 5 Property 'EnableNetwork' 'on' ")  -- Cette commande désactive le manet donc toutes connexion avec les serveurs MA Lighting
    local SET_REMOTE_OFF = Cmd("Set Root 5 Property 'EnableRemotes' 'off' ")  -- Cette commande désactive l'accès a la Web Remote ce qui contournerai la protection du Plugin est avoir l'accés au mot de passe inscrit dans la variables !!!!!!!
    local GMA3_CURRENT_SHOW = Root().manetsocket.showfile  -- declarations d'une varaibles global
    local GMA3_VERSION = Root().manetsocket.version -- Version du logiciel
    local GMA3_SESSION = Root().manetsocket.session -- Nom de la sessions actuellement log
    local ACTION = "OUVERTURE DU PLUGIN" --Nom de l'action actuellement en cours
    

    -- Définition des function
    What_OS()                   -- Vérifie le type d'OS actuel doit tourner avant les autres car il donne notamment les informations pour savoir quelle path utilisé selon l'OS 
    Display_Plugin_Status()     -- Affiche le statut du plugin avec un fixture dimmer et configure les DMX Remotes
    --send_LOG(PC_NAME , USERS, TIMESTAMP,  GMA3_CURRENT_SHOW , GMA3_VERSION, GMA3_SESSION , ACTION) -- Désactivation temporaire de la requette HTTP
    Variables_Exists(Current_OS , display_handle) -- Detecte si le fichier de configuration des mots de passe exites est crée est configurées sinon il passe directement a la demande de mot de passe
    Detect_PasswordExist(Current_OS) -- Detecte si le fichier de configuration des mots de passe exites est crée est configurées sinon il passe directement a la demande de mot de passe
    --UI_MAIN(display_handle) -- Si aucune configuration n'a été faites la function retourne false est passe a la création du mot de passe ainsi que a la configuration de ce dernier



    end
    return Main