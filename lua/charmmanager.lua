if CharmManager and CharmManager.update then
	local orig_update = CharmManager.update
	function CharmManager:update(t, dt)
		if not managers or not managers.game_play_central then
			return
		end
		if Utils and Utils.IsInHeist and not Utils:IsInHeist() then
			return
		end
		return orig_update(self, t, dt)
	end
	log("[CharmCrashFix] Hooked CharmManager:update (menu/lobby/post-heist guarded)")
end
