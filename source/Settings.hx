package;

import flixel.FlxG;

/**
    Un sistema específicamente desarrollado para JM Platformer.
**/
class Settings {
    /**Global Antialiasing**/
    public static var antialiasing = true;
    /**Audio Extension**/
    public static var soundExt:String = ".ogg";
    /**If activated, it prints debug messages about changing the settings or something else (Global)**/
    public static var debugMode:Bool = false;

    /**The bg size multiplier for Menus**/
    public static var bgSizeMultiplier:Float = 1.2;

    /**The file extension applies later, don't worry for that**/
    public static var mainMenuMusicName:String = "Test Music 1_2";

    /**
    This does nothing. You can just check my website?, https://sites.google.com/view/losmejoresjuegoscom
    **/
    public function new()
    {
        // ??? \\

        FlxG.log.add("Uhhh, you're trying to execute 'Settings.hx' ?, why?");

        //Secred, lol
    }

    /*
    
    //This just try to get any of my settings
    
    public static function getSetting(name:String = "antialiasing"):Dynamic {
        switch (name)
        {
            default:
                FlxG.log.warn("Warning!, incorrect setting name, can't get it, check the name and try again!");
                return "ERROR 404";
            case "antialiasing":
                return antialiasing;
        }
    }

    
    //What?, just trying to make my own settings
    
    public static function setSetting(name:String = "antialiasing", newValue:Dynamic = true) {
        switch (name)
        {
            default:
                FlxG.log.warn("Warning!, incorrect setting name, can't modify it, check the name and try again!");
            case "antialiasing":
                antialiasing = newValue;
        }
    }
    */
}