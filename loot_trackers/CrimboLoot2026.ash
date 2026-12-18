string wiki_link(item it) {
    string url = to_wiki_url(it);
    return "<a href='" + url + "' target='_blank' style='color: #2980b9; text-decoration: underline;'>" + it + "</a>";
}

string get_gem_table() {
    item[int] gem_list = {
        $item[Hell diamond],
        $item[Hell ruby],
        $item[Hell sapphire],
        $item[Hell emerald],
        $item[Hell hematite],
        $item[Hell amethyst]
    };

    string gem_table = "<table style='border: 1px solid #444; border-collapse: collapse; font-family: sans-serif;'>";
    gem_table += "<tr style='background-color: #2c3e50; color: white;'>";
    gem_table += "<th style='padding: 6px; text-align: left; border: 1px solid #444;'>Item</th>";
    gem_table += "<th style='padding: 6px; text-align: right; border: 1px solid #444;'>Quantity</th>";
    gem_table += "<th style='padding: 6px; text-align: right; border: 1px solid #444;'>Mall Price (meat)</th>";
    gem_table += "</tr>";

    boolean alt_row = false;
    foreach i, entry in gem_list {
        # Format the row appearance
        string bg_color = alt_row ? "#f2f2f2" : "#ffffff";

        # Add row
        gem_table += "<tr style='background-color: " + bg_color + ";'>";
        gem_table += "<td style='padding: 5px; font-weight: bold;'>" + wiki_link(entry) + "</td>";
        gem_table += "<td style='padding: 5px; text-align: center;'>" + to_string(item_amount(entry), "%,d") + "</td>";
        gem_table += "<td style='padding: 5px; text-align: center;'>" + to_string(mall_price(entry), "%,d") + "</td>";
        gem_table += "</tr>";

        # alternate row colouring
        alt_row = !alt_row;
    }

    # Close the table
    gem_table += "</table>";

    return gem_table;
}

record StoreItem {
    item item_name;
    int mall_price;
    int quantity;
};

string get_store_table() {
    item[int] for_sale_list = {
        # Costs diamonds
        $item[torment jacks],
        $item[deviled ham],
        $item[familiar shackle],
        $item[Grimoire of Greed],
        $item[Grimoire of Greed (used)],
        // $item[],
        # costs rubies
        $item[smoldering fireball],
        $item[chicken vapor],
        $item[charred marionette],
        $item[Grimoire of Lust],
        $item[Grimoire of Lust (used)],
        // $item[flame-broiled sinner],
        # costs sapphires
        $item[ice-cold bath bomb],
        $item[bloodsicle],
        $item[snow devil],
        $item[Grimoire of Pride],
        $item[Grimoire of Pride (used)],
        // $item[flash-frozen sinner],
        # costs emeralds
        $item[can of Stinky String],
        $item[bottle of Lacryma Diaboli],
        $item[Emetize-Me Emily],
        $item[Grimoire of Sloth],
        $item[Grimoire of Sloth (used)],
        // $item[bile-drowned sinner],
        # costs hematites
        $item[cursed top],
        $item[absent turkey],
        $item[Madness Ball],
        $item[Grimoire of Envy],
        $item[Grimoire of Envy (used)],
        // $item[oblivion-haunted sinner],
        # costs amethysts
        $item[slimy hand],
        $item[virgin sex on the beach],
        $item[crusty sock monkey],
        $item[Grimoire of Gluttony],
        $item[Grimoire of Gluttony (used)],
        // $item[lard-bound sinner]
    };

    StoreItem[item] store_items;

    foreach i, it in for_sale_list {
        int mall_price = mall_price(it);
        int quantity = item_amount(it);
        store_items[it] = new StoreItem(it, mall_price, quantity);
    }
    
    string store_table = "<table style='border: 1px solid #444; border-collapse: collapse; font-family: sans-serif;'>";
    store_table += "<tr style='background-color: #2c3e50; color: white;'>";
    store_table += "<th style='padding: 6px; text-align: left; border: 1px solid #444;'>Item</th>";
    store_table += "<th style='padding: 6px; text-align: right; border: 1px solid #444;'>Quantity</th>";
    store_table += "<th style='padding: 6px; text-align: right; border: 1px solid #444;'>Mall Price (meat)</th>";
    store_table += "</tr>";

    boolean alt_row = false;
    foreach i, entry in store_items {
        # Format the row appearance
        string bg_color = alt_row ? "#f2f2f2" : "#ffffff";

        # Add row
        store_table += "<tr style='background-color: " + bg_color + ";'>";
        store_table += "<td style='padding: 5px; font-weight: bold;'>" + wiki_link(entry.item_name) + "</td>";
        store_table += "<td style='padding: 5px; text-align: center;'>" + to_string(entry.quantity, "%,d") + "</td>";
        store_table += "<td style='padding: 5px; text-align: center;'>" + to_string(entry.mall_price, "%,d") + "</td>";
        store_table += "</tr>";

        # alternate row colouring
        alt_row = !alt_row;
    }

    # Close the table
    store_table += "</table>";

    return store_table;
}

# Object for each of the items demons drop.
record DemonItem {
    item item_name;
    string location;
    int mall_price;
    int quantity;
};

string get_demon_loot_table() {
    string[item] demon_loot = {
        $item[Hell nostril]: "Abattoir",
        $item[sinful perfume]: "Bordello",
        $item[abandoned beer]: "Casino",
        $item[rickety shackles]: "Dungeon",
        $item[desk flask]: "Edifice",
        $item[model fortress]: "Fortress",
        $item[charred bunting]: "Gazebo",
        $item[stophenge]: "Henge",
        $item[ice cube from hell]: "Igloo",
        $item[delousing powder]: "Jail",
        $item[hell newspaper]: "Kiosk",
        $item[pamphlet of banishing]: "Library",
        $item[old infernal key]: "Museum",
        $item[accursed fruit]: "Nursery",
        $item[unused birthday cupcake]: "Orphanage",
        $item[warm toilet hooch]: "Prison",
        $item[infernal chisel]: "Quarry",
        $item[tortured egg]: "Restaurant",
        $item[infernal lightning rod]: "Spire",
        $item[slightly-burned popcorn]: "Theater",
        $item[twice-burned ashes]: "Undercroft",
        $item[old infernal lockbox]: "Vault",
        $item[accursed flour]: "Windmill",
        $item[infernal xylophone mallet]: "Xylophone-Store",
        $item[ultraconcentrated patchouli oil]: "Yurt",
        $item[blood of the damned]: "Ziggurat"
    };

    DemonItem[item] demon_items;

    foreach it, place in demon_loot {
        int mall_price = mall_price(it);
        int quantity = item_amount(it);
        demon_items[it] = new DemonItem(it, place, mall_price, quantity);
    }

    # sort alphabetically by location
    sort demon_items by -value.mall_price;

    # Make a table for the demon items
    string demon_table = "<table style='border: 1px solid #444; border-collapse: collapse; font-family: sans-serif;'>";
    demon_table += "<tr style='background-color: #2c3e50; color: white;'>";
    demon_table += "<th style='padding: 6px; text-align: left; border: 1px solid #444;'>Item</th>";
    demon_table += "<th style='padding: 6px; text-align: right; border: 1px solid #444;'>Quantity</th>";
    demon_table += "<th style='padding: 6px; text-align: right; border: 1px solid #444;'>Mall Price (meat)</th>";
    demon_table += "<th style='padding: 6px; text-align: right; border: 1px solid #444;'><center>Location</center></th>";
    demon_table += "</tr>";

    boolean alt_row = false;
    foreach i, entry in demon_items {
        # Format the row appearance
        string bg_color = alt_row ? "#f2f2f2" : "#ffffff";

        # Add row
        demon_table += "<tr style='background-color: " + bg_color + ";'>";
        demon_table += "<td style='padding: 5px; font-weight: bold;'>" + wiki_link(entry.item_name) + "</td>";
        demon_table += "<td style='padding: 5px; text-align: center;'>" + to_string(entry.quantity, "%,d") + "</td>";
        demon_table += "<td style='padding: 5px; text-align: center;'>" + to_string(entry.mall_price, "%,d") + "</td>";
        demon_table += "<td style='padding: 5px; text-align: center;'>" + to_string(entry.location) + "</td>";
        demon_table += "</tr>";

        # alternate row colouring
        alt_row = !alt_row;
    }

    # Close the demon_table
    demon_table += "</table>";

    return demon_table;
}

string get_everything_else() {
    item[int] loot_list = {
        $item[Crimbonium Pickaxe],
        $item[Shard of Helletite],
        $item[Helletite choker],
        $item[Helletite earrings],
        $item[Helletite ring],
        $item[single pomegranate seed],
        $item[shot of pomegranate schnapps],
        $item[infernal jigsaw puzzle piece],
        $item[Hellbarf belt buckle],
        $item[Hellflame belt buckle],
        $item[Hellforged belt buckle],
        $item[Hellfrost belt buckle],
        $item[Hellscream belt buckle],
        $item[Hellsmut belt buckle],
        $item[Crown of Hell],
        $item[Proclamation of Hell's Bleakest Expanses],
        $item[Proclamation of Hell's Depraved Depths],
        $item[Proclamation of Hell's Foulest Pits],
        $item[Proclamation of Hell's Frigid Wastes],
        $item[Proclamation of Hell's Toasty Fire],
        $item[Lilith's pudding]
    };

    string table = "<table style='border: 1px solid #444; border-collapse: collapse; font-family: sans-serif;'>";
    table += "<tr style='background-color: #2c3e50; color: white;'>";
    table += "<th style='padding: 6px; text-align: left; border: 1px solid #444;'>Item</th>";
    table += "<th style='padding: 6px; text-align: right; border: 1px solid #444;'>Quantity</th>";
    table += "<th style='padding: 6px; text-align: right; border: 1px solid #444;'>Mall Price (meat)</th>";
    table += "</tr>";

    boolean alt_row = false;
    foreach i, entry in loot_list {
        # Format the row appearance
        string bg_color = alt_row ? "#f2f2f2" : "#ffffff";

        # Add row
        table += "<tr style='background-color: " + bg_color + ";'>";
        table += "<td style='padding: 5px; font-weight: bold;'>" + wiki_link(entry) + "</td>";
        table += "<td style='padding: 5px; text-align: center;'>" + to_string(item_amount(entry), "%,d") + "</td>";
        table += "<td style='padding: 5px; text-align: center;'>" + to_string(mall_price(entry), "%,d") + "</td>";
        table += "</tr>";

        # alternate row colouring
        alt_row = !alt_row;
    }

    # Close the table
    table += "</table>";

    return table;
}

void main() {
    cli_execute("clear");
    print_html("<font size=6><font color=00FFFF>Hell Gems</font></font>");
    print_html(get_gem_table());
    print();
    print_html("<font size=6><font color=00FFFF>A Demonic Store</font></font>");
    print_html(get_store_table());
    print();
    print_html("<font size=6><font color=00FFFF>Demon Loot Drops</font></font>");
    print_html(get_demon_loot_table());
    print();
    print_html("<font size=6><font color=00FFFF>Other Items</font></font>");
    print_html(get_everything_else());
}