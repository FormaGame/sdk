-- Pure Lua 5.4 mathematical and spatial utility library for Forma SDK (1.0.0)
-- Coordinate convention: Right-handed Z-up, metres, degrees (pitch/yaw/roll), finite IEEE-754 doubles.
-- Zero native FFI overhead for pure mathematical operations; use Forma.Math / Forma.Screen for native world/camera transforms.

local FormaMath = {}

local abs, acos, asin, atan, cos, floor, max, min, pi, sin, sqrt =
    math.abs, math.acos, math.asin, math.atan, math.cos, math.floor, math.max, math.min, math.pi, math.sin, math.sqrt
local DEG2RAD = pi / 180.0
local RAD2DEG = 180.0 / pi
local EPSILON = 1e-6

local function clamp(x, lo, hi)
    if x < lo then return lo end
    if x > hi then return hi end
    return x
end

FormaMath.EPSILON = EPSILON
FormaMath.DEG2RAD = DEG2RAD
FormaMath.RAD2DEG = RAD2DEG
FormaMath.Clamp = clamp

local function alpha(t)
    assert(type(t)=="number" and t>=0 and t<=1, "invalid_arguments")
    return t
end

function FormaMath.Lerp(a, b, t, easing)
    return a + (b - a) * assert(FormaMath.Easing[easing or "linear"], "invalid_arguments")(alpha(t))
end

-- Easing functions (t in [0, 1])
FormaMath.Easing = {
    linear = function(t) return clamp(t, 0, 1) end,
    easeInQuad = function(t) t = clamp(t, 0, 1); return t * t end,
    easeOutQuad = function(t) t = clamp(t, 0, 1); return 1 - (1 - t) * (1 - t) end,
    easeInOutQuad = function(t)
        t = clamp(t, 0, 1)
        if t < 0.5 then return 2 * t * t end
        return 1 - ((-2 * t + 2) ^ 2) / 2
    end,
    easeInCubic = function(t) t = clamp(t, 0, 1); return t * t * t end,
    easeOutCubic = function(t) t = clamp(t, 0, 1); return 1 - (1 - t) ^ 3 end,
    easeInOutCubic = function(t)
        t = clamp(t, 0, 1)
        if t < 0.5 then return 4 * t * t * t end
        return 1 - ((-2 * t + 2) ^ 3) / 2
    end,
    easeInSine = function(t) t = clamp(t, 0, 1); return 1 - cos((t * pi) / 2) end,
    easeOutSine = function(t) t = clamp(t, 0, 1); return sin((t * pi) / 2) end,
    easeInOutSine = function(t) t = clamp(t, 0, 1); return -(cos(pi * t) - 1) / 2 end,
    smoothstep = function(t) t = clamp(t, 0, 1); return t * t * (3 - 2 * t) end,
    smootherstep = function(t) t = clamp(t, 0, 1); return t * t * t * (t * (t * 6 - 15) + 10) end,
}

-- Vector2
FormaMath.Vec2 = {}
function FormaMath.Vec2.New(x, y) return { x = x or 0, y = y or 0 } end
function FormaMath.Vec2.Add(a, b) return { x = a.x + b.x, y = a.y + b.y } end
function FormaMath.Vec2.Sub(a, b) return { x = a.x - b.x, y = a.y - b.y } end
function FormaMath.Vec2.Mul(a, s) return { x = a.x * s, y = a.y * s } end
function FormaMath.Vec2.Div(a, s)
    assert(s ~= 0, "division by zero")
    return { x = a.x / s, y = a.y / s }
end
function FormaMath.Vec2.Dot(a, b) return a.x * b.x + a.y * b.y end
function FormaMath.Vec2.LengthSq(a) return a.x * a.x + a.y * a.y end
function FormaMath.Vec2.Length(a) return sqrt(a.x * a.x + a.y * a.y) end
function FormaMath.Vec2.Normalize(a)
    local len = sqrt(a.x * a.x + a.y * a.y)
    if len <= EPSILON then return { x = 0, y = 0 } end
    return { x = a.x / len, y = a.y / len }
end
function FormaMath.Vec2.DistanceSq(a, b)
    local dx, dy = a.x - b.x, a.y - b.y
    return dx * dx + dy * dy
end
function FormaMath.Vec2.Distance(a, b) return sqrt(FormaMath.Vec2.DistanceSq(a, b)) end
function FormaMath.Vec2.Lerp(a, b, t)
    t = alpha(t)
    return { x = a.x + (b.x - a.x) * t, y = a.y + (b.y - a.y) * t }
end

-- Vector3
FormaMath.Vec3 = {}
function FormaMath.Vec3.New(x, y, z) return { x = x or 0, y = y or 0, z = z or 0 } end
function FormaMath.Vec3.Add(a, b) return { x = a.x + b.x, y = a.y + b.y, z = a.z + b.z } end
function FormaMath.Vec3.Sub(a, b) return { x = a.x - b.x, y = a.y - b.y, z = a.z - b.z } end
function FormaMath.Vec3.Mul(a, s) return { x = a.x * s, y = a.y * s, z = a.z * s } end
function FormaMath.Vec3.Div(a, s)
    assert(s ~= 0, "division by zero")
    return { x = a.x / s, y = a.y / s, z = a.z / s }
end
function FormaMath.Vec3.Dot(a, b) return a.x * b.x + a.y * b.y + a.z * b.z end
function FormaMath.Vec3.Cross(a, b)
    return {
        x = a.y * b.z - a.z * b.y,
        y = a.z * b.x - a.x * b.z,
        z = a.x * b.y - a.y * b.x,
    }
end
function FormaMath.Vec3.LengthSq(a) return a.x * a.x + a.y * a.y + a.z * a.z end
function FormaMath.Vec3.Length(a) return sqrt(a.x * a.x + a.y * a.y + a.z * a.z) end
function FormaMath.Vec3.Normalize(a)
    local len = sqrt(a.x * a.x + a.y * a.y + a.z * a.z)
    if len <= EPSILON then return { x = 0, y = 0, z = 0 } end
    return { x = a.x / len, y = a.y / len, z = a.z / len }
end
function FormaMath.Vec3.DistanceSq(a, b)
    local dx, dy, dz = a.x - b.x, a.y - b.y, a.z - b.z
    return dx * dx + dy * dy + dz * dz
end
function FormaMath.Vec3.Distance(a, b) return sqrt(FormaMath.Vec3.DistanceSq(a, b)) end
function FormaMath.Vec3.Project(a, onto)
    local denom = FormaMath.Vec3.LengthSq(onto)
    if denom <= EPSILON then return { x = 0, y = 0, z = 0 } end
    return FormaMath.Vec3.Mul(onto, FormaMath.Vec3.Dot(a, onto) / denom)
end
function FormaMath.Vec3.Reflect(v, normal)
    local n = FormaMath.Vec3.Normalize(normal)
    local k = 2.0 * FormaMath.Vec3.Dot(v, n)
    return { x = v.x - k * n.x, y = v.y - k * n.y, z = v.z - k * n.z }
end
function FormaMath.Vec3.Lerp(a, b, t)
    t = alpha(t)
    return {
        x = a.x + (b.x - a.x) * t,
        y = a.y + (b.y - a.y) * t,
        z = a.z + (b.z - a.z) * t,
    }
end

-- Vector4
FormaMath.Vec4 = {}
function FormaMath.Vec4.New(x, y, z, w) return { x = x or 0, y = y or 0, z = z or 0, w = w or 0 } end
function FormaMath.Vec4.Add(a, b) return { x = a.x + b.x, y = a.y + b.y, z = a.z + b.z, w = a.w + b.w } end
function FormaMath.Vec4.Sub(a, b) return { x = a.x - b.x, y = a.y - b.y, z = a.z - b.z, w = a.w - b.w } end
function FormaMath.Vec4.Dot(a, b) return a.x * b.x + a.y * b.y + a.z * b.z + a.w * b.w end
function FormaMath.Vec4.Normalize(a)
    local len = sqrt(a.x * a.x + a.y * a.y + a.z * a.z + a.w * a.w)
    if len <= EPSILON then return { x = 0, y = 0, z = 0, w = 0 } end
    return { x = a.x / len, y = a.y / len, z = a.z / len, w = a.w / len }
end

-- Quaternion (x, y, z, w)
FormaMath.Quat = {}
function FormaMath.Quat.Identity() return { x = 0, y = 0, z = 0, w = 1 } end
function FormaMath.Quat.Normalize(q)
    local len = sqrt(q.x * q.x + q.y * q.y + q.z * q.z + q.w * q.w)
    if len <= EPSILON then return { x = 0, y = 0, z = 0, w = 1 } end
    return { x = q.x / len, y = q.y / len, z = q.z / len, w = q.w / len }
end
function FormaMath.Quat.FromRotator(r)
    local hp = (r.pitch or 0) * DEG2RAD * 0.5
    local hy = (r.yaw or 0) * DEG2RAD * 0.5
    local hr = (r.roll or 0) * DEG2RAD * 0.5
    local sp, cp = sin(hp), cos(hp)
    local sy, cy = sin(hy), cos(hy)
    local sr, cr = sin(hr), cos(hr)
    return FormaMath.Quat.Normalize({
        x = cr * sp * sy - sr * cp * cy,
        y = -cr * sp * cy - sr * cp * sy,
        z = cr * cp * sy - sr * sp * cy,
        w = cr * cp * cy + sr * sp * sy,
    })
end
function FormaMath.Quat.ToRotator(q)
    q = FormaMath.Quat.Normalize(q)
    local sinp = clamp(2.0 * (q.w * q.y - q.z * q.x), -1.0, 1.0)
    local pitch = -asin(sinp) * RAD2DEG
    local yaw = atan(2.0 * (q.w * q.z + q.x * q.y), 1.0 - 2.0 * (q.y * q.y + q.z * q.z)) * RAD2DEG
    local roll = -atan(2.0 * (q.w * q.x + q.y * q.z), 1.0 - 2.0 * (q.x * q.x + q.y * q.y)) * RAD2DEG
    if abs(sinp) >= 1 - 1e-14 then
        yaw, roll = 2 * atan(q.z, q.w) * RAD2DEG, 0
    end
    return { pitch = pitch, yaw = yaw, roll = roll }
end
function FormaMath.Quat.Mul(a, b)
    return {
        x = a.w * b.x + a.x * b.w + a.y * b.z - a.z * b.y,
        y = a.w * b.y - a.x * b.z + a.y * b.w + a.z * b.x,
        z = a.w * b.z + a.x * b.y - a.y * b.x + a.z * b.w,
        w = a.w * b.w - a.x * b.x - a.y * b.y - a.z * b.z,
    }
end
function FormaMath.Quat.Conjugate(q) return { x = -q.x, y = -q.y, z = -q.z, w = q.w } end
function FormaMath.Quat.RotateVector(q, v)
    local qv = { x = v.x, y = v.y, z = v.z, w = 0 }
    local r = FormaMath.Quat.Mul(FormaMath.Quat.Mul(q, qv), FormaMath.Quat.Conjugate(q))
    return { x = r.x, y = r.y, z = r.z }
end
function FormaMath.Quat.Slerp(a, b, t)
    t = alpha(t)
    a = FormaMath.Quat.Normalize(a)
    b = FormaMath.Quat.Normalize(b)
    local dot = a.x * b.x + a.y * b.y + a.z * b.z + a.w * b.w
    if dot < 0 then
        dot = -dot
        b = { x = -b.x, y = -b.y, z = -b.z, w = -b.w }
    end
    if dot > 0.9995 then
        return FormaMath.Quat.Normalize({
            x = a.x + (b.x - a.x) * t,
            y = a.y + (b.y - a.y) * t,
            z = a.z + (b.z - a.z) * t,
            w = a.w + (b.w - a.w) * t,
        })
    end
    local theta0 = acos(clamp(dot, -1, 1))
    local theta = theta0 * t
    local sinTheta = sin(theta)
    local sinTheta0 = sin(theta0)
    local s0 = cos(theta) - dot * sinTheta / sinTheta0
    local s1 = sinTheta / sinTheta0
    return {
        x = s0 * a.x + s1 * b.x,
        y = s0 * a.y + s1 * b.y,
        z = s0 * a.z + s1 * b.z,
        w = s0 * a.w + s1 * b.w,
    }
end

-- Rotator & LookAt
FormaMath.Rotator = {}
function FormaMath.Rotator.Forward(r)
    local p, y = (r.pitch or 0) * DEG2RAD, (r.yaw or 0) * DEG2RAD
    local cp = cos(p)
    return { x = cp * cos(y), y = cp * sin(y), z = sin(p) }
end
function FormaMath.Rotator.LookAt(fromPos, toPos)
    local d = FormaMath.Vec3.Sub(toPos, fromPos)
    local horiz = sqrt(d.x * d.x + d.y * d.y)
    return {
        pitch = atan(d.z, horiz) * RAD2DEG,
        yaw = atan(d.y, d.x) * RAD2DEG,
        roll = 0,
    }
end

-- Transform composition & inversion
FormaMath.Transform = {}
function FormaMath.Transform.Identity()
    return {
        position = { x = 0, y = 0, z = 0 },
        rotation = { pitch = 0, yaw = 0, roll = 0 },
        scale = { x = 1, y = 1, z = 1 },
    }
end
function FormaMath.Transform.LocalToWorld(t, pt)
    local scaled = { x = pt.x * t.scale.x, y = pt.y * t.scale.y, z = pt.z * t.scale.z }
    local rotated = FormaMath.Quat.RotateVector(FormaMath.Quat.FromRotator(t.rotation), scaled)
    return FormaMath.Vec3.Add(t.position, rotated)
end
local function nonsingular(scale)
    return abs(scale.x) > EPSILON and abs(scale.y) > EPSILON and abs(scale.z) > EPSILON
end

local function divide(v, scale)
    return {x=v.x/scale.x, y=v.y/scale.y, z=v.z/scale.z}
end

function FormaMath.Transform.WorldToLocal(t, pt)
    if not nonsingular(t.scale) then return nil, "singular" end
    local inv = FormaMath.Quat.Conjugate(FormaMath.Quat.FromRotator(t.rotation))
    return divide(FormaMath.Quat.RotateVector(inv, FormaMath.Vec3.Sub(pt, t.position)), t.scale)
end

-- Recover signed scale in the output frame. Off-axis components need an affine matrix.
local function decompose(position, rotation, linear)
    local inverse = FormaMath.Quat.Conjugate(rotation)
    local scale = {}
    for _, axis in ipairs({"x","y","z"}) do
        local basis = {x=0,y=0,z=0}
        basis[axis] = 1
        local column = FormaMath.Quat.RotateVector(inverse, linear(basis))
        scale[axis] = column[axis]
        column[axis] = 0
        if max(abs(column.x), abs(column.y), abs(column.z)) > 1e-10 * abs(scale[axis]) then
            return nil, "shear"
        end
    end
    return {position=position, rotation=FormaMath.Quat.ToRotator(rotation), scale=scale}
end

function FormaMath.Transform.Compose(parent, child)
    local q = FormaMath.Quat
    local pq, cq = q.FromRotator(parent.rotation), q.FromRotator(child.rotation)
    local function apply(rot, scale, v)
        return q.RotateVector(rot, {x=v.x*scale.x, y=v.y*scale.y, z=v.z*scale.z})
    end
    return decompose(FormaMath.Transform.LocalToWorld(parent, child.position), q.Mul(pq, cq),
        function(v) return apply(pq, parent.scale, apply(cq, child.scale, v)) end)
end

function FormaMath.Transform.Invert(t)
    if not nonsingular(t.scale) then return nil, "singular" end
    local q = FormaMath.Quat
    local inverse = q.Conjugate(q.FromRotator(t.rotation))
    return decompose(FormaMath.Transform.WorldToLocal(t, {x=0,y=0,z=0}), inverse,
        function(v) return divide(q.RotateVector(inverse, v), t.scale) end)
end

-- Ray & Bounds Intersections (Plane, Sphere, AABB)
FormaMath.Intersect = {}
local function unit(direction)
    local magnitude = FormaMath.Vec3.Length(direction)
    assert(magnitude > EPSILON and magnitude < math.huge, "invalid_arguments")
    return FormaMath.Vec3.Mul(direction, 1 / magnitude)
end
function FormaMath.Intersect.RayPlane(ray, plane)
    local dir = unit(ray.direction)
    local denom = FormaMath.Vec3.Dot(plane.normal, dir)
    if abs(denom) <= EPSILON then return nil end
    local t = (plane.distance - FormaMath.Vec3.Dot(plane.normal, ray.origin)) / denom
    if t < 0 then return nil end
    return { distance = t, point = FormaMath.Vec3.Add(ray.origin, FormaMath.Vec3.Mul(dir, t)), normal = plane.normal }
end
function FormaMath.Intersect.RaySphere(ray, sphere)
    local dir = unit(ray.direction)
    local oc = FormaMath.Vec3.Sub(ray.origin, sphere.center)
    local b = FormaMath.Vec3.Dot(oc, dir)
    local c = FormaMath.Vec3.Dot(oc, oc) - sphere.radius * sphere.radius
    local disc = b * b - c
    if disc < 0 then return nil end
    local t = -b - sqrt(disc)
    if t < 0 then t = -b + sqrt(disc) end
    if t < 0 then return nil end
    local pt = FormaMath.Vec3.Add(ray.origin, FormaMath.Vec3.Mul(dir, t))
    return { distance = t, point = pt, normal = FormaMath.Vec3.Normalize(FormaMath.Vec3.Sub(pt, sphere.center)) }
end
function FormaMath.Intersect.RayAABB(ray, box)
    local dir = unit(ray.direction)
    local tmin, tmax = 0.0, math.huge
    for _, axis in ipairs({ "x", "y", "z" }) do
        local d = dir[axis]
        local o = ray.origin[axis]
        if abs(d) <= EPSILON then
            if o < box.min[axis] or o > box.max[axis] then return nil end
        else
            local inv = 1.0 / d
            local t1 = (box.min[axis] - o) * inv
            local t2 = (box.max[axis] - o) * inv
            if t1 > t2 then t1, t2 = t2, t1 end
            tmin = max(tmin, t1)
            tmax = min(tmax, t2)
            if tmin > tmax then return nil end
        end
    end
    return { distance = tmin, point = FormaMath.Vec3.Add(ray.origin, FormaMath.Vec3.Mul(dir, tmin)) }
end
function FormaMath.Intersect.AABBOverlap(a, b)
    return (a.min.x <= b.max.x and a.max.x >= b.min.x)
       and (a.min.y <= b.max.y and a.max.y >= b.min.y)
       and (a.min.z <= b.max.z and a.max.z >= b.min.z)
end

-- Color & Gradient & Curve evaluation
FormaMath.Color = {}
function FormaMath.Color.ToLinear(c)
    local function ch(v) return v <= 0.04045 and (v / 12.92) or (((v + 0.055) / 1.055) ^ 2.4) end
    return { r = ch(c.r), g = ch(c.g), b = ch(c.b), a = c.a }
end
function FormaMath.Color.Lerp(a, b, t)
    t = alpha(t)
    return {
        r = a.r + (b.r - a.r) * t,
        g = a.g + (b.g - a.g) * t,
        b = a.b + (b.b - a.b) * t,
        a = a.a + (b.a - a.a) * t,
    }
end
function FormaMath.EvaluateCurve(curve, t)
    local keys = curve.keys or curve
    local ease = assert(FormaMath.Easing[curve.easing or "linear"], "invalid_arguments")
    for i,key in ipairs(keys) do
        assert(i==1 or keys[i-1].time < key.time, "invalid_arguments")
    end
    assert(#keys >= 1, "curve requires at least one key")
    if t <= keys[1].time then return keys[1].value end
    if t >= keys[#keys].time then return keys[#keys].value end
    for i = 1, #keys - 1 do
        local a, b = keys[i], keys[i + 1]
        if t >= a.time and t <= b.time then
            local span = b.time - a.time
            local u = (t - a.time) / span
            if a.outTangent and b.inTangent then
                local v = 1-u
                return (1+2*u)*v*v*a.value + u*v*v*span*a.outTangent
                    + (1+2*v)*u*u*b.value - u*u*v*span*b.inTangent
            end
            return a.value + (b.value - a.value) * ease(u)
        end
    end
    return keys[#keys].value
end
function FormaMath.EvaluateGradient(stops, t)
    assert(#stops >= 1, "gradient requires at least one stop")
    if t <= stops[1].position then return stops[1].color end
    if t >= stops[#stops].position then return stops[#stops].color end
    for i = 1, #stops - 1 do
        local a, b = stops[i], stops[i + 1]
        if t >= a.position and t <= b.position then
            local span = b.position - a.position
            local u = span > EPSILON and ((t - a.position) / span) or 0
            return FormaMath.Color.Lerp(a.color, b.color, u)
        end
    end
    return stops[#stops].color
end

-- Seeded deterministic PRNG (LCG portable across Lua 5.4 integers)
FormaMath.Random = {}
function FormaMath.SeededRandom(seed, stream)
    assert(math.type(seed)=="integer" and math.type(stream)=="integer", "invalid_arguments")
    local state = seed & 0xFFFFFFFF
    if state == 0 then state = 0x6D2B79F5 end
    local n = (state * 1664525 + 1013904223 + 2*stream) & 0xFFFFFFFF
    return {integer=n, nextSeed=n, value=n/4294967296.0}
end
function FormaMath.Random.New(seed, stream)
    local state = seed or 1
    local rng = {}
    function rng:NextInt()
        state = FormaMath.SeededRandom(state, stream or 0).nextSeed
        return state
    end
    function rng:NextFloat()
        return self:NextInt() / 4294967296.0
    end
    function rng:Range(lo, hi)
        return lo + (hi - lo) * self:NextFloat()
    end
    return rng
end

return FormaMath
