local Old; Old = hookfunction(CFrame.Angles, function(...)
    if debug.traceback():find("onRender") then
      return CFrame.identity
    end
    return Old(...)
end)
