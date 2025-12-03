-- AccessControlModule.lua | v1.0 | Flare Technologies

local AccessControl = {}

AccessControl.RolesAllowed = {
	["VVF"] = true,
	["Militare"] = true,
	["Sanitario"] = true,
	["Polizia"] = true,
}

function AccessControl.CanAccess(role: string): boolean
	return AccessControl.RolesAllowed[role] == true
end

return AccessControl
