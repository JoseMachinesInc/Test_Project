package engine.utils;

//import states.TitleState;
import flixel.FlxG;
import flixel.FlxState;
import states.MainMenuState;

class SwitchState
{
    /**
        Try to go to other State. To prevent errors, it detects if it not have nextState.
    **/
    public static function call(nextState:FlxState = null)
    {
        if (nextState == null)
        {
            //FlxG.log.warn("Warning!, cannot switch state!, the source state is blank.");
            FlxG.log.warn("Warning!, switching to the default state!");

            //return;

            //nextState = new LoadingState();
            FlxG.switchState(new MainMenuState());
        }
        else
        {
            if (nextState == null)
            {
                return;
            }

            FlxG.switchState(nextState);
        }
    }
}