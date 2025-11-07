-- Configuração para carregar templates e configurar o ambiente Arduino

-- Define o tipo de arquivo para .ino como 'arduino'
vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
    pattern = "*.ino",
    callback = function()
        vim.bo.filetype = "arduino" -- Define o tipo de arquivo como 'arduino'
    end,
})

-- Carrega o template ao criar um novo arquivo .ino
vim.api.nvim_create_autocmd("BufNewFile", {
    pattern = "*.ino",
    callback = function()
        -- Lê o conteúdo do template e insere no buffer
        vim.cmd("read $HOME/.config/nvim/after/template/template.ino")
        -- Move o cursor para o início do arquivo e remove a linha em branco criada pelo 'read'
        vim.cmd("normal ggdd")
    end,
})

local function AttachArduinoBoard()
    -- Executa o comando para listar as placas conectadas
    local output = vim.fn.system('arduino-cli board list')

    -- Obtém a linha que contém a porta e o FQBN
    local port_line = output:match("(/dev/tty%S+)")  -- Captura portas como /dev/ttyUSB0 ou /dev/ttyACM0
    local fqbn_line = output:match("(%S+:%S+:%S+)")  -- Captura o FQBN no formato esperado

    -- Verifica se a porta foi detectada
    local port = port_line or "/dev/ttyACM0"     -- Define um valor padrão
    local fqbn = fqbn_line or "arduino:avr:uno"  -- Define um valor padrão

    -- Exibe mensagens de debug
    print("Porta detectada: " .. port)
    print("FQBN detectado: " .. fqbn)

    -- Monta o comando corretamente
    local command = string.format("arduino-cli board attach -p %s -b %s", port, fqbn)

    -- Executa o comando
    vim.cmd('!' .. command)
end

-- Mapeia o comando para anexar a placa Arduino ao criar um novo arquivo .ino
vim.api.nvim_create_autocmd("BufNewFile", {
    pattern = "*.ino",
    callback = AttachArduinoBoard,
})

-- Compila o código e copia o arquivo compile_commands.json ao criar um novo arquivo .ino
vim.api.nvim_create_autocmd("BufNewFile", {
    pattern = "*.ino",
    callback = function()
        -- Compila o código e copia o arquivo compile_commands.json
        vim.cmd("silent !arduino-cli compile --build-path ./build && cp build/compile_commands.json . && rm -rf build/ .cache/")
    end,
})
