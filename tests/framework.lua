local m=dofile("contract/v1/lua/forma_math.lua")
local function invalid(fn,...)
    local ok,err=pcall(fn,...)
    assert(not ok and string.find(err,"invalid_arguments",1,true))
end
for _,t in ipairs({-0.01,1.01,0/0,math.huge}) do
    for _,fn in ipairs({m.Lerp,m.Vec2.Lerp,m.Vec3.Lerp,m.Quat.Slerp,m.Color.Lerp}) do
        invalid(fn,0,1,t)
    end
end
assert(m.Lerp(1,2,0)==1 and m.Lerp(1,2,1)==2)
local function vec(x) return {x=x,y=0,z=0} end
local ray={origin=vec(0),direction=vec(4)}
for _,pair in ipairs({
    {m.Intersect.RaySphere,{center=vec(4),radius=1}},
    {m.Intersect.RayPlane,{normal=vec(1),distance=3}},
    {m.Intersect.RayAABB,{min=vec(3),max=vec(5)}}
}) do
    local hit=pair[1](ray,pair[2])
    assert(hit.distance==3 and hit.point.x==3)
    invalid(pair[1],{origin=vec(0),direction=vec(0)},pair[2])
    invalid(pair[1],{origin=vec(0),direction=vec(1e-6)},pair[2])
end
for _,v in ipairs({{0,0,53002960},{1,2,1015568752},{-1,17,1012239732},{1234,1,3067928075}}) do
    local r=m.SeededRandom(v[1],v[2])
    assert(r.integer==v[3] and r.nextSeed==v[3] and r.value==v[3]/4294967296)
    local stream=m.Random.New(v[1],v[2])
    assert(stream:NextInt()==v[3] and stream:NextFloat()==m.SeededRandom(v[3],v[2]).value)
end
local keys={{time=0,value=0,outTangent=2},{time=2,value=2,inTangent=0}}
assert(m.EvaluateCurve(keys,1)==1.5)
assert(m.EvaluateCurve(keys,-1)==0 and m.EvaluateCurve(keys,3)==2)
keys[2].inTangent=nil
assert(m.EvaluateCurve(keys,1)==1)
keys[2].time=0
invalid(m.EvaluateCurve,keys,1)
print("Framework math passed")
