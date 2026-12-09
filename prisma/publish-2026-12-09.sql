-- Apply only the verified differences from the November 25 data.

BEGIN;

SET LOCAL lock_timeout = '10s';

SELECT pg_advisory_xact_lock(20261209);

UPDATE "Game" SET "currentVersion" = '3.8 旧梦凋零的百合｜12 月 3 日下半开启', "updatedAt" = CURRENT_TIMESTAMP WHERE name = '鸣潮' AND "currentVersion" = '3.8 旧梦凋零的百合｜11 月 12 日上线';

INSERT INTO "Update" (id, "gameId", version, summary, "releaseDate", "createdAt", "updatedAt")
SELECT 'maintenance-20261209-cc45479cabdf3aeef1', (SELECT id FROM "Game" WHERE name = '鸣潮'), '4.0 前瞻通讯｜12 月 11 日 19:00', '《鸣潮》4.0「永明的烬焰」前瞻通讯将于 2026 年 12 月 11 日 19:00 播出。年度篇章已官宣于 12 月 22 日开启，维护时间及完整卡池安排待后续公告。', TIMESTAMP '2026-12-11 11:00:00.000', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE (SELECT id FROM "Game" WHERE name = '鸣潮') IS NOT NULL AND NOT EXISTS (SELECT 1 FROM "Update" WHERE "gameId" = (SELECT id FROM "Game" WHERE name = '鸣潮') AND version = '4.0 前瞻通讯｜12 月 11 日 19:00' AND "releaseDate" = TIMESTAMP '2026-12-11 11:00:00.000')
ON CONFLICT (id) DO NOTHING;

INSERT INTO "Update" (id, "gameId", version, summary, "releaseDate", "createdAt", "updatedAt")
SELECT 'maintenance-20261209-6fa904006374c6a01a', (SELECT id FROM "Game" WHERE name = '鸣潮'), '3.8 下半｜风之所向', '国服「风之所向」限时签到于 2026 年 12 月 7 日 04:00 开启，至 12 月 21 日 03:59 结束。联觉等级达到 8 级后可参与，活动期间每日登录游戏可领取对应天数的签到奖励。', TIMESTAMP '2026-12-06 20:00:00.000', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE (SELECT id FROM "Game" WHERE name = '鸣潮') IS NOT NULL AND NOT EXISTS (SELECT 1 FROM "Update" WHERE "gameId" = (SELECT id FROM "Game" WHERE name = '鸣潮') AND version = '3.8 下半｜风之所向' AND "releaseDate" = TIMESTAMP '2026-12-06 20:00:00.000')
ON CONFLICT (id) DO NOTHING;

UPDATE "Update" SET version = '3.8 下半｜秧秧・玄翎、穗穗、绯雪', summary = '国服下半角色与武器活动唤取于 2026 年 12 月 3 日 10:00 开启，持续至 12 月 21 日 11:59。5 星角色「秧秧・玄翎」「穗穗」「绯雪」复刻，4 星角色为「丹瑾」「白芷」「渊武」，同期开放 5 星武器「天之苍苍」「栖霞饮露」「灼霜」。限时委托「呜呜企划・整备」和战斗活动「梦野寻奇」同日开启。', "updatedAt" = CURRENT_TIMESTAMP WHERE "gameId" = (SELECT id FROM "Game" WHERE name = '鸣潮') AND version = '3.8 下半官方预告｜秧秧・玄翎、穗穗、绯雪' AND "releaseDate" = TIMESTAMP '2026-12-03 02:00:00.000' AND summary = '下半角色与武器活动唤取将于 2026 年 12 月 3 日 10:00 至 12 月 21 日 11:59 开放（国服时间）。5 星角色「秧秧・玄翎」「穗穗」「绯雪」复刻，4 星角色为「丹瑾」「白芷」「渊武」，同期开放 5 星武器「天之苍苍」「栖霞饮露」「灼霜」。限时委托「呜呜企划・整备」和战斗活动「梦野寻奇」同日开启。';

UPDATE "Update" SET version = '3.8 旧梦凋零的百合｜11 月 12 日上线', summary = '国服于 2026 年 11 月 12 日 04:00 至 11:00 进行版本维护，维护后开启 3.8「旧梦凋零的百合」。上半角色池为新 5 星「莉莉」与复刻「西格莉卡」「仇远」，4 星为「釉瑚」「秋水」「秧秧」，对应 5 星武器为「安魂」「昭日译注」「裁竹」，开放至 12 月 3 日 09:59。角色忆旅唤取可选「椿」「洛可可」「菲比」「布兰特」，与活动「第二索拉：未名之梦」均至 12 月 21 日 11:59。版本新增主线「予以明日的花束」和场景「灵魂列车」；「拉海洛方块・逆转」于 11 月 19 日 04:00 至 12 月 3 日 03:59 开放，11 月 26 日 04:00 起还有养成材料双倍活动「回音盈域」。', "updatedAt" = CURRENT_TIMESTAMP WHERE "gameId" = (SELECT id FROM "Game" WHERE name = '鸣潮') AND version = '3.8 旧梦凋零的百合｜11 月 12 日上线' AND "releaseDate" = TIMESTAMP '2026-11-12 03:00:00.000' AND summary = '3.8「旧梦凋零的百合」于 2026 年 11 月 12 日维护后上线。上半角色池为新 5 星「莉莉」与复刻「西格莉卡」「仇远」，4 星为「釉瑚」「秋水」「秧秧」，对应 5 星武器为「安魂」「昭日译注」「裁竹」，开放至 12 月 3 日 09:59。角色忆旅唤取可选「椿」「洛可可」「菲比」「布兰特」，与活动「第二索拉：未名之梦」均至 12 月 21 日 11:59。版本新增主线「予以明日的花束」和场景「灵魂列车」；「拉海洛方块・逆转」于 11 月 19 日 04:00 至 12 月 3 日 03:59 开放，11 月 26 日 04:00 起还有养成材料双倍活动「回音盈域」。';

UPDATE "Game" SET "currentVersion" = 'S12 微光｜12 月 3 日不停机更新', "updatedAt" = CURRENT_TIMESTAMP WHERE name = '三角洲行动' AND "currentVersion" = 'S12 微光｜11 月 5 日开启';

INSERT INTO "Update" (id, "gameId", version, summary, "releaseDate", "createdAt", "updatedAt")
SELECT 'maintenance-20261209-f88efa55ff87e7c1da', (SELECT id FROM "Game" WHERE name = '三角洲行动'), 'S12 微光｜12 月 11 日纵横巅峰赛', '国服烽火地带限时玩法「纵横巅峰赛」于 2026 年 12 月 11 日至 2027 年 1 月 11 日开放，每天 12:00 至次日 02:00。烽火地带行动等级达到 60 级可参与，模式采用独立段位和匹配机制。S13 开季日期待官方公告。', TIMESTAMP '2026-12-11 04:00:00.000', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE (SELECT id FROM "Game" WHERE name = '三角洲行动') IS NOT NULL AND NOT EXISTS (SELECT 1 FROM "Update" WHERE "gameId" = (SELECT id FROM "Game" WHERE name = '三角洲行动') AND version = 'S12 微光｜12 月 11 日纵横巅峰赛' AND "releaseDate" = TIMESTAMP '2026-12-11 04:00:00.000')
ON CONFLICT (id) DO NOTHING;

INSERT INTO "Update" (id, "gameId", version, summary, "releaseDate", "createdAt", "updatedAt")
SELECT 'maintenance-20261209-c1e56885a6e33b7e52', (SELECT id FROM "Game" WHERE name = '三角洲行动'), 'S12 微光｜12 月 3 日不停机更新', '12 月 3 日不停机更新修复 AZ3 部分点位显示、零号大坝坝顶绳索弱网异常及移动端陷阱类战术道具的回收和激活问题。12 月 4 日起，全面战场开放「微光行动：暴雨将至」，全模式对局可积累甲胄币兑换武器外观，同期上架「蝶-临界剂量」捆绑包。', TIMESTAMP '2026-12-03 00:00:00.000', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE (SELECT id FROM "Game" WHERE name = '三角洲行动') IS NOT NULL AND NOT EXISTS (SELECT 1 FROM "Update" WHERE "gameId" = (SELECT id FROM "Game" WHERE name = '三角洲行动') AND version = 'S12 微光｜12 月 3 日不停机更新' AND "releaseDate" = TIMESTAMP '2026-12-03 00:00:00.000')
ON CONFLICT (id) DO NOTHING;

INSERT INTO "Update" (id, "gameId", version, summary, "releaseDate", "createdAt", "updatedAt")
SELECT 'maintenance-20261209-e1d6081a906509b233', (SELECT id FROM "Game" WHERE name = '三角洲行动'), 'S12 微光｜11 月 26 日及 27 日不停机更新', '11 月 26 日、27 日不停机更新开启黑潮爆破新赛段及《合金装备Δ：食蛇者》联动。11 月 27 日起开放「无名-裸蛇」研究外观与烽火地带联动纸箱活动，可获得联动收藏品和「纸箱潜伏」动作。', TIMESTAMP '2026-11-26 00:00:00.000', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE (SELECT id FROM "Game" WHERE name = '三角洲行动') IS NOT NULL AND NOT EXISTS (SELECT 1 FROM "Update" WHERE "gameId" = (SELECT id FROM "Game" WHERE name = '三角洲行动') AND version = 'S12 微光｜11 月 26 日及 27 日不停机更新' AND "releaseDate" = TIMESTAMP '2026-11-26 00:00:00.000')
ON CONFLICT (id) DO NOTHING;

DELETE FROM "Update" WHERE "gameId" = (SELECT id FROM "Game" WHERE name = '三角洲行动') AND version = 'S13 开季时间估算｜非官方' AND "releaseDate" = TIMESTAMP '2027-01-21 00:00:00.000' AND summary = '官方尚未公布 S13 日期。S12 国服赛季活动排期至 2027 年 1 月 21 日凌晨，按当前赛季周期暂估 S13 大版本可能在 1 月 21 日前后更新；这是排期推算，并非官方定档，实际时间、名称与内容均待公告。';

UPDATE "Game" SET "currentVersion" = '13.11｜悍狼强化与技能修复', "updatedAt" = CURRENT_TIMESTAMP WHERE name = '无畏契约' AND "currentVersion" = '13.10｜回放书签与特务调整';

INSERT INTO "Update" (id, "gameId", version, summary, "releaseDate", "createdAt", "updatedAt")
SELECT 'maintenance-20261209-671d772faf832bd947', (SELECT id FROM "Game" WHERE name = '无畏契约'), '13.11 后续｜Riot PC 端安全要求', 'Riot 公告称，2026 年 12 月 11 日起，其运营的 PC 服务器上使用 Windows 10 的超凡入圣及以上玩家需开启 TPM 2.0 和安全启动。Riot 将在 2027 年扩大适用段位，国服实施安排以腾讯公告为准。', TIMESTAMP '2026-12-11 00:00:00.000', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE (SELECT id FROM "Game" WHERE name = '无畏契约') IS NOT NULL AND NOT EXISTS (SELECT 1 FROM "Update" WHERE "gameId" = (SELECT id FROM "Game" WHERE name = '无畏契约') AND version = '13.11 后续｜Riot PC 端安全要求' AND "releaseDate" = TIMESTAMP '2026-12-11 00:00:00.000')
ON CONFLICT (id) DO NOTHING;

INSERT INTO "Update" (id, "gameId", version, summary, "releaseDate", "createdAt", "updatedAt")
SELECT 'maintenance-20261209-919bda637d46520f8e', (SELECT id FROM "Game" WHERE name = '无畏契约'), '13.11｜12 月 3 日国服停机更新', '国服公告安排 2026 年 12 月 3 日 00:00 至 06:00 停机更新，竞技模式于 12 月 2 日 22:00 提前关闭。更新提高悍狼射速与穿墙能力，并修复部分英雄技能异常。', TIMESTAMP '2026-12-02 16:00:00.000', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE (SELECT id FROM "Game" WHERE name = '无畏契约') IS NOT NULL AND NOT EXISTS (SELECT 1 FROM "Update" WHERE "gameId" = (SELECT id FROM "Game" WHERE name = '无畏契约') AND version = '13.11｜12 月 3 日国服停机更新' AND "releaseDate" = TIMESTAMP '2026-12-02 16:00:00.000')
ON CONFLICT (id) DO NOTHING;

INSERT INTO "Update" (id, "gameId", version, summary, "releaseDate", "createdAt", "updatedAt")
SELECT 'maintenance-20261209-b835894b39543d4990', (SELECT id FROM "Game" WHERE name = '无畏契约'), '13.11｜Riot 官方补丁', 'Riot 于 2026 年 12 月 1 日发布本年度最后一个版本补丁。悍狼射速由每秒 6.5 发升至 7 发，穿透力由中档升至高档，并修复 Hush 的物品交互距离、技能模型显示和助攻判定等问题。', TIMESTAMP '2026-12-01 14:00:00.000', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE (SELECT id FROM "Game" WHERE name = '无畏契约') IS NOT NULL AND NOT EXISTS (SELECT 1 FROM "Update" WHERE "gameId" = (SELECT id FROM "Game" WHERE name = '无畏契约') AND version = '13.11｜Riot 官方补丁' AND "releaseDate" = TIMESTAMP '2026-12-01 14:00:00.000')
ON CONFLICT (id) DO NOTHING;

UPDATE "Game" SET "currentVersion" = '1.5 致电，空想迷数｜11 月 26 日下半开启', "updatedAt" = CURRENT_TIMESTAMP WHERE name = '异环' AND "currentVersion" = '1.5 致电，空想迷数｜11 月 5 日上线';

INSERT INTO "Update" (id, "gameId", version, summary, "releaseDate", "createdAt", "updatedAt")
SELECT 'maintenance-20261209-221505802165a0b6c7', (SELECT id FROM "Game" WHERE name = '异环'), '1.6 前瞻特别节目｜绯愿的终幕曲', '国服 1.6「绯愿的终幕曲」前瞻特别节目将于 2026 年 12 月 9 日 19:30 播出。新版本上线日、停服维护时段和棋盘安排待官方公布。', TIMESTAMP '2026-12-09 11:30:00.000', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE (SELECT id FROM "Game" WHERE name = '异环') IS NOT NULL AND NOT EXISTS (SELECT 1 FROM "Update" WHERE "gameId" = (SELECT id FROM "Game" WHERE name = '异环') AND version = '1.6 前瞻特别节目｜绯愿的终幕曲' AND "releaseDate" = TIMESTAMP '2026-12-09 11:30:00.000')
ON CONFLICT (id) DO NOTHING;

INSERT INTO "Update" (id, "gameId", version, summary, "releaseDate", "createdAt", "updatedAt")
SELECT 'maintenance-20261209-db1f2f2ebfa29de9f9', (SELECT id FROM "Game" WHERE name = '异环'), '1.5 下半｜12 月 4 日奇想翻翻乐', '国服「奇想翻翻乐」于 2026 年 12 月 4 日 05:00 开启，持续至 12 月 17 日 05:59。完成每日任务获取翻牌次数，可领取环石、捏造骰子及养成材料。此前开启的街区构筑活动「铺满全城」也将于 12 月 17 日 05:59 结束。', TIMESTAMP '2026-12-03 21:00:00.000', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE (SELECT id FROM "Game" WHERE name = '异环') IS NOT NULL AND NOT EXISTS (SELECT 1 FROM "Update" WHERE "gameId" = (SELECT id FROM "Game" WHERE name = '异环') AND version = '1.5 下半｜12 月 4 日奇想翻翻乐' AND "releaseDate" = TIMESTAMP '2026-12-03 21:00:00.000')
ON CONFLICT (id) DO NOTHING;

UPDATE "Update" SET version = '1.5 下半｜Exe、卡厄斯', summary = '国服于 2026 年 11 月 26 日 06:00 至 11:00 停服维护，维护后开放 1.5 下半棋盘，持续至 12 月 17 日 05:59。新 S 级「Exe」登场，棋盘「离线的算式」另有 A 级「哈尼娅」「海月」「翳」，配套 S 级弧盘为「虚线彼方」；S 级「卡厄斯」与弧盘「众人追寻之物」同步返场。', "updatedAt" = CURRENT_TIMESTAMP WHERE "gameId" = (SELECT id FROM "Game" WHERE name = '异环') AND version = '1.5 下半官方预告｜Exe、卡厄斯' AND "releaseDate" = TIMESTAMP '2026-11-26 00:00:00.000' AND summary = '国服 1.5 下半棋盘于 2026 年 11 月 26 日维护后开放至 12 月 17 日 05:59。新 S 级「Exe」登场，棋盘「离线的算式」另有 A 级「哈尼娅」「海月」「翳」，配套 S 级弧盘为「虚线彼方」；S 级「卡厄斯」与弧盘「众人追寻之物」同步返场。';

INSERT INTO "Update" (id, "gameId", version, summary, "releaseDate", "createdAt", "updatedAt")
SELECT 'maintenance-20261209-57d284723d3d05a09f', (SELECT id FROM "Game" WHERE name = 'CS2'), '新加坡 Major｜淘汰赛竞猜提醒', 'Valve 公布 PGL 新加坡 Major 淘汰赛对阵，四分之一决赛于 12 月 10 日及 11 日开打，半决赛与决赛分别安排在 12 月 12 日、13 日。游戏内淘汰赛竞猜须在首场比赛开始前提交，首场比赛为北京时间 12 月 10 日 17:00。', TIMESTAMP '2026-12-09 00:00:00.000', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE (SELECT id FROM "Game" WHERE name = 'CS2') IS NOT NULL AND NOT EXISTS (SELECT 1 FROM "Update" WHERE "gameId" = (SELECT id FROM "Game" WHERE name = 'CS2') AND version = '新加坡 Major｜淘汰赛竞猜提醒' AND "releaseDate" = TIMESTAMP '2026-12-09 00:00:00.000')
ON CONFLICT (id) DO NOTHING;

UPDATE "Update" SET version = '2026-11-23 更新', summary = '按 Valve 公告日期，11 月 23 日补丁修复古堡激战（Cobblestone）公主塔内炸弹无法拾取、B 点投掷物掉出地图及异常穿墙点位，调整部分可站立边缘并改善地图移动体验。补丁还修正第三人称静音换弹动画速度并提升稳定性。', "updatedAt" = CURRENT_TIMESTAMP WHERE "gameId" = (SELECT id FROM "Game" WHERE name = 'CS2') AND version = '2026-11-23 更新' AND "releaseDate" = TIMESTAMP '2026-11-23 00:00:00.000' AND summary = '按 Valve 公告日期，11 月 23 日补丁修复 Cobblestone 的地图缝隙及移动、碰撞问题，修正第三人称静音换弹动画速度，并改善稳定性。';

COMMIT;
