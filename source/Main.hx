package;

import engine.IntroState;
import engine.flixel.FlxStarterSplash;
import flixel.FlxGame;
import openfl.display.Sprite;

class Main extends Sprite
{
	public function new()
	{
		super();
		addChild(new FlxGame(0, 0, FlxStarterSplash, 60, 60, true, false));
	}
}
