# Kinda annoys me that I can't view which of the items I'm mall selling have 
# the greatest price discrepancy compared to what other people are selling them
# for. I'm going to fix that.

string wiki_link(item it) {
    string url = to_wiki_url(it);
    return "<a href='" + url + "' target='_blank' style='color: #2980b9; text-decoration: underline;'>" + it + "</a>";
}

record mall_item {
    item item_name;
    int my_price;
    int mall_price;
    int difference;
};

void main () {
    # TODO get a list of the items you are currently selling in your store, and their prices.
    int [item] for_sale_list = get_shop();
    mall_item[item] my_items;
    
    foreach it in for_sale_list {
        int my_price = shop_price(it);
        int mall_price = mall_price(it);
        int difference = my_price - mall_price;
        my_items[it] = new mall_item(it, my_price, mall_price, difference);
    }
    
    # sort them based on the greatest difference
    sort my_items by -value.difference;

    # TODO print the results table, sorted by greatest difference to lowest.
    string table = "<table style='border: 1px solid #444; border-collapse: collapse; font-family: sans-serif;'>";
    table += "<tr style='background-color: #2c3e50; color: white;'>";
    table += "<th style='padding: 6px; text-align: left; border: 1px solid #444;'>Item</th>";
    table += "<th style='padding: 6px; text-align: right; border: 1px solid #444;'>My Price (meat)</th>";
    table += "<th style='padding: 6px; text-align: right; border: 1px solid #444;'>Mall Price (meat)</th>";
    table += "<th style='padding: 6px; text-align: right; border: 1px solid #444;'>Difference (meat)</th>";
    table += "</tr>";

    boolean alt_row = false;
    foreach i, entry in my_items {
        # Format the row appearance
        string bg_color;

        # Add row
        table += "<tr style='background-color: " + bg_color + ";'>";
        table += "<td style='padding: 5px; font-weight: bold;'>" + wiki_link(entry.item_name) + "</td>";
        table += "<td style='padding: 5px; text-align: center;'>" + to_string(entry.my_price, "%,d") + "</td>";
        table += "<td style='padding: 5px; text-align: center;'>" + to_string(entry.mall_price, "%,d") + "</td>";
        table += "<td style='padding: 5px; text-align: center;'>" + to_string(entry.difference, "%,d") + "</td>";
        table += "</tr>";

        # alternate row colouring
        alt_row = !alt_row;
    }

    # Close the table
    table += "</table>";

    # Print table
    print_html(table);


    # TODO maybe find a way to instead incorporate this to the Mall Interface menu?
    # That will be very complicated though so I might make that its own script.

}