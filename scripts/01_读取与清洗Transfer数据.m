% 01_读取与清洗Transfer数据.m
% 职责：读取原始 Transfer 数据，识别 L/W、扫描段和方向，输出清洗后的 ID/IG 长表。
% 禁止：在本脚本中做 Origin 绘图。

function cleanedTable = read_and_clean_transfer(config)
    arguments
        config struct
    end
    error("TODO: implement raw Transfer import according to config.project.raw_transfer_dir");
end

