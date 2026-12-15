# Constantly tweeking my setups is too hard. I'm doing this instead

void main(string boss, boolean hardMode) {
    boss = to_lower_case(boss);
    switch (boss) {
        case "wolf":
        case "great wolf":
        case "great wolf of the air":
            cli_execute("maximize da, dr");
            use_familiar($familiar[vampire vintner]);
            if (!hardMode) {
                # Great wolf needs DA and DR
            } else {
                # TODO Great wolf hard is the same but it needs moon amber necklace
                equip($slot[acc3], $item[Moon-Amber Necklace]);                
            }
            break;
        case "bugbear":
        case "falls":
        case "falls-from-sky":
            if (!hardMode) {
            } else {
            }
            # TODO Falls-From-Sky needs spell damage
            # TODO Falls from sky hard needs spell damage, but also a white lightning, glum berry, ghost protocol/spectral jelly, and kiwitini
            # TODO make sure you have enough liver space to drink
            break;
        case "ghost":
            cli_execute("uneffect psalm of pointiness");
            cli_execute("uneffect jalapeno saucesphere");
            cli_execute("uneffect scarysauce");
            if (!hardMode) {
            # TODO Mayor Ghost needs spell damage
            cli_execute("maximize spell dmg percent");
            } else {
            }
            # TODO Mayor Ghost hard... just run the other script.
            cli_execute("run MayorGhostPrep");
            break;
        case "zombie":
            if (!hardMode) {
            } else {
            }
            # TODO ZombieHOA needs spell damage. Remove all stinging effects
            # TODO ZombieHOA hard needs just the weedy skirt
            break;
        case "skeleton":
            use_familiar($familiar[vampire vintner]);
            cli_execute("use short beer");
            cli_execute("use short white");
            if (!hardMode) {
                # TODO Unkillable Skeleton easy needs reduced mus and mox, but also a weapon that can't miss
                cli_execute("maximize hp, -mus, -mox");
                cli_execute("equip legendary seal-clubbing club");
                cli_execute("use 1 mer-kin smartjuice");
                cli_execute("use 1 corrupted marrow");
            } else {
                # TODO Unkillable Skeleton hard needs lots of stinging damage.
            }
            break;
        case "vampire":
            if (!hardMode) {
            } else {
            }
            # TODO Drunkula needs lots of drunkness
            # TODO Drunkula hard needs even more drunkness
            break;
        default:
            abort("Invalid string. Choose from \"Wolf\", \"Bugbear\", \"Ghost\", \"Zombie\", \"Skeleton\", or \"Vampire\".");
    }
}