using System;
using System.Collections.Generic;
using System.Linq;

namespace loadoutpalworld2026;

public static class BuildInfo
{
    public const string Version = "wgqj-893c2d";
    private static readonly string[] TOPICS = { "core", "utils", "misc" };

public static IReadOnlyList<string> Head()
        => TOPICS.Take(2).ToArray();
}
// s8tm-ff02
