if CharmManager and CharmManager.update then
	local orig_update = CharmManager.update
	function CharmManager:update(t, dt)
		if not Global or not Global.load_level then
			return
		end
		return orig_update(self, t, dt)
	end
end
