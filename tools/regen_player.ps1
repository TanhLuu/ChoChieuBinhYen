$base = "d:\Project\GameGra\PheJourney\assets\art\player"
function Write-SVG($name, $content) {
    $path = Join-Path $base $name
    Set-Content -Path $path -Value $content -Encoding UTF8
    Write-Host "Written: $name"
}

# ═══════════════════════════════════════════════════════════════
# IDLE DOWN  (48×48) — facing viewer, neutral stance
# ═══════════════════════════════════════════════════════════════
$idleDown = @'
<svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 48 48" shape-rendering="crispEdges">
<rect width="48" height="48" fill="none"/>
<!-- ground shadow -->
<rect x="15" y="46" width="18" height="2" fill="rgba(0,0,0,0.18)"/>
<!-- hair top & spikes -->
<rect x="17" y="2" width="14" height="6" fill="#2e1d14"/>
<rect x="15" y="3" width="3" height="4" fill="#2e1d14"/>
<rect x="30" y="3" width="3" height="4" fill="#2e1d14"/>
<rect x="19" y="1" width="10" height="3" fill="#2e1d14"/>
<rect x="22" y="2" width="4" height="2" fill="#5a3a25"/>
<!-- head / face -->
<rect x="17" y="8" width="14" height="10" fill="#f1c08a"/>
<rect x="15" y="10" width="2" height="4" fill="#f1c08a"/>
<rect x="31" y="10" width="2" height="4" fill="#f1c08a"/>
<!-- eyebrows -->
<rect x="18" y="9" width="4" height="1" fill="#1a1008"/>
<rect x="26" y="9" width="4" height="1" fill="#1a1008"/>
<!-- eyes -->
<rect x="19" y="11" width="3" height="3" fill="#2a2a2a"/>
<rect x="19" y="11" width="1" height="1" fill="#ffffff"/>
<rect x="26" y="11" width="3" height="3" fill="#2a2a2a"/>
<rect x="26" y="11" width="1" height="1" fill="#ffffff"/>
<!-- nose -->
<rect x="23" y="14" width="2" height="1" fill="#d4975a"/>
<!-- mouth — slight smile -->
<rect x="21" y="16" width="2" height="1" fill="#9d4d35"/>
<rect x="23" y="17" width="2" height="1" fill="#9d4d35"/>
<rect x="25" y="16" width="2" height="1" fill="#9d4d35"/>
<!-- neck -->
<rect x="21" y="18" width="6" height="2" fill="#f1c08a"/>
<!-- jacket body -->
<rect x="14" y="20" width="20" height="10" fill="#1e3264"/>
<!-- collar flaps -->
<rect x="17" y="20" width="4" height="6" fill="#2a4480"/>
<rect x="27" y="20" width="4" height="6" fill="#2a4480"/>
<!-- inner shirt (orange) -->
<rect x="21" y="20" width="6" height="5" fill="#d4540a"/>
<!-- zipper strip -->
<rect x="23" y="20" width="2" height="10" fill="#3a5799"/>
<!-- sleeves -->
<rect x="11" y="20" width="3" height="9" fill="#1e3264"/>
<rect x="34" y="20" width="3" height="9" fill="#1e3264"/>
<!-- cuff stripes -->
<rect x="11" y="27" width="3" height="1" fill="#4a6aaa"/>
<rect x="34" y="27" width="3" height="1" fill="#4a6aaa"/>
<!-- hands -->
<rect x="10" y="29" width="3" height="3" fill="#f1c08a"/>
<rect x="35" y="29" width="3" height="3" fill="#f1c08a"/>
<!-- belt -->
<rect x="14" y="30" width="20" height="2" fill="#8b6914"/>
<rect x="22" y="30" width="4" height="2" fill="#c8aa30"/>
<!-- jeans -->
<rect x="16" y="32" width="6" height="10" fill="#1a287a"/>
<rect x="26" y="32" width="6" height="10" fill="#1a287a"/>
<!-- jeans seam highlight -->
<rect x="21" y="32" width="1" height="10" fill="#2a3a9a"/>
<rect x="31" y="32" width="1" height="10" fill="#2a3a9a"/>
<!-- shoes -->
<rect x="15" y="42" width="8" height="4" fill="#e8e8e8"/>
<rect x="25" y="42" width="8" height="4" fill="#e8e8e8"/>
<rect x="15" y="44" width="8" height="2" fill="#888888"/>
<rect x="25" y="44" width="8" height="2" fill="#888888"/>
</svg>
'@
Write-SVG "player_idle_down.svg" $idleDown

# ═══════════════════════════════════════════════════════════════
# IDLE SIDE  (48×48) — facing right, standing still
# ═══════════════════════════════════════════════════════════════
$idleSide = @'
<svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 48 48" shape-rendering="crispEdges">
<rect width="48" height="48" fill="none"/>
<!-- ground shadow -->
<rect x="12" y="46" width="16" height="2" fill="rgba(0,0,0,0.18)"/>
<!-- hair — side profile (left side of frame = back of head) -->
<rect x="13" y="2" width="13" height="6" fill="#2e1d14"/>
<rect x="13" y="3" width="3" height="5" fill="#2e1d14"/>
<rect x="16" y="1" width="9" height="3" fill="#2e1d14"/>
<rect x="19" y="2" width="4" height="2" fill="#5a3a25"/>
<rect x="24" y="5" width="4" height="4" fill="#2e1d14"/>
<!-- head / face -->
<rect x="14" y="8" width="12" height="10" fill="#f1c08a"/>
<rect x="12" y="10" width="2" height="4" fill="#f1c08a"/>
<!-- ear (near side) -->
<rect x="26" y="11" width="2" height="3" fill="#f1c08a"/>
<!-- eyebrow -->
<rect x="17" y="9" width="4" height="1" fill="#1a1008"/>
<!-- eye (one) -->
<rect x="18" y="11" width="3" height="3" fill="#2a2a2a"/>
<rect x="18" y="11" width="1" height="1" fill="#ffffff"/>
<!-- nose (in profile) -->
<rect x="25" y="14" width="2" height="2" fill="#d4975a"/>
<!-- mouth -->
<rect x="23" y="16" width="3" height="1" fill="#9d4d35"/>
<!-- neck -->
<rect x="17" y="18" width="7" height="2" fill="#f1c08a"/>
<!-- jacket body (profile — narrower) -->
<rect x="12" y="20" width="16" height="10" fill="#1e3264"/>
<!-- collar flap (visible side) -->
<rect x="16" y="20" width="4" height="5" fill="#2a4480"/>
<!-- inner shirt -->
<rect x="20" y="20" width="4" height="4" fill="#d4540a"/>
<!-- back collar hint -->
<rect x="12" y="20" width="3" height="4" fill="#2a4480"/>
<!-- far arm (tucked, left side: only small protrusion) -->
<rect x="12" y="22" width="2" height="7" fill="#162a58"/>
<!-- near arm (right side, hanging down) -->
<rect x="28" y="20" width="3" height="9" fill="#1e3264"/>
<rect x="28" y="27" width="3" height="1" fill="#4a6aaa"/>
<rect x="28" y="29" width="3" height="3" fill="#f1c08a"/>
<!-- belt -->
<rect x="12" y="30" width="16" height="2" fill="#8b6914"/>
<rect x="18" y="30" width="3" height="2" fill="#c8aa30"/>
<!-- jeans (two legs close, showing depth) -->
<rect x="14" y="32" width="7" height="10" fill="#1a287a"/>
<rect x="20" y="32" width="6" height="10" fill="#152070"/>
<!-- seam highlight (front leg) -->
<rect x="20" y="32" width="1" height="10" fill="#2a3a9a"/>
<!-- shoes -->
<rect x="13" y="42" width="9" height="4" fill="#e8e8e8"/>
<rect x="20" y="42" width="8" height="4" fill="#e8e8e8"/>
<rect x="13" y="44" width="9" height="2" fill="#888888"/>
<rect x="20" y="44" width="8" height="2" fill="#888888"/>
</svg>
'@
Write-SVG "player_idle_side.svg" $idleSide

# ═══════════════════════════════════════════════════════════════
# IDLE UP  (48×48) — back to viewer
# ═══════════════════════════════════════════════════════════════
$idleUp = @'
<svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 48 48" shape-rendering="crispEdges">
<rect width="48" height="48" fill="none"/>
<!-- ground shadow -->
<rect x="15" y="46" width="18" height="2" fill="rgba(0,0,0,0.18)"/>
<!-- hair (back view — full cover) -->
<rect x="16" y="2" width="16" height="7" fill="#2e1d14"/>
<rect x="15" y="4" width="3" height="5" fill="#2e1d14"/>
<rect x="30" y="4" width="3" height="5" fill="#2e1d14"/>
<rect x="19" y="1" width="10" height="3" fill="#2e1d14"/>
<!-- hair highlight (back) -->
<rect x="22" y="3" width="4" height="5" fill="#3d2618"/>
<!-- head back -->
<rect x="16" y="9" width="16" height="9" fill="#f1c08a"/>
<rect x="15" y="11" width="2" height="4" fill="#f1c08a"/>
<rect x="31" y="11" width="2" height="4" fill="#f1c08a"/>
<!-- neck shadow line -->
<rect x="20" y="16" width="8" height="1" fill="#d4975a"/>
<!-- neck -->
<rect x="21" y="18" width="6" height="2" fill="#f1c08a"/>
<!-- jacket back -->
<rect x="14" y="20" width="20" height="10" fill="#1e3264"/>
<!-- back seam / detail -->
<rect x="23" y="20" width="2" height="10" fill="#162a52"/>
<!-- back collar -->
<rect x="19" y="20" width="10" height="3" fill="#2a4480"/>
<!-- jacket highlight strip (left shoulder seam) -->
<rect x="14" y="20" width="2" height="10" fill="#2a4480"/>
<rect x="32" y="20" width="2" height="10" fill="#2a4480"/>
<!-- sleeves -->
<rect x="11" y="20" width="3" height="9" fill="#1e3264"/>
<rect x="34" y="20" width="3" height="9" fill="#1e3264"/>
<rect x="11" y="27" width="3" height="1" fill="#4a6aaa"/>
<rect x="34" y="27" width="3" height="1" fill="#4a6aaa"/>
<!-- hands (back view — knuckles show skin) -->
<rect x="10" y="29" width="3" height="3" fill="#f1c08a"/>
<rect x="35" y="29" width="3" height="3" fill="#f1c08a"/>
<!-- belt back -->
<rect x="14" y="30" width="20" height="2" fill="#8b6914"/>
<!-- jeans back -->
<rect x="16" y="32" width="6" height="10" fill="#1a287a"/>
<rect x="26" y="32" width="6" height="10" fill="#1a287a"/>
<rect x="21" y="32" width="1" height="10" fill="#152070"/>
<rect x="31" y="32" width="1" height="10" fill="#152070"/>
<!-- shoes (back of sneakers) -->
<rect x="15" y="42" width="8" height="4" fill="#e8e8e8"/>
<rect x="25" y="42" width="8" height="4" fill="#e8e8e8"/>
<rect x="15" y="44" width="8" height="2" fill="#888888"/>
<rect x="25" y="44" width="8" height="2" fill="#888888"/>
</svg>
'@
Write-SVG "player_idle_up.svg" $idleUp

# ═══════════════════════════════════════════════════════════════
# RUN DOWN 1  (48×48) — facing viewer, left leg forward
# ═══════════════════════════════════════════════════════════════
$runDown1 = @'
<svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 48 48" shape-rendering="crispEdges">
<rect width="48" height="48" fill="none"/>
<rect x="14" y="46" width="18" height="2" fill="rgba(0,0,0,0.18)"/>
<!-- hair -->
<rect x="17" y="2" width="14" height="6" fill="#2e1d14"/>
<rect x="15" y="3" width="3" height="4" fill="#2e1d14"/>
<rect x="30" y="3" width="3" height="4" fill="#2e1d14"/>
<rect x="22" y="2" width="4" height="2" fill="#5a3a25"/>
<!-- head -->
<rect x="17" y="8" width="14" height="10" fill="#f1c08a"/>
<rect x="15" y="10" width="2" height="4" fill="#f1c08a"/>
<rect x="31" y="10" width="2" height="4" fill="#f1c08a"/>
<rect x="18" y="9" width="4" height="1" fill="#1a1008"/>
<rect x="26" y="9" width="4" height="1" fill="#1a1008"/>
<rect x="19" y="11" width="3" height="3" fill="#2a2a2a"/>
<rect x="19" y="11" width="1" height="1" fill="#ffffff"/>
<rect x="26" y="11" width="3" height="3" fill="#2a2a2a"/>
<rect x="26" y="11" width="1" height="1" fill="#ffffff"/>
<rect x="23" y="14" width="2" height="1" fill="#d4975a"/>
<rect x="21" y="16" width="6" height="1" fill="#9d4d35"/>
<rect x="21" y="18" width="6" height="2" fill="#f1c08a"/>
<!-- jacket -->
<rect x="14" y="20" width="20" height="10" fill="#1e3264"/>
<rect x="17" y="20" width="4" height="5" fill="#2a4480"/>
<rect x="27" y="20" width="4" height="5" fill="#2a4480"/>
<rect x="21" y="20" width="6" height="4" fill="#d4540a"/>
<rect x="23" y="20" width="2" height="10" fill="#3a5799"/>
<!-- right arm swings back (left in viewer's view) -->
<rect x="10" y="20" width="3" height="7" fill="#1e3264"/>
<rect x="10" y="27" width="3" height="1" fill="#4a6aaa"/>
<rect x="10" y="28" width="3" height="3" fill="#f1c08a"/>
<!-- left arm swings forward -->
<rect x="35" y="22" width="3" height="7" fill="#1e3264"/>
<rect x="35" y="29" width="3" height="1" fill="#4a6aaa"/>
<rect x="35" y="30" width="3" height="3" fill="#f1c08a"/>
<!-- belt -->
<rect x="14" y="30" width="20" height="2" fill="#8b6914"/>
<rect x="22" y="30" width="4" height="2" fill="#c8aa30"/>
<!-- legs: left leg FORWARD (lower), right leg BACK (higher) -->
<rect x="16" y="32" width="6" height="12" fill="#1a287a"/>
<rect x="21" y="32" width="1" height="12" fill="#2a3a9a"/>
<!-- right leg kicks back, shorter -->
<rect x="26" y="30" width="6" height="10" fill="#1a287a"/>
<rect x="31" y="30" width="1" height="10" fill="#2a3a9a"/>
<!-- shoes -->
<rect x="15" y="44" width="8" height="4" fill="#e8e8e8"/>
<rect x="15" y="46" width="8" height="2" fill="#888888"/>
<rect x="25" y="40" width="8" height="4" fill="#e8e8e8"/>
<rect x="25" y="42" width="8" height="2" fill="#888888"/>
</svg>
'@
Write-SVG "player_run_down_1.svg" $runDown1

# ═══════════════════════════════════════════════════════════════
# RUN DOWN 2  (48×48) — facing viewer, right leg forward
# ═══════════════════════════════════════════════════════════════
$runDown2 = @'
<svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 48 48" shape-rendering="crispEdges">
<rect width="48" height="48" fill="none"/>
<rect x="14" y="46" width="18" height="2" fill="rgba(0,0,0,0.18)"/>
<!-- hair -->
<rect x="17" y="2" width="14" height="6" fill="#2e1d14"/>
<rect x="15" y="3" width="3" height="4" fill="#2e1d14"/>
<rect x="30" y="3" width="3" height="4" fill="#2e1d14"/>
<rect x="22" y="2" width="4" height="2" fill="#5a3a25"/>
<!-- head -->
<rect x="17" y="8" width="14" height="10" fill="#f1c08a"/>
<rect x="15" y="10" width="2" height="4" fill="#f1c08a"/>
<rect x="31" y="10" width="2" height="4" fill="#f1c08a"/>
<rect x="18" y="9" width="4" height="1" fill="#1a1008"/>
<rect x="26" y="9" width="4" height="1" fill="#1a1008"/>
<rect x="19" y="11" width="3" height="3" fill="#2a2a2a"/>
<rect x="19" y="11" width="1" height="1" fill="#ffffff"/>
<rect x="26" y="11" width="3" height="3" fill="#2a2a2a"/>
<rect x="26" y="11" width="1" height="1" fill="#ffffff"/>
<rect x="23" y="14" width="2" height="1" fill="#d4975a"/>
<rect x="21" y="16" width="6" height="1" fill="#9d4d35"/>
<rect x="21" y="18" width="6" height="2" fill="#f1c08a"/>
<!-- jacket -->
<rect x="14" y="20" width="20" height="10" fill="#1e3264"/>
<rect x="17" y="20" width="4" height="5" fill="#2a4480"/>
<rect x="27" y="20" width="4" height="5" fill="#2a4480"/>
<rect x="21" y="20" width="6" height="4" fill="#d4540a"/>
<rect x="23" y="20" width="2" height="10" fill="#3a5799"/>
<!-- left arm swings back -->
<rect x="35" y="20" width="3" height="7" fill="#1e3264"/>
<rect x="35" y="27" width="3" height="1" fill="#4a6aaa"/>
<rect x="35" y="28" width="3" height="3" fill="#f1c08a"/>
<!-- right arm swings forward -->
<rect x="10" y="22" width="3" height="7" fill="#1e3264"/>
<rect x="10" y="29" width="3" height="1" fill="#4a6aaa"/>
<rect x="10" y="30" width="3" height="3" fill="#f1c08a"/>
<!-- belt -->
<rect x="14" y="30" width="20" height="2" fill="#8b6914"/>
<rect x="22" y="30" width="4" height="2" fill="#c8aa30"/>
<!-- legs: right leg FORWARD, left leg BACK -->
<rect x="26" y="32" width="6" height="12" fill="#1a287a"/>
<rect x="31" y="32" width="1" height="12" fill="#2a3a9a"/>
<!-- left leg back -->
<rect x="16" y="30" width="6" height="10" fill="#1a287a"/>
<rect x="21" y="30" width="1" height="10" fill="#2a3a9a"/>
<!-- shoes -->
<rect x="25" y="44" width="8" height="4" fill="#e8e8e8"/>
<rect x="25" y="46" width="8" height="2" fill="#888888"/>
<rect x="15" y="40" width="8" height="4" fill="#e8e8e8"/>
<rect x="15" y="42" width="8" height="2" fill="#888888"/>
</svg>
'@
Write-SVG "player_run_down_2.svg" $runDown2

# ═══════════════════════════════════════════════════════════════
# RUN SIDE 1  (48×48) — facing right, stride (right leg forward)
# ═══════════════════════════════════════════════════════════════
$runSide1 = @'
<svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 48 48" shape-rendering="crispEdges">
<rect width="48" height="48" fill="none"/>
<rect x="11" y="46" width="16" height="2" fill="rgba(0,0,0,0.18)"/>
<!-- hair — side, leaning slightly forward -->
<rect x="13" y="2" width="13" height="6" fill="#2e1d14"/>
<rect x="12" y="3" width="3" height="5" fill="#2e1d14"/>
<rect x="18" y="1" width="8" height="3" fill="#2e1d14"/>
<rect x="25" y="6" width="3" height="3" fill="#2e1d14"/>
<rect x="19" y="2" width="4" height="2" fill="#5a3a25"/>
<!-- head / face -->
<rect x="13" y="8" width="13" height="10" fill="#f1c08a"/>
<rect x="11" y="10" width="2" height="4" fill="#f1c08a"/>
<rect x="26" y="11" width="2" height="3" fill="#f1c08a"/>
<rect x="16" y="9" width="4" height="1" fill="#1a1008"/>
<rect x="17" y="11" width="3" height="3" fill="#2a2a2a"/>
<rect x="17" y="11" width="1" height="1" fill="#ffffff"/>
<rect x="25" y="14" width="2" height="2" fill="#d4975a"/>
<rect x="23" y="16" width="3" height="1" fill="#9d4d35"/>
<!-- neck -->
<rect x="16" y="18" width="7" height="2" fill="#f1c08a"/>
<!-- jacket body -->
<rect x="11" y="20" width="16" height="10" fill="#1e3264"/>
<rect x="15" y="20" width="4" height="5" fill="#2a4480"/>
<rect x="19" y="20" width="4" height="4" fill="#d4540a"/>
<rect x="11" y="20" width="3" height="4" fill="#2a4480"/>
<!-- far arm (back, pressed to body) -->
<rect x="11" y="22" width="2" height="7" fill="#162a58"/>
<!-- near arm swings forward -->
<rect x="27" y="18" width="3" height="8" fill="#1e3264"/>
<rect x="27" y="26" width="3" height="1" fill="#4a6aaa"/>
<rect x="27" y="27" width="3" height="3" fill="#f1c08a"/>
<!-- belt -->
<rect x="11" y="30" width="16" height="2" fill="#8b6914"/>
<rect x="17" y="30" width="3" height="2" fill="#c8aa30"/>
<!-- jeans: front leg extends forward, back leg behind -->
<rect x="18" y="32" width="7" height="10" fill="#1a287a"/>
<rect x="24" y="32" width="1" height="10" fill="#2a3a9a"/>
<rect x="11" y="32" width="7" height="8" fill="#152070"/>
<!-- shoes -->
<rect x="17" y="42" width="10" height="4" fill="#e8e8e8"/>
<rect x="17" y="44" width="10" height="2" fill="#888888"/>
<rect x="10" y="40" width="8" height="3" fill="#e8e8e8"/>
<rect x="10" y="42" width="8" height="2" fill="#888888"/>
</svg>
'@
Write-SVG "player_run_side_1.svg" $runSide1

# ═══════════════════════════════════════════════════════════════
# RUN SIDE 2  (48×48) — facing right, opposite stride
# ═══════════════════════════════════════════════════════════════
$runSide2 = @'
<svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 48 48" shape-rendering="crispEdges">
<rect width="48" height="48" fill="none"/>
<rect x="11" y="46" width="16" height="2" fill="rgba(0,0,0,0.18)"/>
<!-- hair -->
<rect x="13" y="2" width="13" height="6" fill="#2e1d14"/>
<rect x="12" y="3" width="3" height="5" fill="#2e1d14"/>
<rect x="18" y="1" width="8" height="3" fill="#2e1d14"/>
<rect x="25" y="6" width="3" height="3" fill="#2e1d14"/>
<rect x="19" y="2" width="4" height="2" fill="#5a3a25"/>
<!-- head / face -->
<rect x="13" y="8" width="13" height="10" fill="#f1c08a"/>
<rect x="11" y="10" width="2" height="4" fill="#f1c08a"/>
<rect x="26" y="11" width="2" height="3" fill="#f1c08a"/>
<rect x="16" y="9" width="4" height="1" fill="#1a1008"/>
<rect x="17" y="11" width="3" height="3" fill="#2a2a2a"/>
<rect x="17" y="11" width="1" height="1" fill="#ffffff"/>
<rect x="25" y="14" width="2" height="2" fill="#d4975a"/>
<rect x="23" y="16" width="3" height="1" fill="#9d4d35"/>
<!-- neck -->
<rect x="16" y="18" width="7" height="2" fill="#f1c08a"/>
<!-- jacket body -->
<rect x="11" y="20" width="16" height="10" fill="#1e3264"/>
<rect x="15" y="20" width="4" height="5" fill="#2a4480"/>
<rect x="19" y="20" width="4" height="4" fill="#d4540a"/>
<rect x="11" y="20" width="3" height="4" fill="#2a4480"/>
<!-- near arm swings backward -->
<rect x="27" y="22" width="3" height="8" fill="#1e3264"/>
<rect x="27" y="30" width="3" height="1" fill="#4a6aaa"/>
<rect x="27" y="31" width="3" height="3" fill="#f1c08a"/>
<!-- far arm forward (partially visible) -->
<rect x="13" y="18" width="2" height="8" fill="#1e3264"/>
<rect x="13" y="26" width="2" height="2" fill="#f1c08a"/>
<!-- belt -->
<rect x="11" y="30" width="16" height="2" fill="#8b6914"/>
<rect x="17" y="30" width="3" height="2" fill="#c8aa30"/>
<!-- jeans: back leg extends forward, front leg behind -->
<rect x="11" y="32" width="7" height="10" fill="#1a287a"/>
<rect x="17" y="32" width="1" height="10" fill="#2a3a9a"/>
<rect x="18" y="32" width="7" height="8" fill="#152070"/>
<!-- shoes -->
<rect x="10" y="42" width="9" height="4" fill="#e8e8e8"/>
<rect x="10" y="44" width="9" height="2" fill="#888888"/>
<rect x="17" y="40" width="9" height="3" fill="#e8e8e8"/>
<rect x="17" y="42" width="9" height="2" fill="#888888"/>
</svg>
'@
Write-SVG "player_run_side_2.svg" $runSide2

# ═══════════════════════════════════════════════════════════════
# RUN UP 1  (48×48) — back to viewer, left leg forward
# ═══════════════════════════════════════════════════════════════
$runUp1 = @'
<svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 48 48" shape-rendering="crispEdges">
<rect width="48" height="48" fill="none"/>
<rect x="14" y="46" width="18" height="2" fill="rgba(0,0,0,0.18)"/>
<!-- hair (back) -->
<rect x="16" y="2" width="16" height="7" fill="#2e1d14"/>
<rect x="15" y="4" width="3" height="5" fill="#2e1d14"/>
<rect x="30" y="4" width="3" height="5" fill="#2e1d14"/>
<rect x="22" y="3" width="4" height="4" fill="#3d2618"/>
<!-- head back -->
<rect x="16" y="9" width="16" height="9" fill="#f1c08a"/>
<rect x="15" y="11" width="2" height="4" fill="#f1c08a"/>
<rect x="31" y="11" width="2" height="4" fill="#f1c08a"/>
<rect x="20" y="16" width="8" height="1" fill="#d4975a"/>
<rect x="21" y="18" width="6" height="2" fill="#f1c08a"/>
<!-- jacket back -->
<rect x="14" y="20" width="20" height="10" fill="#1e3264"/>
<rect x="23" y="20" width="2" height="10" fill="#162a52"/>
<rect x="19" y="20" width="10" height="3" fill="#2a4480"/>
<rect x="14" y="20" width="2" height="10" fill="#2a4480"/>
<rect x="32" y="20" width="2" height="10" fill="#2a4480"/>
<!-- right arm BACK (viewer left) -->
<rect x="10" y="20" width="3" height="7" fill="#1e3264"/>
<rect x="10" y="27" width="3" height="1" fill="#4a6aaa"/>
<rect x="10" y="28" width="3" height="3" fill="#f1c08a"/>
<!-- left arm FORWARD (viewer right) -->
<rect x="35" y="22" width="3" height="7" fill="#1e3264"/>
<rect x="35" y="29" width="3" height="1" fill="#4a6aaa"/>
<rect x="35" y="30" width="3" height="3" fill="#f1c08a"/>
<!-- belt back -->
<rect x="14" y="30" width="20" height="2" fill="#8b6914"/>
<!-- jeans: left leg forward, right leg back -->
<rect x="16" y="32" width="6" height="12" fill="#1a287a"/>
<rect x="21" y="32" width="1" height="12" fill="#152070"/>
<rect x="26" y="30" width="6" height="10" fill="#1a287a"/>
<rect x="31" y="30" width="1" height="10" fill="#152070"/>
<!-- shoes (back) -->
<rect x="15" y="44" width="8" height="4" fill="#e8e8e8"/>
<rect x="15" y="46" width="8" height="2" fill="#888888"/>
<rect x="25" y="40" width="8" height="4" fill="#e8e8e8"/>
<rect x="25" y="42" width="8" height="2" fill="#888888"/>
</svg>
'@
Write-SVG "player_run_up_1.svg" $runUp1

# ═══════════════════════════════════════════════════════════════
# RUN UP 2  (48×48) — back to viewer, right leg forward
# ═══════════════════════════════════════════════════════════════
$runUp2 = @'
<svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 48 48" shape-rendering="crispEdges">
<rect width="48" height="48" fill="none"/>
<rect x="14" y="46" width="18" height="2" fill="rgba(0,0,0,0.18)"/>
<!-- hair (back) -->
<rect x="16" y="2" width="16" height="7" fill="#2e1d14"/>
<rect x="15" y="4" width="3" height="5" fill="#2e1d14"/>
<rect x="30" y="4" width="3" height="5" fill="#2e1d14"/>
<rect x="22" y="3" width="4" height="4" fill="#3d2618"/>
<!-- head back -->
<rect x="16" y="9" width="16" height="9" fill="#f1c08a"/>
<rect x="15" y="11" width="2" height="4" fill="#f1c08a"/>
<rect x="31" y="11" width="2" height="4" fill="#f1c08a"/>
<rect x="20" y="16" width="8" height="1" fill="#d4975a"/>
<rect x="21" y="18" width="6" height="2" fill="#f1c08a"/>
<!-- jacket back -->
<rect x="14" y="20" width="20" height="10" fill="#1e3264"/>
<rect x="23" y="20" width="2" height="10" fill="#162a52"/>
<rect x="19" y="20" width="10" height="3" fill="#2a4480"/>
<rect x="14" y="20" width="2" height="10" fill="#2a4480"/>
<rect x="32" y="20" width="2" height="10" fill="#2a4480"/>
<!-- left arm BACK -->
<rect x="35" y="20" width="3" height="7" fill="#1e3264"/>
<rect x="35" y="27" width="3" height="1" fill="#4a6aaa"/>
<rect x="35" y="28" width="3" height="3" fill="#f1c08a"/>
<!-- right arm FORWARD -->
<rect x="10" y="22" width="3" height="7" fill="#1e3264"/>
<rect x="10" y="29" width="3" height="1" fill="#4a6aaa"/>
<rect x="10" y="30" width="3" height="3" fill="#f1c08a"/>
<!-- belt back -->
<rect x="14" y="30" width="20" height="2" fill="#8b6914"/>
<!-- jeans: right leg forward, left leg back -->
<rect x="26" y="32" width="6" height="12" fill="#1a287a"/>
<rect x="31" y="32" width="1" height="12" fill="#152070"/>
<rect x="16" y="30" width="6" height="10" fill="#1a287a"/>
<rect x="21" y="30" width="1" height="10" fill="#152070"/>
<!-- shoes (back) -->
<rect x="25" y="44" width="8" height="4" fill="#e8e8e8"/>
<rect x="25" y="46" width="8" height="2" fill="#888888"/>
<rect x="15" y="40" width="8" height="4" fill="#e8e8e8"/>
<rect x="15" y="42" width="8" height="2" fill="#888888"/>
</svg>
'@
Write-SVG "player_run_up_2.svg" $runUp2

# ═══════════════════════════════════════════════════════════════
# ATTACK DOWN  (64×48) — facing viewer, swinging bat down/forward
# ═══════════════════════════════════════════════════════════════
$attackDown = @'
<svg xmlns="http://www.w3.org/2000/svg" width="64" height="48" viewBox="0 0 64 48" shape-rendering="crispEdges">
<rect width="64" height="48" fill="none"/>
<rect x="6" y="46" width="20" height="2" fill="rgba(0,0,0,0.18)"/>
<!-- hair -->
<rect x="8" y="2" width="14" height="6" fill="#2e1d14"/>
<rect x="6" y="3" width="3" height="4" fill="#2e1d14"/>
<rect x="21" y="3" width="3" height="4" fill="#2e1d14"/>
<rect x="13" y="2" width="4" height="2" fill="#5a3a25"/>
<!-- head -->
<rect x="7" y="8" width="14" height="10" fill="#f1c08a"/>
<rect x="5" y="10" width="2" height="4" fill="#f1c08a"/>
<rect x="21" y="10" width="2" height="4" fill="#f1c08a"/>
<!-- gritted expression -->
<rect x="8" y="9" width="4" height="1" fill="#1a1008"/>
<rect x="16" y="9" width="4" height="1" fill="#1a1008"/>
<rect x="9" y="11" width="3" height="3" fill="#2a2a2a"/>
<rect x="9" y="11" width="1" height="1" fill="#ffffff"/>
<rect x="16" y="11" width="3" height="3" fill="#2a2a2a"/>
<rect x="16" y="11" width="1" height="1" fill="#ffffff"/>
<rect x="13" y="14" width="2" height="1" fill="#d4975a"/>
<!-- gritted teeth / effort line -->
<rect x="10" y="16" width="8" height="1" fill="#7a2020"/>
<rect x="10" y="17" width="8" height="1" fill="#ffffff"/>
<rect x="11" y="18" width="6" height="1" fill="#9d4d35"/>
<!-- neck -->
<rect x="11" y="19" width="6" height="2" fill="#f1c08a"/>
<!-- jacket — torso leaning forward -->
<rect x="4" y="20" width="20" height="10" fill="#1e3264"/>
<rect x="7" y="20" width="4" height="5" fill="#2a4480"/>
<rect x="17" y="20" width="4" height="5" fill="#2a4480"/>
<rect x="11" y="20" width="6" height="4" fill="#d4540a"/>
<rect x="13" y="20" width="2" height="10" fill="#3a5799"/>
<!-- belt -->
<rect x="4" y="30" width="20" height="2" fill="#8b6914"/>
<rect x="12" y="30" width="4" height="2" fill="#c8aa30"/>
<!-- jeans -->
<rect x="6" y="32" width="6" height="10" fill="#1a287a"/>
<rect x="16" y="32" width="6" height="10" fill="#1a287a"/>
<rect x="11" y="32" width="1" height="10" fill="#2a3a9a"/>
<rect x="21" y="32" width="1" height="10" fill="#2a3a9a"/>
<rect x="5" y="42" width="8" height="4" fill="#e8e8e8"/>
<rect x="5" y="44" width="8" height="2" fill="#888888"/>
<rect x="15" y="42" width="8" height="4" fill="#e8e8e8"/>
<rect x="15" y="44" width="8" height="2" fill="#888888"/>
<!-- both arms extend forward-down with bat -->
<rect x="3" y="20" width="3" height="4" fill="#1e3264"/>
<rect x="24" y="20" width="3" height="4" fill="#1e3264"/>
<rect x="2" y="24" width="3" height="6" fill="#f1c08a"/>
<rect x="25" y="24" width="3" height="6" fill="#f1c08a"/>
<!-- bat / pipe (diagonal — forward facing = goes straight down in this view) -->
<rect x="26" y="28" width="4" height="2" fill="#cc3300"/>
<rect x="28" y="28" width="2" height="14" fill="#8f8f8f"/>
<rect x="29" y="28" width="1" height="14" fill="#d9d9d9"/>
<rect x="27" y="38" width="4" height="3" fill="#8f8f8f"/>
<!-- swing arc effect -->
<rect x="24" y="32" width="2" height="1" fill="rgba(255,200,100,0.6)"/>
<rect x="22" y="35" width="2" height="1" fill="rgba(255,200,100,0.4)"/>
</svg>
'@
Write-SVG "player_attack_down.svg" $attackDown

# ═══════════════════════════════════════════════════════════════
# ATTACK SIDE  (64×48) — facing right, swinging bat sideways
# ═══════════════════════════════════════════════════════════════
$attackSide = @'
<svg xmlns="http://www.w3.org/2000/svg" width="64" height="48" viewBox="0 0 64 48" shape-rendering="crispEdges">
<rect width="64" height="48" fill="none"/>
<rect x="4" y="46" width="18" height="2" fill="rgba(0,0,0,0.18)"/>
<!-- hair (side) -->
<rect x="4" y="2" width="13" height="6" fill="#2e1d14"/>
<rect x="3" y="3" width="3" height="5" fill="#2e1d14"/>
<rect x="9" y="1" width="8" height="3" fill="#2e1d14"/>
<rect x="16" y="6" width="3" height="3" fill="#2e1d14"/>
<rect x="10" y="2" width="4" height="2" fill="#5a3a25"/>
<!-- head -->
<rect x="3" y="8" width="13" height="10" fill="#f1c08a"/>
<rect x="1" y="10" width="2" height="4" fill="#f1c08a"/>
<rect x="16" y="11" width="2" height="3" fill="#f1c08a"/>
<!-- eyebrow + eye -->
<rect x="6" y="9" width="4" height="1" fill="#1a1008"/>
<rect x="7" y="11" width="3" height="3" fill="#2a2a2a"/>
<rect x="7" y="11" width="1" height="1" fill="#ffffff"/>
<!-- nose (profile) -->
<rect x="16" y="14" width="2" height="2" fill="#d4975a"/>
<!-- effort / shout mouth -->
<rect x="13" y="16" width="4" height="2" fill="#7a2020"/>
<rect x="14" y="16" width="3" height="1" fill="#ffffff"/>
<!-- neck + body -->
<rect x="6" y="18" width="7" height="2" fill="#f1c08a"/>
<rect x="2" y="20" width="16" height="10" fill="#1e3264"/>
<rect x="6" y="20" width="4" height="5" fill="#2a4480"/>
<rect x="10" y="20" width="4" height="4" fill="#d4540a"/>
<rect x="2" y="20" width="3" height="4" fill="#2a4480"/>
<!-- far arm pressed back -->
<rect x="2" y="22" width="2" height="7" fill="#162a58"/>
<!-- near arm fully extended forward with bat -->
<rect x="18" y="18" width="3" height="4" fill="#1e3264"/>
<rect x="21" y="20" width="3" height="4" fill="#f1c08a"/>
<!-- bat handle in fist -->
<rect x="24" y="19" width="3" height="2" fill="#cc3300"/>
<!-- bat shaft extending to right -->
<rect x="26" y="18" width="32" height="4" fill="#8f8f8f"/>
<rect x="26" y="18" width="32" height="2" fill="#d9d9d9"/>
<rect x="52" y="16" width="8" height="6" fill="#8f8f8f"/>
<!-- swing trail effect -->
<rect x="26" y="14" width="20" height="2" fill="rgba(255,200,100,0.5)"/>
<rect x="30" y="12" width="14" height="2" fill="rgba(255,200,100,0.3)"/>
<!-- belt + legs + shoes -->
<rect x="2" y="30" width="16" height="2" fill="#8b6914"/>
<rect x="7" y="30" width="3" height="2" fill="#c8aa30"/>
<rect x="4" y="32" width="7" height="10" fill="#1a287a"/>
<rect x="10" y="32" width="1" height="10" fill="#2a3a9a"/>
<rect x="2" y="32" width="7" height="8" fill="#152070"/>
<rect x="3" y="42" width="9" height="4" fill="#e8e8e8"/>
<rect x="3" y="44" width="9" height="2" fill="#888888"/>
<rect x="10" y="40" width="8" height="3" fill="#e8e8e8"/>
<rect x="10" y="42" width="8" height="2" fill="#888888"/>
</svg>
'@
Write-SVG "player_attack_side.svg" $attackSide

# ═══════════════════════════════════════════════════════════════
# ATTACK UP  (64×48) — back to viewer, bat raised overhead
# ═══════════════════════════════════════════════════════════════
$attackUp = @'
<svg xmlns="http://www.w3.org/2000/svg" width="64" height="48" viewBox="0 0 64 48" shape-rendering="crispEdges">
<rect width="64" height="48" fill="none"/>
<rect x="5" y="46" width="20" height="2" fill="rgba(0,0,0,0.18)"/>
<!-- hair (back) -->
<rect x="7" y="4" width="16" height="7" fill="#2e1d14"/>
<rect x="6" y="6" width="3" height="5" fill="#2e1d14"/>
<rect x="21" y="6" width="3" height="5" fill="#2e1d14"/>
<rect x="12" y="5" width="4" height="4" fill="#3d2618"/>
<!-- head back -->
<rect x="7" y="11" width="16" height="9" fill="#f1c08a"/>
<rect x="6" y="13" width="2" height="4" fill="#f1c08a"/>
<rect x="22" y="13" width="2" height="4" fill="#f1c08a"/>
<rect x="11" y="18" width="8" height="1" fill="#d4975a"/>
<rect x="12" y="20" width="6" height="2" fill="#f1c08a"/>
<!-- jacket back -->
<rect x="5" y="22" width="20" height="10" fill="#1e3264"/>
<rect x="14" y="22" width="2" height="10" fill="#162a52"/>
<rect x="10" y="22" width="10" height="3" fill="#2a4480"/>
<rect x="5" y="22" width="2" height="10" fill="#2a4480"/>
<rect x="23" y="22" width="2" height="10" fill="#2a4480"/>
<!-- BOTH arms raised up with bat overhead -->
<rect x="3" y="14" width="3" height="8" fill="#1e3264"/>
<rect x="24" y="14" width="3" height="8" fill="#1e3264"/>
<rect x="3" y="12" width="3" height="3" fill="#f1c08a"/>
<rect x="24" y="12" width="3" height="3" fill="#f1c08a"/>
<!-- bat overhead — horizontal -->
<rect x="3" y="9" width="3" height="2" fill="#cc3300"/>
<rect x="5" y="8" width="44" height="4" fill="#8f8f8f"/>
<rect x="5" y="8" width="44" height="2" fill="#d9d9d9"/>
<rect x="46" y="6" width="4" height="6" fill="#8f8f8f"/>
<!-- overhead swing radiance -->
<rect x="8" y="4" width="30" height="2" fill="rgba(255,200,100,0.5)"/>
<rect x="12" y="2" width="22" height="2" fill="rgba(255,200,100,0.3)"/>
<!-- belt -->
<rect x="5" y="32" width="20" height="2" fill="#8b6914"/>
<!-- jeans -->
<rect x="7" y="34" width="6" height="10" fill="#1a287a"/>
<rect x="17" y="34" width="6" height="10" fill="#1a287a"/>
<rect x="12" y="34" width="1" height="10" fill="#152070"/>
<rect x="22" y="34" width="1" height="10" fill="#152070"/>
<!-- shoes (back) -->
<rect x="6" y="44" width="8" height="4" fill="#e8e8e8"/>
<rect x="6" y="46" width="8" height="2" fill="#888888"/>
<rect x="16" y="44" width="8" height="4" fill="#e8e8e8"/>
<rect x="16" y="46" width="8" height="2" fill="#888888"/>
</svg>
'@
Write-SVG "player_attack_up.svg" $attackUp

Write-Host ""
Write-Host "Done! All 12 player SVGs written."
