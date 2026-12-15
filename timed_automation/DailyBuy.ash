void main() {
    int spent = 0;
 
    // Explicitly defining the array elements as item [int] solves the parser mapping issue
    item[] daily_buys = item[] {
        #$item[Doc Clock's thyme cocktail], 
        $item[perfect cosmopolitan], 
        $item[perfect dark and stormy], 
        $item[perfect mimosa], 
        $item[perfect negroni], 
        $item[perfect old-fashioned], 
        $item[perfect paloma], 
        // $item[Sacramento wine], 
        // $item[The Mad Liquor], 
        // $item[cold hi mein], 
        // $item[hot hi mein], 
        // $item[jumping horseradish], 
        // $item[Mr. Burnsger], 
        // $item[stinky hi mein], 
        // $item[sleazy hi mein],
        // $item[spooky hi mein],
        $item[mini kiwi],
        $item[mini kiwi aioli],
        // $item[scrumptious reagent],
        // $item[Yeast of Boris],
        // $item[Vegetable of Jarlsberg],
        // $item[St. Sneaky Pete's Whey],
        $item[Milk of Magnesium],
        $item[chocolate disco ball],
        $item[chocolate pasta spoon],
        $item[chocolate saucepan],
        $item[chocolate seal-clubbing club],
        $item[chocolate stolen accordion],
        $item[chocolate turtle totem],
        $item[post-holiday sale coupon]
    };
    # TODO make sure this checks the currect price
    foreach i, it in daily_buys {
        if (spent >= 10000) break;
 
        int bought = buy(10, it, 300); 
 
        if (bought > 0) {
            spent += (bought * 200); 
            print("Successfully vacuumed up " + bought + "x " + it, "green");
        }
    }
    print("Daily cheap buyout routine finished! Estimated budget tracker: " + spent, "blue");
}