//CSS_DRAW
if ("joke_explainer_mode" not in self) exit;

// CSS joke-explaining """compat"""
var other_joke_explainers = false;
with (asset_get("cs_playerbg_obj")) if (self != other) && is_player_on(player)
                                    && (get_char_info(player, INFO_STR_NAME) == "Smol Nozomi")
                                    && ("joke_explainer_mode" in self)
{
    other_joke_explainers |= joke_explainer_mode;
}
// ================================

if (joke_explainer_mode || other_joke_explainers)
{
    var temp_x = floor(x + 12);
    var temp_y = floor(y + 140);

    var color = get_player_color(player);
    if (color < array_length(noz_alt_jokes))
    && (color > 0 || other_joke_explainers) //hack exception to avoid the blinking when switching out of JEX mode
        draw_debug_text(temp_x, temp_y, noz_alt_jokes[color]);
}