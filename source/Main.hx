package;

import engine.IntroState;
import engine.flixel.FlxGame;
import openfl.display.Sprite;

class Main extends Sprite
{
	public function new()
	{
		super();
		addChild(new FlxGame(0, 0, IntroState, 60, 60, false, false));
	}
}
