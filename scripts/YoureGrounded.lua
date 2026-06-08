-- YoureGrounded - FS25 mod to snap husbandry animals to the ground on sloped terrain
--
-- Fixes husbandry animals that float above sloped terrain. FS25 positions each
-- pen animal by raycasting DOWN from the navmesh onto the ANIMAL_POSITIONING
-- floor, but only within the pen's `placementRaycastDistance`.
-- When a pen's flat navmesh sits more than that above the terrain at a slope's
-- low end, the raycast finds no floor and the animal stays stuck at navmesh
-- height - "flying".

YoureGrounded = {}

YoureGrounded.LOG_PREFIX = "[YG]"

-- Minimum placement raycast distance forced on every husbandry at load. Must
-- exceed the largest navmesh-to-terrain drop you expect under a pen. 0 disables.
YoureGrounded.loadRaycastDistance = 100

YoureGrounded._bumped = 0

function YoureGrounded.log(fmt, ...)
    print(string.format("%s " .. fmt, YoureGrounded.LOG_PREFIX, ...))
end

--- Appended to PlaceableHusbandryAnimals:onLoad. We raise distance before the
--- finalize-placement create consumes it.
function YoureGrounded.onLoadBump(placeable, ...)
    local spec = placeable ~= nil and placeable.spec_husbandryAnimals or nil
    if spec == nil or YoureGrounded.loadRaycastDistance <= 0 then
        return
    end
    local old = spec.placementRaycastDistance or 10
    if old < YoureGrounded.loadRaycastDistance then
        spec.placementRaycastDistance = YoureGrounded.loadRaycastDistance
        YoureGrounded._bumped = YoureGrounded._bumped + 1
        local name = (placeable.getName ~= nil) and placeable:getName() or "?"
        YoureGrounded.log("onLoad pen=%s placementRaycastDistance %s -> %.1f (pen #%d)",
            name, tostring(old), spec.placementRaycastDistance, YoureGrounded._bumped)
    end
end

-- Install at file scope: PlaceableHusbandryAnimals is a base-game global present
-- at mod-source time, and raiseEvent late-binds the onLoad listener.
if PlaceableHusbandryAnimals ~= nil then
    PlaceableHusbandryAnimals.onLoad = Utils.appendedFunction(PlaceableHusbandryAnimals.onLoad, YoureGrounded.onLoadBump)
    YoureGrounded.log("hooked PlaceableHusbandryAnimals.onLoad (placementRaycastDistance >= %d)",
        YoureGrounded.loadRaycastDistance)
else
    Logging.error("[YG] PlaceableHusbandryAnimals is nil at load - hook NOT installed")
end
