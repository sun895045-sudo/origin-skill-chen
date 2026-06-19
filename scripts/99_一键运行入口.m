% 99_一键运行入口.m
% 一键流程入口：读取配置 -> 清洗 Transfer -> gm/Ioff/Ion -> MATLAB 图 -> 可选 Origin 图。

function run_oect_transfer_pipeline(configPath)
    arguments
        configPath char = "../config/默认配置.yaml"
    end
    error("TODO: parse YAML config and call scripts 01/02/03; Origin step is optional and separate.");
end

