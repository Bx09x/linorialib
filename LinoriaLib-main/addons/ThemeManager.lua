local httpService = game:GetService('HttpService')
local ThemeManager = {} do
	ThemeManager.Folder = 'LinoriaLibSettings'
	ThemeManager.Library = nil
	ThemeManager.CurrentTheme = 'Default'
	ThemeManager.BuiltInThemes = {
		['Default']			= { 1, { FontColor = 'ffffff', MainColor = '1c1c1c', AccentColor = '0055ff', BackgroundColor = '141414', OutlineColor = '323232' } },
		['BBot']			= { 2, { FontColor = 'ffffff', MainColor = '1e1e1e', AccentColor = '7e48a3', BackgroundColor = '232323', OutlineColor = '141414' } },
		['Fatality']		= { 3, { FontColor = 'ffffff', MainColor = '1e1842', AccentColor = 'c50754', BackgroundColor = '191335', OutlineColor = '3c355d' } },
		['Jester']			= { 4, { FontColor = 'ffffff', MainColor = '242424', AccentColor = 'db4467', BackgroundColor = '1c1c1c', OutlineColor = '373737' } },
		['Mint']			= { 5, { FontColor = 'ffffff', MainColor = '242424', AccentColor = '3db488', BackgroundColor = '1c1c1c', OutlineColor = '373737' } },
		['Tokyo Night']		= { 6, { FontColor = 'ffffff', MainColor = '191925', AccentColor = '6759b3', BackgroundColor = '16161f', OutlineColor = '323232' } },
		['Ubuntu']			= { 7, { FontColor = 'ffffff', MainColor = '3e3e3e', AccentColor = 'e2581e', BackgroundColor = '323232', OutlineColor = '191919' } },
		['Quartz']			= { 8, { FontColor = 'ffffff', MainColor = '232330', AccentColor = '426e87', BackgroundColor = '1d1b26', OutlineColor = '27232f' } },
		['Dracula']			= { 9, { FontColor = 'f8f8f2', MainColor = '282a36', AccentColor = 'bd93f9', BackgroundColor = '1e1f29', OutlineColor = '44475a' } },
		['Nord']			= { 10, { FontColor = 'eceff4', MainColor = '2e3440', AccentColor = '88c0d0', BackgroundColor = '242933', OutlineColor = '4c566a' } },
		['Catppuccin']		= { 11, { FontColor = 'cdd6f4', MainColor = '1e1e2e', AccentColor = 'cba6f7', BackgroundColor = '181825', OutlineColor = '45475a' } },
		['Gruvbox']			= { 12, { FontColor = 'ebdbb2', MainColor = '282828', AccentColor = 'fabd2f', BackgroundColor = '1d2021', OutlineColor = '504945' } },
		['Rose Pine']		= { 13, { FontColor = 'e0def4', MainColor = '191724', AccentColor = 'eb6f92', BackgroundColor = '1f1d2e', OutlineColor = '403d52' } },
		['Solarized']		= { 14, { FontColor = '93a1a1', MainColor = '002b36', AccentColor = 'b58900', BackgroundColor = '00212b', OutlineColor = '073642' } },
		['Cyberpunk']		= { 15, { FontColor = 'f5f5f5', MainColor = '1a1423', AccentColor = 'fcee0a', BackgroundColor = '120d18', OutlineColor = '3b2d52' } },
		['Synthwave']		= { 16, { FontColor = 'f7e9ff', MainColor = '2b1b3d', AccentColor = 'ff2e97', BackgroundColor = '1a1025', OutlineColor = '4c2c69' } },
		['Ocean']			= { 17, { FontColor = 'e6f7f9', MainColor = '0f2a3a', AccentColor = '2ec4b6', BackgroundColor = '0a1f2b', OutlineColor = '1e4d5c' } },
		['Emerald']			= { 18, { FontColor = 'e8fff4', MainColor = '183028', AccentColor = '35d07f', BackgroundColor = '10231d', OutlineColor = '2b4c3e' } },
		['Amethyst']		= { 19, { FontColor = 'f3e8ff', MainColor = '2a1e3f', AccentColor = 'a855f7', BackgroundColor = '20152f', OutlineColor = '493467' } },
		['Amber']			= { 20, { FontColor = 'fff7e6', MainColor = '2b2416', AccentColor = 'f59e0b', BackgroundColor = '211b10', OutlineColor = '4a3b1d' } },
		['Cherry']			= { 21, { FontColor = 'ffe9ef', MainColor = '2d1b21', AccentColor = 'ff4d6d', BackgroundColor = '23151a', OutlineColor = '4d2c36' } },
		['Matrix']			= { 22, { FontColor = 'd8ffe3', MainColor = '101a10', AccentColor = '22c55e', BackgroundColor = '0a120a', OutlineColor = '1f3a24' } },
		['Monochrome']		= { 23, { FontColor = 'f5f5f5', MainColor = '1f1f1f', AccentColor = 'e5e5e5', BackgroundColor = '161616', OutlineColor = '3a3a3a' } },
		['Aurora']			= { 24, { FontColor = 'eaf4ff', MainColor = '1b263b', AccentColor = '7dd3fc', BackgroundColor = '121b2d', OutlineColor = '2c3e5c' } },
		['Blood Moon']		= { 25, { FontColor = 'ffe4e8', MainColor = '2a1216', AccentColor = 'e11d48', BackgroundColor = '1d0b0e', OutlineColor = '4c1f28' } },
		['Coffee']			= { 26, { FontColor = 'f5e9df', MainColor = '2b211a', AccentColor = 'c08457', BackgroundColor = '211912', OutlineColor = '4a382b' } },
		['Ice']				= { 27, { FontColor = 'e8fbff', MainColor = '22303c', AccentColor = '67e8f9', BackgroundColor = '19242e', OutlineColor = '38505f' } },
		['Lavender']		= { 28, { FontColor = 'f3efff', MainColor = '28243a', AccentColor = 'c4b5fd', BackgroundColor = '1e1a2c', OutlineColor = '453e61' } },
		['Neon']			= { 29, { FontColor = 'f0fff7', MainColor = '111111', AccentColor = '00ff88', BackgroundColor = '080808', OutlineColor = '2a2a2a' } },
		['Sunset']			= { 30, { FontColor = 'ffe8d6', MainColor = '2d1b25', AccentColor = 'ff7a18', BackgroundColor = '21121a', OutlineColor = '4a2c3b' } },
	}

	function ThemeManager:GetThemeList()
		local Themes = {}

		for Name in next, self.BuiltInThemes do
			table.insert(Themes, Name)
		end

		table.sort(Themes, function(a, b)
			return self.BuiltInThemes[a][1] < self.BuiltInThemes[b][1]
		end)

		return Themes
	end

	function ThemeManager:GetTheme(Name)
		local Custom = self:GetCustomTheme(Name)

		if Custom then
			return Custom
		end

		local Data = self.BuiltInThemes[Name]
		return Data and Data[2] or nil
	end

	function ThemeManager:ApplyTheme(Theme)
		if not self.Library or type(Theme) ~= 'string' then
			return false
		end

		local CustomThemeData = self:GetCustomTheme(Theme)
		local Data = CustomThemeData or self.BuiltInThemes[Theme]

		if not Data then
			return false
		end

		local Scheme = CustomThemeData or Data[2]

		for Idx, Color in next, Scheme do
			local Success, NewColor = pcall(Color3.fromHex, Color)

			if Success then
				self.Library[Idx] = NewColor

				if Options and Options[Idx] then
					Options[Idx]:SetValueRGB(NewColor)
				end
			end
		end

		self.CurrentTheme = Theme

		if self.CurrentThemeLabel then
			self.CurrentThemeLabel:SetText('Current theme: ' .. Theme)
		end

		self:ThemeUpdate()
		return true
	end

	function ThemeManager:ApplyRandomTheme()
		local Themes = self:GetThemeList()

		if #Themes == 0 then
			return false
		end

		local Theme = Themes[math.random(#Themes)]

		if #Themes > 1 then
			while Theme == self.CurrentTheme do
				Theme = Themes[math.random(#Themes)]
			end
		end

		self:ApplyTheme(Theme)

		if Options and Options.ThemeManager_ThemeList and Options.ThemeManager_ThemeList.Value ~= Theme then
			Options.ThemeManager_ThemeList:SetValue(Theme)
		end

		return Theme
	end

	function ThemeManager:ThemeUpdate()
		if not self.Library or not Options then
			return
		end

		local Fields = { 'FontColor', 'MainColor', 'AccentColor', 'BackgroundColor', 'OutlineColor' }

		for _, Field in next, Fields do
			if Options[Field] then
				self.Library[Field] = Options[Field].Value
			end
		end

		self.Library.AccentColorDark = self.Library:GetDarkerColor(self.Library.AccentColor)
		self.Library:UpdateColorsUsingRegistry()
	end

	function ThemeManager:LoadDefault()
		if not Options or not Options.ThemeManager_ThemeList then
			return
		end

		local Theme = 'Default'
		local Path = self.Folder .. '/themes/default.txt'

		if isfile(Path) then
			local Content = readfile(Path):gsub('^%s+', ''):gsub('%s+$', '')

			if self.BuiltInThemes[Content] or self:GetCustomTheme(Content) then
				Theme = Content
			end
		elseif self.DefaultTheme and (self.BuiltInThemes[self.DefaultTheme] or self:GetCustomTheme(self.DefaultTheme)) then
			Theme = self.DefaultTheme
		end

		if self.BuiltInThemes[Theme] then
			Options.ThemeManager_ThemeList:SetValue(Theme)
		else
			self:ApplyTheme(Theme)
		end
	end

	function ThemeManager:SaveDefault(Theme)
		if type(Theme) ~= 'string' or Theme == '' then
			return false
		end

		self:BuildFolderTree()
		writefile(self.Folder .. '/themes/default.txt', Theme)
		return true
	end

	function ThemeManager:CreateThemeManager(Groupbox)
		assert(self.Library, 'Must set ThemeManager.Library first!')

		Groupbox:AddLabel('Background color'):AddColorPicker('BackgroundColor', { Default = self.Library.BackgroundColor })
		Groupbox:AddLabel('Main color'):AddColorPicker('MainColor', { Default = self.Library.MainColor })
		Groupbox:AddLabel('Accent color'):AddColorPicker('AccentColor', { Default = self.Library.AccentColor })
		Groupbox:AddLabel('Outline color'):AddColorPicker('OutlineColor', { Default = self.Library.OutlineColor })
		Groupbox:AddLabel('Font color'):AddColorPicker('FontColor', { Default = self.Library.FontColor })

		Groupbox:AddDivider()

		local ThemesArray = self:GetThemeList()
		Groupbox:AddDropdown('ThemeManager_ThemeList', { Text = 'Theme list', Values = ThemesArray, Default = 1 })

		self.CurrentThemeLabel = Groupbox:AddLabel('Current theme: ' .. (self.CurrentTheme or 'Default'), true)

		Groupbox:AddButton('Set as default', function()
			local Theme = Options.ThemeManager_ThemeList.Value

			if self:SaveDefault(Theme) then
				self.Library:Notify(string.format('Set default theme to %q', Theme))
			end
		end)

		Groupbox:AddButton('Random theme', function()
			self:ApplyRandomTheme()
		end)

		Options.ThemeManager_ThemeList:OnChanged(function()
			self:ApplyTheme(Options.ThemeManager_ThemeList.Value)
		end)

		Groupbox:AddDivider()
		Groupbox:AddInput('ThemeManager_CustomThemeName', { Text = 'Custom theme name' })
		Groupbox:AddDropdown('ThemeManager_CustomThemeList', { Text = 'Custom themes', Values = self:ReloadCustomThemes(), AllowNull = true, Default = 1 })
		Groupbox:AddDivider()

		Groupbox:AddButton('Save theme', function()
			local Name = Options.ThemeManager_CustomThemeName.Value

			if self:SaveCustomTheme(Name) then
				self.Library:Notify(string.format('Saved theme %q', Name))
			end

			Options.ThemeManager_CustomThemeList:SetValues(self:ReloadCustomThemes())
			Options.ThemeManager_CustomThemeList:SetValue(nil)
		end):AddButton('Load theme', function()
			local Theme = Options.ThemeManager_CustomThemeList.Value

			if Theme then
				self:ApplyTheme(Theme)
			end
		end)

		Groupbox:AddButton('Delete theme', function()
			local Theme = Options.ThemeManager_CustomThemeList.Value

			if not Theme then
				return self.Library:Notify('Select a custom theme first', 2)
			end

			if self:DeleteCustomTheme(Theme) then
				self.Library:Notify(string.format('Deleted theme %q', Theme))
			end

			Options.ThemeManager_CustomThemeList:SetValues(self:ReloadCustomThemes())
			Options.ThemeManager_CustomThemeList:SetValue(nil)
		end):AddButton('Refresh list', function()
			Options.ThemeManager_CustomThemeList:SetValues(self:ReloadCustomThemes())
			Options.ThemeManager_CustomThemeList:SetValue(nil)
		end)

		Groupbox:AddButton('Set as default', function()
			local Theme = Options.ThemeManager_CustomThemeList.Value

			if Theme and Theme ~= '' then
				self:SaveDefault(Theme)
				self.Library:Notify(string.format('Set default theme to %q', Theme))
			end
		end)

		ThemeManager:LoadDefault()

		local function UpdateTheme()
			self:ThemeUpdate()
		end

		Options.BackgroundColor:OnChanged(UpdateTheme)
		Options.MainColor:OnChanged(UpdateTheme)
		Options.AccentColor:OnChanged(UpdateTheme)
		Options.OutlineColor:OnChanged(UpdateTheme)
		Options.FontColor:OnChanged(UpdateTheme)
	end

	function ThemeManager:GetCustomTheme(File)
		if type(File) ~= 'string' or File == '' then
			return nil
		end

		File = File:gsub('[\\/:*?"<>|]', '_'):gsub('%.json$', '')

		local Path = self.Folder .. '/themes/' .. File .. '.json'
		if not isfile(Path) then
			return nil
		end

		local Success, Decoded = pcall(function()
			return httpService:JSONDecode(readfile(Path))
		end)

		if not Success or type(Decoded) ~= 'table' then
			return nil
		end

		return Decoded
	end

	function ThemeManager:SaveCustomTheme(File)
		if type(File) ~= 'string' then
			return self.Library:Notify('Invalid file name for theme (empty)', 3)
		end

		File = File:gsub('[\\/:*?"<>|]', '_'):gsub('%.json$', ''):gsub('^%s+', ''):gsub('%s+$', '')

		if File:gsub(' ', '') == '' then
			return self.Library:Notify('Invalid file name for theme (empty)', 3)
		end

		local Theme = {}
		local Fields = { 'FontColor', 'MainColor', 'AccentColor', 'BackgroundColor', 'OutlineColor' }

		for _, Field in next, Fields do
			Theme[Field] = Options[Field].Value:ToHex()
		end

		self:BuildFolderTree()
		writefile(self.Folder .. '/themes/' .. File .. '.json', httpService:JSONEncode(Theme))
		return true
	end

	function ThemeManager:DeleteCustomTheme(File)
		if type(File) ~= 'string' or File == '' then
			return false
		end

		File = File:gsub('[\\/:*?"<>|]', '_'):gsub('%.json$', '')
		local Path = self.Folder .. '/themes/' .. File .. '.json'

		if isfile(Path) then
			local Success = pcall(delfile, Path)
			return Success
		end

		return false
	end

	function ThemeManager:ReloadCustomThemes()
		self:BuildFolderTree()

		local List = listfiles(self.Folder .. '/themes')
		local Out = {}

		for _, File in next, List do
			local Name = string.match(File, '[^/\\]+%.json$')

			if Name then
				table.insert(Out, Name:sub(1, -6))
			end
		end

		table.sort(Out)
		return Out
	end

	function ThemeManager:SetLibrary(Lib)
		self.Library = Lib
	end

	function ThemeManager:BuildFolderTree()
		local Paths = {}
		local Parts = self.Folder:split('/')

		for Idx = 1, #Parts do
			Paths[#Paths + 1] = table.concat(Parts, '/', 1, Idx)
		end

		table.insert(Paths, self.Folder .. '/themes')
		table.insert(Paths, self.Folder .. '/settings')

		for _, Path in next, Paths do
			if not isfolder(Path) then
				makefolder(Path)
			end
		end
	end

	function ThemeManager:SetFolder(Folder)
		self.Folder = Folder
		self:BuildFolderTree()
	end

	function ThemeManager:CreateGroupBox(Tab)
		assert(self.Library, 'Must set ThemeManager.Library first!')
		return Tab:AddLeftGroupbox('Themes')
	end

	function ThemeManager:ApplyToTab(Tab)
		assert(self.Library, 'Must set ThemeManager.Library first!')
		local Groupbox = self:CreateGroupBox(Tab)
		self:CreateThemeManager(Groupbox)
	end

	function ThemeManager:ApplyToGroupbox(Groupbox)
		assert(self.Library, 'Must set ThemeManager.Library first!')
		self:CreateThemeManager(Groupbox)
	end

	ThemeManager:BuildFolderTree()
end

return ThemeManager
