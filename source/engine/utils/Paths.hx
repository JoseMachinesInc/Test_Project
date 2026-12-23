package engine.utils;

import engine.services.Print;
import flixel.graphics.frames.FlxAtlasFrames;
import flixel.FlxG;

class Paths
{
    public static function getXml(path:String = "AntiCrash_KeepMe.xml") {
        var myPath = "assets/images/" + path;

        if (FlxG.assets.exists(myPath))
        {
            Print.create("Xml Get Path: " + myPath);

            return myPath;
        }
        else
        {
            Print.create("Failed to get Xml: " + myPath);

            return "assets/images/AntiCrash_KeepMe.xml";
        }
    }

    public static function getImage(path:String = "AntiCrash_KeepMe.png") {
        var myPath = "assets/images/" + path;

        if (FlxG.assets.exists(myPath))
        {
            Print.create("Image Get Path: " + myPath);

            return myPath;
        }
        else
        {
            Print.create("Failed to get Image: " + myPath);

            return "assets/images/AntiCrash_KeepMe.png";
        }
    }

    /**
        Only put the path and music name, but not as "test.ogg", it should be "test".
    **/
    public static function getMusic(path:String = "Joses Song 1") {
        var myPath = "assets/music/" + path + Settings.soundExt;

        if (FlxG.assets.exists(myPath))
        {
            Print.create("Music Get Path: " + myPath);

            return myPath;
        }
        else
        {
            Print.create("Failed to get Music: " + myPath);

            return "assets/music/Joses Song 1" + Settings.soundExt;
        }
    }

    /**
        Only put the path and sound name, but not as "test.ogg", it should be "test".
    **/
    public static function getSound(path:String = "Intro/JM-Games-Intro") {
        var myPath = "assets/sounds/" + path + Settings.soundExt;

        if (FlxG.assets.exists(myPath))
        {
            Print.create("Sound Get Path: " + myPath);

            return myPath;
        }
        else
        {
            Print.create("Failed to get Sound: " + myPath);

            return "assets/sounds/Intro/JM-Games-Intro";
        }
    }
    public static function getData(path:String = "level1.json") {
        var myPath = "assets/data/" + path;

        if (FlxG.assets.exists(myPath))
        {
            Print.create("Data Get Path: " + myPath);

            return myPath;
        }
        else
        {
            Print.create("Failed to get Data: " + myPath);

            return "level1.json";
        }
    }
    public static function getTranslationFile(path:String = "en_us.lang") {
        var myPath = "assets/data/Translations" + path;

        if (FlxG.assets.exists(myPath))
        {
            Print.create("Translation File Get Path: " + myPath);

            return myPath;
        }
        else
        {
            Print.create("Failed to get Translation File: " + myPath);

            return "assets/data/Translations/en_us.lang";
        }
    }

    /**
        Solo escribe el nombre del archivo y donde se ubica. No es necesario escribir "assets/images/",
        
        solo escribes dónde lo tienes en images y el nombre del archivo.
    **/
    public static function getFramesFromSparrow(path:String = "AntiCrash_KeepMe") {
        var myContent = FlxAtlasFrames.fromSparrow(getImage(path + ".png"), getXml(path + ".xml"));

        Print.create("Animated Sparrow Frames Get Path: " + path);

        return myContent;
    }
}