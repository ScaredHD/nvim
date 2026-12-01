-- Extra filetype detection
vim.filetype.add({
  extension = {
    hlsl = 'hlsl',
    hlsli = 'hlsl',
    fx = 'hlsl',
    fxh = 'hlsl',
    usf = 'hlsl', -- Unreal Engine shader
    ush = 'hlsl', -- Unreal Engine shader header
  },
})
