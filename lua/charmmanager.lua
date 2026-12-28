local function in_active_heist()
	return Utils and Utils.IsInHeist and Utils:IsInHeist() and true or false
end

if CharmManager then
	if CharmManager.add_weapon then
		local orig_add_weapon = CharmManager.add_weapon
		function CharmManager:add_weapon(...)
			if not in_active_heist() then
				return
			end
			orig_add_weapon(self, ...)
		end
	end

	if CharmManager.update then
		local orig_update = CharmManager.update
		function CharmManager:update(t, dt)
			if not in_active_heist() then
				return
			end
			orig_update(self, t, dt)
		end
	end

	if CharmManager.init then
		Hooks:PostHook(CharmManager, "init", "CharmCrashFix_InitGuard", function(self)
			local inst_update = rawget(self, "update")
			if type(inst_update) == "function" then
				self.update = function(s, t, dt)
					if not in_active_heist() then
						return
					end
					inst_update(s, t, dt)
				end
			end
		end)
	end

	log("[CharmCrashFix] v1.2 hooked CharmManager (add_weapon + update + init)")
end
