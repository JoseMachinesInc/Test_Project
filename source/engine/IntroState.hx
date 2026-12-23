package engine;

// Imported from Game1 (Galaga but bad)

import polymod.Polymod;
import engine.utils.Paths;
import engine.system.Controls;
import engine.utils.SwitchState;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.graphics.frames.FlxAtlasFrames;
import flixel.sound.FlxSound;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;

class IntroState extends FlxState
{
    var introAnim:FlxSprite;

    var timerStarted:Bool = false;
    var skipped:Bool = false;

    public function new() { super(); }

    override public function create()
    {
        super.create();

        #if polymod
        Polymod.init({
			modRoot: "./mods/",
			dirs:["TestMod"]
		});
        #end

        FlxG.stage.color = 0xFF000000;

        var madeInHaxeFlixelText = new FlxText(0, FlxG.height - 30, FlxG.width, "Juego creado en HaxeFlixel");
        madeInHaxeFlixelText.setFormat(null, 16, FlxColor.WHITE, "center");
        madeInHaxeFlixelText.screenCenter(X);
        madeInHaxeFlixelText.antialiasing = Settings.antialiasing;
        add(madeInHaxeFlixelText);

        introAnim = new FlxSprite(0, 0);
        introAnim.frames = Paths.getFramesFromSparrow("Intro/JM-Games-Logo_V3");
        introAnim.animation.addByPrefix("Intro", "JmGamesIntro", 60, false);
        introAnim.updateHitbox();
        introAnim.screenCenter();
        introAnim.setGraphicSize(introAnim.width * 0.8, introAnim.height * 0.8);
        introAnim.antialiasing = Settings.antialiasing;
        add(introAnim);

        introAnim.animation.play("Intro", false);

        FlxG.camera.fade(FlxColor.BLACK, 0.2, true);

        var introSound = new FlxSound().loadEmbedded(Paths.getSound("Intro/JM-Games-Intro"), false, false);
        introSound.play();
        new FlxTimer().start(2.5, function(timer:FlxTimer) {
            FlxG.camera.fade(FlxColor.BLACK, 0.5, false);
            
            introSound.fadeOut(0.5, 0);
        });
    }

    override public function update(elapsed:Float)
    {
        super.update(elapsed);

        if (Controls.justPressed("ENTER"))
        {
            if (!timerStarted)
            {
                timerStarted = true;
                new FlxTimer().start(0.5, function(timer:FlxTimer) {
                    SwitchState.call(new LoadingState());
                });
            }
        }

        if (introAnim.animation.curAnim.name == "Intro" && introAnim.animation.curAnim.finished)
        {
            if (!timerStarted)
            {
                timerStarted = true;
                new FlxTimer().start(2.5, function(timer:FlxTimer) {
                    SwitchState.call(new LoadingState());
                });
            }
        };
    }
}