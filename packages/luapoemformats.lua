function print_decimal_values(in_text)
  local result = {}
  for i = 1, #in_text do
    print(string.sub(in_text, i, i),string.byte(in_text, i)) -- Pega o valor decimal de cada caractere
  end
end


function read_file_content(file_path)
    local file = io.open(file_path, "r")  -- Tenta abrir o arquivo no modo de leitura
    if not file then
        return nil, "Erro: Não foi possível abrir o arquivo: " .. file_path
    end

    local content = file:read("*all")  -- Lê todo o conteúdo do arquivo
    file:close()  -- Fecha o arquivo após a leitura
    return content, nil
end

function split_paragraphs(in_text,sep)
    sep = sep or "\n" -- Usa "Visitante" se name for nil ou false
    local paragraphs = {}
    local current_paragraph = {}
    
    -- Percorrer o texto linha por linha
    for line in string.gmatch(in_text, "[^\n]*") do
        -- Verifica se a linha está vazia (indicando a quebra de um parágrafo)
        if line == "" then
            -- Se o parágrafo não estiver vazio, adiciona ao resultado
            if #current_paragraph > 0 then
                table.insert(paragraphs, table.concat(current_paragraph, sep))
                current_paragraph = {}  -- Reinicia o parágrafo
            end
        else
            -- Caso contrário, adiciona a linha ao parágrafo atual
            table.insert(current_paragraph, line)
        end
    end

    -- Se o texto terminar com um parágrafo não vazio, adiciona
    if #current_paragraph > 0 then
        table.insert(paragraphs, table.concat(current_paragraph, sep))
    end

    return paragraphs
end


function add_end_text_to_each_line(in_text, texto_a_adicionar)
    local result = {}

    -- Percorrer o texto linha por linha
    for line in string.gmatch(in_text, "[^\n]*") do
        -- Adiciona o texto_a_adicionar no final de cada linha
        table.insert(result, line .. texto_a_adicionar)
    end

    -- Concatena as linhas com uma quebra de linha
    return table.concat(result, "\n")
end

function add_init_text_to_each_line(in_text, texto_a_adicionar)
    local result = {}

    -- Percorrer o texto linha por linha
    for line in string.gmatch(in_text, "[^\n]*") do
        -- Adiciona o texto_a_adicionar no inicio de cada linha
        table.insert(result, texto_a_adicionar .. line)
    end

    -- Concatena as linhas com uma quebra de linha
    return table.concat(result, "\n")
end

function add_staircase_indent_to_lines(in_text)
    local result = {}

    -- Percorrer o texto linha por linha
    local i = 0
    for line in string.gmatch(in_text, "[^\n]*") do
        -- Adiciona o texto_a_adicionar no inicio de cada linha
        table.insert(result, "\\noindent\\makebox[" .. i .. "em]{}" .. line)
        i = i + 1
    end

    -- Concatena as linhas com uma quebra de linha
    return table.concat(result, "")
end


function wraps_first_letter(in_text, pre_text, post_text)
    -- Verifica se o texto não está vazio
    if #in_text == 0 then
        return in_text
    end

    -- Identifica o primeiro caractere e cria o novo texto
    local first_char = in_text:sub(1, 1)  -- Pega o primeiro caractere
    local remaining_text = in_text:sub(2)  -- Pega o restante do texto

    -- Adiciona pre_text antes do primeiro caractere e post_text depois dele
    return pre_text .. first_char .. post_text .. remaining_text
end

function replace_quotes(text)
    -- Substitui todas as ocorrências de aspas duplas por aspas tipográficas
    local result = text:gsub('"([^"]-)"', "``%1''")
    return result
end

--------------------------------------------------------------------------------
--------------------------------------------------------------------------------
--------------------------------------------------------------------------------

function FormatStaircase(file_path,opt1)
    opt1 = opt1 or "lettrine" -- Usa "Visitante" se name for nil ou false
    local content = read_file_content(file_path)
    
    if opt1 == "lettrine" then
        content = wraps_first_letter(content, "\\makebox[0.9em][r]{\\lettrine{", "}{}}")
    end

    local paragraphs = split_paragraphs(content)

    local concat = ""
    local N=#paragraphs
    
    for i,paragraph in ipairs(paragraphs) do

        local modified_text = add_end_text_to_each_line(paragraph, "\\\\")

        
        -- modified_text = add_init_text_to_each_line(modified_text,"\\noindent{}")
        modified_text = add_staircase_indent_to_lines(modified_text)

        modified_text = "\\begin{samepage}\\nopagebreak{}" .. modified_text .. "\\end{samepage}"        
        
        if i ~= N then
            modified_text =  modified_text .. "\\\\"
        end


        
        concat = concat .. modified_text
    end

    concat = replace_quotes(concat)

    concat = concat:gsub("\n", "")
    
    

    print(concat)
    return concat
end

function FormatPingPong(file_path,opt1)
    opt1 = opt1 or "left" 
    local content = read_file_content(file_path)

    local paragraphs = split_paragraphs(content)

    local concat = ""
    local N=#paragraphs
    local j=0
    
    for i,paragraph in ipairs(paragraphs) do

        local modified_text = add_end_text_to_each_line(paragraph, "\\\\")
        
        if opt1 == "left" then
            j = i
        else
            j = i+1
        end
        
        if j % 2 == 0 then
            modified_text = "\\begin{flushright}\\nopagebreak{}" .. modified_text .. "\\end{flushright}"
        else
            modified_text = "\\begin{flushleft}\\nopagebreak{}" .. modified_text .. "\\end{flushleft}"
        end
        
        --modified_text = "\\begin{samepage}\\nopagebreak{}" .. modified_text .. "\\end{samepage}"
        
        if i ~= N then
            modified_text =  "\\noindent{}" .. modified_text 
        end


        
        concat = concat .. modified_text
    end

    concat = replace_quotes(concat)

    concat = concat:gsub("\n", "")
    
    

    print(concat)
    return concat
end




function FormatClassic(file_path)
    local content = read_file_content(file_path)

    local paragraphs = split_paragraphs(content)

    local concat = ""
    local N=#paragraphs
    
    for i,paragraph in ipairs(paragraphs) do

        local modified_text = add_end_text_to_each_line(paragraph, "\\\\")
        
        
        modified_text = "\\begin{samepage}\\nopagebreak{}" .. modified_text .. "\\end{samepage}"
        
        if i ~= N then
            modified_text =  "\\noindent{}" .. modified_text .. "\\\\"
        end
        
        concat = concat .. modified_text
    end

    concat = replace_quotes(concat)

    concat = concat:gsub("\n", "")
    
    

    print(concat)
    return concat
end
