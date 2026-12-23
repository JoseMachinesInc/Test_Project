package engine.flixel;

import engine.flixel.FlxCustomSplash;

// import flixel.FlxG;

private class FlxStarterSplash extends FlxCustomSplash
{
	override function startOutro(onOutroComplete:() -> Void)
	{
		// FlxG.game._gameJustStarted = true;
		//super(new MainMenuState());
		super.startOutro(onOutroComplete);
	}
}