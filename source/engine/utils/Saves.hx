package engine.utils;

import engine.services.Print;
import flixel.util.FlxSave;

class Saves
{
    public static var mySave:FlxSave = new FlxSave();
    public static var mySaveBAK:FlxSave = new FlxSave();
    //public static var settingsSave:FlxSave = new FlxSave();

    //public static var settingsSaveName:String = "Saved_LocalData";
    public static var mySaveName:String = "Saved_LocalData";
    public static var savesPath:String = "PlayStudioDev/JM-Platformer-1-LocalData";

    public static var loaded:Bool = false;

    public function new() {
        //??
    }

    public static function init() {
        mySave.bind(mySaveName, savesPath);
        mySaveBAK.bind(mySaveName + "_BAK", savesPath);

        mySave.data.testData = "TestData_what_is_this";
        mySave.flush();

        if (mySave.data) {mySaveBAK.mergeData(mySave.data);}
    }

    public static function save() {
        Print.create("Save content: " + mySave.data);

        mySave.data.testData = "TestData_what is this";

        mySave.flush();
        if (mySave.data) {mySaveBAK.mergeData(mySave.data);}
    }

    public static function load():Dynamic {
        if (!mySave.data)
        {
            init();
        }

        if (mySave.data.testData)
        {
            Print.create("Found testData: " + mySave.data.testData);
        }
        else
        {
            mySave.data.testData = "TestData_what_is_this";
            save();
        }

        loaded = true;

        Print.create("Loaded content: " + mySave.data);

        return mySave;
    }
}