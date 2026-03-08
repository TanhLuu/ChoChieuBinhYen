$gridBig = @(
    "......111111......",
    "....1123344311....",
    "...123455554321...",
    "..12345555443221..",
    "..13445544332221..",
    ".1234443332222211.",
    ".1345554322211121.",
    "12455554322123321.",
    "134554433212454321",
    "134433222113443221",
    "12332211111233221.",
    ".12211UTTV112211..",
    "..11..UTTV..111...",
    "......UTTV........",
    "......UTTV........",
    "......UTTV........",
    "......TTTV........",
    ".....TTTVV........",
    "...SSSSSSSSSSSS..."
)

$gridSmall = @(
    "...111111...",
    "..12344321..",
    ".1245543221.",
    ".1345433221.",
    "123443211121",
    "134554313421",
    "134432212321",
    "123211111211",
    ".111.UV..11.",
    ".....UV.....",
    ".....UV.....",
    "....TUV.....",
    "....TUVV....",
    "..SSSSSSSS.."
)

$colors = @{
    '1' = '#1f3d24'; '2' = '#2a5932'; '3' = '#3e8749'; '4' = '#55b561'; '5' = '#80eb8d';
    'T' = '#3b2313'; 'U' = '#5e381f'; 'V' = '#855331'
}

function Build-SVG($grid, $size, $outPath, $w, $h) {
    $svg = "<svg xmlns=`"http://www.w3.org/2000/svg`" width=`"$w`" height=`"$h`" viewBox=`"0 0 $w $h`" shape-rendering=`"crispEdges`">`n"
    for ($y=0; $y -lt $grid.Length; $y++) {
        $row = $grid[$y]
        for ($x=0; $x -lt $row.Length; $x++) {
            $c = $row[$x]
            if ($c -eq 'S') {
                $svg += "<rect x=`"$($x * $size)`" y=`"$($y * $size)`" width=`"$size`" height=`"$size`" fill=`"#000000`" opacity=`"0.25`"/>`n"
            } elseif ($colors.ContainsKey([string]$c)) {
                $col = $colors[[string]$c]
                $svg += "<rect x=`"$($x * $size)`" y=`"$($y * $size)`" width=`"$size`" height=`"$size`" fill=`"$col`"/>`n"
            }
        }
    }
    $svg += "</svg>"
    $svg | Out-File -FilePath "$outPath" -Encoding utf8
}

Build-SVG -grid $gridBig -size 10 -outPath "assets/art/hub/tree_big.svg" -w 180 -h 190
Build-SVG -grid $gridSmall -size 8 -outPath "assets/art/hub/tree_small.svg" -w 96 -h 112
