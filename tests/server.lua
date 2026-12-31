-- Exercise the portable fixture in separate role environments.
local handler, received
local function script(role, env)
    local root = "fixtures/server/two-player/experience/packages/echo/"
    assert(loadfile(root.."shared/topic.lua", "t", env))()
    assert(loadfile(root..role.."/main.lua", "t", env))()
end
local server = {assert=assert, Forma={Network={On=function(topic, schema, fn)
    assert(topic=="echo" and schema.fields.text=="string" and not handler)
    handler=fn
    return {success=true}
end}}}
script("server",server)
local client = {Forma={Network={Request=function(topic, payload, done)
    assert(topic=="echo" and payload.text=="ready")
    local answer=handler({sender="peer",requestId="1"},payload)
    assert(answer.data.text==payload.text)
    done(answer)
    return {success=true}
end},Log={Info=function(text) received=text end}}}
script("client",client)
assert(received=="Echo received" and server~=client and EchoTopic==nil)
