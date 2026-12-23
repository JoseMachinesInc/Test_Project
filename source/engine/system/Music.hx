package engine.system;

import flixel.system.frontEnds.AssetFrontEnd.FlxAssetType;
import flixel.FlxG;
import flixel.sound.FlxSound;

/**
    Un sistema específicamente desarrollado para JM Platformer.
**/
class Music
{
    public static var playing:Bool = false;
    public static var paused:Bool = true;
    public static var currentMusic:FlxSound = new FlxSound();

    public function new() {
        //??
    }

    public static function load(pathToSong:String) {
        if (FlxG.assets.exists(pathToSong))
        {
            currentMusic.loadEmbedded(pathToSong, true, false);
            currentMusic.persist = true;

            FlxG.sound.music = currentMusic;
            FlxG.sound.music.persist = true;

            FlxG.log.add("Loaded Music: " + pathToSong);
        }
    }

    public static function play(?forceRestart:Bool = false)
    {
        if (currentMusic.exists)
        {
            currentMusic.play(forceRestart, 0.0);

            FlxG.log.add("Playing Music!");
            playing = true;
        }
    }

    public static function pause()
    {
        if (currentMusic.exists)
        {
            currentMusic.pause();

            FlxG.log.add("Paused Music!");
            playing = false;
        }
    }

    public static function stop()
    {
        if (currentMusic.exists)
        {
            currentMusic.stop();

            FlxG.log.add("Stopped Music!");
            playing = false;
        }
    }

    /**
        Set volume integer from 1 to 0
    **/
    public static function setVolume(integer:Float = 1) {
        if (currentMusic.exists)
        {
            currentMusic.volume = integer;

            FlxG.log.add("Changed Music volume: " + currentMusic.volume);
        }
    }
}