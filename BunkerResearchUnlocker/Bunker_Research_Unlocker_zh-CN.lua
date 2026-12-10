-- 简体中文汉化版
-- 原项目：https://github.com/YimMenu-Lua/BunkerResearchUnlocker
-- 原文件：Bunker Research Unlocker YimmenuV2.lua
-- 说明：仅翻译注释和界面文本；保留原有逻辑、研究项目 ID 与 YimMenu API 调用。

natives.load_natives()

local function IsOnline()
    return NETWORK.NETWORK_IS_SESSION_STARTED() and not NETWORK.NETWORK_IS_IN_TRANSITION() and not STREAMING.IS_PLAYER_SWITCH_IN_PROGRESS()
end

-- 创建“地堡研究”子菜单和分组
local Bunker_Menu = menu.get_submenu("地堡研究"):add_category("主要")
local Bunker_Group = menu.create_group("研究解锁器", 20)

-- 将分组附加到 YimMenu 渲染器
Bunker_Menu:imgui(function()
    if IsOnline() then
        Bunker_Group:draw()
    else
        ImGui.TextDisabled("请先加入自由模式战局，再使用地堡研究面板。")
    end
end)

-- 51 项地堡研究内容及其 packed bool ID
local research_items = {
    { name = "APC 防空导弹电池组", id = 15381 },
    { name = "弹道装备", id = 15382 },
    { name = "半履带车 20 毫米四联装机炮", id = 15428 },
    { name = "武装坦帕双联遥控迷你机枪", id = 15429 },
    { name = "武装坦帕后向迫击炮", id = 15430 },
    { name = "武装坦帕前置导弹发射器", id = 15431 },
    { name = "沙丘 FAV 40 毫米榴弹发射器", id = 15432 },
    { name = "沙丘 FAV 7.62 毫米迷你机枪", id = 15433 },
    { name = "自定义叛乱分子皮卡 .50 口径迷你机枪", id = 15434 },
    { name = "自定义叛乱分子皮卡重型装甲板", id = 15435 },
    { name = "自定义技术人员皮卡 7.62 毫米迷你机枪", id = 15436 },
    { name = "自定义技术人员皮卡防撞杆", id = 15437 },
    { name = "自定义技术人员皮卡重型防撞杆", id = 15438 },
    { name = "自定义技术人员皮卡重型底盘装甲", id = 15439 },
    { name = "压迫者导弹", id = 15447 },
    { name = "碎形迷彩涂装组", id = 15448 },
    { name = "数码迷彩涂装组", id = 15449 },
    { name = "几何图案涂装组", id = 15450 },
    { name = "自然保护区涂装", id = 15451 },
    { name = "海战涂装", id = 15452 },
    { name = "防空拖车双联 20 毫米高射炮", id = 15453 },
    { name = "防空拖车追踪导弹电池组", id = 15454 },
    { name = "机动作战中心后置炮塔", id = 15455 },
    { name = "燃烧弹", id = 15456 },
    { name = "空尖弹", id = 15457 },
    { name = "穿甲弹", id = 15458 },
    { name = "全金属被甲弹", id = 15459 },
    { name = "爆炸弹", id = 15460 },
    { name = "穿甲手枪 Mk II 瞄准镜", id = 15461 },
    { name = "手枪 Mk II 枪口补偿器", id = 15462 },
    { name = "冲锋枪 Mk II 全息瞄准镜", id = 15463 },
    { name = "冲锋枪 Mk II 重型枪管", id = 15464 },
    { name = "重型狙击步枪 Mk II 夜视瞄准镜", id = 15465 },
    { name = "重型狙击步枪 Mk II 热成像瞄准镜", id = 15466 },
    { name = "重型狙击步枪 Mk II 重型枪管", id = 15467 },
    { name = "战斗机枪 Mk II 全息瞄准镜", id = 15468 },
    { name = "战斗机枪 Mk II 重型枪管", id = 15469 },
    { name = "突击步枪 Mk II 全息瞄准镜", id = 15470 },
    { name = "突击步枪 Mk II 重型枪管", id = 15471 },
    { name = "卡宾步枪 Mk II 全息瞄准镜", id = 15472 },
    { name = "卡宾步枪 Mk II 重型枪管", id = 15473 },
    { name = "感应地雷", id = 15474 },
    { name = "武装坦帕重型底盘装甲", id = 15491 },
    { name = "笔触迷彩 Mk II 武器涂装", id = 15492 },
    { name = "骷髅 Mk II 武器涂装", id = 15493 },
    { name = "Sessanta Nove Mk II 武器涂装", id = 15494 },
    { name = "Perseus Mk II 武器涂装", id = 15495 },
    { name = "豹纹 Mk II 武器涂装", id = 15496 },
    { name = "斑马纹 Mk II 武器涂装", id = 15497 },
    { name = "几何图案 Mk II 武器涂装", id = 15498 },
    { name = "Boom! Mk II 武器涂装", id = 15499 }
}

Bunker_Group:imgui(function()

    ImGui.Text("管理")
    ImGui.Separator()
    ImGui.Spacing()

    -- 一键解锁按钮（宽度设为 768px，以适配两列按钮布局）
    if ImGui.Button("解锁全部地堡研究", 768) then
        script.run_in_callback(function()
            for _, item in ipairs(research_items) do
                stats.set_packed_bool(item.id, true)
            end
            notify.success("成功", "全部 51 项研究内容均已解锁！")
        end)
    end

    ImGui.Spacing()
    ImGui.Spacing()
    ImGui.Text("单项解锁")
    ImGui.Separator()
    ImGui.Spacing()

    -- 生成两列网格，每个按钮宽 380px
    for i, item in ipairs(research_items) do
        if ImGui.Button(item.name, 380) then
            script.run_in_callback(function()
                stats.set_packed_bool(item.id, true)
                notify.info("研究已解锁", item.name)
            end)
        end

        -- 当前索引为奇数时，将下一个按钮放在同一行
        if i % 2 ~= 0 and i ~= #research_items then
            ImGui.SameLine()
        end
    end

end)
