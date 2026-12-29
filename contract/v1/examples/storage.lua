-- Standalone workshop. Inputs are already authorized and design is validated.
local function save(player,character,design)
    local preferences={scope="character",subject=character,name="preferences"}
    local recipe={scope="character",subject=character,name="design"}
    local coins={scope="player",subject=player,name="coins"}
    local stock={scope="player",subject=player,name="quantity"}
    local function report(r)
        if not r.success then Forma.Log.Warn(r.code) end
    end
    local function accepted(task)
        if not task.success then report(task) end
    end
    accepted(Forma.Storage.Transaction({
        {key=preferences,revision=0,value={theme="blue"}},
        {key=recipe,revision=0,value=design}
    },report))
    accepted(Forma.Storage.Read(coins,function(balance)
        if not balance.success then return report(balance) end
        if (balance.data.value or 0)<10 then return end
        accepted(Forma.Storage.Read(stock,function(count)
            if not count.success then return report(count) end
            local debit={key=coins,revision=balance.data.revision,value=balance.data.value-10}
            local add={key=stock,revision=count.data.revision,value=(count.data.value or 0)+1}
            accepted(Forma.Storage.Transaction({debit,add},function(sale)
                if not sale.success then return report(sale) end
                -- Regression probe. Old revision must fail with no second increment.
                accepted(Forma.Storage.Write(add,function(stale)
                    assert(not stale.success and stale.code=="conflict")
                end))
            end))
        end))
    end))
end
return save
