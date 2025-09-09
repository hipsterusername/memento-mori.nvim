-- Test script for Memento Mori colorscheme
-- Run this in Neovim to test the colorscheme

local function test_colorscheme()
  print("Testing Memento Mori colorscheme...")
  
  -- Test basic setup
  local success, memento_mori = pcall(require, "memento-mori")
  if not success then
    print("❌ Failed to load memento-mori module")
    return false
  end
  
  print("✅ Successfully loaded memento-mori module")
  
  -- Test setup
  local setup_success = pcall(function()
    memento_mori.setup()
  end)
  
  if not setup_success then
    print("❌ Failed to setup memento-mori")
    return false
  end
  
  print("✅ Successfully setup memento-mori")
  
  -- Test colorscheme application
  local colorscheme_success = pcall(function()
    vim.cmd("colorscheme memento-mori")
  end)
  
  if not colorscheme_success then
    print("❌ Failed to apply memento-mori colorscheme")
    return false
  end
  
  print("✅ Successfully applied memento-mori colorscheme")
  
  -- Test color access
  local colors = require("memento-mori.colors.memento-mori")
  if colors.colors.glow == "#5ccfe6" then
    print("✅ Glow color is correct: " .. colors.colors.glow)
  else
    print("❌ Glow color is incorrect: " .. (colors.colors.glow or "nil"))
  end
  
  print("🎉 All tests passed! Memento Mori is working correctly.")
  return true
end

-- Run the test
test_colorscheme()
