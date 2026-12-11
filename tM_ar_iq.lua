local Tab_Farming = _G.SpookyTab_Farming
local Tab_AutoFishing = _G.SpookyTab_AutoFishing
local Tab_Quest_Items = _G.SpookyTab_Quest_Items
local Tab_VolcanoDojo = _G.SpookyTab_VolcanoDojo
local Tab_SeaEvent = _G.SpookyTab_SeaEvent
local Tab_RaceV4 = _G.SpookyTab_RaceV4
local Tab_RaidFruits = _G.SpookyTab_RaidFruits
local Var_530 = _G.SpookyTab_FruitsStock
local Tab_Teleport = _G.SpookyTab_Teleport
local Tab_PvP_Player = _G.SpookyTab_PvP_Player
local Tab_Shop = _G.SpookyTab_Shop
local Tab_Settings = _G.SpookyTab_Settings
local function safeUiCall(tab, method, config)
    if not tab or type(tab[method]) ~= "function" then return nil end
    local ok, result = pcall(function() return tab[method](tab, config) end)
    if not ok then warn("George UI " .. tostring(method) .. " failed: " .. tostring(result)) end
    return ok and result or nil
end

pcall(function()
safeUiCall(tab, method, config)
end)
pcall(function()
safeUiCall(Tab_Farming, "AddSection", { 'Select Melee,Sword,Gun,Fruit' })
end)
pcall(function()
safeUiCall(Tab_Farming, "AddDropdown", {
	Name = 'اختار الأداة',
	Description = 'اختار الأداة اللي تريد تستخدمها',
	Options = {
		'Melee',
		'Sword',
		'Gun',
		'Blox Fruit'
	},
	Default = 'Melee',
	Flag = 'WeaponType',
	Callback = function(Var_615)
		_G.SelectWeapon = Var_615
	end
})
end)
pcall(function()
safeUiCall(Tab_Farming, "AddSection", { 'المزرعة الرئيسية' })
end)
pcall(function()
safeUiCall(Tab_Farming, "AddToggle", {
	Name = 'مستوى الزراعة التلقائية',
	Description = 'من المستوى 1 إلى المستوى 2650 فقط',
	Default = false,
	Callback = function(Var_275)
		_G.AutoFarm = Var_275
		StopTween(_G.AutoFarm)
	end
})
end)
pcall(function()
safeUiCall(Tab_Farming, "AddToggle", {
	Title = 'مستوى المزرعة - جديد',
	Description = 'جزيرة الغمر فقط',
	Value = false,
	Callback = function(Var_736)
		_G.AutoFarmLevelNew = Var_736
		StopTween(_G.AutoFarmLevelNew)
	end
})
end) -- isolated UI element 6
pcall(function()
safeUiCall(Tab_Farming, "AddToggle", {
	Name = 'القتل التلقائي للأهداف القريبة',
	Description = 'قتال الوحوش القريبة',
	Default = false,
	Callback = function(Var_455)
		_G.AutoNear = Var_455
		StopTween(_G.AutoNear)
	end
})
end) -- isolated UI element 7
pcall(function()
safeUiCall(Tab_Farming, "AddSection", { 'الزعماء' })
end) -- isolated UI element 8
pcall(function()
safeUiCall(Tab_Farming, "AddDropdown", {
	Name = 'اختيار تلقائي للزعيم',
	Description = 'اختار الزعيم اللي تريد تجمع عليه',
	Options = Var_544,
	Default = Var_544[1],
	Callback = function(Var_327)
		_G.SelectBoss = Var_327
	end
})
end) -- isolated UI element 9
pcall(function()
safeUiCall(Tab_Farming, "AddToggle", {
	Name = 'الزراعة التلقائية للزعماء',
	Description = 'تجميع الزعيم المحدد',
	Default = false,
	Callback = function(Var_500)
		_G.BossPain = Var_500
		StopTween(_G.BossPain)
	end
})
end) -- isolated UI element 10
pcall(function()
safeUiCall(Tab_Farming, "AddSection", { 'مهمة القراصنة' })
end) -- isolated UI element 11
pcall(function()
safeUiCall(Tab_Farming, "AddToggle", {
	Name = 'قرصان المزرعة',
	Description = 'قتال قراصنة حصن البحر',
	Default = false,
	Callback = function(Var_748)
		_G.AutoRaidPirate = Var_748
		StopTween(_G.AutoRaidPirate)
	end
})
end) -- isolated UI element 12
pcall(function()
safeUiCall(Tab_Farming, "AddSection", { 'طاغية السماوات' })
end) -- isolated UI element 13
pcall(function()
local Var_309 = safeUiCall(Tab_Farming, "AddParagraph", {
	Title = 'تحقق من حالة هاكي',
	Content = 'جاري التحميل...'
})
end) -- isolated UI element 14
pcall(function()
safeUiCall(Tab_Farming, "AddToggle", {
	Name = 'طاغية الزراعة التلقائية',
	Description = 'تجميع الوحوش وقتال زعيم الطيور',
	Default = false,
	Callback = function(Var_412)
		_G.FarmDaiBan = Var_412
		StopTween(_G.FarmDaiBan)
	end
})
end) -- isolated UI element 15
pcall(function()
safeUiCall(Tab_Farming, "AddToggle", {
	Name = 'استدعاء طاغية السماوات',
	Description = 'كسر الجرار واستدعاء الزعيم تلقائياً',
	Default = false,
	Callback = function(Var_552)
		_G.Farm8Binhs = Var_552
		StopTween(_G.Farm8Binhs)
	end
})
end) -- isolated UI element 16
pcall(function()
safeUiCall(Tab_Farming, "AddSection", { 'العظام' })
end) -- isolated UI element 17
pcall(function()
local Var_319 = safeUiCall(Tab_Farming, "AddParagraph", {
	Title = 'فحص العظم',
	Content = 'جاري التحميل...'
})
end) -- isolated UI element 18
pcall(function()
safeUiCall(Tab_Farming, "AddToggle", {
	Name = 'عظم فرام',
	Description = 'تجميع العظام',
	Default = false,
	Callback = function(Var_336)
		_G.FarmBone = Var_336
		StopTween(_G.FarmBone)
	end
})
end) -- isolated UI element 19
pcall(function()
safeUiCall(Tab_Farming, "AddToggle", {
	Name = 'منجل',
	Description = 'استدعاء سول ريبر والقضاء عليه',
	Default = false,
	Callback = function(Var_632)
		_G.Hallow = Var_632
		StopTween(_G.Hallow)
	end
})
end) -- isolated UI element 20
pcall(function()
safeUiCall(Tab_Farming, "AddToggle", {
	Name = 'استبدال العظام',
	Description = 'استبدال العظام بالمكافآت تلقائياً',
	Default = false,
	Callback = function(Var_303)
		_G.Rdbone = Var_303
		StopTween(_G.Rdbone)
	end
})
end) -- isolated UI element 21
pcall(function()
safeUiCall(Tab_Farming, "AddToggle", {
	Name = 'الصلاة تلقائياً',
	Description = '',
	Default = false,
	Callback = function(Var_551)
		_G.Pray = Var_551
		StopTween(_G.Pray)
	end
})
end) -- isolated UI element 22
pcall(function()
safeUiCall(Tab_Farming, "AddToggle", {
	Name = 'تجربة الحظ تلقائياً',
	Description = '',
	Default = false,
	Callback = function(Var_767)
		_G.Trylux = Var_767
		StopTween(_G.Trylux)
	end
})
end) -- isolated UI element 23
pcall(function()
safeUiCall(Tab_Farming, "AddSection", { 'كاتاكوري' })
end) -- isolated UI element 24
pcall(function()
local Var_605 = safeUiCall(Tab_Farming, "AddParagraph", {
	Title = 'فحص كيك برنس',
	Content = 'جاري التحميل...'
})
end) -- isolated UI element 25
pcall(function()
safeUiCall(Tab_Farming, "AddToggle", {
	Name = 'تجميع كاتاكوري',
	Description = 'تجميع الوحوش وقتال كيك برنس V1',
	Default = false,
	Callback = function(Var_496)
		_G.FarmCake = Var_496
		StopTween(_G.FarmCake)
	end
})
end) -- isolated UI element 26
pcall(function()
safeUiCall(Tab_Farming, "AddToggle", {
	Name = 'تجميع كاتاكوري V2',
	Description = 'تجميع الوحوش وقتال كيك برنس V2',
	Default = false,
	Callback = function(Var_454)
		_G.Fullykatakuri = Var_454
		StopTween(_G.Fullykatakuri)
	end
})
end) -- isolated UI element 27
pcall(function()
safeUiCall(Tab_Farming, "AddSection", { 'جمع الصناديق والتوت تلقائياً' })
end) -- isolated UI element 28
pcall(function()
safeUiCall(Tab_Farming, "AddToggle", {
	Name = 'جمع التوت تلقائياً',
	Description = 'جمع التوت تلقائياً',
	Default = false,
	Callback = function(Var_756)
		_G.CollectBerry = Var_756
		StopTween(_G.CollectBerry)
	end
})
end) -- isolated UI element 29
pcall(function()
safeUiCall(Tab_Farming, "AddToggle", {
	Name = 'جمع الصناديق تلقائياً',
	Description = 'جمع الصناديق تلقائياً بالتنقل السلس',
	Default = false,
	Callback = function(Var_272)
		_G.FarmChest = Var_272
		StopTween(_G.FarmChest)
	end
})
end) -- isolated UI element 30
pcall(function()
safeUiCall(Tab_Farming, "AddSection", { 'مزرعة الزعماء' })
end) -- isolated UI element 31
pcall(function()
safeUiCall(Tab_Farming, "AddButton", {
	Name = 'تحديث قائمة الزعماء',
	Description = 'تحديث قائمة الزعماء',
	Callback = function() end
})
end) -- isolated UI element 32
pcall(function()
local Var_703 = safeUiCall(Tab_Farming, "AddParagraph", {
	Title = 'حالة ظهور الزعيم',
	Content = 'جاري التهيئة...'
})
end) -- isolated UI element 33
pcall(function()
safeUiCall(Tab_Farming, "AddDropdown", {
	Name = 'اختيار الزعيم تلقائياً',
	Description = 'اختار الزعيم اللي تريد تجمع عليه',
	Options = Var_522,
	Default = Var_522[1],
	Callback = function(Var_645)
		_G.SelectBoss = Var_645
	end
})
end) -- isolated UI element 34
pcall(function()
safeUiCall(Tab_Farming, "AddToggle", {
	Name = 'تجميع الزعيم',
	Description = 'تجميع الزعيم المحدد',
	Default = false,
	Callback = function(Var_445)
		_G.AutoBoss = Var_445
		StopTween(_G.AutoBoss)
	end
})
end) -- isolated UI element 35
pcall(function()
safeUiCall(Tab_Farming, "AddSection", { 'المواد' })
end) -- isolated UI element 36
pcall(function()
safeUiCall(Tab_Farming, "AddDropdown", {
	Name = 'اختيار المادة',
	Description = 'اختار المادة اللي تريد تجمعها',
	Options = Var_809,
	Default = Var_809[1],
	Callback = function(Var_437)
		_G.SelectMaterial = Var_437
	end
})
end) -- isolated UI element 37
pcall(function()
safeUiCall(Tab_Farming, "AddToggle", {
	Name = 'بدء التجميع',
	Description = 'تجميع المادة المحددة تلقائياً',
	Default = false,
	Callback = function(Var_823)
		_G.AutoFarmMaterial = Var_823
		StopTween(_G.AutoFarmMaterial)
	end
})
end) -- isolated UI element 38
pcall(function()
safeUiCall(Tab_AutoFishing, "AddSection", { 'الصيد التلقائي' })
end) -- isolated UI element 39
pcall(function()
safeUiCall(Tab_AutoFishing, "AddToggle", {
	Title = 'الصيد التلقائي',
	Description = 'الصيد التلقائي مع إخفاء تأثيرات الصيد',
	Default = false,
	Callback = function(Var_784)
		_G.AutoFishing = Var_784
	end
})
end) -- isolated UI element 40
pcall(function()
safeUiCall(Tab_AutoFishing, "AddDropdown", {
	Name = 'اختيار طُعم الصيد',
	Description = 'اختيار طُعم الصيد تلقائياً',
	Options = {
		'Basic Bait',
		'Kelp Bait',
		'Good Bait',
		'Abyssal Bait',
		'Frozen Bait',
		'Epic Bait',
		'Carnivore Bait'
	},
	Default = 'Basic Bait',
	Callback = function(Var_389)
		_G.SelectedBait = Var_389
		fishingRequest:InvokeServer('SelectBait', Var_389)
	end
})
end) -- isolated UI element 41
pcall(function()
safeUiCall(Tab_AutoFishing, "AddDropdown", {
	Name = 'اختيار صنارة الصيد',
	Description = 'اختيار صنارة الصيد تلقائياً',
	Options = {
		'Fishing Rod',
		'Gold Rod',
		'Shark Rod',
		'Shell Rod',
		'Treasure Rod'
	},
	Default = 'Fishing Rod',
	Callback = function(Var_393)
		_G.SelectedRod = Var_393
	end
})
end) -- isolated UI element 42
pcall(function()
safeUiCall(Tab_Quest_Items, "AddSection", { 'مهام البحر الأول' })
end) -- isolated UI element 43
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'الانتقال التلقائي إلى البحر الثاني',
		Description = 'تنفيذ مهمة البحر الثاني تلقائياً',
		Default = false,
		Callback = function(Var_322)
			_G.AutoSecondSea = Var_322
			StopTween(_G.AutoSecondSea)
		end
	})
end) -- isolated UI element 44
pcall(function()
safeUiCall(Tab_Quest_Items, "AddSection", { 'الزعيم غرايبيرد' })
end) -- isolated UI element 45
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'قتال غرايبيرد',
		Description = 'قتال غرايبيرد تلقائياً',
		Default = false,
		Callback = function(Var_574)
			_G.Greybeard = Var_574
			StopTween(_G.Greybeard)
		end
	})
end) -- isolated UI element 46
pcall(function()
safeUiCall(Tab_Quest_Items, "AddSection", { 'مهام السيوف' })
end) -- isolated UI element 47
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'الحصول على سيف سيبر تلقائياً',
		Description = 'الحصول على سيف سيبر تلقائياً',
		Default = false,
		Callback = function(Var_674)
			_G.AutoSaber = Var_674
			StopTween(_G.AutoSaber)
		end
	})
end) -- isolated UI element 48
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'الحصول على سيف بول تلقائياً',
		Description = 'الحصول على سيف بول تلقائياً',
		Default = false,
		Callback = function(Var_414)
			_G.Autopole = Var_414
			StopTween(_G.Autopole)
		end
	})
end) -- isolated UI element 49
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'الحصول على سيف سو تلقائياً',
		Description = 'الحصول على سيف سو تلقائياً',
		Default = false,
		Callback = function(Var_520)
			_G.Autosaw = Var_520
			StopTween(_G.Autosaw)
		end
	})
end) -- isolated UI element 50
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'الحصول على سيف واردنز تلقائياً',
		Description = 'الحصول على سيف واردنز تلقائياً',
		Default = false,
		Callback = function(Var_536)
			_G.ChiefWarden = Var_536
			StopTween(_G.ChiefWarden)
		end
	})
end) -- isolated UI element 51
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'الحصول على ترايدنت تلقائياً',
		Description = 'الحصول على ترايدنت تلقائياً',
		Default = false,
		Callback = function(Var_725)
			_G.Trident = Var_725
			StopTween(_G.Trident)
		end
	})
end) -- isolated UI element 52
pcall(function()
safeUiCall(Tab_Quest_Items, "AddSection", { 'مهام البحر الثاني' })
end) -- isolated UI element 53
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'تنفيذ مهمة بارتيلو تلقائياً',
		Description = 'تنفيذ مهمة بارتيلو تلقائياً',
		Default = false,
		Callback = function(Var_350)
			_G.AutoBartilo = Var_350
			StopTween(_G.AutoBartilo)
		end
	})
end) -- isolated UI element 54
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'تنفيذ مهمة البحر الثالث تلقائياً',
		Description = 'تنفيذ مهمة الانتقال إلى البحر الثالث تلقائياً',
		Default = false,
		Callback = function(Var_320)
			_G.ThirdSea = Var_320
			StopTween(_G.ThirdSea)
		end
	})
end) -- isolated UI element 55
pcall(function()
safeUiCall(Tab_Quest_Items, "AddSection", { 'مصنع البحر الثاني' })
end) -- isolated UI element 56
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'المشاركة بالمصنع تلقائياً',
		Description = 'قتال أعداء المصنع تلقائياً',
		Default = false,
		Callback = function(Var_296)
			_G.AutoFactory = Var_296
			StopTween(_G.AutoFactory)
		end
	})
end) -- isolated UI element 57
pcall(function()
safeUiCall(Tab_Quest_Items, "AddSection", { 'الزعيم دارك بيرد' })
end) -- isolated UI element 58
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'قتال اللحية السوداء تلقائياً',
		Description = 'قتال اللحية السوداء تلقائياً',
		Default = false,
		Callback = function(Var_686)
			_G.AutoDarkBoss = Var_686
			StopTween(_G.AutoDarkBoss)
		end
	})
end) -- isolated UI element 59
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'قتال الكابتن الملعون تلقائياً',
		Description = 'قتال الكابتن الملعون تلقائياً',
		Default = false,
		Callback = function(Var_666)
			_G.CursedCaptain = Var_666
			StopTween(_G.CursedCaptain)
		end
	})
end) -- isolated UI element 60
pcall(function()
safeUiCall(Tab_Quest_Items, "AddSection", { 'Auto Buy Haki M\195\160u' })
end) -- isolated UI element 61
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'شراء ألوان الهاكي تلقائياً',
		Description = 'شراء الهاكي تلقائياً',
		Default = false,
		Callback = function(Var_802)
			_G.AutoBuyEnchancementColour = Var_802
			StopTween(_G.AutoBuyEnchancementColour)
		end
	})
end) -- isolated UI element 62
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Title = 'شراء السيف الأسطوري تلقائياً',
		Value = false,
		Callback = function(Var_486)
			_G.AutoBuyLegendarySword = Var_486
		end
	})
end) -- isolated UI element 63
pcall(function()
safeUiCall(Tab_Quest_Items, "AddSection", { 'مهام السيوف' })
end) -- isolated UI element 64
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'الحصول على لونغ سورد تلقائياً',
		Description = 'الحصول على لونغ سورد تلقائياً',
		Default = false,
		Callback = function(Var_780)
			_G.Longsword = Var_780
			StopTween(_G.Longsword)
		end
	})
end) -- isolated UI element 65
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'الحصول على غرافيتي بليد تلقائياً',
		Description = 'الحصول على غرافيتي بليد تلقائياً',
		Default = false,
		Callback = function(Var_302)
			_G.GravityBlade = Var_302
			StopTween(_G.GravityBlade)
		end
	})
end) -- isolated UI element 66
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'الحصول على فليل تلقائياً',
		Description = 'الحصول على فليل تلقائياً',
		Default = false,
		Callback = function(Var_836)
			_G.SwodsFlail = Var_836
			StopTween(_G.SwodsFlail)
		end
	})
end) -- isolated UI element 67
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'الحصول على رينغوكو تلقائياً',
		Description = 'الحصول على رينغوكو تلقائياً',
		Default = false,
		Callback = function(Var_422)
			_G.AutoRengoku = Var_422
			StopTween(_G.AutoRengoku)
		end
	})
end) -- isolated UI element 68
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'الحصول على دراغون ترايدنت تلقائياً',
		Description = 'الحصول على دراغون ترايدنت تلقائياً',
		Default = false,
		Callback = function(Var_761)
			_G.SwodsDRTrident = Var_761
			StopTween(_G.SwodsDRTrident)
		end
	})
end) -- isolated UI element 69
pcall(function()
safeUiCall(Tab_Quest_Items, "AddSection", { 'مهام البحر الثالث' })
end) -- isolated UI element 70
pcall(function()
safeUiCall(Tab_Quest_Items, "AddSection", { 'الزعيم ريب إندرا' })
end) -- isolated UI element 71
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'قتال ريب إندرا تلقائياً',
		Description = 'قتال ريب إندرا تلقائياً',
		Default = false,
		Callback = function(Var_515)
			_G.RipIndraKill = Var_515
			StopTween(_G.RipIndraKill)
		end
	})
end) -- isolated UI element 72
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'تفعيل ألوان الهاكي تلقائياً',
		Description = 'تفعيل ألوان الهاكي تلقائياً',
		Default = false,
		Callback = function(Var_764)
			_G.RipIndraKill = Var_764
			StopTween(_G.RipIndraKill)
		end
	})
end) -- isolated UI element 73
pcall(function()
safeUiCall(Tab_Quest_Items, "AddSection", { 'مهمة غيتار الجمجمة' })
end) -- isolated UI element 74
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'الحصول على غيتار الجمجمة تلقائياً',
		Description = 'الحصول على غيتار الجمجمة تلقائياً',
		Default = false,
		Callback = function(Var_435)
			_G.AutoSkullGuitar = Var_435
			StopTween(_G.AutoSkullGuitar)
		end
	})
end) -- isolated UI element 75
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'قتال صائد النخبة',
		Description = 'قتال صائد النخبة تلقائياً',
		Default = false,
		Callback = function(Var_456)
			_G.AutoElitehunter = Var_456
			StopTween(_G.AutoElitehunter)
		end
	})
end) -- isolated UI element 76
pcall(function()
safeUiCall(Tab_Quest_Items, "AddSection", { 'الحصول على السيفين الملعونين تلقائياً' })
end) -- isolated UI element 77
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'الحصول على السيفين الملعونين تلقائياً [تجريبي]',
		Description = 'الحصول على السيفين الملعونين تلقائياً',
		Default = false,
		Callback = function(Var_737)
			_G.AutoGetCDK = Var_737
			StopTween(_G.AutoGetCDK)
		end
	})
end) -- isolated UI element 78
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'الحصول على ياما تلقائياً',
		Description = 'الحصول على سيف ياما تلقائياً',
		Default = false,
		Callback = function(Var_251)
			_G.AutoYama = Var_251
			StopTween(_G.AutoYama)
		end
	})
end) -- isolated UI element 79
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'الحصول على شعلة توشيتا المقدسة تلقائياً',
		Description = 'الحصول على شعلة توشيتا تلقائياً',
		Default = false,
		Callback = function(Var_807)
			_G.AutoHolyTorch = Var_807
			StopTween(_G.AutoHolyTorch)
		end
	})
end) -- isolated UI element 80
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'الحصول على توشيتا تلقائياً',
		Description = 'الحصول على توشيتا تلقائياً',
		Default = false,
		Callback = function(Var_283)
			_G.AutoGetTushita = Var_283
			StopTween(_G.AutoGetTushita)
		end
	})
end) -- isolated UI element 81
pcall(function()
safeUiCall(Tab_Quest_Items, "AddSection", { 'مهام السيوف' })
end) -- isolated UI element 82
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'الحصول على توين هوكس تلقائياً',
		Description = 'الحصول على توين هوكس تلقائياً',
		Default = false,
		Callback = function(Var_321)
			_G.SwodTwinHooks = Var_321
			StopTween(_G.SwodTwinHooks)
		end
	})
end) -- isolated UI element 83
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'الحصول على كانفاندر تلقائياً',
		Description = 'الحصول على كانفاندر تلقائياً',
		Default = false,
		Callback = function(Var_286)
			_G.SwodCanvander = Var_286
			StopTween(_G.SwodCanvander)
		end
	})
end) -- isolated UI element 84
pcall(function()
safeUiCall(Tab_Quest_Items, "AddToggle", {
		Name = 'الحصول على بودي سورد تلقائياً',
		Description = 'الحصول على بودي سورد تلقائياً',
		Default = false,
		Callback = function(Var_575)
			_G.SwodsBuddy = Var_575
			StopTween(_G.SwodsBuddy)
		end
	})
end) -- isolated UI element 85
pcall(function()
safeUiCall(Tab_VolcanoDojo, "AddButton", {
	Title = 'الانتقال إلى دوجو التنين',
	Value = false,
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('requestEntrance', Vector3.new(5661.53, 1013.09, -334.96))
		topos(CFrame.new(5841.29, 1208.32, 884.31))
	end
})
end) -- isolated UI element 86
pcall(function()
safeUiCall(Tab_VolcanoDojo, "AddToggle", {
	Name = 'صياد التنين تلقائياً',
	Description = 'تجميع بلايز تلقائياً',
	Default = false,
	Callback = function(Var_760)
		_G.FarmBlazeEM = Var_760
		StopTween(_G.FarmBlazeEM)
	end
})
end) -- isolated UI element 87
pcall(function()
safeUiCall(Tab_VolcanoDojo, "AddSection", { 'الجزيرة البركانية' })
end) -- isolated UI element 88
pcall(function()
safeUiCall(Tab_VolcanoDojo, "AddButton", {
	Title = 'تصنيع المغناطيس البركاني',
	Value = false,
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer(unpack({ 'CraftItem', 'Craft', 'Volcanic Magnet' }))
	end
})
end) -- isolated UI element 89
pcall(function()
local Var_323 = safeUiCall(Tab_VolcanoDojo, "AddParagraph", {
	Title = 'فحص الجزيرة البدائية',
	Content = 'جاري التحميل...'
})
end) -- isolated UI element 90
pcall(function()
safeUiCall(Tab_VolcanoDojo, "AddToggle", {
	Name = 'البحث عن الجزيرة البدائية تلقائياً',
	Description = 'البحث عن الجزيرة البدائية (الجزيرة البركانية) تلقائياً',
	Default = false,
	Callback = function(Var_481)
		_G.Nocliprock = Var_481
		StopTween(_G.Nocliprock)
	end
})
end) -- isolated UI element 91
pcall(function()
safeUiCall(Tab_VolcanoDojo, "AddToggle", {
	Name = 'الانتقال إلى الجزيرة البدائية تلقائياً',
	Description = 'الانتقال إلى الجزيرة البركانية تلقائياً',
	Default = false,
	Callback = function(Var_291)
		_G.TweenVolcano = Var_291
		StopTween(_G.TweenVolcano)
	end
})
end) -- isolated UI element 92
pcall(function()
safeUiCall(Tab_VolcanoDojo, "AddToggle", {
	Name = 'الدفاع عن الجزيرة البدائية تلقائياً',
	Description = 'إزالة الحمم',
	Default = false,
	Callback = function(Var_789)
		_G.DefendVolcano = Var_789
		StopTween(_G.DefendVolcano)
	end
})
end) -- isolated UI element 93
pcall(function()
safeUiCall(Tab_VolcanoDojo, "AddSection", { 'Auto Skill' })
end) -- isolated UI element 94
pcall(function()
safeUiCall(Tab_VolcanoDojo, "AddToggle", {
	Name = 'استخدام القتال اليدوي تلقائياً',
	Description = 'استخدام القتال اليدوي لتدمير الحمم',
	Default = false,
	Callback = function(Var_739)
		_G.UseMelee = Var_739
		StopTween(_G.UseMelee)
	end
})
end) -- isolated UI element 95
pcall(function()
safeUiCall(Tab_VolcanoDojo, "AddToggle", {
	Name = 'استخدام السيف تلقائياً',
	Description = 'استخدام السيف لتدمير الحمم',
	Default = false,
	Callback = function(Var_610)
		_G.UseSword = Var_610
		StopTween(_G.UseSword)
	end
})
end) -- isolated UI element 96
pcall(function()
safeUiCall(Tab_VolcanoDojo, "AddToggle", {
	Name = 'استخدام السلاح الناري تلقائياً',
	Description = 'استخدام السلاح الناري لتدمير الحمم',
	Default = false,
	Callback = function(Var_394)
		_G.UseGun = Var_394
		StopTween(_G.UseGun)
	end
})
end) -- isolated UI element 97
pcall(function()
safeUiCall(Tab_VolcanoDojo, "AddSection", { 'قتال الغولم تلقائياً' })
end) -- isolated UI element 98
pcall(function()
safeUiCall(Tab_VolcanoDojo, "AddToggle", {
	Name = 'قتال الغولم تلقائياً',
	Description = 'قتال الغولم تلقائياً',
	Default = false,
	Callback = function(Var_740)
		_G.KillGolem = Var_740
		StopTween(_G.KillGolem)
	end
})
end) -- isolated UI element 99
pcall(function()
safeUiCall(Tab_VolcanoDojo, "AddToggle", {
	Name = 'قتال غولم الهالة تلقائياً',
	Description = 'قتال غولم الهالة تلقائياً',
	Default = false,
	Callback = function(Var_629)
		_G.Kill_Aura = Var_629
		StopTween(_G.Kill_Aura)
	end
})
end) -- isolated UI element 100
pcall(function()
safeUiCall(Tab_VolcanoDojo, "AddSection", { 'Auto Collect Bone,Egg' })
end) -- isolated UI element 101
pcall(function()
safeUiCall(Tab_VolcanoDojo, "AddToggle", {
	Name = 'جمع العظام تلقائياً',
	Description = 'جمع العظام تلقائياً',
	Default = false,
	Callback = function(Var_334)
		_G.AutoCollectBone = Var_334
		StopTween(_G.AutoCollectBone)
	end
})
end) -- isolated UI element 102
pcall(function()
safeUiCall(Tab_VolcanoDojo, "AddToggle", {
	Name = 'جمع البيض تلقائياً',
	Description = 'جمع البيض تلقائياً',
	Default = false,
	Callback = function(Var_572)
		_G.CollectEgg = Var_572
		StopTween(_G.CollectEgg)
	end
})
end) -- isolated UI element 103
pcall(function()
safeUiCall(Tab_SeaEvent, "AddSection", { 'جزيرة كيتسون' })
end) -- isolated UI element 104
pcall(function()
local Var_293 = safeUiCall(Tab_SeaEvent, "AddParagraph", {
	Title = 'فحص جزيرة كيتسون',
	Content = 'جاري التحميل...'
})
end) -- isolated UI element 105
pcall(function()
safeUiCall(Tab_SeaEvent, "AddToggle", {
	Name = 'الانتقال إلى جزيرة كيتسون تلقائياً',
	Description = 'الانتقال إلى جزيرة كيتسون',
	Default = false,
	Callback = function(Var_642)
		_G.TweenToKitsune = Var_642
		StopTween(_G.TweenToKitsune)
	end
})
end) -- isolated UI element 106
pcall(function()
safeUiCall(Tab_SeaEvent, "AddToggle", {
	Title = 'كشف جزيرة كيتسون',
	Value = false,
	Callback = function(Var_726)
		KitsuneIslandEsp = Var_726
		if KitsuneIslandEsp then
			task.spawn(function()
				while KitsuneIslandEsp do
					UpdateIslandKisuneESP()
					task.wait(1)
				end
			end)
		else
			UpdateIslandKisuneESP()
		end
	end
})
end) -- isolated UI element 107
pcall(function()
safeUiCall(Tab_SeaEvent, "AddToggle", {
	Name = 'جمع الجمرات الزرقاء تلقائياً',
	Description = 'جمع الجمرات الزرقاء تلقائياً',
	Default = false,
	Callback = function(Var_670)
		_G.AutoAzuerEmber = Var_670
		StopTween(_G.AutoAzuerEmber)
	end
})
end) -- isolated UI element 108
pcall(function()
safeUiCall(Tab_SeaEvent, "AddSection", { 'أحداث البحر' })
end) -- isolated UI element 109
pcall(function()
safeUiCall(Tab_SeaEvent, "AddToggle", {
	Name = 'قيادة القوارب تلقائياً',
	Description = 'قيادة القارب تلقائياً',
	Default = false,
	Callback = function(Var_398)
		_G.SailBoat = Var_398
		StopTween(_G.SailBoat)
	end
})
end) -- isolated UI element 110
pcall(function()
safeUiCall(Tab_SeaEvent, "AddToggle", {
	Name = 'قتال تيرور شانك تلقائياً',
	Description = 'قتال تيرور شانك تلقائياً',
	Default = false,
	Callback = function(Var_698)
		_G.Autoterrorshark = Var_698
		StopTween(_G.Autoterrorshark)
	end
})
end) -- isolated UI element 111
pcall(function()
safeUiCall(Tab_SeaEvent, "AddToggle", {
	Name = 'قتال القرش تلقائياً',
	Description = 'قتال القرش تلقائياً',
	Default = false,
	Callback = function(Var_285)
		_G.KillShark = Var_285
		StopTween(_G.KillShark)
	end
})
end) -- isolated UI element 112
pcall(function()
safeUiCall(Tab_SeaEvent, "AddToggle", {
	Name = 'قتال البيرانا تلقائياً',
	Description = 'قتال البيرانا تلقائياً',
	Default = false,
	Callback = function(Var_718)
		_G.KillPiranha = Var_718
		StopTween(_G.KillPiranha)
	end
})
end) -- isolated UI element 113
pcall(function()
safeUiCall(Tab_SeaEvent, "AddToggle", {
	Name = 'قتال أفراد طاقم الأسماك تلقائياً',
	Description = 'قتال أفراد طاقم الأسماك تلقائياً',
	Default = false,
	Callback = function(Var_512)
		_G.KillFishCrew = Var_512
		StopTween(_G.KillFishCrew)
	end
})
end) -- isolated UI element 114
pcall(function()
safeUiCall(Tab_SeaEvent, "AddSection", { 'جزيرة ميراج' })
end) -- isolated UI element 115
pcall(function()
local Var_387 = safeUiCall(Tab_SeaEvent, "AddParagraph", {
	Title = 'فحص جزيرة ميراج',
	Content = 'جاري التحميل...'
})
end) -- isolated UI element 116
pcall(function()
safeUiCall(Tab_SeaEvent, "AddToggle", {
	Name = 'الانتقال إلى جزيرة ميراج',
	Description = 'الانتقال إلى جزيرة ميراج تلقائياً',
	Default = false,
	Callback = function(Var_766)
		_G.AutoMysticIsland = Var_766
		StopTween(_G.AutoMysticIsland)
	end
})
end) -- isolated UI element 117
pcall(function()
safeUiCall(Tab_SeaEvent, "AddToggle", {
	Title = 'كشف جزيرة ميراج',
	Description = 'كشف جزيرة ميراج',
	Value = false,
	Callback = function(Var_689)
		MirageIslandESP = Var_689
		if MirageIslandESP then
			task.spawn(function()
				while MirageIslandESP do
					UpdateIslandMirageESP()
					task.wait(1)
				end
			end)
		else
			UpdateIslandMirageESP()
		end
	end
})
end) -- isolated UI element 118
pcall(function()
safeUiCall(Tab_SeaEvent, "AddToggle", {
	Name = 'مراقبة القمر وتفعيل V3 تلقائياً',
	Description = 'مراقبة القمر وتفعيل العِرق V3 تلقائياً',
	Default = false,
	Callback = function(Var_633)
		_G.AutoDooHee = Var_633
		StopTween(_G.AutoDooHee)
	end
})
end) -- isolated UI element 119
pcall(function()
safeUiCall(Tab_SeaEvent, "AddToggle", {
	Name = 'الانتقال إلى العتاد تلقائياً',
	Description = 'الانتقال إلى العتاد تلقائياً',
	Default = false,
	Callback = function(Var_448)
		_G.TweenMGear = Var_448
		StopTween(_G.TweenMGear)
	end
})
end) -- isolated UI element 120
pcall(function()
safeUiCall(Tab_RaceV4, "AddSection", { 'انتقال V4' })
end) -- isolated UI element 121
pcall(function()
safeUiCall(Tab_RaceV4, "AddButton", {
	Title = 'الانتقال إلى أعلى الشجرة العظيمة',
	Value = false,
	Callback = function()
		game:GetService('اللاعبون').LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(3030.39453125, 2280.6171875, -7320.18359375)
	end
})
end) -- isolated UI element 122
pcall(function()
safeUiCall(Tab_RaceV4, "AddButton", {
	Title = 'الانتقال إلى معبد الزمن',
	Value = false,
	Callback = function()
		game:GetService('اللاعبون').LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
	end
})
end) -- isolated UI element 123
pcall(function()
safeUiCall(Tab_RaceV4, "AddButton", {
	Title = 'الانتقال إلى ذراع التشغيل',
	Value = false,
	Callback = function()
		topos(CFrame.new(28575.181640625, 14936.6279296875, 72.31636810302734))
	end
})
end) -- isolated UI element 124
pcall(function()
safeUiCall(Tab_RaceV4, "AddButton", {
	Title = 'الانتقال إلى الساعة',
	Value = false,
	Callback = function()
		topos(CFrame.new(29553.7812, 15066.6133, -88.2750015, 1, 0, 0, 0, 1, 0, 0, 0, 1))
	end
})
end) -- isolated UI element 125
pcall(function()
safeUiCall(Tab_RaceV4, "AddSection", { 'اختبار V4' })
end) -- isolated UI element 126
pcall(function()
safeUiCall(Tab_RaceV4, "AddButton", {
	Title = 'فتح باب العِرق تلقائياً',
	Value = false,
	Callback = function()
		game:GetService('اللاعبون').LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
		wait(0.1)
		game:GetService('اللاعبون').LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
		wait(0.1)
		game:GetService('اللاعبون').LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
		wait(0.1)
		game:GetService('اللاعبون').LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
		wait(0.5)
		if game:GetService('اللاعبون').LocalPlayer.Data.Race.Value ~= 'Human' then
			if game:GetService('اللاعبون').LocalPlayer.Data.Race.Value == 'Skypiea' then
				topos(CFrame.new(28960.158203125, 14919.6240234375, 235.03948974609375))
			elseif game:GetService('اللاعبون').LocalPlayer.Data.Race.Value ~= 'Fishman' then
				if game:GetService('اللاعبون').LocalPlayer.Data.Race.Value ~= 'Cyborg' then
					if game:GetService('اللاعبون').LocalPlayer.Data.Race.Value == 'Ghoul' then
						topos(CFrame.new(28674.244140625, 14890.6767578125, 445.4310607910156))
					elseif game:GetService('اللاعبون').LocalPlayer.Data.Race.Value == 'Mink' then
						topos(CFrame.new(29012.341796875, 14890.9755859375, -380.1492614746094))
					end
				else
					topos(CFrame.new(28502.681640625, 14895.9755859375, -423.7279357910156))
				end
			else
				topos(CFrame.new(28231.17578125, 14890.9755859375, -211.64173889160156))
			end
		else
			topos(CFrame.new(29221.822265625, 14890.9755859375, -205.99114990234375))
		end
	end
})
end) -- isolated UI element 127
pcall(function()
safeUiCall(Tab_RaceV4, "AddButton", {
	Title = 'شراء مهمة القديم',
	Value = false,
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('UpgradeRace', 'Buy')
	end
})
end) -- isolated UI element 128
pcall(function()
safeUiCall(Tab_RaceV4, "AddToggle", {
	Name = 'اختبار الإنسان والغول تلقائياً',
	Description = 'تنفيذ الاختبار تلقائياً',
	Default = false,
	Callback = function(Var_239)
		_G.Kill_Aura = Var_239
		StopTween(_G.Kill_Aura)
	end
})
end) -- isolated UI element 129
pcall(function()
safeUiCall(Tab_RaceV4, "AddToggle", {
	Name = 'اختبار جميع الأعراق تلقائياً',
	Description = 'اختبار جميع الأعراق تلقائياً',
	Default = false,
	Callback = function(Var_794)
		_G.AutoQuestRace = Var_794
		StopTween(_G.AutoQuestRace)
	end
})
end) -- isolated UI element 130
pcall(function()
safeUiCall(Tab_RaceV4, "AddToggle", {
	Name = 'قتال اللاعبين أثناء اختبار V4 تلقائياً',
	Description = 'قتال اللاعبين أثناء الاختبار',
	Default = false,
	Callback = function(Var_206)
		_G.AutoKillV4 = Var_206
		StopTween(_G.AutoKillV4)
	end
})
end) -- isolated UI element 131
pcall(function()
safeUiCall(Tab_RaceV4, "AddSection", { 'Auto Skill' })
end) -- isolated UI element 132
pcall(function()
safeUiCall(Tab_RaceV4, "AddToggle", {
	Name = 'استخدام مهارة Z تلقائياً',
	Description = 'استخدام مهارة Z للقتال تلقائياً',
	Default = false,
	Callback = function(Var_93)
		_G.XaiSkillZ = Var_93
		StopTween(_G.XaiSkillZ)
	end
})
end) -- isolated UI element 133
pcall(function()
safeUiCall(Tab_RaceV4, "AddToggle", {
	Name = 'استخدام مهارة X تلقائياً',
	Description = 'استخدام مهارة X للقتال تلقائياً',
	Default = false,
	Callback = function(Var_140)
		_G.XaiSkillX = Var_140
		StopTween(_G.XaiSkillX)
	end
})
end) -- isolated UI element 134
pcall(function()
safeUiCall(Tab_RaceV4, "AddToggle", {
	Name = 'استخدام مهارة C تلقائياً',
	Description = 'استخدام مهارة C للقتال تلقائياً',
	Default = false,
	Callback = function(Var_46)
		_G.XaiSkillC = Var_46
		StopTween(_G.XaiSkillC)
	end
})
end) -- isolated UI element 135
pcall(function()
safeUiCall(Tab_RaidFruits, "AddSection", { 'فاكهة الرايد' })
end) -- isolated UI element 136
pcall(function()
safeUiCall(Tab_RaidFruits, "AddDropdown", {
	Name = 'اختيار شريحة الغارة',
	Options = {
		'Flame',
		'Ice',
		'Sand',
		'Dark',
		'Light',
		'Magma',
		'Quake',
		'Buddha',
		'Spider',
		'Phoenix',
		'Lightning',
		'Dough'
	},
	Default = 'Flame',
	Callback = function(Var_115)
		_G.SelectChip = Var_115
	end
})
end) -- isolated UI element 137
pcall(function()
safeUiCall(Tab_RaidFruits, "AddToggle", {
	Name = 'شراء شريحة الغارة تلقائياً',
	Description = 'شراء شريحة الغارة تلقائياً',
	Default = false,
	Callback = function(Var_143)
		_G.AutoBuyChip = Var_143
	end
})
end) -- isolated UI element 138
pcall(function()
safeUiCall(Tab_RaidFruits, "AddToggle", {
	Name = 'بدء الغارة تلقائياً',
	Description = 'بدء الغارة',
	Default = false,
	Callback = function(Var_145)
		_G.StartRaid = Var_145
	end
})
end) -- isolated UI element 139
pcall(function()
safeUiCall(Tab_RaidFruits, "AddToggle", {
	Name = 'الانتقال للجزيرة التالية بالغارة تلقائياً',
	Description = 'قتال الوحوش والانتقال بين الجزر',
	Default = false,
	Callback = function(Var_220)
		_G.Dungeon = Var_220
	end
})
end) -- isolated UI element 140
pcall(function()
safeUiCall(Tab_RaidFruits, "AddToggle", {
	Name = 'الحصول على فاكهة بسعر قليل تلقائياً',
	Description = 'الحصول على فاكهة بسعر قليل تلقائياً',
	Default = false,
	Callback = function(Var_214)
		_G.Autofruit = Var_214
	end
})
end) -- isolated UI element 141
pcall(function()
safeUiCall(Tab_RaidFruits, "AddSection", { 'غارة لاو في البحر الثاني' })
end) -- isolated UI element 142
pcall(function()
safeUiCall(Tab_RaidFruits, "AddButton", {
	Title = 'شراء شريحة لاو تلقائياً',
	Description = 'شراء شريحة غارة لاو تلقائياً',
	Value = false,
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer(unpack({ 'BlackbeardReward', 'Microchip', '2' }))
	end
})
end) -- isolated UI element 143
pcall(function()
safeUiCall(Tab_RaidFruits, "AddButton", {
	Title = 'بدء غارة لاو تلقائياً',
	Value = false,
	Callback = function()
		fireclickdetector(game:GetService('Workspace').Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
	end
})
end) -- isolated UI element 144
pcall(function()
safeUiCall(Tab_RaidFruits, "AddToggle", {
	Name = 'قتال زعيم غارة لاو تلقائياً',
	Description = 'قتال زعيم غارة لاو',
	Default = false,
	Callback = function(Var_166)
		_G.AutoLawRaid = Var_166
	end
})
end) -- isolated UI element 145
pcall(function()
safeUiCall(Tab_Teleport, "AddSection", { 'الانتقال إلى الجزيرة' })
end) -- isolated UI element 146
pcall(function()
safeUiCall(Tab_Teleport, "AddDropdown", {
	Name = 'اختيار الجزيرة',
	Description = 'اختار الجزيرة للانتقال إليها',
	Options = Var_19,
	Default = Var_19[1],
	Callback = function(Var_55)
		_G.SelectIsland = Var_55
	end
})
end) -- isolated UI element 147
pcall(function()
safeUiCall(Tab_Teleport, "AddToggle", {
	Name = 'الانتقال إلى الجزيرة تلقائياً',
	Description = 'الانتقال إلى الجزيرة المحددة تلقائياً',
	Default = false,
	Callback = function(Var_111)
		_G.TeleportIsland = Var_111
		StopTween(_G.TeleportIsland)
	end
})
end) -- isolated UI element 148
pcall(function()
safeUiCall(Tab_Teleport, "AddSection", { 'الانتقال بين البحار' })
end) -- isolated UI element 149
pcall(function()
safeUiCall(Tab_Teleport, "AddButton", {
	Name = 'البحر الأول',
	Description = 'البحر الأول',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('TravelMain')
	end
})
end) -- isolated UI element 150
pcall(function()
safeUiCall(Tab_Teleport, "AddButton", {
	Name = 'البحر الثاني',
	Description = 'البحر الثاني',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('TravelDressrosa')
	end
})
end) -- isolated UI element 151
pcall(function()
safeUiCall(Tab_Teleport, "AddButton", {
	Name = 'البحر الثالث',
	Description = 'البحر الثالث',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('TravelZou')
	end
})
end) -- isolated UI element 152
pcall(function()
safeUiCall(Tab_PvP_Player, "AddSection", { 'الانتقال إلى لاعب' })
end) -- isolated UI element 153
pcall(function()
safeUiCall(Tab_PvP_Player, "AddButton", {
	Title = 'أخذ مهمة صائدي النخبة',
	Description = 'استلام مهمة اللاعب',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('PlayerHunter')
	end
})
end) -- isolated UI element 154
pcall(function()
safeUiCall(Tab_PvP_Player, "AddToggle", {
	Title = 'قتال اللاعب صاحب المهمة تلقائياً',
	Description = 'الانتقال إلى اللاعب صاحب المهمة',
	Value = false,
	Callback = function(Var_127)
		_G.AutoPlayerHunter = Var_127
		StopTween(_G.AutoPlayerHunter)
	end
})
end) -- isolated UI element 155
pcall(function()
safeUiCall(Tab_PvP_Player, "AddToggle", {
	Name = 'الوضع الآمن تلقائياً',
	Description = 'الانتقال إلى مكان آمن في الأعلى تلقائياً',
	Default = false,
	Callback = function(Var_168)
		_G.SafeMode = Var_168
		StopTween(_G.SafeMode)
	end
})
end) -- isolated UI element 156
pcall(function()
safeUiCall(Tab_PvP_Player, "AddSection", { 'التعزيزات' })
end) -- isolated UI element 157
pcall(function()
safeUiCall(Tab_PvP_Player, "AddSlider", {
	Title = 'سرعة الركض',
	Min = 26,
	Max = 300,
	Default = getgenv().WalkSpeedValue,
	Callback = function(Var_78)
		getgenv().WalkSpeedValue = Var_78
		local humanoid = localPlayer3.Character
		if humanoid then
			humanoid = localPlayer3.Character:FindFirstChild('Humanoid')
		end
		if humanoid then
			humanoid.WalkSpeed = Var_78
		end
	end
})
end) -- isolated UI element 158
pcall(function()
safeUiCall(Tab_PvP_Player, "AddSlider", {
	Title = 'قوة القفز',
	Min = 50,
	Max = 500,
	Default = getgenv().JumpValue,
	Callback = function(Var_88)
		getgenv().JumpValue = Var_88
		local humanoid = localPlayer3.Character
		if humanoid then
			humanoid = localPlayer3.Character:FindFirstChild('Humanoid')
		end
		if humanoid then
			humanoid.JumpPower = Var_88
		end
	end
})
end) -- isolated UI element 159
pcall(function()
safeUiCall(Tab_PvP_Player, "AddToggle", {
	Name = 'إزالة الحمم',
	Description = 'إزالة الحمم لتجنب السقوط فيها',
	Default = false,
	Callback = function(Var_138)
		_G.RemoveLava = Var_138
	end
})
end) -- isolated UI element 160
pcall(function()
safeUiCall(Tab_PvP_Player, "AddSection", { 'كشف المواقع' })
end) -- isolated UI element 161
pcall(function()
safeUiCall(Tab_PvP_Player, "AddToggle", {
	Title = 'كشف اللاعبين',
	Value = false,
	Callback = function(Var_122)
		ESPPlayer = Var_122
		if ESPPlayer then
			task.spawn(function()
				while ESPPlayer do
					UpdatePlayerChams()
					task.wait(1)
				end
			end)
		else
			UpdatePlayerChams()
		end
	end
})
end) -- isolated UI element 162
pcall(function()
safeUiCall(Tab_PvP_Player, "AddToggle", {
	Title = 'كشف الصناديق',
	Value = false,
	Callback = function(Var_183)
		_G.ChestESP = Var_183
		if _G.ChestESP then
			task.spawn(function()
				while _G.ChestESP do
					UpdateChestESP()
					task.wait(1)
				end
			end)
		else
			UpdateChestESP()
		end
	end
})
end) -- isolated UI element 163
pcall(function()
safeUiCall(Tab_PvP_Player, "AddToggle", {
	Title = 'كشف الفواكه',
	Value = false,
	Callback = function(Var_114)
		DevilFruitESP = Var_114
		if DevilFruitESP then
			task.spawn(function()
				while DevilFruitESP do
					UpdateDevilChams()
					task.wait(1)
				end
			end)
		else
			UpdateDevilChams()
		end
	end
})
end) -- isolated UI element 164
pcall(function()
safeUiCall(Tab_PvP_Player, "AddToggle", {
	Title = 'كشف التوت',
	Value = false,
	Callback = function(Var_162)
		Berry = Var_162
		if Berry then
			UpdateBerriesESP()
		else
			local collectionIterator, collectionIterator, collectionIterator = pairs(game:GetService('CollectionService'):GetTagged('BerryBush'))
			while true do
				local Var_221
				collectionIterator, Var_221 = collectionIterator(collectionIterator, collectionIterator)
				if collectionIterator == nil then
					break
				end
				if Var_221.Parent:FindFirstChild('BerryESP') then
					Var_221.Parent.BerryESP:Destroy()
				end
			end
		end
	end
})
end) -- isolated UI element 165
pcall(function()
safeUiCall(Tab_Shop, "AddSection", { 'شراء أساليب القتال V1' })
end) -- isolated UI element 166
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء بلاك ليغ بـ 150,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyBlackLeg')
	end
})
end) -- isolated UI element 167
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء إلكترو بـ 550,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyElectro')
	end
})
end) -- isolated UI element 168
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء ووتر كونغ فو بـ 750,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyFishmanKarate')
	end
})
end) -- isolated UI element 169
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء مخلب التنين بـ 1,500 شظية',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BlackbeardReward', 'DragonClaw', '1')
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BlackbeardReward', 'DragonClaw', '2')
	end
})
end) -- isolated UI element 170
pcall(function()
safeUiCall(Tab_Shop, "AddSection", { 'شراء أساليب القتال V2' })
end) -- isolated UI element 171
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء سوبرهيومن بـ 3,000,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuySuperhuman')
	end
})
end) -- isolated UI element 172
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء ديث ستيب بـ 5,000,000 و5,000 شظية',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyDeathStep')
	end
})
end) -- isolated UI element 173
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء كاراتيه رجل القرش بـ 2,500,000 و5,000 شظية',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuySharkmanKarate', true)
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuySharkmanKarate')
	end
})
end) -- isolated UI element 174
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء المخلب الكهربائي بـ 3,000,000 و5,000 شظية',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyElectricClaw')
	end
})
end) -- isolated UI element 175
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء مخلب التنين بـ 3,000,000 و5,000 شظية',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyDragonTalon')
	end
})
end) -- isolated UI element 176
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء غودهيومن بـ 5,000,000 و5,000 شظية',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyGodhuman')
	end
})
end) -- isolated UI element 177
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء فن سانغوين بـ 5,000,000 و5,000 شظية',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuySanguineArt', true)
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuySanguineArt')
	end
})
end) -- isolated UI element 178
pcall(function()
safeUiCall(Tab_Shop, "AddSection", { 'تصنيع معدات أحداث البحر' })
end) -- isolated UI element 179
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'تصنيع قلب التنين',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('CraftItem', 'Craft', 'Dragonheart')
	end
})
end) -- isolated UI element 180
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'تصنيع عاصفة التنين',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('CraftItem', 'Craft', 'Dragonstorm')
	end
})
end) -- isolated UI element 181
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'تصنيع غطاء الديناصور',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('CraftItem', 'Craft', 'DinoHood')
	end
})
end) -- isolated UI element 182
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'تصنيع سن القرش',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('CraftItem', 'Craft', 'SharkTooth')
	end
})
end) -- isolated UI element 183
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'تصنيع فك الرعب',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('CraftItem', 'Craft', 'TerrorJaw')
	end
})
end) -- isolated UI element 184
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'تصنيع مرساة القرش',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('CraftItem', 'Craft', 'SharkAnchor')
	end
})
end) -- isolated UI element 185
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'تصنيع تاج ليفياثان',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('CraftItem', 'Craft', 'LeviathanCrown')
	end
})
end) -- isolated UI element 186
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'تصنيع درع ليفياثان',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('CraftItem', 'Craft', 'LeviathanShield')
	end
})
end) -- isolated UI element 187
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'تصنيع قارب ليفياثان',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('CraftItem', 'Craft', 'LeviathanBoat')
	end
})
end) -- isolated UI element 188
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'تصنيع لفافة أسطورية',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('CraftItem', 'Craft', 'LegendaryScroll')
	end
})
end) -- isolated UI element 189
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'تصنيع لفافة خرافية',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('CraftItem', 'Craft', 'MythicalScroll')
	end
})
end) -- isolated UI element 190
pcall(function()
safeUiCall(Tab_Shop, "AddSection", { 'شراء الهاكي والسورو' })
end) -- isolated UI element 191
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء جيبو بـ 10,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyHaki', 'Geppo')
	end
})
end) -- isolated UI element 192
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء هاكي بوسو بـ 25,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyHaki', 'Buso')
	end
})
end) -- isolated UI element 193
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء سورو بـ 25,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyHaki', 'Soru')
	end
})
end) -- isolated UI element 194
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء هاكي الملاحظة بـ 750,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('KenTalk', 'Buy')
	end
})
end) -- isolated UI element 195
pcall(function()
safeUiCall(Tab_Shop, "AddSection", { 'شراء السيوف والأسلحة' })
end) -- isolated UI element 196
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء سيف كاتلاس بـ 1,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyItem', 'Cutlass')
	end
})
end) -- isolated UI element 197
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء كاتانا بـ 1,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyItem', 'Katana')
	end
})
end) -- isolated UI element 198
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء هراوة حديدية بـ 25,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyItem', 'Iron Mace')
	end
})
end) -- isolated UI element 199
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء سيفين كاتانا بـ 12,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyItem', 'Duel Katana')
	end
})
end) -- isolated UI element 200
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء ثلاثية كاتانا بـ 60,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyItem', 'Triple Katana')
	end
})
end) -- isolated UI element 201
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء أنبوب بـ 100,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyItem', 'Pipe')
	end
})
end) -- isolated UI element 202
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء نصل مزدوج الرأس بـ 400,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyItem', 'Dual-Headed Blade')
	end
})
end) -- isolated UI element 203
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء بيسينتو بـ 1,200,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyItem', 'Bisento')
	end
})
end) -- isolated UI element 204
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء عصا الروح بـ 750,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyItem', 'Soul Cane')
	end
})
end) -- isolated UI element 205
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء بول V2 بـ 5,000 شظية',
	Callback = function()
		game.ReplicatedStorage.Remotes.CommF_:InvokeServer('ThunderGodTalk')
	end
})
end) -- isolated UI element 206
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء مقلاع بـ 5,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyItem', 'Slingshot')
	end
})
end) -- isolated UI element 207
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء بندقية موسكيت بـ 8,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyItem', 'Musket')
	end
})
end) -- isolated UI element 208
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء فلينتلوك بـ 10,500',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyItem', 'Flintlock')
	end
})
end) -- isolated UI element 209
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'مقلاع مطوّر بـ 30,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyItem', 'Refined Flintlock')
	end
})
end) -- isolated UI element 210
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء فلينتلوك مطوّر بـ 65,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer(unpack({ 'BuyItem', 'Refined Flintlock' }))
	end
})
end) -- isolated UI element 211
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء مدفع بـ 100,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BuyItem', 'Cannon')
	end
})
end) -- isolated UI element 212
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء كابوتشا بـ 1,500 شظية',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BlackbeardReward', 'Slingshot', '1')
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BlackbeardReward', 'Slingshot', '2')
	end
})
end) -- isolated UI element 213
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء بندقية غريبة بـ 250 إكتوبلازم',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('Ectoplasm', 'Buy', 1)
	end
})
end) -- isolated UI element 214
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء عباءة سوداء بـ 50,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer(unpack({ 'BuyItem', 'Black Cape' }))
	end
})
end) -- isolated UI element 215
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'قبعة المبارز بـ 150,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer(unpack({ 'BuyItem', 'Swordsman Hat' }))
	end
})
end) -- isolated UI element 216
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'شراء خاتم توموي بـ 500,000',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer(unpack({ 'BuyItem', 'Tomoe Ring' }))
	end
})
end) -- isolated UI element 217
pcall(function()
safeUiCall(Tab_Shop, "AddSection", { 'إعادة توزيع النقاط وتغيير العِرق' })
end) -- isolated UI element 218
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'تغيير العِرق إلى غول',
	Description = '',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer(unpack({ 'Ectoplasm', 'Change', 4 }))
	end
})
end) -- isolated UI element 219
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'تغيير العِرق إلى سايبورغ',
	Description = '',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer(unpack({ 'CyborgTrainer', 'Buy' }))
	end
})
end) -- isolated UI element 220
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'إعادة توزيع النقاط بـ 2,500 شظية',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BlackbeardReward', 'Refund', '1')
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BlackbeardReward', 'Refund', '2')
	end
})
end) -- isolated UI element 221
pcall(function()
safeUiCall(Tab_Shop, "AddButton", {
	Title = 'تغيير العِرق عشوائياً بـ 3,000 شظية',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BlackbeardReward', 'Reroll', '1')
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('BlackbeardReward', 'Reroll', '2')
	end
})
end) -- isolated UI element 222
pcall(function()
safeUiCall(Tab_Settings, "AddSection", { 'إعدادات المزرعة' })
end) -- isolated UI element 223
pcall(function()
safeUiCall(Tab_Settings, "AddParagraph", {
	Title = 'تفعيل الهجوم السريع للفاكهة',
	Content = 'On: \226\156\133'
})
end) -- isolated UI element 224
pcall(function()
safeUiCall(Tab_Settings, "AddToggle", {
	Name = 'جمع الوحوش',
	Description = 'جمع الوحوش تلقائياً',
	Default = true,
	Callback = function(Var_25)
		_G.BringMonster = Var_25
		StopTween(_G.BringMonster)
	end
})
end) -- isolated UI element 225
pcall(function()
safeUiCall(Tab_Settings, "AddToggle", {
	Title = 'تعيين نقطة العودة',
	Description = 'حفظ نقطة إعادة الظهور',
	Value = false,
	Callback = function(Var_77)
		_G.CheckPoint = Var_77
	end
})
end) -- isolated UI element 226
pcall(function()
safeUiCall(Tab_Settings, "AddToggle", {
	Title = 'سورو بلا حدود',
	Value = false,
	Callback = function(Var_175)
		_G.AutoHaki = Var_175
	end
})
end) -- isolated UI element 227
pcall(function()
safeUiCall(Tab_Settings, "AddToggle", {
	Title = 'تفعيل العِرق V3 تلقائياً',
	Description = 'تفعيل العِرق V3 تلقائياً',
	Value = false,
	Callback = function(Var_135)
		_G.AutoRaceV3 = Var_135
	end
})
end) -- isolated UI element 228
pcall(function()
safeUiCall(Tab_Settings, "AddToggle", {
	Title = 'تفعيل العِرق V4 تلقائياً',
	Description = 'تفعيل العِرق V4 تلقائياً',
	Value = false,
	Callback = function(Var_67)
		_G.AutoRaceV4 = Var_67
	end
})
end) -- isolated UI element 229
pcall(function()
safeUiCall(Tab_Settings, "AddToggle", {
	Title = 'سورو بلا حدود',
	Value = false,
	Callback = function(Var_184)
		InfiniteSoru = Var_184
	end
})
end) -- isolated UI element 230
pcall(function()
safeUiCall(Tab_Settings, "AddToggle", {
	Title = 'تفادي بدون وقت انتظار',
	Value = false,
	Callback = function(Var_103)
		DodgewithoutCool = Var_103
	end
})
end) -- isolated UI element 231
pcall(function()
safeUiCall(Tab_Settings, "AddToggle", {
	Title = 'جيبو بلا حدود',
	Value = false,
	Callback = function(Var_142)
		InfiniteGeppo = Var_142
	end
})
end) -- isolated UI element 232
pcall(function()
safeUiCall(Tab_Settings, "AddToggle", {
	Title = 'المشي على الماء',
	Value = true,
	Callback = function(Var_101)
		_G.WalkWater = Var_101
	end
})
end) -- isolated UI element 233
pcall(function()
safeUiCall(Tab_Settings, "AddSection", { 'Auto Increase Skill Points' })
end) -- isolated UI element 234
pcall(function()
safeUiCall(Tab_Settings, "AddToggle", {
	Title = 'Melee',
	Description = 'زيادة نقاط القتال اليدوي تلقائياً',
	Value = false,
	Callback = function(Var_231)
		Var_81 = Var_231
	end
})
end) -- isolated UI element 235
pcall(function()
safeUiCall(Tab_Settings, "AddToggle", {
	Title = 'الدفاع',
	Description = 'زيادة نقاط الدفاع تلقائياً',
	Value = false,
	Callback = function(Var_36)
		Var_91 = Var_36
	end
})
end) -- isolated UI element 236
pcall(function()
safeUiCall(Tab_Settings, "AddToggle", {
	Title = 'Sword',
	Description = 'زيادة نقاط السيف تلقائياً',
	Value = false,
	Callback = function(Var_32)
		Var_24 = Var_32
	end
})
end) -- isolated UI element 237
pcall(function()
safeUiCall(Tab_Settings, "AddToggle", {
	Title = 'Gun',
	Description = 'زيادة نقاط السلاح الناري تلقائياً',
	Value = false,
	Callback = function(Var_54)
		Var_28 = Var_54
	end
})
end) -- isolated UI element 238
pcall(function()
safeUiCall(Tab_Settings, "AddToggle", {
	Title = 'الفواكه',
	Description = 'زيادة نقاط الفاكهة تلقائياً',
	Value = false,
	Callback = function(Var_225)
		Var_180 = Var_225
	end
})
end) -- isolated UI element 239
pcall(function()
safeUiCall(Tab_Settings, "AddSection", { 'البحار 1 و2 و3' })
end) -- isolated UI element 240
pcall(function()
safeUiCall(Tab_Settings, "AddButton", {
	Title = 'دخول البحر الأول',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('TravelMain')
	end
})
end) -- isolated UI element 241
pcall(function()
safeUiCall(Tab_Settings, "AddButton", {
	Title = 'دخول البحر الثاني',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('TravelDressrosa')
	end
})
end) -- isolated UI element 242
pcall(function()
safeUiCall(Tab_Settings, "AddButton", {
	Title = 'دخول البحر الثالث',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('TravelZou')
	end
})
end) -- isolated UI element 243
pcall(function()
safeUiCall(Tab_Settings, "AddSection", { 'أخرى' })
end) -- isolated UI element 244
pcall(function()
safeUiCall(Tab_Settings, "AddButton", {
	Title = 'الانضمام إلى القراصنة',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('SetTeam', 'Pirates')
	end
})
end) -- isolated UI element 245
pcall(function()
safeUiCall(Tab_Settings, "AddButton", {
	Title = 'الانضمام إلى البحرية',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('SetTeam', 'Marines')
	end
})
end) -- isolated UI element 246
pcall(function()
safeUiCall(Tab_Settings, "AddButton", {
	Title = 'فتح قائمة الألقاب',
	Callback = function()
		game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer(unpack({ 'getTitles' }))
		game.Players.localPlayer.PlayerGui.Main.Titles.Visible = true
	end
})
end) -- isolated UI element 247
pcall(function()
safeUiCall(Tab_Settings, "AddButton", {
	Title = 'تحسين معدل الإطارات',
	Description = 'تحسين معدل الإطارات',
	Callback = function()
		local game = game
		local workspace3 = game.Workspace
		local lighting = game.Lighting
		local terrain = workspace3.Terrain
		settings().Rendering.QualityLevel = 'Level01'
		local Var_197, Var_53, Var_193 = pairs(game:GetDescendants())
		local Var_137 = true
		while true do
			local Var_16
			Var_193, Var_16 = Var_197(Var_53, Var_193)
			if Var_193 == nil then
				break
			end
			if Var_16:IsA('Part') or (Var_16:IsA('Union') or (Var_16:IsA('CornerWedgePart') or Var_16:IsA('TrussPart'))) then
				Var_16.Material = 'Plastic'
				Var_16.Reflectance = 0
			elseif Var_16:IsA('Decal') or Var_16:IsA('Texture') and Var_137 then
				Var_16.Transparency = 1
			elseif Var_16:IsA('ParticleEmitter') or Var_16:IsA('Trail') then
				Var_16.Lifetime = NumberRange.new(0)
			elseif Var_16:IsA('Explosion') then
				Var_16.BlastPressure = 1
				Var_16.BlastRadius = 1
			elseif Var_16:IsA('Fire') or (Var_16:IsA('SpotLight') or Var_16:IsA('Smoke')) then
				Var_16.Enabled = false
			end
		end
	end
})
end) -- isolated UI element 248
pcall(function()
safeUiCall(Tab_Settings, "AddSection", { 'إدخال الأكواد تلقائياً' })
end) -- isolated UI element 249
pcall(function()
safeUiCall(Tab_Settings, "AddButton", {
	Title = 'الأكواد',
	Description = 'إدخال جميع الأكواد تلقائياً',
	Callback = function()
		local Var_172, Var_50, Var_84 = ipairs(Var_56)
		while true do
			local Var_213
			Var_84, Var_213 = Var_172(Var_50, Var_84)
			if Var_84 == nil then
				break
			end
			local Var_157 = { Var_213 }
			pcall(function()
				game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Redeem'):InvokeServer(unpack(Var_157))
			end)
			task.wait(0.1)
		end
	end
})
end) -- isolated UI element 250
pcall(function()
safeUiCall(Tab_Settings, "AddSection", { 'تغيير السيرفر' })
end) -- isolated UI element 251
pcall(function()
safeUiCall(Tab_Settings, "AddButton", {
	Title = 'إعادة دخول السيرفر',
	Callback = function()
		game:GetService('TeleportService'):Teleport(game.PlaceId, game:GetService('اللاعبون').LocalPlayer)
	end
})
end) -- isolated UI element 252
pcall(function()
safeUiCall(Tab_Settings, "AddButton", {
	Title = 'الانتقال إلى سيرفر آخر',
	Callback = function()
		Hop()
	end
})
end) -- isolated UI element 253
